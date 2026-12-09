function [sumPower, constPeriods, constAmps, meanWaveHeight] = func_estimate_wave_power(filename, expRunTime, plotSelect)

% Inputs:
%   - filename:     full-path filename of water level timeseries data to analyze
%   - expRunTime:   duration of data sampling (seconds)
%   - plotSelect:   set to 1 to plot water level data
%
% Outputs:
%   - sumPower:     estimated time-average power per unit crest (W/m)
%   - constPeriods: periods of 100 most significant constituent sine waves (seconds)
%   - constAmps:    amplitudes of 100 most significant constituent sine waves (m)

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

sumPower = nan(1, numSensors);
constPeriods = nan(100, numSensors);
constAmps = nan(100, numSensors);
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
    
    L = length(fft_data);             % Length of signal
    
    fft_wave = fft(fft_data); % fft analysis

    P2 = abs(fft_wave/L);
    P1 = P2(1:L/2+1);
    P1(2:end-1) = 2*P1(2:end-1); % single-sided wave amplitudes
    f = Fs/L*(0:(L/2)); % wave frequencies
    p = 1./f; % periods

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


    waveEnergies = 1000 * 9.81^2 / 64 / pi .* (P1(2:end)*2).^2 .* p(2:end)'; % wave power for each constituent sine
    [waveEnergies, sortInds] = sort(waveEnergies, 'descend');
    sortInds = sortInds + 1; % offset by +1 since waveEnergies was calc'd using (2:end) elements of P1 and p
    
    sumPower(q) = sum(waveEnergies);
    constPeriods(:,q) = p(sortInds(1:100));
    constAmps(:,q) = P1(sortInds(1:100));
    %weightedMeanAmp(q) = sum(waveEnergies(1:100) / sum(waveEnergies(1:100)) .* constAmps(:,q));
    a = 1;
end