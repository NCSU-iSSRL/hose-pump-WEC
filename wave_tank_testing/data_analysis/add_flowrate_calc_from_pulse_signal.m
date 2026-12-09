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

flowmeter_K = 83270; % pulse/gal
flowmeter_K_mL = 3785.4 / flowmeter_K; % (mL/gal) / (pulse/gal) = mL/pulse

for fileQ = 24%1:length(dataFiles)
    disp(fileQ)
    load([dataFiles(fileQ).folder, '\', dataFiles(fileQ).name]); % loads as 'data'
    flowrate_pulse = get(data, "flowrate_pulse"); % get adjusted pressure trace
    flowrate_pulse.Values.Data = reshape(flowrate_pulse.Values.Data, [length(flowrate_pulse.Values.Time) 1]);

    [w, initcross] = pulsewidth(double(flowrate_pulse.Values.Data), flowrate_pulse.Values.Time); % w is the width of each pulse, initcross is the timestamp of the rising edge of each pulse
    
    pulsePerSecond = 1 ./ (initcross(2:end) - initcross(1:end-1)); % moving pulse per second
    pulsePerSecondHist = zeros(length(flowrate_pulse.Values.Time), 1);

    for q = 1:length(pulsePerSecond)
        ind = find(flowrate_pulse.Values.Time == (initcross(q) - 0.0005));
        pulsePerSecondHist(ind) = pulsePerSecond(q);
    end

    flowrate_postCalc = flowrate_pulse;
    flowrate_postCalc.Values.Data = movmean(pulsePerSecondHist * flowmeter_K_mL, 50) / 1000; % L/s
    flowrate_postCalc.Values.Name = "flowrate_postCalc";

    figure(1)
    subplot(2,1,1)
    plot(flowrate_pulse.Values.Time, flowrate_pulse.Values.Data)
    plot(flowrate_pulse.Values.Time, movmean(flowrate_pulse.Values.Data, 10))
    ylim([-0.1 1.1])

    subplot(2,1,2)
    plot(flowrate_pulse.Values.Time, pulsePerSecondHist * flowmeter_K_mL)
    sum(pulsePerSecondHist * flowmeter_K_mL * 0.001)
    plot(flowrate_pulse.Values.Time, movmean(pulsePerSecondHist * flowmeter_K_mL, 50))
    sum(movmean(pulsePerSecondHist * flowmeter_K_mL, 50) * 0.001)

    [~, idx] = find(data, "Name", "flowrate_postCalc"); % will find indices of pressure_adj signal if it already exists
    if isempty(idx)
        data = addElement(data, flowrate_postCalc, "flowrate_postCalc");
    else
        data = setElement(data, idx, flowrate_postCalc, "flowrate_postCalc");
    end

    % save([dataFiles(fileQ).folder, '\', dataFiles(fileQ).name], "data", "expStartTime")

    % clear data
end

linkaxes([ax11 ax12], 'x')