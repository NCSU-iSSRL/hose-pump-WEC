clear; clc;
filename = 'teensy_USB_log_050.txt';

if ~exist(['mat\', filename, '.mat'], "file")
    fid = fopen(filename);
    % out = struct('time', [], 'linearAcc', [], 'euler', [], ...
    %     'flowrate', [], 'pressure', [], 'current', [], 'power', [], ...
    %     'smallBatVoltage', []);

    out = [];
    
    while ~feof(fid)
        str = fgetl(fid);
        strs = strsplit(str, {','});
        
        if ~isnan(str2double(strs{1}))
            out(end+1, :) = str2double(strs);
        end
    end
    
    fclose(fid);
    
    save(['mat\', filename, '.mat'], 'out', '-v7.3');
else
    load(['mat\', filename, '.mat'])
end
%%
% figure(1)
% clf
% hold on
% grid on
movMeanN = 5;
% plot(out.time, movmean(out.linearAcc(:,1), movMeanN), 'DisplayName', 'Linear acc. X')
% plot(out.time, movmean(out.linearAcc(:,2), movMeanN), 'DisplayName', 'Linear acc. Y')
% plot(out.time, movmean(out.linearAcc(:,3), movMeanN), 'DisplayName', 'Linear acc. Z')
% xlabel('Time (s)')
% ylabel('Acceleration (m/s2)')
% legend()
% 
% figure(2)
% clf
% hold on
% grid on
% plot(out.time, movmean(out.euler(:,1), movMeanN), 'DisplayName', 'Euler X')
% plot(out.time, movmean(out.euler(:,2), movMeanN), 'DisplayName', 'Euler Y')
% plot(out.time, movmean(out.euler(:,3), movMeanN), 'DisplayName', 'Euler Z')
% xlabel('Time (s)')
% ylabel('Body orientation angles (deg)')
% legend()
% 
% figure(3)
% clf
% hold on
% grid on
% plot(out.time, movmean(out.pressure, movMeanN))
% xlabel('Time (s)')
% ylabel('Accumulator pressure (PSI)')
% 
% figure(4)
% clf
% hold on
% grid on
% plot(out.time, movmean(out.power, movMeanN))
% xlabel('Time (s)')
% ylabel('Power (mW)')
% 
% figure(5)
% clf
% hold on
% grid on
% plot(out.time, movmean(out.smallBatVoltage, movMeanN))
% xlabel('Time (s)')
% ylabel('Small batt. voltage (V)')
% 
% energy_in = sum(out.power(2:end) .* diff(out.time)); % mJ, energy into battery

figure(1)
clf 
hold on
grid on
plot(out(:,1)/1000, out(:,7))
xlabel('Time (s)')
ylabel('Small batt. voltage (V)')

figure(2)
clf 
hold on
grid on
plot(out(:,1)/1000, out(:,12))
xlabel('Time (s)')
ylabel('Turbine voltage (V)')

figure(3)
clf
hold on
grid on
plot(out(:,1)/1000, movmean(out(:,13), movMeanN))
xlabel('Time (s)')
ylabel('Accumulator pressure (PSI)')

figure(4)
clf
hold on
grid on
plot(out(:,1)/1000, movmean(out(:,6), movMeanN))
plot(out(:,1)/1000, movmean(out(:,6), 50*60))
legend('Instant.', '60-sec moving mean')
xlabel('Time (s)')
ylabel('Power (mW)')

energy_in = sum(out(2:end,6) .* diff(out(:,1) ./ 1000)); % mJ