% start in parent folder of testing data
clear;clc;
files = dir('**\*.mat');

for fileQ = 1:length(files)
    filename = [files(fileQ).folder, '\', files(fileQ).name];
    load(filename);
    accENU = get(data, 'linAcc_ENU');

    accENU_adj = accENU;
    for q = 1:3
        accENU_adj.Values.Data(q,:,:) = accENU_adj.Values.Data(q,:,:) - mean(accENU_adj.Values.Data(q,:,1:500)); % adjust by -1*mean of first 5 sec of data
    end

    accENU_adj.Values.Name = 'accENU_adj'; % rename timeseries

    [~, idx] = find(data, "Name", "accENU_adj"); % will find indices of accENU_adj signal if it already exists
    if isempty(idx)
        data = addElement(data, accENU_adj, "accENU_adj");
    else
        data = setElement(data, idx, accENU_adj, "accENU_adj");
    end
    
    save(filename, "data", "expStartTime")

    clear data
end