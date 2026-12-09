clear;clc;
dataFolder = 'C:\Users\Carson\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2024-10-09\mat';
dataFiles = dir([dataFolder, '\**\buoy_*.mat']);
testMatrix = nan(length(dataFiles), 5); % [buoyType (1=P1, 2=PAM), waveHeight, wavePeriod, hoseLength, regulatorSetting]

for q = 1:length(dataFiles)
    split_filename = strsplit(dataFiles(q).name(1:end-4), {'_'});
    
    if split_filename{2} == "P2"
        testMatrix(q,1) = 1;
    elseif split_filename{2} == "PAM"
        testMatrix(q,1) = 2;
    else
        testMatrix(q,1) = nan;
    end

    testMatrix(q,2) = str2double(split_filename{4}); % wave height (m)
    testMatrix(q,3) = str2double(split_filename{6}); % wave period (s)
    testMatrix(q,4) = str2double(split_filename{8}); % hose pump length (in)
    testMatrix(q,5) = str2double(split_filename{10}); % regulator setting (PSI)
end

%%% cases to plot
desiredBuoy = 1;
desiredHeight = 0.10;
%desiredPeriod = [0.9 1 1.1 1.2 1.3 1.4 1.5 1.6 1.7];
desiredPeriod = 1.0;
desiredPeriod(desiredPeriod == 1.25) = []; % period with bad sloshing in wave tank
desiredHoseLength = 15;
%desiredRegulatorSetting = [-1 -2 0 8 12 14 16 18 20];
desiredRegulatorSetting = 0;

figure(1)
clf
grid on
hold on
title("Complex Magnitude of fft Spectrum")
xlabel("f (Hz)")
ylabel("|fft(X)|")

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
            
            linAcc_ENU = get(data, 'linAcc_ENU');
            T = linAcc_ENU.Values.Time(2) - linAcc_ENU.Values.Time(1);
            Fs = 1/T;
            L = length(linAcc_ENU.Values.Time);
            Y = fft(linAcc_ENU.Values.Data(3,1,:), 1e6);
            Y = reshape(Y, [length(Y) 1]);
            plot(Fs/length(Y)*(0:length(Y)-1),abs(Y),"LineWidth",3)
        end
    end
end