clear;clc;
%%% v2
% navigate to partialResults subfolder with data of interest
% assumed that each partial result ran over the same sweep of wave period
%   and height, just with different turbine gear ratios
files = dir('*.mat');
runTimeStamp_comb = {};

for q = 1:length(files)
    load(files(q).name);
    runTimeStamp_comb{end+1} = runTimeStamp;
    if q == 1 % initialize results_comb
        results_comb = results;
    else % append additional results
        fields = fieldnames(results);
        for qField = 1:length(fields)
            % cmd = ['results_comb.', fields{qField}, '= results.', fields{qField}];
            results_comb.(fields{qField}) = [results_comb.(fields{qField}), results.(fields{qField})];
        end
    end
end

results = results_comb;
runTimeStamp = runTimeStamp_comb;
filename = [files(1).name(1:end-24), '_combined_', files(1).name(end-22:end)];
clear results_comb runTimeStamp_comb fields files q qField

% generate new power matrix based on unique wave heights, periods, 
%   gear ratios, and bias pressures
waveHeights = sort(unique(results.waveHeight));
wavePeriods = sort(unique(results.wavePeriod));
gear_ratio_in = sort(unique(results.G));
HP_bias_pressure_in = sort(unique(results.HP_biasPress));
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

clear biasPressQ gearRatioQ waveHeightQ wavePeriodQ ind

% save(filename, "results", "powerMatrix", "waveHeights", "wavePeriods", "regulator_set_pressure_PSI_in", "PTO_capacity_W", "wecSimInputScript", "runTimeStamp");
save(filename); % save all variables, requires cleaning workspace with clear cmd

%% v1 - pre reformatting results var to a struct
% for q = 1:length(files)
%     load(files(q).name);
%     if ~exist('results_comb', 'var')
%         if exist('regulator_set_pressure_PSI_in', 'var')
%             sweepType = 1; % ACV
%             regulator_set_pressure_PSI_in_comb = regulator_set_pressure_PSI_in;
%         elseif exist('gear_ratio_in', 'var')
%             sweepType = 2; % turbine-gen
%             gear_ratio_in_comb = gear_ratio_in;
%         else
%             sweepType = 0;
%         end
%         powerMatrix_comb = powerMatrix;
%         results_comb = results;
%     else
%         switch sweepType
%             case 1
%                 numEntries = length(regulator_set_pressure_PSI_in);
%                 regulator_set_pressure_PSI_in_comb(:,end+1 : end+numEntries) = regulator_set_pressure_PSI_in;
%             case 2
%                 numEntries = length(gear_ratio_in);
%                 gear_ratio_in_comb(:,end+1 : end+numEntries) = gear_ratio_in;
%         end
%         powerMatrix_comb(:,:,end+1 : end+numEntries) = powerMatrix;
%         results_comb(end+1 : end+length(results), :) = results(:,:);
%     end
% end
% 
% % rename vars to original and save
% powerMatrix = powerMatrix_comb;
% results = results_comb;
% filename = [files(1).name(1:end-24), '_combined_', files(1).name(end-22:end)];
% switch sweepType
%     case 1
%         regulator_set_pressure_PSI_in = regulator_set_pressure_PSI_in_comb;
%         save(filename, "results", "powerMatrix", "waveHeights", "wavePeriods", "regulator_set_pressure_PSI_in", "PTO_capacity_W", "wecSimInputScript", "runTimeStamp");
%     case 2
%         gear_ratio_in = gear_ratio_in_comb;
%         save(filename, "results", "powerMatrix", "waveHeights", "wavePeriods", "gear_ratio_in", "PTO_capacity_W", "wecSimInputScript", "runTimeStamp");
% end
% 
