clear;clc;
% navigate to partialResults subfolder with data of interest
% assumed that each partial result ran over the same sweep of wave period
%   and height, just with different turbine gear ratios
files = dir('*.mat');

for q = 1:length(files)
    load(files(q).name);
    if ~exist('results_comb', 'var')
        if exist('regulator_set_pressure_PSI_in', 'var')
            sweepType = 1; % ACV
            regulator_set_pressure_PSI_in_comb = regulator_set_pressure_PSI_in;
        elseif exist('gear_ratio_in', 'var')
            sweepType = 2; % turbine-gen
            gear_ratio_in_comb = gear_ratio_in;
        else
            sweepType = 0;
        end
        powerMatrix_comb = powerMatrix;
        results_comb = results;
    else
        switch sweepType
            case 1
                numEntries = length(regulator_set_pressure_PSI_in);
                regulator_set_pressure_PSI_in_comb(:,end+1 : end+numEntries) = regulator_set_pressure_PSI_in;
            case 2
                numEntries = length(gear_ratio_in);
                gear_ratio_in_comb(:,end+1 : end+numEntries) = gear_ratio_in;
        end
        powerMatrix_comb(:,:,end+1 : end+numEntries) = powerMatrix;
        results_comb(end+1 : end+length(results), :) = results(:,:);
    end
end

% rename vars to original and save
powerMatrix = powerMatrix_comb;
results = results_comb;
filename = [files(1).name(1:end-24), '_combined_', files(1).name(end-22:end)];
switch sweepType
    case 1
        regulator_set_pressure_PSI_in = regulator_set_pressure_PSI_in_comb;
        save(filename, "results", "powerMatrix", "waveHeights", "wavePeriods", "regulator_set_pressure_PSI_in", "PTO_capacity_W", "wecSimInputScript", "runTimeStamp");
    case 2
        gear_ratio_in = gear_ratio_in_comb;
        save(filename, "results", "powerMatrix", "waveHeights", "wavePeriods", "gear_ratio_in", "PTO_capacity_W", "wecSimInputScript", "runTimeStamp");
end

