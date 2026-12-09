% start in parent folder of testing data
clear;clc;
files = dir('*.mat');

for fileQ = 1:length(files)
    nextFile = 0;
    filename = [files(fileQ).folder, '\', files(fileQ).name]
    load(filename);
    accENU = get(data, 'linAcc_ENU');
    pressure = get(data, 'pressure');
    expStartTime = 60;

    while ~nextFile 
        figure(1)
        clf
        len = length(accENU.Values.Data(3,1,:));
        %plot(accENU.Values.Time, reshape(accENU.Values.Data(3,1,:), [len, 1]))
        plot(pressure.Values.Time, pressure.Values.Data)
        grid on
        hold on
        axis manual
        title(files(fileQ).name, 'Interpreter','none')
        
        plot(expStartTime*[1 1], [-1000 1000], 'r', 'LineWidth', 2)
        plot((expStartTime+90)*[1 1], [-1000 1000], 'g', 'LineWidth', 2)

        nextFile = input('Save and continue to next file? (0 = no, 1 = yes) ');

        if ~nextFile
            expStartTime = input('Enter new experiment start time: ');
        end
    end

    clear accENU len

    save(filename, "data", "expStartTime")

    clear data
end