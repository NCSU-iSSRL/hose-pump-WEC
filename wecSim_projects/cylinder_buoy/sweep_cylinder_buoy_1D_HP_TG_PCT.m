% given a regulator setting, find the best wave period
clear all;clc;

% From historical data (USA CDIP buoys), the Pareto-like frontier defining
%   typical max. wave height vs. wave period follows an approximately linear
%   form as H = 1.2032*T - 2.2521
%   or quadratic form as H = 0.1023*T^2 + 0.0318*T + 0.0501
% So, any wave conditions above this line (wave height above line for a
%   given wave period) need not be simulated.
% See C:\Users\cmmcguir\OneDrive - North Carolina State
%   University\iSSRL\Research\variable-stiffness-WEC\Source\Scripts\find_wave_period_height_Pareto.m
%
% The NREL Marine Energy Atlas specifies simulation matrices with bins:
%   Sig. wave height: 0.25m to 9.75m center values with 0.5m bins
%   Energy period: 0.5s to 20.5s center values with 1s bins

%waveHeights = linspace(0.1, 8, 12);
%wavePeriods = linspace(1.75, 10, 12);
%waveHeights = 0.25:0.5:9.75; % NREL
%wavePeriods = 1.5:1:20.5; % NREL
%waveHeights = linspace(0.1, 5, 15); % manual selection using statistics of selected CDIP sites
%wavePeriods = linspace(1.5, 13.5, 15); % manual selection
waveHeights = linspace(0.1, 3, 8); % manual selection using statistics of selected CDIP sites, redist
%waveHeights = 1;
wavePeriods = 2:0.2:10; % manual selection
%wavePeriods = 4.5:0.05/4:6;
%wavePeriods = 6;
gear_ratio_in = 2%[2 4 6 8];
%gear_ratio_in = -1;
HP_bias_pressure_in = (5:5:20)*6894.7;
%HP_bias_pressure_in = [-1, [0 10 20 30]*6894.7]; % set to -1 for auto-seeking best bias press
%HP_bias_pressure_in = -1;
PTO_capacity_W = 2e5;

simSweep = 1; % flag used in wecSimInputFile
bypassSimErrors = 1;

wecSimInputFileName = 'wecSimInputFile_HP_TG_pto.m';
fid = fopen(wecSimInputFileName);
wecSimInputScript = textscan(fid, '%s', 'Delimiter', '\n');
fclose(fid);

runTimeStamp = datestr(now, 'YYYY_mm_DD_HH_MM_ss');

returnDir = pwd;

% save all sim output data (large files, do not put on cloud storage)
saveLargeData = 1;
switch getenv('COMPUTERNAME')
    case {"VERMILLIONLAB13", "MAE-DT-001"}
        dataSaveFolderRoot = 'C:\Users\cmmcguir\Documents\WEC_sim_data_SSD\cylinder_buoy_HP_TG\';
        %largeDataSaveFolder = ['E:\WEC_sim_data\cylinder_buoy_HP_TG\', runTimeStamp, '\'];
        
    case "DESKTOP-8E6TRFQ"
        dataSaveFolderRoot = 'X:\WEC_sim_data_SSD\cylinder_buoy_HP_TG\';

    case "DESKTOP-U8OU8C5"
        dataSaveFolderRoot = 'C:\Users\server\Documents\WEC_sim_data_SSD\cylinder_buoy_HP_TG\';

    otherwise
        % add other computers here
        disp('!!! No large data save folder specified !!!')
        saveLargeData = 0;
end

% clear temp dir for saving output files
tempDataSaveFolder = [dataSaveFolderRoot, 'PCT_temp_dir'];
rmdir(tempDataSaveFolder)
mkdir(tempDataSaveFolder)

if saveLargeData
    largeDataSaveFolder = [dataSaveFolderRoot, runTimeStamp, '\'];
    mkdir(largeDataSaveFolder);
    copyfile(string(wecSimInputFileName), string(largeDataSaveFolder));
    save("data_save_folder_root.mat", "dataSaveFolderRoot")
end

%%% runs sims with parallel compute toolbox via wecSimPCT.m
for biasPressQ = 1:length(HP_bias_pressure_in)
    HP_bias_pressure_Pa = HP_bias_pressure_in(biasPressQ);
    for gearRatioQ = 1:length(gear_ratio_in)
        turbine_gear_ratio = gear_ratio_in(gearRatioQ);
        if (HP_bias_pressure_Pa == 0) | (HP_bias_pressure_Pa ~= 0 & (turbine_gear_ratio == min(gear_ratio_in))) % only run lowest gear ratio for non-zero or adaptive bias pressures
            clc
            waveHeight = waveHeights;
            wavePeriod = wavePeriods;
            save("turbine_gear_ratio_val.mat", "turbine_gear_ratio")
            save("HP_bias_pressure_val.mat", "HP_bias_pressure_Pa")
            try
                wecSimPCT
            catch ME
                poolobj = gcp('nocreate');
                delete(poolobj);
                wecSimPCT % try again after force deleting previous pool
            end
        end
    end
end

simSweep = 0; % flag used in wecSimInputFile

%% post process data and generate results mat
disp('Analyzing data files...')
cd(tempDataSaveFolder)

bar = waitbar(0, 'Analyzing data files...');
files = dir('*.mat');
results = struct('waveHeight', [], 'wavePeriod', [], 'G', [], 'avgElecPower', [], ...
    'avgPeakStrain', [], 'avgPeakIntPress', [], 'avgUpwardAcc', [], 'avgDownwardAcc', [], 'best_RL', [], ...
    'HP_biasPress', [], 'HP_bestBiasPress', [], 'best_G', []);
for q = 1:length(files)
    load(files(q).name)
    %results(end+1,:) = [waves.height, waves.period, turbine_gear_ratio, nan, nan, nan, nan, nan, nan]; % [H, T, G, avg. power, avg peak strain, avg peak internal press, avg peak upwards acc, avg peak downwards acc, RL_best]
    results.waveHeight(q) = waves.height;
    results.wavePeriod(q) = waves.period;

    results.G(q) = turbine_gear_ratio;
    if use_static_G
        results.best_G(q) = nan;
    else
        G = get(logsout, 'G');
        results.best_G(q) = G.Values.Data(end);
    end

    results.HP_biasPress(q) = HP_bias_pressure_Pa;
    if use_static_bias_press
        results.HP_bestBiasPress(q) = nan;
    else
        biasPress = get(logsout, 'HP_bias_press_Pa');
        results.HP_bestBiasPress(q) = biasPress.Values.Data(end);
    end

    %dt = simu.dt;
    dt = diff(output.bodies(1).time(1:2)); % signal dt differs from simu.dt due to signal decimation
    endTime = output.bodies(1).time(end);

    avgPower = get(logsout, 'elec_Watt_avg');
    % avgPowerResult = mean(avgPower.Values.Data((endTime-30)/dt:end));
    
    % for sims with sweep on RL, find max value of movmean of instant elec power to find best RL value
    instantElecPower = get(logsout, 'elec_power_W');
    instantMechPower = get(logsout, 'HP_mechanical_power');
    RL = get(logsout, 'RL');
    %movMeanWindow = 1000;
    %movMeanPower = movmean(instantElecPower.Values.Data, movMeanWindow);
    %movMeanPower = movmean(instantMechPower.Values.Data, movMeanWindow);
    %[~, bestPowerInd] = max(movMeanPower(movMeanWindow:end-movMeanWindow));
    %RL_best = RL.Values.Data(bestPowerInd);
    %avgPowerResult = mean(movMeanPower(bestPowerInd-movMeanWindow:bestPowerInd+movMeanWindow)); % mean of movmean to smooth out spikes in data
    RL_best = RL.Values.Data(end); % added after implementing bisection search algorithm
    if ~use_static_RL || ~use_static_bias_press || ~use_static_G
        avgPowerResult = mean(instantElecPower.Values.Data((endTime-60)/dt:end)); % use short window on instant elec signal since sim seeks convergence
    else
        avgPowerResult = mean(avgPower.Values.Data((endTime-30)/dt:end)); % use longer-term average for smoother curve
    end
    
    HP_strain = get(logsout, 'HP_strain');
    HP_internalPressure = get(logsout, 'pumpInternalGuagePress_Pa');
    strain_peaks = findpeaks(HP_strain.Values.Data((endTime-30)/dt:end));
    strain_peaks(strain_peaks < 0) = []; % remove any "peaks" less than 0 strain (findpeaks algorithm can struggle with discontinuous data)

    buoy_acc_pos_peaks = findpeaks(output.bodies.acceleration((endTime-30)/dt:end, 3));
    buoy_acc_pos_peak_avg = mean(buoy_acc_pos_peaks(buoy_acc_pos_peaks > 0));

    buoy_acc_neg_peaks = findpeaks(-1*output.bodies.acceleration((endTime-30)/dt:end, 3));
    buoy_acc_neg_peak_avg = -1 * mean(buoy_acc_neg_peaks(buoy_acc_neg_peaks > 0));

    HP_internal_press_peaks = findpeaks(HP_internalPressure.Values.Data((endTime-30)/dt:end), dt);
    HP_internal_press_peaks(HP_internal_press_peaks < mean(HP_internal_press_peaks)) = []; % remove lower peaks
    %HP_internal_press_peaks = sort(HP_internal_press_peaks);
    %HP_internal_press_peaks(1:length(HP_internal_press_peaks)/2) = []; % discard lower half of pressure peaks

    %results(end,4:9) = [avgPowerResult, mean(strain_peaks), mean(HP_internal_press_peaks), buoy_acc_pos_peak_avg, buoy_acc_neg_peak_avg, RL_best];
    results.avgElecPower(q) = avgPowerResult;
    results.avgPeakStrain(q) = mean(strain_peaks);
    results.avgPeakIntPress(q) = mean(HP_internal_press_peaks);
    results.avgUpwardAcc(q) = buoy_acc_pos_peak_avg;
    results.avgDownwardAcc(q) = buoy_acc_neg_peak_avg;
    results.best_RL(q) = RL_best;
    
    waitbar(q / length(files), bar);
end
disp('Done.')
close(bar)

% generate power matrix
disp('Generating power matrix...')
powerMatrix = nan(length(waveHeights), length(wavePeriods), length(gear_ratio_in), length(HP_bias_pressure_in));
for biasPressQ = 1:length(HP_bias_pressure_in)
    for gearRatioQ = 1:length(gear_ratio_in)
        for waveHeightQ = 1:length(waveHeights)
            for wavePeriodQ = 1:length(wavePeriods)
                ind = (results.waveHeight == waveHeights(waveHeightQ)) & ...
                    (results.wavePeriod == wavePeriods(wavePeriodQ)) & (results.G == gear_ratio_in(gearRatioQ)) & ...
                    (results.HP_biasPress == HP_bias_pressure_in(biasPressQ));
                if sum(ind) == 1
                    powerMatrix(waveHeightQ, wavePeriodQ, gearRatioQ, biasPressQ) = results.avgElecPower(ind);
                end
            end
        end
    end
end
disp('Done.')
cd(returnDir)
dataSaveFolder = 'results';
filename = sprintf('%s\\cylinder_buoy_HP_TG_resultsOnly_%s.mat', dataSaveFolder, runTimeStamp);
save(filename, "results", "powerMatrix", "waveHeights", "wavePeriods", "gear_ratio_in", "HP_bias_pressure_in", "PTO_capacity_W", "wecSimInputScript", "runTimeStamp");

% move files from temp dir to largeDataSaveFolder
disp('Moving data files...')
bar = waitbar(0, 'Moving data files to storage folder...');
if saveLargeData
    cd(tempDataSaveFolder)
    %movefile('*.mat', largeDataSaveFolder);
    files = dir('*.mat');
    for q = 1:length(files)
        movefile(files(q).name, largeDataSaveFolder);
        waitbar(q / length(files), bar);
    end
    cd(returnDir)
end
disp('Done.')
close(bar)

cd(returnDir)

%% plot

figure(42)
clf

ax421 = subplot(2,3,1);
hold on
grid on
%legend()
xlabel('Wave period (s)')
ylabel('Time-averaged power (W)')
%ylim([50 500])

ax422 = subplot(2,3,2);
hold on
grid on
legend()
xlabel('Wave period (s)')
ylabel('Non-dimensionalized power (P_{WEC}/P_{WAVE})')
%ylim([0 0.35])

ax423 = subplot(2,3,3);
hold on
grid on
%legend()
xlabel('Wave period (s)')
ylabel('Peak HP strain (-)')

ax424 = subplot(2,3,4);
hold on
grid on
%legend()
xlabel('Wave period (s)')
ylabel('Peak HP pressure (PSI)')

ax425 = subplot(2,3,5);
hold on
grid on
%legend()
xlabel('Wave period (s)')
ylabel('Peak upwards buoy acc. (m/s2)')

ax426 = subplot(2,3,6);
hold on
grid on
%legend()
xlabel('Wave period (s)')
yyaxis left
ylabel('Final bias press. (PSI)')

%sgtitle(sprintf('H0 = %.2f m -- %s', waveHeights, runTimeStamp), 'Interpreter','none')
gear_ratio_in_sorted = sort(gear_ratio_in);
HP_bias_pressure_sorted = sort(HP_bias_pressure_in);
% [~, resultsCols] = size(results);
% if resultsCols < 9
%     results(:,resultsCols+1:9) = nan;
% end
for waveHeight = waveHeights(1)
    for gearRatio = gear_ratio_in_sorted
        for biasPress = HP_bias_pressure_sorted
            indices = results.waveHeight == waveHeight & results.G == gearRatio & results.HP_biasPress == biasPress;
            [wavePeriodSorted, sortInds] = sort(results.wavePeriod(indices));
            powerSorted = results.avgElecPower(indices);
            powerSorted = powerSorted(sortInds);
            hpStrainSorted = results.avgPeakStrain(indices);
            hpStrainSorted = hpStrainSorted(sortInds);
            hpPressSorted = results.avgPeakIntPress(indices);
            hpPressSorted = hpPressSorted(sortInds);
            upwardAccSorted = results.avgUpwardAcc(indices);
            upwardAccSorted = upwardAccSorted(sortInds);
            downwardAccSorted = results.avgDownwardAcc(indices);
            downwardAccSorted = downwardAccSorted(sortInds);
            bestRLSorted = results.best_RL(indices);
            bestRLSorted = bestRLSorted(sortInds);
            bestBiasPressSorted = results.HP_bestBiasPress(indices);
            bestBiasPressSorted = bestBiasPressSorted(sortInds);
            bestGSorted = results.best_G(indices);
            bestGSorted = bestGSorted(sortInds);
            
            legendName = sprintf('H = %.2f m, G = %.2f, P_{bias} = %.2f Pa', waveHeight, gearRatio, biasPress);

            subplot(ax421)
            %plot(results(indices,2), results(indices,4), '*', 'DisplayName', ...
            %    sprintf('Wave height = %.2f m, Gear ratio = %.2f', waveHeight, gearRatio));
            plot(wavePeriodSorted, powerSorted, '-', 'DisplayName', legendName);
            
            subplot(ax422)
            charLength = 1.38; % characteristic length for wave pow eqn, lower cylinder diameter
            %wavePower = 1000*9.81^2/64/pi * waveHeight^2 * results(indices,2) * charLength;
            %plot(results(indices,2), results(indices,4)./wavePower, '*', 'DisplayName', ...
            %    sprintf('Wave height = %.2f m, Gear ratio = %.2f', waveHeight, gearRatio));
            wavePower = 1000*9.81^2/64/pi * waveHeight^2 * wavePeriodSorted * charLength;
            plot(wavePeriodSorted, powerSorted./wavePower, '-', 'DisplayName', legendName);
    
            subplot(ax423)
            plot(wavePeriodSorted, hpStrainSorted, '-', 'DisplayName', legendName);
    
            subplot(ax424)
            plot(wavePeriodSorted, hpPressSorted/6895, '-', 'DisplayName', legendName);
    
            subplot(ax425)
            plot(wavePeriodSorted, upwardAccSorted, '-', 'DisplayName', legendName);
    
            subplot(ax426)
            plot(wavePeriodSorted, bestBiasPressSorted/6895, '-', 'DisplayName', legendName);
            %plot(wavePeriodSorted, bestGSorted, '-', 'DisplayName', legendName);
        end
    end
end

linkaxes([ax421 ax422 ax423], 'x')
set(gcf, 'Position', [100 100 1100 1000])
for q = 1:3
    fontsize('increase')
end
copygraphics(gcf, 'Resolution',300)

%% contour plots

% look for best impedance choice
bestImpedanceChoice = nan .* powerMatrix(:,:,1);
maxPowerMatrix = nan .* powerMatrix(:,:,1);
hpStrainMat = nan .* powerMatrix(:,:,1);
for heightQ = 1:length(waveHeights)
    for periodQ = 1:length(wavePeriods)
    [maxPowerMatrix(heightQ, periodQ), bestImpedanceChoice(heightQ, periodQ)] = max(powerMatrix(heightQ, periodQ, :));
    inds = (results(:,1) == waveHeights(heightQ)) & ((results(:,2) == wavePeriods(periodQ)));
    if sum(inds) > 0 % some wave conditions were skipped if they were atypical
        hpStrainMat(heightQ, periodQ) = max(results(inds, 5));
    end
    end
end
powerMatNonNanInds = maxPowerMatrix;
powerMatNonNanInds(~isnan(powerMatNonNanInds)) = 1;
bestImpedanceChoice = gear_ratio_in(bestImpedanceChoice).*powerMatNonNanInds;

figNum = 11;
cBarMaxPower = 1000;
for gearRatio = sort(gear_ratio_in)
    indices = results(:,3) == gearRatio;
    gearRatioQ = find(gear_ratio_in == gearRatio);
    figure(figNum)
    clf
    
    %contourf(wavePeriods, waveHeights, powerMatrix(:,:,gearRatioQ), 20)
    plotMat = powerMatrix(:,:,gearRatioQ);
    plotMat(plotMat > cBarMaxPower) = cBarMaxPower;
    surf(wavePeriods, waveHeights, plotMat, 'FaceColor', 'interp', 'EdgeColor', 'none')
    view(2)
    xlabel('Wave period (s)')
    ylabel('Wave height (m)')
    c = colorbar;
    c.Label.String = 'Time avg. power (W)';
    clim([0 cBarMaxPower])
    title(sprintf('Gear ratio = %.2f', gearRatio))

    figNum = figNum + 1;
end

waveCondFrontierH = @(T) 0.1023*T.^2 + 0.0318*T + 0.0501 + 0.25;
T = linspace(min(wavePeriods), max(wavePeriods), 100);

figure(6)
clf
subplot(2,3,1)
gearRatioQ = find(gear_ratio_in == min(gear_ratio_in));
minGPowerMat = powerMatrix(:,:,gearRatioQ);
surf(wavePeriods, waveHeights, minGPowerMat, 'FaceColor', 'interp', 'EdgeColor', 'none')
view(2)
c = colorbar;
c.Label.String = sprintf('Time avg. power, G = %.2f', gear_ratio_in(gearRatioQ));
clim([0 cBarMaxPower])

subplot(2,3,2)
gearRatioQ = find(gear_ratio_in == max(gear_ratio_in));
maxGPowerMat = powerMatrix(:,:,gearRatioQ);
surf(wavePeriods, waveHeights, maxGPowerMat, 'FaceColor', 'interp', 'EdgeColor', 'none')
view(2)
c = colorbar;
c.Label.String = sprintf('Time avg. power, G = %.2f', gear_ratio_in(gearRatioQ));
clim([0 cBarMaxPower])

subplot(2,3,3)
%contourf(wavePeriods, waveHeights, max(powerMatrix, [], 3), 20)
surf(wavePeriods, waveHeights, max(powerMatrix, [], 3), 'FaceColor', 'interp', 'EdgeColor', 'none')
view(2)
hold on
axis manual
plot(T, waveCondFrontierH(T), 'r')
xlabel('Wave period (s)')
ylabel('Wave height (m)')
c = colorbar;
c.Label.String = 'Max. time avg. power over all ACV settings (W)';
clim([0 cBarMaxPower])

subplot(2,3,4)
contourf(wavePeriods, waveHeights, bestImpedanceChoice, length(gear_ratio_in) -1)
hold on
axis manual
plot(T, waveCondFrontierH(T), 'r')
xlabel('Wave period (s)')
ylabel('Wave height (m)')
c = colorbar;
c.Label.String = 'Best choice gear ratio, G';
clim([min(gear_ratio_in) max(gear_ratio_in)])

subplot(2,3,5)
percentImprovMin = (max(powerMatrix, [], 3) - powerMatrix(:,:,1)) ./ powerMatrix(:,:,1) .* 100;
%percentImprovMin(percentImprovMin > 200) = 200;
contourf(wavePeriods, waveHeights, percentImprovMin)
hold on
axis manual
plot(T, waveCondFrontierH(T), 'r')
xlabel('Wave period (s)')
ylabel('Wave height (m)')
c = colorbar;
c.Label.String = '% improvement over lowest static G';
%clim([0 200])

subplot(2,3,6)
percentImprovMax = (max(powerMatrix, [], 3) - powerMatrix(:,:,end)) ./ powerMatrix(:,:,end) .* 100;
percentImprovMax(percentImprovMax > 400) = 400;
contourf(wavePeriods, waveHeights, percentImprovMax)
hold on
axis manual
plot(T, waveCondFrontierH(T), 'r')
xlabel('Wave period (s)')
ylabel('Wave height (m)')
c = colorbar;
c.Label.String = '% improvement over highest static G';
% clim([0 100])

sgtitle('Power comparison contours')


figure(7)
clf
surf(wavePeriods, waveHeights, hpStrainMat, 'FaceColor', 'interp', 'EdgeColor', 'none')
view(2)
c = colorbar;
c.Label.String = 'Max hose-pump strain';