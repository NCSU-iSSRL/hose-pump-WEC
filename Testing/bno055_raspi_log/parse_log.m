clear; clc;
filename = 'height_140mm_period_1.4s_005.txt';

if ~exist(['mat\', filename, '.mat'], "file")
    fid = fopen(filename);
    out = struct('time', [], 'linearAcc', [], 'euler', [], ...
        'flowrate', [], 'pressure', [], 'current', [], 'power', [], ...
        'smallBatVoltage', []);
    
    while ~feof(fid)
        str = fgetl(fid);
        strs = strsplit(str, {':'});
        
        switch strs{1}
            case 'Time'
                strs2 = strsplit(str, {':', ' '});
                nums = str2double(strs2);
                nums(isnan(nums)) = [];
                out.time(end+1, 1) = nums/1000;
    
            case 'Lin. acc. X'
                strs2 = strsplit(str, {':', ' '});
                nums = str2double(strs2);
                nums(isnan(nums)) = [];
                out.linearAcc(end+1, 1:3) = nums;
    
            case 'Euler X'
                strs2 = strsplit(str, {':', ' '});
                nums = str2double(strs2);
                nums(isnan(nums)) = [];
                out.euler(end+1, 1:3) = nums;
                
            case 'Flowrate'
                strs2 = strsplit(str, {':', ' '});
                nums = str2double(strs2);
                nums(isnan(nums)) = [];
                out.flowrate(end+1, 1) = nums;
    
            case 'Acc. Press.'
                strs2 = strsplit(str, {':', ' '});
                nums = str2double(strs2);
                nums(isnan(nums)) = [];
                out.pressure(end+1, 1) = nums;
    
            case 'Current'
                strs2 = strsplit(str, {':', ' '});
                nums = str2double(strs2);
                nums(isnan(nums)) = [];
                out.current(end+1, 1) = nums;
    
            case 'Power'
                strs2 = strsplit(str, {':', ' '});
                nums = str2double(strs2);
                nums(isnan(nums)) = [];
                out.power(end+1, 1) = nums;
    
            case 'AIN0'
                strs2 = strsplit(str, {':', ' '});
                nums = str2double(strs2);
                nums(isnan(nums)) = [];
                out.smallBatVoltage(end+1, 1) = nums;
        end
    end
    
    fclose(fid);
    
    save(['mat\', filename, '.mat'], 'out', '-v7.3');
else
    load(['mat\', filename, '.mat'])
end
%%
figure(1)
clf
hold on
grid on
movMeanN = 5;
plot(out.time, movmean(out.linearAcc(:,1), movMeanN), 'DisplayName', 'Linear acc. X')
plot(out.time, movmean(out.linearAcc(:,2), movMeanN), 'DisplayName', 'Linear acc. Y')
plot(out.time, movmean(out.linearAcc(:,3), movMeanN), 'DisplayName', 'Linear acc. Z')
xlabel('Time (s)')
ylabel('Acceleration (m/s2)')
legend()

figure(2)
clf
hold on
grid on
plot(out.time, movmean(out.euler(:,1), movMeanN), 'DisplayName', 'Euler X')
plot(out.time, movmean(out.euler(:,2), movMeanN), 'DisplayName', 'Euler Y')
plot(out.time, movmean(out.euler(:,3), movMeanN), 'DisplayName', 'Euler Z')
xlabel('Time (s)')
ylabel('Body orientation angles (deg)')
legend()

figure(3)
clf
hold on
grid on
plot(out.time, movmean(out.pressure, movMeanN))
xlabel('Time (s)')
ylabel('Accumulator pressure (PSI)')

figure(4)
clf
hold on
grid on
plot(out.time, movmean(out.power, movMeanN))
xlabel('Time (s)')
ylabel('Power (mW)')

figure(5)
clf
hold on
grid on
plot(out.time, movmean(out.smallBatVoltage, movMeanN))
xlabel('Time (s)')
ylabel('Small batt. voltage (V)')

energy_in = sum(out.power(2:end) .* diff(out.time)); % mJ, energy into battery