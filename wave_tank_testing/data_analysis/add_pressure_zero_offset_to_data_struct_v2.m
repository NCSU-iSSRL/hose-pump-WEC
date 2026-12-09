clear;clc;

dataFolder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\mat\waveHeight_0100_mm\';

dataFiles = dir([dataFolder, '**\*.mat']);

figure(1)
clf
subplot(2,1,1)
xlabel('Time (s)')
ylabel('Cracking pressure (moving mean) (PSI)')
subplot(2,1,2)
%legend('Interpreter','none')
xlabel('Time (s)')
ylabel('Cracking pressure (adjusted, moving mean) (PSI)')

for fileQ = 1:length(dataFiles)
    load([dataFiles(fileQ).folder, '\', dataFiles(fileQ).name]); % loads as 'data'
    pressure = get(data, "pressure"); % get adjusted pressure trace
    flowrate = get(data, "flowrate_postCalc_100Hz"); % signal from flow meter
    flowrate.Values.Data(flowrate.Values.Data < 1e-4) = 0;
    flowrate_reshaped = reshape(flowrate.Values.Data, [length(flowrate.Values.Time) 1]);
    
    % Perform a n-length moving window search along the flowrate signal trace.
    % If there is zero flow in the first n-1 values of the window and there
    % is flow on the final value, count as the start of flow through the
    % ACV and record the pressure at that moment.
    
    crackingPressure = nan;
    crackingPressureHist = nan(length(flowrate.Values.Data), 1);
    pumpPulseLength = 0;
    pulseStartTime = nan;
    pumpPulseLengthHist = nan(length(flowrate.Values.Data), 1);
    pumpedWater = 0;
    pumpedWaterHist = nan(length(flowrate.Values.Data), 1);
    windowLength = 20;
    for q = windowLength:length(flowrate.Values.Data)
        if (sum(flowrate.Values.Data(q-windowLength+1:q-1)) == 0) && (flowrate.Values.Data(q) ~= 0)
            [~, ind] = min(abs(pressure.Values.Time - flowrate.Values.Time(q)));
            crackingPressure = pressure.Values.Data(ind);
            pulseStartTime = flowrate.Values.Time(q);
        end
        crackingPressureHist(q) = crackingPressure;

        if (sum(flowrate.Values.Data(q-windowLength+2:q)) == 0) && (flowrate.Values.Data(q-windowLength+1) ~= 0)
            pulseEndTime = flowrate.Values.Time(q-windowLength+1);
            pumpPulseLength = pulseEndTime - pulseStartTime;
            pumpPulseLength(pumpPulseLength < 0) = 0;

            inds = (flowrate.Values.Time >= pulseStartTime) & (flowrate.Values.Time <= pulseEndTime);
            dt = flowrate.Values.Time(2) - flowrate.Values.Time(1);
            pumpedWater = sum(flowrate_reshaped .* inds .* dt);
        end
        pumpPulseLengthHist(q) = pumpPulseLength;
        pumpedWaterHist(q) = pumpedWater;
    end

    figure(1)
    subplot(2,1,1)
    hold on
    %plot(flowrate.Values.Time, crackingPressureHist)
    plot(flowrate.Values.Time, movmean(crackingPressureHist, 5000), 'DisplayName', dataFiles(fileQ).name)

    expected_ACV_setting = strsplit(dataFiles(fileQ).folder, '_');
    expected_ACV_setting = str2num(expected_ACV_setting{end});
    pressureOffset = expected_ACV_setting - mean(crackingPressureHist(~isnan(crackingPressureHist)));

    subplot(2,1,2)
    hold on
    plot(flowrate.Values.Time, movmean(crackingPressureHist + pressureOffset, 5000), 'DisplayName', dataFiles(fileQ).name)

    pressure_adj = pressure;
    pressure_adj.Values.Data = pressure_adj.Values.Data + pressureOffset;
    pressure_adj.Values.Name = 'pressure_adj'; % rename timeseries

    pumpWindowLength = flowrate;
    pumpWindowLength.Values.Data = movmean(pumpPulseLengthHist, 2000);
    pumpWindowLength.Values.Name = 'pumpWindowLength';

    pumpedWater = flowrate;
    pumpedWater.Values.Data = movmean(pumpedWaterHist, 2000)*1000;
    pumpedWater.Values.Name = 'pumpedWater';

    clear accENU len

    [~, idx] = find(data, "Name", "pressure_adj"); % will find indices of pressure_adj signal if it already exists
    if isempty(idx)
        data = addElement(data, pressure_adj, "pressure_adj");
    else
        data = setElement(data, idx, pressure_adj, "pressure_adj");
    end

    [~, idx] = find(data, "Name", "pumpWindowLength");
    if isempty(idx)
        data = addElement(data, pumpWindowLength, "pumpWindowLength");
    else
        data = setElement(data, idx, pumpWindowLength, "pumpWindowLength");
    end

    [~, idx] = find(data, "Name", "pumpedWater");
    if isempty(idx)
        data = addElement(data, pumpedWater, "pumpedWater");
    else
        data = setElement(data, idx, pumpedWater, "pumpedWater");
    end
    
    save([dataFiles(fileQ).folder, '\', dataFiles(fileQ).name], "data", "expStartTime")

    clear data
    
end