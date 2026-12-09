clear;clc;

dataFolder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\mat\waveHeight_0100_mm\reg_05\';

dataFiles = dir([dataFolder, '*.mat']);

figure(1)
clf
ax11 = subplot(2,1,1);
xlabel('Time (s)')
ylabel('Cracking pressure (moving mean) (PSI)')
ax12 = subplot(2,1,2);
legend('Interpreter','none')
xlabel('Time (s)')
ylabel('Cracking pressure (moving mean) (PSI)')

figure(2)
clf
ax21 = subplot(3,1,1);
xlabel('Time (s)')
ylabel('Pump pulse duration (s)')
ax22 = subplot(3,1,2);
xlabel('Time (s)')
ylabel('Pumped water per pulse (mL)')
ax23 = subplot(3,1,3);

for fileQ = 4%1:length(dataFiles)
    load([dataFolder, dataFiles(fileQ).name]); % loads as 'data'
    pressure = get(data, "pressure"); % get adjusted pressure trace
    pressureZeroOffset = mean(pressure.Values.Data(1:500)); % avg of first 5 sec of data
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
    pumpedWindowStartBounds = zeros(length(flowrate.Values.Data), 1);
    pumpedWindowEndBounds = zeros(length(flowrate.Values.Data), 1);
    windowLength = 20;
    for q = windowLength:length(flowrate.Values.Data)
        if (sum(flowrate.Values.Data(q-windowLength+1:q-1)) == 0) && (flowrate.Values.Data(q) ~= 0)
            [~, ind] = min(abs(pressure.Values.Time - flowrate.Values.Time(q)));
            crackingPressure = pressure.Values.Data(ind) - pressureZeroOffset;
            pulseStartTime = flowrate.Values.Time(q);
            pumpedWindowStartBounds(q) = 1;
        end
        crackingPressureHist(q) = crackingPressure;

        if (sum(flowrate.Values.Data(q-windowLength+2:q)) == 0) && (flowrate.Values.Data(q-windowLength+1) ~= 0)
            pulseEndTime = flowrate.Values.Time(q-windowLength+1);
            pumpPulseLength = pulseEndTime - pulseStartTime;
            pumpPulseLength(pumpPulseLength < 0) = 0;
            pumpedWindowEndBounds(q-windowLength+1) = 1;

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

    subplot(2,1,2)
    hold on
    pressureAdj = 5 - mean(crackingPressureHist(~isnan(crackingPressureHist)));
    plot(flowrate.Values.Time, movmean(crackingPressureHist + pressureAdj, 5000), 'DisplayName', dataFiles(fileQ).name)

    figure(2)
    subplot(3,1,1)
    hold on
    %plot(flowrate.Values.Time, pumpPulseLengthHist)
    plot(flowrate.Values.Time, movmean(pumpPulseLengthHist, 2000))

    subplot(3,1,2)
    hold on
    plot(flowrate.Values.Time, movmean(pumpedWaterHist, 2000)*1000)

    subplot(3,1,3)
    flowrate.Values.plot
    hold on
    axis manual
    plot(flowrate.Values.Time, pumpedWindowStartBounds, 'g')
    plot(flowrate.Values.Time, pumpedWindowEndBounds, 'r')
end


linkaxes([ax11 ax12], 'x')
linkaxes([ax21 ax22 ax23], 'x')