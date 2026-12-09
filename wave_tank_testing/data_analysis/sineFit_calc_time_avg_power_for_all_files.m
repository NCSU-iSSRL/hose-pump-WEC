clear;clc;

files = dir('C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\waveGauge\reg_03\*.txt');

timeAvgPower = [];

for fileInd = 1:length(files)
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
    
    % moving window
    measuredTimeAvgPower = [];
    for sensor = 1:4
        time = (seconds(datetime(waveLevel.timestamp) - datetime(waveLevel.timestamp(1))))';
        inds = (time >= 60) & (abs(waveLevel.data(:,sensor)) < 0.1);
        time = time(inds);
        data = waveLevel.data(inds, sensor);
        
        windowSize = 100; % samples, data sampled at 50 Hz
        %stepSize = 10;
        fit = nan(length(data), 1);
        estInstantPower = nan(length(data), 1);
        
        % perform first fit
        timeBuffer = time(1:windowSize);
        dataBuffer = data(1:windowSize);
        [sineParams] = sineFit(timeBuffer, dataBuffer, 0);
        fit(1:windowSize) = sineParams(1) + sineParams(2)*sin(2*pi*sineParams(3)*timeBuffer + sineParams(4));
        estInstantPower(1:windowSize) = 1000*9.81^2/64/pi * (2*sineParams(2))^2 * (1/sineParams(3));
        
        for q = windowSize+1:length(data)
            timeBuffer(1:end-1) = timeBuffer(2:end);
            timeBuffer(end) = time(q);
            dataBuffer(1:end-1) = dataBuffer(2:end);
            dataBuffer(end) = data(q);
            try
                [sineParams] = sineFit(timeBuffer, dataBuffer, 0);
                fit(q) = sineParams(1) + sineParams(2)*sin(2*pi*sineParams(3)*timeBuffer(end) + sineParams(4));
                estInstantPower(q) = 1000*9.81^2/64/pi * (2*sineParams(2))^2 * (1/sineParams(3));
            catch ME
                fit(q) = nan;
                estInstantPower(q) = nan;
            end
            
        end
        
        % plot
        
        goodInds = find(estInstantPower < 20);
        outlierInds = isoutlier(estInstantPower(goodInds));
        
        % clc
        % figure(1)
        % clf
        % sgtitle(files(fileInd).name, 'Interpreter', 'none')
        % ax1 = subplot(2,2,1);
        % hold on
        % plot(time, data, 'DisplayName', 'Sensor 4')
        % plot(time, fit, 'DisplayName', 'Moving window fit')
        % legend
        % xlabel('Time (s)')
        % ylabel('Water level (m)')
        % title('(a) Extreme power values not excluded')
        % 
        % ax2 = subplot(2,2,2);
        % hold on
        % plot(time, estInstantPower)
        % xlabel('Time (s)')
        % ylabel('Wave power (W/m)')
        % %ylim([0 30])
        % title('(b) Extreme power values not excluded')
        % 
        % ax3 = subplot(2,2,3);
        % hold on
        % plot(time(goodInds), data(goodInds), 'DisplayName', 'Sensor 4')
        % plot(time(goodInds), fit(goodInds), 'DisplayName', 'Moving window fit')
        % xlabel('Time (s)')
        % ylabel('Water level (m)')
        % legend
        % title('(c) Extreme power values excluded')
        % 
        % ax4 = subplot(2,2,4);
        % hold on
        % plot(time(goodInds), estInstantPower(goodInds), 'DisplayName', 'Estimate')
        % 
        % plot(time(goodInds(outlierInds)), estInstantPower(goodInds(outlierInds)), 'ro', 'DisplayName', 'Outliers')
        % legend
        % xlabel('Time (s)')
        % ylabel('Wave power (W/m)')
        % title('(d) Extreme power values excluded')
        % 
        % linkaxes([ax1 ax2 ax3 ax4], 'x')
        % for q = 1:3
        %     fontsize('increase')
        % end
        % copygraphics(gcf, 'Resolution',300)
        
        expectedPeriod = 1.4; % s
        expectedHeight = 0.15; % m
        expectedPower = 1000*9.81^2/64/pi * (expectedHeight)^2 * (expectedPeriod);
        measuredTimeAvgPower(sensor) = mean(estInstantPower(goodInds(~outlierInds)));
    end

    timeAvgPower(fileInd).fileFolder = files(fileInd).folder;
    timeAvgPower(fileInd).fileName = files(fileInd).name;
    timeAvgPower(fileInd).power = measuredTimeAvgPower; % [sensor1, sensor2, sensor3, sensor4]
end