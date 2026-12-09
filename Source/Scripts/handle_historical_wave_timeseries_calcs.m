clear;clc;

switch getenv('COMPUTERNAME')
    case "DESKTOP-8E6TRFQ"
        wecsim_folder = "C:\Users\Carson\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wecSim_projects\";
        historicalDataFiles = dir("E:\missing");
    case {"MAE-DT-001"}
        wecsim_folder = "C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wecSim_projects\";
        historicalDataFiles = dir("E:\CDIP_buoy_data\*.nc");
end

% simDataFile = "C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wecSim_projects\ONR\p3_1m\results\P3_1m_sim_sweep_resultsOnly_2025_07_24_17_55_52.mat";
%simDataFile = "C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wecSim_projects\ONR\p3_1m\results\P3_1m_TG_sim_sweep_resultsOnly_combined_2026_04_20_15_18_08.mat";
%simDataFile = "C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wecSim_projects\cylinder_buoy\results\cylinder_buoy_HP_TG_resultsOnly_combined_2026_05_20_10_23_19.mat";
%simDataFile = "C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wecSim_projects\cylinder_buoy\results\cylinder_buoy_HP_TG_resultsOnly_2026_05_22_14_51_39.mat";
%simDataFile = "C:\Users\cmmcguir\Documents\WEC_sim_projects\cylinder_buoy\results\cylinder_buoy_HP_TG_resultsOnly_combined_2026_05_29_15_03_54.mat";
%simDataFile = "C:\Users\cmmcguir\Documents\WEC_sim_projects\cylinder_buoy\results\cylinder_buoy_HP_TG_resultsOnly_2026_06_05_15_43_15.mat";
simDataFile = "cylinder_buoy\results\cylinder_buoy_HP_TG_resultsOnly_combined_2026_06_29_10_15_51.mat";
simDataFile = append(wecsim_folder, simDataFile);
load(simDataFile);

numFiles = length(historicalDataFiles);

buoyUptimeRatio_combined = nan(numFiles, 4);
avgPower_combined = nan(numFiles, 4);
bestStaticImpedanceChoice_combined = nan(numFiles, 3);
avgLifetimeEfficiency_combined = nan(numFiles, 4);
%manualHydImpedance = 2.5; % manual cracking pressure or gear ratio, depending on PTO type
manual_G = gear_ratio_in(2); % for 192: G = 4, P_B = 0
manual_biasPress = HP_bias_pressure_in(1);
drawPlots = 0;
refLength = 1.38; % m, diameter of buoy
doBatterySim = 0; % if battery sim is desired, it's much faster to run the below for-loop using parfor
adaptationMeanLoad = 0; % assumed mean electrical load due to adaptation (only applied to Case 3 (full adaptation))

bar = waitbar(0, 'Running historical data lookup simulations...');

% station 132, q = 49
% station 179, q = 91
% station 192, q = 103
% station 217, q = 127
for q = 1:numFiles
    historicalDataFile = [historicalDataFiles(q).folder, '\', historicalDataFiles(q).name];
    CDIP_ID = strsplit(historicalDataFiles(q).name, 'p1_');
    CDIP_ID = str2double(CDIP_ID{1});
    %%% v1
    %[capacityFactors, buoyUptimeRatio, bestStaticImpedanceChoice, avgLifetimeEfficiency] = historical_wave_timeseries_sim_calc(simDataFile, historicalDataFile, 70, manualHydImpedance, drawPlots, refLength, doBatterySim);
    %buoyUptimeRatio_combined(q, :) = [CDIP_ID, buoyUptimeRatio];
    %avgPower_combined(q, :) = [CDIP_ID, capacityFactors(:,3)'];
    %bestStaticImpedanceChoice_combined(q, :) = [CDIP_ID, bestStaticImpedanceChoice];
    %avgLifetimeEfficiency_combined(q, :) = [CDIP_ID, avgLifetimeEfficiency'];
    
    %%% v2
    [capacityFactors, buoyUptimeRatio, bestStaticImpedanceChoice, avgLifetimeEfficiency, avgAccumGasChargePower] = historical_wave_timeseries_sim_calc_v2(simDataFile, historicalDataFile, 70, manual_G, manual_biasPress, drawPlots, refLength, doBatterySim, adaptationMeanLoad);
    avgPower_combined(q, :) = [CDIP_ID, capacityFactors(:,4)'];
    bestStaticImpedanceChoice_combined(q, :) = [CDIP_ID, bestStaticImpedanceChoice]; % [ID, G, biasPress]
    avgLifetimeEfficiency_combined(q, :) = [CDIP_ID, avgLifetimeEfficiency'];

    waitbar(q/length(historicalDataFiles), bar);
end
close(bar);

buoyUptimeRatio_combined(:,5) = buoyUptimeRatio_combined(:,4) - buoyUptimeRatio_combined(:,2); % [CDIP ID, manual static setting, best static setting, fully adaptive, improvement from static to fully adaptive]
avgPower_combined(:,5) = (avgPower_combined(:,4) - avgPower_combined(:,2)) ./ avgPower_combined(:,2) * 100; % [CDIP ID, manual static setting, best static setting, fully adaptive, % increase from manual static to fully adaptive, % increase from manual static to best static]
avgPower_combined(:,6) = (avgPower_combined(:,3) - avgPower_combined(:,2)) ./ avgPower_combined(:,2) * 100;
%% print latex results table for selected stations

latexTableString = '';

[rows, cols] = size(avgPower_combined);

for q = 1:rows
    switch avgPower_combined(q,1) % stations to add to latex formatted table string
        case {98 111 132 154 157 179 192 248 256 269}%{98 147 154 157 160 192 194 204 256 269}
            %latexTableString = [latexTableString, ...
            %    sprintf('%03d & %.2f & %.2f & %.2f & %+.2f \\\\\n\\hline\n', avgPower_combined(q, 1:5))];
            
            reorderedAvgPower = avgPower_combined(q, [1 2 3 6 4 5]);
            %reorderedAvgPower([2 3 5]) = reorderedAvgPower([2 3 5]) / 1000; % W -> kW
            %latexTableString = [latexTableString, ...
            %    sprintf('%03d & %.2f & %.2f (%+.2f\\%%) & %.2f (%+.2f\\%%) \\\\\n\\hline\n', reorderedAvgPower)];

            latexTableString = [latexTableString, ...
                sprintf('%03d & %.3g & %.03g (%+.3g\\%%) & %.3g (%+.3g\\%%) \\\\\n\\hline\n', reorderedAvgPower)];
    end
end

latexTableString

%% figure - percent increase versus station avg wave period for all stations
load('C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\data\cdip_station_stats.mat');

stationPerformanceMat = nan(length(stationStats), 9); % [ID, data duration, avg height, avg period, percentage improvement case 2 -> case 3, avg power generated at fully adapted, avg lifetime efficiency (3x1) (case 1, 2, 3)]
for q = 1:length(stationStats)
    stationID = stationStats(q, 1);
    ind = find(avgPower_combined(:,1) == stationID);
    stationPerformanceMat(q, :) = [stationID, stationStats(q, 2), stationStats(q, 3), stationStats(q, 5), ...
        (avgPower_combined(ind,4) - avgPower_combined(ind,3)) / avgPower_combined(ind,3) * 100, avgPower_combined(ind,4), avgLifetimeEfficiency_combined(ind, 2:4)];
end

fig1 = figure(1);
figFontSize = 16;
RGB = orderedcolors("gem");
plotInds = stationPerformanceMat(:,4) >= 3;
clf
ax11 = subplot(2,1,1);
p11 = plot3(stationPerformanceMat(plotInds,4), stationPerformanceMat(plotInds,5), stationPerformanceMat(plotInds,1), 'o');
% longTermInds = percentImprovMat(:,2) >= 1; % indices for stations with more than n years of data
% p1 = plot3(percentImprovMat(longTermInds,4), percentImprovMat(longTermInds,5), percentImprovMat(longTermInds,1), 'o');
% hold on
% RGB = orderedcolors("gem");
% plot3(percentImprovMat(~longTermInds,4), percentImprovMat(~longTermInds,5), percentImprovMat(~longTermInds,1), 'o', 'MarkerEdgeColor', RGB(4,:));

view(2)
set(gca, 'FontSize', figFontSize)
xlabel('Station T_{avg} (s)')
ylabel('P_{avg} increase (%)')
p11.DataTipTemplate.DataTipRows(1).Label = "Avg. period";
p11.DataTipTemplate.DataTipRows(2).Label = "Percent improvement"; 
p11.DataTipTemplate.DataTipRows(3).Label = "Station ID"; 

fitOrder = 3;
[fit1, S1] = polyfit(stationPerformanceMat(plotInds,4), stationPerformanceMat(plotInds,5), fitOrder);
hold on
%orderedPeriods = sort(percentImprovMat(inds,3));
orderedPeriods = min(stationPerformanceMat(plotInds,4)) : 0.01 : max(stationPerformanceMat(plotInds,4));
plot(orderedPeriods, polyval(fit1, orderedPeriods))
legend('All available CDIP Stations', sprintf('Fit, order = %.0f', fitOrder), 'Location', 'northeast')
xlim([3 8.5])

ax12 = subplot(2,1,2);
p12 = plot3(stationPerformanceMat(plotInds,3), stationPerformanceMat(plotInds,5), stationPerformanceMat(plotInds,1), 'o');
view(2)

set(gca, 'FontSize', figFontSize)
xlabel('Station H_{avg} (m)')
ylabel('P_{avg} increase (%)')
p11.DataTipTemplate.DataTipRows(1).Label = "Avg. height";
p11.DataTipTemplate.DataTipRows(2).Label = "Percent improvement"; 
p11.DataTipTemplate.DataTipRows(3).Label = "Station ID"; 

[fit2, S2] = polyfit(stationPerformanceMat(plotInds,3), stationPerformanceMat(plotInds,5), fitOrder);
hold on
%orderedPeriods = sort(percentImprovMat(inds,3));
orderedHeights = min(stationPerformanceMat(plotInds,3)) : 0.01 : max(stationPerformanceMat(plotInds,3));
plot(orderedHeights, polyval(fit2, orderedHeights))
xlim([0.25 3.25])

% save zoomed-out figure
set(fig1, 'Position', [100 100 800 850])
if iscell(runTimeStamp)
    runTimeStamp = runTimeStamp{1};
end
% savefig(fig1, ['C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\figures\', ...
%     runTimeStamp, '_cylinder_buoy_historical_all_CDIP_stations.fig']);
% exportgraphics(fig1, ['C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\figures\png\', ...
%     runTimeStamp, '_cylinder_buoy_historical_all_CDIP_stations.png'], 'Resolution', 300);

% crop into just ocean stations and export graphics file
% legend('All available CDIP Stations', '3rd-order fit (T_{avg} >= 3 s)', 'Location', 'northwest')
% subplot(2,1,1);
% xlim([3 8.5])
% ylim([0 45])
% 
% subplot(2,1,2);
% xlim([3 8.5])
% ylim([0 45])
% 
% exportgraphics(fig1, ['C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\figures\png\', ...
%     runTimeStamp, '_cylinder_buoy_historical_ocean_CDIP_stations.png'], 'Resolution', 300);

figure(2)
clf
RGB = orderedcolors("gem");
%RGB(3,:) = [];
RGB_cases = RGB([3 4 5], :);
markerShapes = '+o*';
set(gca, 'FontSize', figFontSize)
xlabel('Station T_{avg} (s)')
ylabel('\eta (-)')
p11.DataTipTemplate.DataTipRows(1).Label = "Avg. period";
p11.DataTipTemplate.DataTipRows(2).Label = "Efficiency"; 
p11.DataTipTemplate.DataTipRows(3).Label = "Station ID"; 
hold on
xlim([3 9])
ylim([0 0.3])
fitOrder2 = 3;
set(gcf, 'Position', [200 100 650 400])

savePlotLayers = 1; % save invidual layers (axes, lines 1, 2, 3) in separate files, final fig will not be correct if used, disable for normal use

fit3 = nan(3, fitOrder2+1);
lines = {};
for caseQ = 1:3

    % 3D plot, useful for grabbing individual station IDs of interesting points
    %lines{end+1, 1} = plot3(stationPerformanceMat(plotInds,4), stationPerformanceMat(plotInds,caseQ+6), stationPerformanceMat(plotInds,1), markerShapes(caseQ), ...
    %        'MarkerEdgeColor', RGB_cases(caseQ,:), 'DisplayName', sprintf('Case %.0f', caseQ));

    % 2D plot, easier on vector graphics
    lines{end+1, 1} = plot(stationPerformanceMat(plotInds,4), stationPerformanceMat(plotInds,caseQ+6), markerShapes(caseQ), ...
           'MarkerEdgeColor', RGB_cases(caseQ,:), 'DisplayName', sprintf('Case %.0f', caseQ));

    [fit3(caseQ, :), S3] = polyfit(stationPerformanceMat(plotInds,4), stationPerformanceMat(plotInds,caseQ+6), fitOrder2);
    %plot(orderedPeriods, polyval(fit3, orderedPeriods), 'Color', RGB(caseQ, :), 'DisplayName', sprintf('Case %.0f fit', caseQ))
    lines{end, 2} = plot(orderedPeriods, polyval(fit3(caseQ, :), orderedPeriods), 'Color', RGB_cases(caseQ, :), 'HandleVisibility','off');
end
view(2)
leg21 = legend('Location', 'northeast', 'NumColumns', 1);

if savePlotLayers
    % there's probably a smart way to do this but doing it manually for now
    lines{1,1}.Visible = 0; lines{1,2}.Visible = 0;
    lines{2,1}.Visible = 0; lines{2,2}.Visible = 0;
    lines{3,1}.Visible = 0; lines{3,2}.Visible = 0;
    leg21.Visible = 0;
    exportgraphics(gcf, ['C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\figures\svg\', ...
    runTimeStamp, '_cylinder_buoy_historical_all_CDIP_stations_case_efficiency_axes.svg'], 'Resolution', 300, 'BackgroundColor', 'none', 'Padding', 'figure', 'ContentType', 'vector');
    axis off
    
    lines{1,1}.Visible = 1; lines{1,2}.Visible = 1;
    lines{2,1}.Visible = 0; lines{2,2}.Visible = 0;
    lines{3,1}.Visible = 0; lines{3,2}.Visible = 0;
    exportgraphics(gcf, ['C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\figures\svg\', ...
        runTimeStamp, '_cylinder_buoy_historical_all_CDIP_stations_case_efficiency_line_1.svg'], 'Resolution', 300, 'BackgroundColor', 'none', 'Padding', 'figure', 'ContentType', 'vector');

    lines{1,1}.Visible = 0; lines{1,2}.Visible = 0;
    lines{2,1}.Visible = 1; lines{2,2}.Visible = 1;
    lines{3,1}.Visible = 0; lines{3,2}.Visible = 0;
    exportgraphics(gcf, ['C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\figures\svg\', ...
        runTimeStamp, '_cylinder_buoy_historical_all_CDIP_stations_case_efficiency_line_2.svg'], 'Resolution', 300, 'BackgroundColor', 'none', 'Padding', 'figure', 'ContentType', 'vector');

    lines{1,1}.Visible = 0; lines{1,2}.Visible = 0;
    lines{2,1}.Visible = 0; lines{2,2}.Visible = 0;
    lines{3,1}.Visible = 1; lines{3,2}.Visible = 1;
    exportgraphics(gcf, ['C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\figures\svg\', ...
        runTimeStamp, '_cylinder_buoy_historical_all_CDIP_stations_case_efficiency_line_3.svg'], 'Resolution', 300, 'BackgroundColor', 'none', 'Padding', 'figure', 'ContentType', 'vector');

    lines{1,1}.Visible = 1; lines{1,2}.Visible = 1;
    lines{2,1}.Visible = 1; lines{2,2}.Visible = 1;
    lines{3,1}.Visible = 1; lines{3,2}.Visible = 1;
    axis on
    leg21.Visible = 1;
end

movAvgBins = 10;
binnedPeriods = linspace(min(orderedPeriods), max(orderedPeriods), movAvgBins+1);
binnedAvgs = nan(movAvgBins, 2); % [period, avg]
[orderedStationPeriods, orderedStationPeriodInds] = sort(stationPerformanceMat(:,4));
orderedStationEff = stationPerformanceMat(orderedStationPeriodInds, 9)*100;
for binQ = 1:movAvgBins
    inds = (orderedStationPeriods >= binnedPeriods(binQ)) & (orderedStationPeriods < binnedPeriods(binQ+1));
    binnedAvgs(binQ, :) = [mean([binnedPeriods(binQ), binnedPeriods(binQ+1)]), mean(orderedStationEff(inds))];
end
%plot(binnedAvgs(:,1), binnedAvgs(:,2), 'r*--')

%ylim([0 25])
legend('Location', 'northeast', 'NumColumns', 1)
set(gcf, 'Position', [200 100 650 400])
%savefig(gcf, ['C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\figures\', ...
%    runTimeStamp, '_cylinder_buoy_historical_all_CDIP_stations_case_efficiency.fig']);
%exportgraphics(gcf, ['C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Publications\Journal_AdaptiveWEC_plunger3_waveTank\figures\png\', ...
%    runTimeStamp, '_cylinder_buoy_historical_all_CDIP_stations_case_efficiency.png'], 'Resolution', 300);

figure(3) % difference between Case 2 and 3 capture efficiency
%plot(orderedPeriods, polyval(fit3(3, :), orderedPeriods) - polyval(fit3(2, :), orderedPeriods))
plot(stationPerformanceMat(plotInds,4), stationPerformanceMat(plotInds,9)*100 - stationPerformanceMat(plotInds,8)*100, 'o')
set(gca, 'FontSize', figFontSize)
xlabel('Station T_{avg} (s)')
ylabel('Capture eff., Case 2 -> 3 (%)')
set(gcf, 'Position', [300 300 800 400])

