% start in parent folder of testing data
% script is used to clean up 'data' datasets where multiple copies of the
%   pressure_adj signal was accidentally added
clear;clc;
files = dir('**\*.mat');

for fileQ = 1:length(files)
    nextFile = 0;
    filename = [files(fileQ).folder, '\', files(fileQ).name];
    load(filename);

    [~, idx] = find(data, "Name", "pressure_adj"); % will find indices of pressure_adj signal if it already exists
    if length(idx) > 1 % remove extra pressure_adj signals (all except the final (most recently added) one)
        for q = length(idx) - 1 : -1 : 1
            data = removeElement(data, idx(q));
        end
    else % do nothing
    end
    
    data{idx(end)}.Values.Name = 'pressure_adj';
    save(filename, "data", "expStartTime")
    clear data expStartTime
end