clear;clc;

dataFolder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\mat\waveHeight_0100_mm\';

dataFiles = dir([dataFolder, '**\*.mat']);

figure(1)
clf
ax11 = subplot(2,1,1);
hold on
xlabel('Time (s)')
ylabel('Flowmeter digital pulse')

ax12 = subplot(2,1,2);
hold on
xlabel('Time (s)')
ylabel('Flowrate (mL/s)')
legend

figure(2)
clf

flowmeter_K = 83270; % pulse/gal
flowmeter_K_mL = 3785.4 / flowmeter_K; % (mL/gal) / (pulse/gal) = mL/pulse

for fileQ = 1:length(dataFiles)
    disp(fileQ)
    load([dataFiles(fileQ).folder, '\', dataFiles(fileQ).name]); % loads as 'data'
    flowrate_original = get(data, "liter_per_sec");
    flowrate_pulse = get(data, "flowrate_pulse"); % get adjusted pressure trace
    flowrate_pulse.Values.Data = reshape(flowrate_pulse.Values.Data, [length(flowrate_pulse.Values.Time) 1]);

    [w, initcross, finalcross] = pulsewidth(double(flowrate_pulse.Values.Data), flowrate_pulse.Values.Time); % w is the width of each pulse, initcross is the timestamp of the rising edge of each pulse
    if isempty(initcross) 
        initcross = inf;
    end
    figure(2)
    pulsewidth(double(flowrate_pulse.Values.Data), flowrate_pulse.Values.Time);

    pulsePerSecondHist = zeros(length(flowrate_pulse.Values.Time), 1);

    % march along time vector with n-length window (n = 10 -> windowDeltaT = 0.01 s)
    % count number of rising edges within window
    % --> pulsePerSecond = pulseCounter / windowDeltaT

    dt = 0.001; % sensor sampling rate
    windowSize = 10; % moving window sample size
    windowDeltaT = dt*windowSize;
    pulseCounter = 0; 
    pulseCounterPrev = 0;
    initcrossQ = 1; 
    timeVec = flowrate_pulse.Values.Time;

    for q = windowSize : length(pulsePerSecondHist)
        windowStartTime = timeVec(q - windowSize + 1);
        windowEndTime = timeVec(q);

        initcrossWindow = 100; % reduced number of initcross values to compare against timestamps (speeds up execution)
        % 1000 Hz sample rate -> at most 500 rising edges per second
        % 0.01 s window size -> at most 5 rising edges per window
        % --> set initcrossWindow > 5
        
        if windowStartTime > initcross(initcrossQ) % window has moved past leftmost rising edge
            initcrossQ = initcrossQ + 1;
            if initcrossQ > length(initcross)
                initcrossQ = length(initcross);
            end
        end
        initcrossValues = initcross(initcrossQ : min([initcrossQ + initcrossWindow, length(initcross)]));

        pulseCounter = sum((initcrossValues >= windowStartTime) & (initcrossValues <= windowEndTime));

        pulsePerSecond = pulseCounter / windowDeltaT;
        pulsePerSecondHist(q) = pulsePerSecond;
    end

    flowrate_postCalc = flowrate_pulse;
    flow_mL_smoothed = movmean(pulsePerSecondHist * flowmeter_K_mL, 50);
    flowrate_postCalc.Values.Data = flow_mL_smoothed / 1000; % L/s
    flowrate_postCalc.Values.Name = "flowrate_postCalc_1000Hz";

    figure(1)
    subplot(2,1,1)
    plot(flowrate_pulse.Values.Time, flowrate_pulse.Values.Data)
    plot(flowrate_pulse.Values.Time, movmean(flowrate_pulse.Values.Data, 10))
    ylim([-0.1 1.1])

    subplot(2,1,2)
    plot(flowrate_pulse.Values.Time, pulsePerSecondHist * flowmeter_K_mL, 'DisplayName', 'Post-process calc. (0.01s moving window)')
    totalFlow_mL = sum(pulsePerSecondHist * flowmeter_K_mL * 0.001)

    plot(flowrate_pulse.Values.Time, flow_mL_smoothed, 'DisplayName', 'Post-process calc., mov. mean (1000 Hz)')
    totalFlow_mL_smoothed_1000Hz = sum(flow_mL_smoothed * 0.001)
    
    % resample post-calc'd, smoothed flowrate signal from 1000 Hz -> 100 Hz
    % to maintain compatability with other scripts
    flow_mL_smoothed_100Hz = resample(flow_mL_smoothed, 1, 10);
    flowrate_postCalc_100Hz = flowrate_original;
    if length(flow_mL_smoothed_100Hz) < length(flowrate_postCalc_100Hz.Values.Time)
        flow_mL_smoothed_100Hz(end+1:length(flowrate_postCalc_100Hz.Values.Time)) = 0;
    end
    flowrate_postCalc_100Hz.Values.Data = flow_mL_smoothed_100Hz / 1000;
    flowrate_postCalc_100Hz.Values.Name = "flowrate_postCalc_100Hz";
    plot(flowrate_postCalc_100Hz.Values.Time, flowrate_postCalc_100Hz.Values.Data*1000, 'DisplayName', 'Post-process calc., mov. mean (100 Hz)')
    totalFlow_mL_smoothed_100Hz = sum(flow_mL_smoothed_100Hz* 0.01)

    plot(flowrate_original.Values.Time, 1000*reshape(flowrate_original.Values.Data, [length(flowrate_original.Values.Time) 1]), 'DisplayName', 'Original calc. (0.01s buffer)')
    totalFlow_mL_original = sum(flowrate_original.Values.Data * 0.01) * 1000

    [~, idx] = find(data, "Name", "flowrate_postCalc_1000Hz"); % will find indices of pressure_adj signal if it already exists
    if isempty(idx)
        data = addElement(data, flowrate_postCalc, "flowrate_postCalc_1000Hz");
    else
        data = setElement(data, idx, flowrate_postCalc, "flowrate_postCalc_1000Hz");
    end

    [~, idx] = find(data, "Name", "flowrate_postCalc_100Hz"); % will find indices of pressure_adj signal if it already exists
    if isempty(idx)
        data = addElement(data, flowrate_postCalc_100Hz, "flowrate_postCalc_100Hz");
    else
        data = setElement(data, idx, flowrate_postCalc_100Hz, "flowrate_postCalc_100Hz");
    end

    save([dataFiles(fileQ).folder, '\', dataFiles(fileQ).name], "data", "expStartTime")

    clear data
end

linkaxes([ax11 ax12], 'x')