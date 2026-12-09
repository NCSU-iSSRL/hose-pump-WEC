clear;clc;
%files = dir("*.txt");
files = dir('C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\waveGauge\reg_05\*.txt');

noisyDataCutoff = 0.1; % any data with abs value greater than this will be excluded

%%% load file and parse 

for fileInd = 7
    files(fileInd).name
    fid = fopen([files(fileInd).folder, '\', files(fileInd).name], 'r');
    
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
end

%%% plot data
figure(1)
clf
ax1 = subplot(2,2,1);
hold on
grid on
for q = 1:4
    inds = abs(waveLevel.data(:,q)) < noisyDataCutoff; % seems like bad data would fall outside this range
    timeVec = seconds(datetime(waveLevel.timestamp(inds)) - datetime(waveLevel.timestamp(1)));
    plot(timeVec, ...
        waveLevel.data(inds,q), 'DisplayName', sprintf('Sensor %d', q))
    [posPeaks, posLocs] = findpeaks(waveLevel.data(inds,q), timeVec, 'MinPeakDistance', 1);
    posInds = find(posLocs >= 90);
    plot(posLocs(posInds), posPeaks(posInds), 'go', 'HandleVisibility', 'off')

    [negPeaks, negLocs] = findpeaks(-1*waveLevel.data(inds,q), timeVec, 'MinPeakDistance', 1);
    negInds = find(negLocs >= 90);
    if length(negInds) > length(posInds)
        negInds = negInds(1:length(posInds)); % enforce length of negInds equals length of posInds
    else
        posInds = posInds(1:length(negInds));
    end
    plot(negLocs(negInds), -1*negPeaks(negInds), 'ro', 'HandleVisibility', 'off')
    
    meanWaveHeight = mean(posPeaks(posInds) + negPeaks(negInds));
end
legend()
xlabel('Duration (s)')
ylabel('Water level reading (m)')
title('Raw sensor reading')


ax2 = subplot(2,2,2);
hold on
grid on
for q = 1:2
    inds = abs(waveLevel.data(:,q)) < noisyDataCutoff;
    sensorAdjust = median(waveLevel.data(1:1000,q)); % adjust by median of first 1000 samples (there's probably a better way to do this)
    plot(seconds(datetime(waveLevel.timestamp(inds)) - datetime(waveLevel.timestamp(1))), ...
        waveLevel.data(inds,q) - sensorAdjust, 'DisplayName', sprintf('Sensor %d', q))
end
legend()
xlabel('Duration (s)')
ylabel('Water level reading (m)')
title('Adjusted sensor reading')

sTime = 0:0.01:160;
sFreq = 2*pi/1.2;
sX = 0.1/2*sin(sFreq*sTime + 2.15);
plot(sTime, sX, 'r', 'DisplayName', 'Expected wave profile', 'LineWidth', 2)

ax3 = subplot(2,2,3);
hold on
grid on
plot(seconds(datetime(speedOfSound.timestamp) - datetime(speedOfSound.timestamp(1))), ...
    speedOfSound.data, 'o--');
xlabel('Duration (s)')
ylabel('Speed of sound measurement (m/s)')

subplot(2,2,4)
hold on
grid on
Fs = 50;            % Sampling frequency                    
T = 1/Fs;             % Sampling period
fft_data = waveLevel.data(60*Fs : 120*Fs - 1, 1);
fft_data(abs(fft_data) > 0.1) = [];
L = length(fft_data);             % Length of signal

freqs = (Fs/L*(0:L-1));
periods = 1./freqs;
fft_wave = fft(fft_data);
% plot(periods, abs(fft_wave),"LineWidth",3)
% title("Complex Magnitude of fft Spectrum")
% xlabel("Period (s)")
% ylabel("|fft(X)|")
% xlim([0 3])

P2 = abs(fft_wave/L);
P1 = P2(1:L/2+1);
P1(2:end-1) = 2*P1(2:end-1);
f = Fs/L*(0:(L/2));
p = 1./f;
plot(p, P1, "LineWidth", 3)
title("Single-Sided Amplitude Spectrum of S(t) - Sensor 1")
xlabel("T (s)")
ylabel("|P1(f)|")
xlim([0 3])
majorSineMag = max(P1(p > 0.1 & p < 3));
majorSineInd = find(P1 == majorSineMag);
majorSineInd = majorSineInd(1);
subplot(2,2,2)
t = 0:0.01:seconds(datetime(waveLevel.timestamp(end)) - datetime(waveLevel.timestamp(1)));
%plot(t, majorSineMag * sin(2*pi*freqs(majorSineInd) * t), 'r', 'DisplayName', 'FFT - sensor 2');

linkaxes([ax1 ax2 ax3], 'x')
sgtitle(files(fileInd).name, 'Interpreter', 'none')


figure(2)
clf
subplot(2,2,1)
hold on
grid on
plot(p, P1, "LineWidth", 3)
title("Single-Sided Amplitude Spectrum of S(t) - Sensor 1")
xlabel("T (s)")
ylabel("|P1(f)|")
xlim([0 3])

subplot(2,2,2)
hold on
grid on
waveEnergies = 1000 * 9.81^2 / 64 / pi .* (P1*2).^2 .* p';
plot(p, waveEnergies, "LineWidth", 3)
xlabel("T (s)")
ylabel("Power (W)")
xlim([0 3])
title('Individual wave power per unit crest')

for q = 1:3
    figure(1)
    fontsize('increase')
    figure(2)
    fontsize('increase')
end

figure(1)
copygraphics(gcf, 'Resolution',300)


expectedPeriod = 1.5; % s
expectedHeight = 0.1; % m
expectedPower = 1000*9.81^2/64/pi * (expectedHeight)^2 * (expectedPeriod)
measuredPower = sum(waveEnergies(2:end))