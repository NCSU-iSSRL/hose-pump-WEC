function [capacityFactors, buoyUptimeRatio, bestStaticImpedanceChoice, avgLifetimeEfficiency, avgAccumGasChargePower] = historical_wave_timeseries_sim_calc_v2(simDataFile, historicalDataFile, persistentLoad, manual_G, manual_biasPress, drawPlots, refLength, doBatterySim, adaptationMeanLoad)

% function built after results var was reformatted to a struct
% assumes sim sweeps were on T, H, gear ratio, and HP bias pressure

load(simDataFile)

if ~exist("PTO_capacity_W", 'var') % early sim runs did not save this variable, check that the value is correct from "wecSimInputScript" var
    PTO_capacity_W = 1000;
    warning('Ensure that PTO_capacity_W is set to the correct value.')
end

time = ncread(historicalDataFile, 'waveTime'); % seconds since epoch
sigWaveHeight = ncread(historicalDataFile, 'waveHs'); % m
waveAvgPeriod = ncread(historicalDataFile, 'waveTa'); % s

% outliers = isoutlier(sigWaveHeight) | isoutlier(waveAvgPeriod);
% sigWaveHeight = sigWaveHeight(~outliers);
% waveAvgPeriod = waveAvgPeriod(~outliers);
% time = time(~outliers);

time_dt = datetime(time, 'ConvertFrom', 'epochtime');

% look for best choice of gear ratio / bias pressure
% bestImpedanceChoice: n x n x 2 matrix: level 1 is gear ratio, level 2 is bias pressure
bestImpedanceChoice = nan(length(waveHeights), length(wavePeriods), 2);
maxPowerMatrix = nan(length(waveHeights), length(wavePeriods));
for heightQ = 1:length(waveHeights)
    for periodQ = 1:length(wavePeriods)
        inds = (results.waveHeight == waveHeights(heightQ)) & (results.wavePeriod == wavePeriods(periodQ));
        powerVals = results.avgElecPower(inds);
        GVals = results.G(inds);
        HP_biasPressVals = results.HP_biasPress(inds);
        if sum(inds) > 0
            [maxPowerMatrix(heightQ, periodQ), maxPowerInd] = max(powerVals);
            bestImpedanceChoice(heightQ, periodQ, 1) = GVals(maxPowerInd);
            bestImpedanceChoice(heightQ, periodQ, 2) = HP_biasPressVals(maxPowerInd);
        end
    end
end

powerMatrix(isnan(powerMatrix)) = 0;
% maxPowerMatrix = max(powerMatrix, [], 3);

% calc instant power trace for each regulator/ACV set cracking pressure
instantPowerTraces = nan(1, length(time_dt), length(gear_ratio_in), length(HP_bias_pressure_in));
capacityFactorResults = nan(length(gear_ratio_in)*length(HP_bias_pressure_in)+1, 4);
capRow = 1;

for gearQ = 1:length(gear_ratio_in)
    for biasPressQ = 1:length(HP_bias_pressure_in)
        powerTrace = interp2(wavePeriods, waveHeights, powerMatrix(:,:,gearQ, biasPressQ), waveAvgPeriod, sigWaveHeight);
        instantPowerTraces(1,:,gearQ, biasPressQ) = powerTrace;
        %plot(time_dt, instantPowerTraces(1,:,q), 'DisplayName', sprintf('ACV - %.1f PSI', pto_setting(q)))
        
        powerTrace(isnan(powerTrace)) = [];
        capacityFactor = mean(powerTrace) / PTO_capacity_W;
        capacityFactorResults(capRow,:) = [gear_ratio_in(gearQ), HP_bias_pressure_in(biasPressQ), capacityFactor, mean(powerTrace)];
        capRow = capRow + 1;
    end
end
[~, bestStaticImpedanceChoiceInd] = max(capacityFactorResults(:,4));
bestStaticImpedanceChoice = capacityFactorResults(bestStaticImpedanceChoiceInd, 1:2);
bestStaticImpedanceTrace = instantPowerTraces(1, :, gear_ratio_in == bestStaticImpedanceChoice(1), ...
    HP_bias_pressure_in == bestStaticImpedanceChoice(2));

% calc instant power trace from maxPowerMatrix and interpolate hydraulic
%   impedance settings
maxPowerTrace = interp2(wavePeriods, waveHeights, maxPowerMatrix, waveAvgPeriod, sigWaveHeight) - adaptationMeanLoad;

maxCapacityFactor = mean(maxPowerTrace(~isnan(maxPowerTrace))) / PTO_capacity_W;
capacityFactorResults(end,:) = [999, 999, maxCapacityFactor, mean(maxPowerTrace(~isnan(maxPowerTrace)))];

bestImpedanceTrace(1,:,1) = interp2(wavePeriods, waveHeights, bestImpedanceChoice(:,:,1), waveAvgPeriod, sigWaveHeight); % best gear ratio
bestImpedanceTrace(1,:,2) = interp2(wavePeriods, waveHeights, bestImpedanceChoice(:,:,2), waveAvgPeriod, sigWaveHeight); % best bias pressure

%%% battery charge history simulation
% removed -- see v1 of script for original code if need to add this back

% buoyUptimeRatio = sum(batteryChargeHist > 0) / length(batteryChargeHist); % [non adaptive, adaptive]
buoyUptimeRatio = nan;

%capacityFactors = capacityFactorResults([manualHydImpedanceInd, bestStaticImpedanceChoiceInd, length(capacityFactorResults)], :);
manualImpedanceTrace = instantPowerTraces(1, :, gear_ratio_in == manual_G, HP_bias_pressure_in == manual_biasPress);
manualImpedanceInd = find((capacityFactorResults(:,1) == manual_G) & (capacityFactorResults(:,2) == manual_biasPress));
manualImpedanceInd(isempty(manualImpedanceInd)) = nan;
capacityFactors = capacityFactorResults([manualImpedanceInd, bestStaticImpedanceChoiceInd, length(capacityFactorResults)], :);

% calculate average efficiency over lifetime of data
availablePowerInstant = 1025*9.81^2/64/pi * sigWaveHeight.^2 .* waveAvgPeriod * refLength;
avgLifetimeEfficiency = nan(3, 1);
powerHist = [manualImpedanceTrace', bestStaticImpedanceTrace', maxPowerTrace];
for q = 1:3
    inds = ~isnan(powerHist(:,q));
    %efficiencyInstant = powerHist(inds,q) ./ availablePowerInstant(inds);
    %avgLifetimeEfficiency(q, 1) = mean(efficiencyInstant);
    avgLifetimeEfficiency(q, 1) = sum(powerHist(inds,q)) / sum(availablePowerInstant(inds));
    %avgLifetimeEfficiency(q, 1) = mean(powerHist(inds,q) ./ sigWaveHeight(inds).^2);
end

% calc energy needed for pressurizing accumulator
P_atm = 101325; % Pa
P_g = bestImpedanceTrace(1,:,2); % gauge press, Pa
P_g = P_g(~isnan(P_g)); % remove nan values
P_h = P_g + P_atm;
V_h = 0.162; % m3
gamma = 1.4; % for air 

accumGasEnergy = P_h * V_h / (gamma - 1) .* ...
    (1 - (P_atm ./ P_h).^((gamma-1)/gamma));
addedAccumGasEnergy = diff(accumGasEnergy);
addedAccumGasEnergy(addedAccumGasEnergy < 0) = 0; % no energy cost/gain when reducing pressure
avgAccumGasChargePower = mean(addedAccumGasEnergy) / (30*60); % assuming 30 minute time delta


if drawPlots
    figFontSize = 16;
    RGB = orderedcolors("gem");

    figure(1)
    clf
    t = tiledlayout(4, 1, 'TileSpacing', 'compact', 'Padding', 'compact');
    ax11 = nexttile; %subplot(4,1,1);
    yyaxis left
    plot(time_dt, sigWaveHeight, 'Color', RGB(1,:))
    grid on
    ylabel('H_s (m)')
    ylim([0 3])
    %title('CDIP Station 192', 'Interpreter','none')
    
    %ax2 = subplot(4,1,2);
    yyaxis right
    plot(time_dt, waveAvgPeriod, 'Color', RGB(2,:))
    grid on
    ylabel('T_a (s)')
    ylim([3 10])
    set(gca,'xticklabel',[])
    yyaxis left
    set(gca, 'FontSize', figFontSize)
    title('   (a)')
    set(gca, 'TitleHorizontalAlignment', 'left')
    
    ax12 = nexttile; %subplot(4,1,2);
    hold on
    ylabel('P_E (W)')
    L12 = legend('NumColumns', 3, 'Position', [0.4648    0.7106    0.4493    0.0317]);
    %plot(time_dt, instantPowerTraces(1,:,bestStaticImpedanceChoiceInd), 'DisplayName', 'Best Static Impedance Setting', 'Color', RGB(3,:))
    plot(time_dt, manualImpedanceTrace, 'DisplayName', 'Case 1', 'Color', RGB(3,:))
    plot(time_dt, bestStaticImpedanceTrace, 'DisplayName', 'Case 2', 'Color', RGB(4,:))
    plot(time_dt, maxPowerTrace, 'DisplayName', 'Case 3', 'Color', RGB(5,:))
    %plot(time_dt, availablePowerInstant, 'r--', 'DisplayName', 'Available power')
    %plot(time_dt, powerHist(:,2), 'DisplayName', 'Best Static Impedance Setting', 'Color', RGB(3,:))
    %plot(time_dt, powerHist(:,3), 'DisplayName', 'Adaptive Stiffness', 'Color', RGB(4,:))
    ylim([0 4000])
    set(gca,'xticklabel',[])
    set(gca, 'FontSize', figFontSize)
    title('   (b)')
    set(gca, 'TitleHorizontalAlignment', 'left')
    
    ax13 = nexttile; %subplot(4,1,3);
    hold on
    plot(time_dt, ones(length(time_dt), 1) * manual_G, 'DisplayName', 'Case 1', 'Color', RGB(3,:))
    plot(time_dt, ones(length(time_dt), 1) * bestStaticImpedanceChoice(1), 'DisplayName', 'Best Static Impedance Setting', 'Color', RGB(4,:))
    
    plot(time_dt, bestImpedanceTrace(1,:,1), 'DisplayName', 'Adaptive Stiffness', 'Color', RGB(5,:))
    set(gca,'xticklabel',[])
    ylabel('G (-)')
    ylim([1.5 8.5])
    set(gca, 'FontSize', figFontSize)
    title('   (c)')
    set(gca, 'TitleHorizontalAlignment', 'left')

    ax14 = nexttile; %subplot(4,1,4);
    hold on
    plot(time_dt, ones(length(time_dt), 1) * manual_biasPress / 1e3, 'DisplayName', 'Case 1', 'Color', RGB(3,:))
    plot(time_dt, ones(length(time_dt), 1) * bestStaticImpedanceChoice(2) / 1e3, 'DisplayName', 'Best Static Impedance Setting', 'Color', RGB(4,:))
    plot(time_dt, bestImpedanceTrace(1,:,2) / 1e3, 'DisplayName', 'Adaptive Stiffness', 'Color', RGB(5,:))
    ylabel('p_B (kPa)')
    ylim([-5 300])
    xlabel('Date')
    set(gca, 'FontSize', figFontSize)
    title('   (d)')
    set(gca, 'TitleHorizontalAlignment', 'left')
    
    % ax14 = subplot(4,1,4);
    % plot(time_dt, batteryChargeHist(:,2) / batteryMaxCharge * 100, 'DisplayName', 'Best Static Turbine Setting', 'Color', RGB(3,:))
    % hold on
    % plot(time_dt, batteryChargeHist(:,3) / batteryMaxCharge * 100, 'DisplayName', 'Adaptive Stiffness', 'Color', RGB(4,:))
    % ylabel('Charge (%)')
    
    linkaxes([ax11 ax12 ax13 ax14], 'x')
    dl = datetime('01-Jul-2023');
    dr = datetime('31-Jul-2023');
    xlim([dl dr])
    xticks(dl:calweeks(1):dr)
    set(figure(1), 'Position', [100 100 750 800])
    
    %copygraphics(figure(1), "Resolution", 300)
end