clear;clc;
dataFolder = 'C:\Users\Carson\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\';
dataFiles = dir([dataFolder, 'mat\**\buoy_*.mat']);
dataFolder2 = 'C:\Users\Carson\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-03-23\P3\';
dataFiles2 = dir([dataFolder2, 'mat\**\buoy_*.mat']);

dataFiles = [dataFiles; dataFiles2];
testMatrix = nan(length(dataFiles), 5); % [buoyType (1=P1, 2=PAM), waveHeight, wavePeriod, hoseLength, regulatorSetting]

for q = 1:length(dataFiles)
    split_filename = strsplit(dataFiles(q).name(1:end-4), {'_'});
    
    if split_filename{2} == "P2"
        testMatrix(q,1) = 1;
    elseif split_filename{2} == "PAM"
        testMatrix(q,1) = 2;
    elseif split_filename{2} == "P3"
        testMatrix(q,1) = 3;
    else
        testMatrix(q,1) = nan;
    end

    testMatrix(q,2) = str2double(split_filename{4}); % wave height (m)
    testMatrix(q,3) = str2double(split_filename{6}); % wave period (s)
    testMatrix(q,4) = str2double(split_filename{8}); % hose pump length (in)
    testMatrix(q,5) = str2double(split_filename{10}); % regulator setting (PSI)
end

%%% cases to plot
desiredBuoy = 3;
desiredHeight = 0.10;
%desiredPeriod = [0.75 1 1.25 1.5 1.75 2];
%desiredPeriod = 0.875:0.125:1.5;
desiredPeriod = [1 1.1 1.2 1.3 1.4 1.5 1.6 1.7];
desiredPeriod(desiredPeriod == 1.25) = []; % period with bad sloshing in wave tank
desiredHoseLength = 15;
%desiredRegulatorSetting = [-1 -2 0 8 12 14 16 18 20]%[0 8 12 14 16];
desiredRegulatorSetting = [1 3 5 7 10];
%desiredRegulatorSetting = [2 4 6 9];
runTime = 90; % sec
% Ts = 0.01; % sampling period

figure(1)
clf
% sgtitle(sprintf('Wave height = %.2f m', desiredHeight))
subplot(2,1,1)
grid on
hold on
%xlabel('T (s)')
ylabel('Avg. P_h (mW)')
%ylabel('Time averaged power (W)')
L = legend('NumColumns', 2, 'Position', [0.3406    0.8571    0.5850    0.1046]);
%ylim([0 400])

subplot(2,1,2)
grid on
hold on
xlabel('T (s)')
ylabel('\eta (-)')
%ylabel('P_h / H_m^2 (W/m^2)')

figure(2)
clf
sgtitle(sprintf('Wave height = %.2f m', desiredHeight))
subplot(1,2,1)
grid on
hold on
xlabel('Wave period (s)')
ylabel('Avg. energy per wave cycle (mJ)')

subplot(1,2,2)
grid on
hold on
xlabel('Wave period (s)')
ylabel('Power coefficient times wave period (s)')
legend()

figure(3)
clf
sgtitle(sprintf('Wave height = %.2f m', desiredHeight))
subplot(2,2,1)
grid on
hold on
xlabel('Wave period (s)')
ylabel('Time avg. flowrate (mL/s)')
legend('Location', 'southwest')

subplot(2,2,2)
grid on
hold on
xlabel('Wave period (s)')
ylabel('Avg. pump pulse duration (s)')

subplot(2,2,3)
grid on
hold on
xlabel('Wave period (s)')
ylabel('Avg. flow per pump pulse (mL)')

subplot(2,2,4)
grid on
hold on
xlabel('Wave period (s)')
ylabel('Avg. flowrate during pump pulse (mL/s)')

overallResults = [];
for regPress = desiredRegulatorSetting
    results = [];
    for period = desiredPeriod
        caseInds = find(ismember(testMatrix(:,1), desiredBuoy) & ismember(testMatrix(:,2), desiredHeight) & ...
            ismember(testMatrix(:,3), period) & ismember(testMatrix(:,4), desiredHoseLength) & ...
            ismember(testMatrix(:,5), regPress));

        for q = 1:length(caseInds)
            clear expStartTime
            data = load([dataFiles(caseInds(q)).folder, '\', dataFiles(caseInds(q)).name]); % load data file for given case
            expStartTime = data.expStartTime;
            data = data.data; % :)
            flowrate = get(data, 'flowrate_postCalc_100Hz');
            flowrate_m3_per_sec = reshape(flowrate.Values.Data, [], 1)/1000; % L/s -> m3/s
            pressure = get(data, 'pressure_adj');  % PSI
            pressure.Values.Data(pressure.Values.Data < -10) = 0;
            pressure_Pa = pressure.Values.Data*6894.76; % PSI -> Pa
            % pressure_Pa = pressure_Pa - mean(pressure_Pa(pressure.Values.Time <= 30));
            mechanical_power_W = flowrate_m3_per_sec.*pressure_Pa;
            %plot(flowrate.Values.Time, mechanical_power_W)
            %avg_power_W = mean(mechanical_power_W(flowrate.Values.Time > expStartTime & flowrate.Values.Time < expStartTime + runTime));

            Ts = pressure.Values.Time(2) - pressure.Values.Time(1);
            Ts_inds = flowrate.Values.Time > expStartTime & flowrate.Values.Time < expStartTime + runTime;

            energy_J = sum(mechanical_power_W(Ts_inds))*Ts;
            avg_power_W = energy_J / runTime;

            avg_flowrate = sum(flowrate_m3_per_sec(Ts_inds))*Ts / runTime;

            % waveEnergy = 1000*9.81^2 / 64 / pi * desiredHeight^2 * period * 0.305;
            waveSensFile = sprintf('waveGauge\\reg_%02.0f\\wavePeriod-s_%01.1f_*.txt', regPress, period);
            %[sumPower, constPeriods, constAmps, meanWaveHeight] = func_estimate_wave_power([dataFiles(caseInds(q)).folder(1:end-29), waveSensFile], 90, 0);
            [sumPower, meanWaveHeight] = func_estimate_wave_power_Fourier([dataFiles(caseInds(q)).folder(1:end-29), waveSensFile], 90, 0, period);
            waveEnergy = mean(sumPower(~isnan(sumPower) & sumPower > 0)) * 0.305; % multiply by vehicle width

            pumpWindowLength = get(data, 'pumpWindowLength'); % time duration of pumping pulses
            avgPumpWindowLength = mean(pumpWindowLength.Values.Data(Ts_inds));
            pumpedWater = get(data, 'pumpedWater'); % mL per pumping pulse
            avgPumpedWater = mean(pumpedWater.Values.Data(Ts_inds));
            
            scaledPower = avg_power_W / mean(meanWaveHeight(~isnan(meanWaveHeight)))^2;

            results(end+1,:) = [period, avg_power_W, avg_power_W/waveEnergy, avg_flowrate, avgPumpWindowLength, avgPumpedWater, scaledPower];
            overallResults(end+1,:) = [desiredBuoy, desiredHeight, period, desiredHoseLength, regPress, avg_power_W, avg_power_W/waveEnergy, avg_flowrate, scaledPower];
        end
    end

    if regPress >= 0
        dispName = sprintf('ACV: %.0f PSI', regPress);
    else
        dispName = sprintf('Non-ACV: %.1f PSI', regPress*-1.5);
    end
    
    figure(1)
    subplot(2,1,1)
    hold on
    plot(results(:,1), results(:,2)*1000, '*--', 'DisplayName', dispName)%, 'Color', [0.9290 0.6940 0.1250])
    set(gca, 'FontSize', 16)
    subplot(2,1,2)
    hold on
    plot(results(:,1), results(:,3), '*--', 'DisplayName', dispName)%, 'Color', [0.9290 0.6940 0.1250])
    %T_sweep = min(results(:,1)) : 0.01 : max(results(:,1));
    %plot(T_sweep, 1000*9.81^2.*T_sweep*0.305 / 64 / pi^2)
    set(gca, 'FontSize', 16)

    figure(2)
    subplot(1,2,1)
    hold on
    plot(results(:,1), results(:,2)*1000.*results(:,1), '*--', 'DisplayName', dispName)
    set(gca, 'FontSize', 16)
    subplot(1,2,2)
    hold on
    plot(results(:,1), results(:,3).*results(:,1), '*--', 'DisplayName', dispName)
    set(gca, 'FontSize', 16)

    figure(3)
    subplot(2,2,1)
    plot(results(:,1), results(:,4)*1e6, '*--', 'DisplayName', dispName)
    set(gca, 'FontSize', 16)
    subplot(2,2,2)
    plot(results(:,1), results(:,5), '*--', 'DisplayName', dispName)
    set(gca, 'FontSize', 16)
    subplot(2,2,3)
    plot(results(:,1), results(:,6), '*--', 'DisplayName', dispName)
    set(gca, 'FontSize', 16)
    subplot(2,2,4)
    plot(results(:,1), results(:,6)./results(:,5), '*--', 'DisplayName', dispName)
    set(gca, 'FontSize', 16)
end

traceBestPerformance = 1;
if traceBestPerformance
    % find best regulator setting for each period and plot
    maxPower = [];
    for period = desiredPeriod
        %caseInds = find(ismember(overallResults(:,1), desiredBuoy) & ismember(overallResults(:,2), desiredHeight) & ...
        %        ismember(overallResults(:,3), period) & ismember(overallResults(:,4), desiredHoseLength));
        caseInds = find(round(overallResults(:,3), 5) == period);
        overallResults_singlePeriod = overallResults(caseInds, :);
        [~, maxPowerInd] = max(overallResults_singlePeriod(:,6));
        maxPower(end+1, :) = overallResults_singlePeriod(maxPowerInd, :);
    end
    
    figure(1)
    subplot(2,1,1)
    perfTrace = plot(maxPower(:,3), maxPower(:,6)*1000, 'ro', 'DisplayName', 'Best performance', 'MarkerSize', 14, 'LineWidth', 2);
    xlim([0.95 1.75])
    %uistack(perfTrace, "bottom")
    subplot(2,1,2)
    plot(maxPower(:,3), maxPower(:,7), 'ro', 'DisplayName', 'Best performance', 'MarkerSize', 14, 'LineWidth', 2)
    xlim([0.95 1.75])
    %ylim([0 0.065])
    
    figure(2)
    subplot(1,2,1)
    plot(maxPower(:,3), maxPower(:,6)*1000.*maxPower(:,3), 'ro-', 'DisplayName', 'Best performance', 'MarkerSize', 10, 'LineWidth', 2)
    subplot(1,2,2)
    plot(maxPower(:,3), maxPower(:,7).*maxPower(:,3), 'ro-', 'DisplayName', 'Best performance', 'MarkerSize', 10, 'LineWidth', 2)
end

figure(1)
%set(gcf, 'Position', [100         100        1650/1.5         646]) % landscape, compact
%set(gcf, 'Position', [100         100        1650*0.6         646*0.9]) % landscape, wide
set(gcf, 'Position', [100 100 600 650]) % portrait
legend('FontSize', 14)

set(figure(2), 'Position', [200         200        1650         646])

set(figure(3), 'Position', [300 300 1000 800])

timeStamp = datestr(now, 'YYYY_mm_DD_HH_MM_ss');
figures_folder = 'C:\Users\Carson\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\data_analysis\figures\';
copygraphics(figure(3), 'Resolution', 300)
print(figure(1), [figures_folder, 'wave_tank_testing_power_powerCoeff_', timeStamp], "-dpng", "-r300")