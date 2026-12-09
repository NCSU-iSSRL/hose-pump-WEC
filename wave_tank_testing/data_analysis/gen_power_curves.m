clear;clc;
dataFolder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\mat';
%dataFolder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-03-23\PAM\mat';
dataFiles = dir([dataFolder, '\**\buoy_*.mat']);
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
desiredPeriod = [0.9 1 1.1 1.2 1.3 1.4 1.5 1.6 1.7];
desiredPeriod(desiredPeriod == 1.25) = []; % period with bad sloshing in wave tank
desiredHoseLength = 15;
%desiredRegulatorSetting = [-1 -2 0 8 12 14 16 18 20]%[0 8 12 14 16];
desiredRegulatorSetting = [1 3 5 7 10];
runTime = 90; % sec
% Ts = 0.01; % sampling period

figure(1)
clf
sgtitle(sprintf('Wave height = %.2f m', desiredHeight))
subplot(1,2,1)
grid on
hold on
xlabel('Wave period (s)')
ylabel('Avg. hydrualic power (mW)')

subplot(1,2,2)
grid on
hold on
xlabel('Wave period (s)')
ylabel('Power coefficient')
legend()
legend()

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
legend()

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
            flowrate = get(data, 'liter_per_sec');
            flowrate_m3_per_sec = reshape(flowrate.Values.Data, [], 1)/1000; % L/s -> m3/s
            pressure = get(data, 'pressure');  % PSI
            pressure.Values.Data(pressure.Values.Data < -10) = 0;
            pressure_Pa = pressure.Values.Data*6894.76; % PSI -> Pa
            pressure_Pa = pressure_Pa - mean(pressure_Pa(pressure.Values.Time <= 30));
            mechanical_power_W = flowrate_m3_per_sec.*pressure_Pa;
            %plot(flowrate.Values.Time, mechanical_power_W)
            %avg_power_W = mean(mechanical_power_W(flowrate.Values.Time > expStartTime & flowrate.Values.Time < expStartTime + runTime));
            Ts = pressure.Values.Time(2) - pressure.Values.Time(1);
            energy_J = sum(mechanical_power_W(flowrate.Values.Time > expStartTime & flowrate.Values.Time < expStartTime + runTime))*Ts;
            avg_power_W = energy_J / runTime; 
            waveEnergy = 1000*9.81^2 / 64 / pi * desiredHeight^2 * period * 0.305;
            results(end+1,:) = [period, avg_power_W, avg_power_W/waveEnergy];
            overallResults(end+1,:) = [period, regPress, avg_power_W, avg_power_W/waveEnergy];
        end
    end

    if regPress >= 0
        dispName = sprintf('ACV: %.0f PSI', regPress);
    else
        dispName = sprintf('Non-ACV: %.1f PSI', regPress*-1.5);
    end
    
    figure(1)
    subplot(1,2,1)
    hold on
    plot(results(:,1), results(:,2)*1000, '*--', 'DisplayName', dispName)
    subplot(1,2,2)
    hold on
    plot(results(:,1), results(:,3), '*--', 'DisplayName', dispName)

    figure(2)
    subplot(1,2,1)
    hold on
    plot(results(:,1), results(:,2)*1000.*results(:,1), '*--', 'DisplayName', dispName)
    subplot(1,2,2)
    hold on
    plot(results(:,1), results(:,3).*results(:,1), '*--', 'DisplayName', dispName)


end

% find best regulator setting for each period and plot
maxPower = [];
for period = desiredPeriod
    caseInds = find(ismember(testMatrix(:,1), desiredBuoy) & ismember(testMatrix(:,2), desiredHeight) & ...
            ismember(testMatrix(:,3), period) & ismember(testMatrix(:,4), desiredHoseLength));
    overallResults_singlePeriod = overallResults(caseInds, :);
    [~, maxPowerInd] = max(overallResults_singlePeriod(:,3));
    maxPower(end+1, :) = overallResults_singlePeriod(maxPowerInd, :);
end

figure(1)
subplot(1,2,1)
plot(maxPower(:,1), maxPower(:,3)*1000, 'ro-', 'DisplayName', 'Best performance', 'MarkerSize', 10, 'LineWidth', 2)
subplot(1,2,2)
plot(maxPower(:,1), maxPower(:,4), 'ro-', 'DisplayName', 'Best performance', 'MarkerSize', 10, 'LineWidth', 2)

figure(2)
subplot(1,2,1)
plot(maxPower(:,1), maxPower(:,3)*1000.*maxPower(:,1), 'ro-', 'DisplayName', 'Best performance', 'MarkerSize', 10, 'LineWidth', 2)
subplot(1,2,2)
plot(maxPower(:,1), maxPower(:,4).*maxPower(:,1), 'ro-', 'DisplayName', 'Best performance', 'MarkerSize', 10, 'LineWidth', 2)

for q = 1:3
    figure(1)
    fontsize('increase')
    figure(2)
    fontsize('increase')
end

figure(1)
set(gcf, 'Position', [100         100        1650         646])

figure(2)
set(gcf, 'Position', [200         200        1650         646])