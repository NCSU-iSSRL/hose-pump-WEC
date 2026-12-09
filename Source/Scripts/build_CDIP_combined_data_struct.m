% script for parsing all CDIP data files, selecting wave height and period
% traces, and adding to a combined structure for quicker historical sims
clear;clc;

historicalDataFiles = dir("E:\CDIP_buoy_data\*.nc");
numFiles = length(historicalDataFiles);
CDIP_combined_data = cell(numFiles, 1);

for q = 1:numFiles
    historicalDataFile = [historicalDataFiles(q).folder, '\', historicalDataFiles(q).name];
    time = ncread(historicalDataFile, 'waveTime'); % seconds since epoch
    time_dt = datetime(time, 'ConvertFrom', 'epochtime');
    sigWaveHeight = ncread(historicalDataFile, 'waveHs'); % m
    waveAvgPeriod = ncread(historicalDataFile, 'waveTa'); % s
    CDIP_ID = strsplit(historicalDataFiles(q).name, 'p1_');
    CDIP_ID = str2double(CDIP_ID{1});

    CDIP_combined_data{q}.time_dt = time_dt;
    CDIP_combined_data{q}.sigWaveHeight = sigWaveHeight;
    CDIP_combined_data{q}.waveAvgPeriod = waveAvgPeriod;
    CDIP_combined_data{q}.CDIP_ID = CDIP_ID;
end