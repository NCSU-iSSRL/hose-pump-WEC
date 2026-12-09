% start in parent folder of testing data
clear;clc;
files = dir('*.mat');

for fileQ = 1:length(files)
    nextFile = 0;
    filename = [files(fileQ).folder, '\', files(fileQ).name];
    load(filename);
    accENU = get(data, 'linAcc_ENU');
    pressure = get(data, 'pressure');
    pressureOffset = -1*mean(pressure.Values.Data(1:500)); % psi, first 5 sec of data

    while ~nextFile 
        figure(1)
        clf
        len = length(accENU.Values.Data(3,1,:));

        xlims = [0 60; 80 85];

        for q = [1 2]
            ax1 = subplot(2,2,q);
            %plot(accENU.Values.Time, reshape(accENU.Values.Data(3,1,:), [len, 1]))
            pressure_adj = pressure;
            pressure_adj.Values.Data = pressure_adj.Values.Data + pressureOffset;
            plot(pressure_adj.Values.Time, pressure_adj.Values.Data)
            grid on
            hold on
            axis manual
            sgtitle(files(fileQ).name, 'Interpreter','none')
            
            plot(expStartTime*[1 1], [-1000 1000], 'r', 'LineWidth', 2)
            plot((expStartTime+90)*[1 1], [-1000 1000], 'g', 'LineWidth', 2)
            plot([pressure.Values.Time(1), pressure.Values.Time(end)], [0 0], 'k--', 'LineWidth', 0.5)
            xlabel('Time (s)')
            ylabel('Pressure (PSI)')
    
            ax2 = subplot(2,2,q+2);
            plot(pressure.Values.Time(2:end), movmean(diff(pressure.Values.Data)./diff(pressure.Values.Time), 3))
            hold on
            plot([pressure.Values.Time(2), pressure.Values.Time(end)], [0 0], 'k--')
            xlabel('Time (s)')
            ylabel('Pressure rate of change (PSI/sec)')
    
            linkaxes([ax1 ax2], 'x')

            xlim(xlims(q, :))
        end

        nextFile = input('Save and continue to next file? (0 = no, 1 = yes) ');

        if nextFile ~= 1 || isempty(nextFile)
            fprintf('Current pressure offset: %.2f PSI\n', pressureOffset)
            pressureOffset = input('Enter new pressure offset in PSI: ');
        end
    end

    clear accENU len

    pressure_adj.Values.Name = 'pressure_adj'; % rename timeseries

    [~, idx] = find(data, "Name", "pressure_adj"); % will find indices of pressure_adj signal if it already exists
    if isempty(idx)
        data = addElement(data, pressure_adj, "pressure_adj");
    else
        data = setElement(data, idx, pressure_adj, "pressure_adj");
    end
    
    save(filename, "data", "expStartTime")

    clear data
end