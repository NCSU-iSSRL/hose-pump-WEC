clear;clc;

dataFolder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\mat\waveHeight_0100_mm\';

dataFiles = dir([dataFolder, '**\*.mat']);

runTime = 90; % s

figure(41)
clf
sgtitle(sprintf('Wave height = %.2f m', 0.1))
ax411 = subplot(2,2,1);
grid on
hold on
xlabel('Experiment runtime (s)')
ylabel('Z acc. (m/s^2)')
legend()

ax412 = subplot(2,2,2);
grid on
hold on
xlabel('Wave period (s)')
ylabel('Avg. peak-to-peak Z acc. (m/s^2)')

ax413 = subplot(2,2,3);
grid on
hold on
xlabel('Wave period (s)')
ylabel('Avg. peak positive Z acc. (m/s^2)')
legend('Location', 'southwest')

ax414 = subplot(2,2,4);
grid on
hold on
xlabel('Wave period (s)')
ylabel('Avg. peak negatize Z acc. (m/s^2)')

figure(42)
clf
sgtitle(sprintf('Wave height = %.2f m', 0.1))
ax421 = subplot(2,2,1);
grid on
hold on
xlabel('Experiment runtime (s)')
ylabel('Z acc. (m/s^2)')

ax422 = subplot(2,2,2);
grid on
hold on
xlabel('Experiment runtime (s)')
ylabel('Z acc. (m/s^2)')

ax423 = subplot(2,2,3);
grid on
hold on
xlabel('Experiment runtime (s)')
ylabel('Z acc. (m/s^2)')

ax424 = subplot(2,2,4);
grid on
hold on
xlabel('Experiment runtime (s)')
ylabel('Z acc. (m/s^2)')
legend('Location','southwest')

fig42Q = 1;

results = [];
for fileQ = 1:length(dataFiles)
    load([dataFiles(fileQ).folder, '\', dataFiles(fileQ).name]); % loads as 'data'
    accENU_adj = get(data, "accENU_adj"); % get adjusted acceleration ENU trace
    accENU_adj.Values.Data = reshape(accENU_adj.Values.Data, [3, length(accENU_adj.Values.Time)])';
    Ts_inds = accENU_adj.Values.Time > expStartTime & accENU_adj.Values.Time < expStartTime + runTime;

    filename = strsplit(dataFiles(fileQ).name, '_');
    wavePeriod = str2double(filename{6});
    regPress = strsplit(filename{end}, '.');
    regPress = str2double(regPress{1});
    
    localAccMax = islocalmax(accENU_adj.Values.Data(:,3), 'MinSeparation', 0.8*wavePeriod, 'SamplePoints', accENU_adj.Values.Time);
    meanLocalAccMax = mean(accENU_adj.Values.Data(localAccMax & Ts_inds,3));
    localAccMin = islocalmin(accENU_adj.Values.Data(:,3), 'MinSeparation', 0.8*wavePeriod, 'SamplePoints', accENU_adj.Values.Time);
    meanLocalAccMin = mean(accENU_adj.Values.Data(localAccMin & Ts_inds,3));

    results(end+1,:) = [wavePeriod, regPress, meanLocalAccMax, meanLocalAccMin, meanLocalAccMax - meanLocalAccMin];
    
    if fileQ == 25
        figure(41)
        subplot(2,2,1)
        cla
        hold on
        %title(dataFiles(fileQ).name, 'Interpreter','none')
        plot(accENU_adj.Values.Time, accENU_adj.Values.Data(:,3), 'DisplayName', 'Upwards acceleration')
        plot(accENU_adj.Values.Time(localAccMax & Ts_inds), accENU_adj.Values.Data(localAccMax & Ts_inds,3), 'go', 'DisplayName', 'Positive peaks')
        plot(accENU_adj.Values.Time(localAccMin & Ts_inds), accENU_adj.Values.Data(localAccMin & Ts_inds,3), 'ro', 'DisplayName', 'Negative peaks')
    end

    if ismember(fileQ, [15 24 33 42]) %ismember(fileQ, [20 22 24 26])
        figure(42)
        subplot(2,2,fig42Q)
        plot(accENU_adj.Values.Time, accENU_adj.Values.Data(:,3), 'DisplayName', 'Upwards acceleration')
        plot(accENU_adj.Values.Time(localAccMax & Ts_inds), accENU_adj.Values.Data(localAccMax & Ts_inds,3), 'go', 'DisplayName', 'Positive peaks')
        plot(accENU_adj.Values.Time(localAccMin & Ts_inds), accENU_adj.Values.Data(localAccMin & Ts_inds,3), 'ro', 'DisplayName', 'Negative peaks')
        title(sprintf('Period = %.1f s, ACV = %.0f PSI', wavePeriod, regPress))
        fig42Q = fig42Q + 1;
    end
end

crackingPressures = unique(results(:,2));

for crackingPress = crackingPressures'
    dispName = sprintf('ACV: %.0f PSI', crackingPress);
    inds = results(:,2) == crackingPress;
    
    figure(41)
    subplot(2,2,2)
    plot(results(inds,1), results(inds,5), '*--', 'DisplayName', dispName)
    
    subplot(2,2,3)
    plot(results(inds,1), results(inds,3), '*--', 'DisplayName', dispName)
    
    subplot(2,2,4)
    plot(results(inds,1), results(inds,4), '*--', 'DisplayName', dispName)
end

linkaxes([ax412 ax413 ax414], 'x')

linkaxes([ax421 ax422 ax423 ax424])
figure(42)
xlim([120 130])

for q = 1:4
    figure(41)
    fontsize('increase')
    figure(42)
    fontsize('increase')
end

set(figure(41), 'Position', [300 300 1000 800])
set(figure(42), 'Position', [350 350 1000 800])

copygraphics(figure(42), 'Resolution', 300)