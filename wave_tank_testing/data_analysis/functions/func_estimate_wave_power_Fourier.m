function [estPower, meanWaveHeight] = func_estimate_wave_power(filename, expRunTime, plotSelect, wavePeriod)

% Inputs:
%   - filename:     full-path filename of water level timeseries data to analyze
%   - expRunTime:   duration of data sampling (seconds)
%   - plotSelect:   set to 1 to plot water level data
%
% Outputs:
%   - estPower:     estimated time-average power per unit crest (W/m)

%% open file and parse data
fName = dir(filename);

fid = fopen([fName.folder, '\', fName.name], 'r');

waveLevel.timestamp = {};
waveLevel.data = [];

speedOfSound.timestamp = {};
speedOfSound.data = [];

tline = fgetl(fid);
while ischar(tline)
    try
        switch tline(1)
            case 'C' % speed of sound measurement
                splitLine = strsplit(tline, ["=", ",", "*"]);
                if length(splitLine) == 4 % C lines should split into four elements (checking for incomplete lines when serial line is closed)
                    speedOfSound.timestamp{end+1} = splitLine{2};
                    speedOfSound.data(end+1) = str2double(splitLine{3});
                end

            case 'L' % water level measurement
                splitLine = strsplit(tline, ["=", ",", "*"]);
                if length(splitLine) == 7 % L lines should split into seven elements (checking for incomplete lines when serial line is closed)
                    waveLevel.timestamp{end+1} = splitLine{2};
                    waveLevel.data(end+1,:) = [str2double(splitLine{3}), ...
                        str2double(splitLine{4}), str2double(splitLine{5}), str2double(splitLine{6})];
                end
        end
    catch ME
    end
    tline = fgetl(fid);
end

fclose(fid);

%% perform fft
[~, numSensors] = size(waveLevel.data);
%Fs = 50;            % Sampling frequency                    
%T = 1/Fs;             % Sampling period
T = seconds(datetime(waveLevel.timestamp(2)) - datetime(waveLevel.timestamp(1)));
Fs = 1/T;

estPower = nan(1, numSensors);
meanWaveHeight = nan(1, numSensors);

if plotSelect
    figure(101)
    clf
    subplot(1,2,1)
    hold on
    title('Water level time history')
    xlabel('Experiment time (s)')
    ylabel('Water level (m)')
    legend

    subplot(1,2,2)
    hold on
    title("Single-Sided Amplitude Spectrum of S(t)")
    xlabel("T (s)")
    ylabel("|P1(f)|")
    legend
end

for q = 1:numSensors
    fft_data = waveLevel.data(end - (expRunTime+10)*Fs : end - 10*Fs, q);
    origLength = length(fft_data);
    fft_time = seconds(datetime(waveLevel.timestamp(end - (expRunTime+10)*Fs : end - 10*Fs)) - datetime(waveLevel.timestamp(1)));
    fft_time(abs(fft_data) > 0.1) = [];
    fft_data(abs(fft_data) > 0.1) = [];

    if length(fft_data)/origLength < 0.25 % less than 25% of the original data was usable
        continue % don't try to estimate power
    end

    [posPeaks, posLocs] = findpeaks(fft_data, fft_time, 'MinPeakDistance', 1);
    posInds = find(posLocs >= 90);
    
    [negPeaks, negLocs] = findpeaks(-1*fft_data, fft_time, 'MinPeakDistance', 1);
    negInds = find(negLocs >= 90);
    if length(negInds) > length(posInds)
        negInds = negInds(1:length(posInds)); % enforce length of negInds equals length of posInds
    else
        posInds = posInds(1:length(negInds));
    end
        
    meanWaveHeight(q) = mean(posPeaks(posInds) + negPeaks(negInds));

    if plotSelect
        figure(101)
        subplot(1,2,1)
        plot(fft_time, fft_data, ...
            'DisplayName', sprintf('Sensor %d', q))

        plot(posLocs(posInds), posPeaks(posInds), 'go', 'HandleVisibility', 'off')
        plot(negLocs(negInds), -1*negPeaks(negInds), 'ro', 'HandleVisibility', 'off')
        
        subplot(1,2,2)
        plot(p, P1, 'DisplayName', sprintf('Sensor %d', q))
        xlim([0 3])
    end
    % figure(2)
    
    period = wavePeriod;
    height = meanWaveHeight(q); % find mean height from wave gauge data
    d = 1.33; % depth of wave tank

    switch getenv('COMPUTERNAME')
        case "DESKTOP-8E6TRFQ"
            progFolder = "C:\Users\Carson\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\data_analysis\Fourier_wave_solver\";
        case {"MAE-DT-001"}
            progFolder = "C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\data_analysis\Fourier_wave_solver\";
        otherwise
            error('Add computer to progFolder switch-case')
    end
    
    returnDir = pwd;
    cd(progFolder)

    fid = fopen(strcat(progFolder, "Data.dat"), "w");
    fprintf(fid, 'NCSU wave tank testing\n%.4f\nPeriod\n%.4f\n2\n0\n20\n1\nFINISH\n', height/d, period * sqrt(9.81/d));
    fclose(fid);
    
    system(strcat(progFolder, "Fourier.exe &"));
    
    import java.awt.*;
    import java.awt.event.*;
    rob=Robot;
    rob.keyPress(KeyEvent.VK_C)
    pause(0.1)
    rob.keyRelease(KeyEvent.VK_C)
    pause(0.1)
    rob.keyPress(KeyEvent.VK_ALT)
    rob.keyPress(KeyEvent.VK_F4)
    rob.keyRelease(KeyEvent.VK_F4)
    rob.keyRelease(KeyEvent.VK_ALT)
    
    fid = fopen(strcat(progFolder, "Solution-Flat.res"), "r");
    while ~feof(fid)
        tline = fgetl(fid);
        fields = strsplit(tline);
        if str2double(fields{1}) == 19 % wave power, F
            F = str2double(fields{3});
            estPower(q) = F * 1000 * 9.81^1.5 * d^2.5; % convert to power/unit width
            break
        end
    end
    fclose(fid);

    cd(returnDir)
end