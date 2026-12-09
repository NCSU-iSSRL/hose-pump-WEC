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
waveHeights = 0;
wavePeriods = 10;
gear_ratio_in = 0:2:4;
HP_bias_pressure_in = [0 2]; % atm
powerMatrix = nan(length(waveHeights), length(wavePeriods), length(gear_ratio_in));
results = [];
simData = {};

simSweep = 1; % flag used in wecSimInputFile

fid = fopen('wecSimInputFile_HP_TG_pto.m');
wecSimInputScript = textscan(fid, '%s', 'Delimiter', '\n');
fclose(fid);

runTimeStamp = datestr(now, 'YYYY_mm_DD_HH_MM_ss');

% save all sim output data (large files, do not put on cloud storage)
saveLargeData = 1;
projectDir = pwd;
switch getenv('COMPUTERNAME')
    case {"VERMILLIONLAB13", "MAE-DT-001"}
        largeDataSaveFolder = ['E:\WEC_sim_data\cylinder_buoy_HP_TG_ringdown_sims\', runTimeStamp, '\'];
        mkdir(largeDataSaveFolder);
    case "DESKTOP-8E6TRFQ"
        largeDataSaveFolder = ['X:\WEC_sim_data_SSD\cylinder_buoy_HP_TG_ringdown_sims\', runTimeStamp, '\'];
        mkdir(largeDataSaveFolder);
    otherwise
        % add other computers here
        disp('!!! No large data save folder specified !!!')
        saveLargeData = 0;
end

%%% runs sims one-by-one
for biasPressQ = 1:length(HP_bias_pressure_in)
    HP_bias_pressure_atm = HP_bias_pressure_in(biasPressQ);
    HP_bias_pressure_Pa = HP_bias_pressure_atm*101325; % atm -> Pa;
    for gearRatioQ = 1:length(gear_ratio_in)
        waveHeight = waveHeights;
        waveHeightQ = 1;
        wavePeriod = wavePeriods;
        wavePeriodQ = 1;
        
        turbine_gear_ratio = gear_ratio_in(gearRatioQ);
        if turbine_gear_ratio == 0
            ptoEnabled = 0;
        else
            ptoEnabled = 1;
        end
        
        if (HP_bias_pressure_Pa == 0) | (HP_bias_pressure_Pa ~= 0 & (turbine_gear_ratio == min(gear_ratio_in(gear_ratio_in~=0)))) % only run lowest gear ratio for non-zero or adaptive bias pressures
        %if (HP_bias_pressure_Pa == 0) | (HP_bias_pressure_Pa ~= 0 & (turbine_gear_ratio ~= 0))
            results(end+1,:) = [waveHeight, wavePeriod, turbine_gear_ratio, HP_bias_pressure_atm, nan, nan];
            wecSim;
            %maxPower = max(output.ptos.powerInternalMechanics(simu.time>120,3));
            avgPower = get(logsout, 'elec_Watt_avg');
            HP_strain = get(logsout, 'HP_strain');
            results(end,5:6) = [mean(avgPower.Values.Data(end-1000:end)), max(HP_strain.Values.Data(end-1000:end))];
            %simData{end+1}.wavePeriod = wavePeriod;
            %simData{end}.waveHeight = waveHeight;
            %simData{end}.turbine_gear_ratio = turbine_gear_ratio;
            %simData{end}.signalLogs = logsout;
            powerMatrix(waveHeightQ, wavePeriodQ, gearRatioQ) = mean(avgPower.Values.Data(end-1000:end));
            
            caseTimeStamp = datestr(now, 'YYYY_mm_DD_HH_MM_ss');
            
            if saveLargeData
                filename = sprintf('%s\\%s_cylinder_buoy_HP_TG_ringDown_waveHeight_%.2f_m_wavePeriod_%.2f_s_G_%.2f.mat', largeDataSaveFolder, caseTimeStamp, waveHeight, wavePeriod, turbine_gear_ratio);
                save(filename, "waveHeight", "wavePeriod", "turbine_gear_ratio", "HP_bias_pressure_atm", "wecSimInputScript", "logsout", "output", '-v7'); % -v7 instead of -v7.3 saves storage space since dataset and cell requires extra overhead, see online documentation
            end
        end
    end
end

%%% runs sims with parallel compute toolbox via wecSimPCT.m
% for gearRatioQ = 1:length(gear_ratio_in)
%     waveHeight = waveHeights(1:2);
%     wavePeriod = wavePeriods(1:2);
%     turbine_gear_ratio = gear_ratio_in(gearRatioQ);
%     wecSimPCT; % issues when running with nonlinearhydro = 2
% end 

simSweep = 0; % flag used in wecSimInputFile

dataSaveFolder = 'results';
filename = sprintf('%s\\cylinder_buoy_HP_TG_ringDown_resultsOnly_%s.mat', dataSaveFolder, runTimeStamp);
save(filename, "results", "powerMatrix", "waveHeights", "wavePeriods", "gear_ratio_in", "PTO_capacity_W", "wecSimInputScript", "runTimeStamp");


%%% plot

cd(largeDataSaveFolder)
cd('../')
addpath(pwd)
cd(largeDataSaveFolder)

naturalFreqResults = func_plot_ringdown_test_results_v2;

cd(projectDir)