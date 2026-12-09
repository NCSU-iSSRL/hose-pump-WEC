clear;clc;
dataFolder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2024-10-09\mat';
dataFiles = dir([dataFolder, '\*.mat']);
testMatrix = nan(length(dataFiles), 5); % [buoyType (1=P1, 2=PAM), waveHeight, wavePeriod, hoseLength, regulatorSetting]

for q = 1:length(dataFiles)
    split_filename = strsplit(dataFiles(q).name(1:end-4), {'_'});
    
    if split_filename{2} == "P2"
        testMatrix(q,1) = 1;
    elseif split_filename{2} == "PAM"
        testMatrix(q,1) = 2;
    else
        testMatrix(q,1) = nan;
    end

    testMatrix(q,2) = str2double(split_filename{4}); % wave height (m)
    testMatrix(q,3) = str2double(split_filename{6}); % wave period (s)
    testMatrix(q,4) = str2double(split_filename{8}); % hose pump length (in)
    testMatrix(q,5) = str2double(split_filename{10}); % regulator setting (PSI)
end

%%% cases to plot
desiredBuoy = 1;
desiredHeight = 0.08;
desiredPeriod = [0.75 1 1.25 1.5 1.75 2];
desiredHoseLength = 15;
desiredRegulatorSetting = [0 8 12 14 16];

caseInds = find(ismember(testMatrix(:,1), desiredBuoy) & ismember(testMatrix(:,2), desiredHeight) & ...
    ismember(testMatrix(:,3), desiredPeriod) & ismember(testMatrix(:,4), desiredHoseLength) & ...
    ismember(testMatrix(:,5), desiredRegulatorSetting));

%%% plot
% figure(1)
% clf
% xlabel('Time (s)')
% ylabel('Acceleration (m/s^2)')
% grid on
% hold on
% legend('Interpreter','none')

figure(2)
clf
ax21 = subplot(3,1,1);
xlabel('Time (s)')
ylabel('Pressure (PSI)')
grid on
hold on
legend('Interpreter','none')

ax22 = subplot(3,1,2);
xlabel('Time (s)')
ylabel('Flow rate (L/s)')
grid on
hold on

ax23 = subplot(3,1,3);
xlabel('Time (s)')
ylabel('Mechanical power (W)')
grid on
hold on

figure(3)
clf
ax31 = subplot(3,1,1);
xlabel('Time (s)')
ylabel('Acceleration X (m/s)')
grid on
hold on
legend('Interpreter','none')

ax32 = subplot(3,1,2);
xlabel('Time (s)')
ylabel('Acceleration Y (m/s)')
grid on
hold on

ax33 = subplot(3,1,3);
xlabel('Time (s)')
ylabel('Acceleration Z (m/s)')
grid on
hold on

figure(4)
clf
ax41 = subplot(3,1,1);
xlabel('Time (s)')
ylabel('Pitch (deg)')
grid on
hold on
legend('Interpreter','none')

ax42 = subplot(3,1,2);
xlabel('Time (s)')
ylabel('Roll (deg)')
grid on
hold on

ax43 = subplot(3,1,3);
xlabel('Time (s)')
ylabel('Yaw (deg)')
grid on
hold on

for q = 1:length(caseInds)
    data = load([dataFolder, '\', dataFiles(caseInds(q)).name]); % load data file for given case
    expStartTime = data.expStartTime;
    data = data.data; % :)

    % linear acceleration
    linAcc_ENU = get(data, 'linAcc_ENU');
    linAcc_ENU.Values.Data(abs(linAcc_ENU.Values.Data) > 5) = nan;
    linAcc_up = reshape(linAcc_ENU.Values.Data(3,1,:), [], 1);
    linAcc_up = linAcc_up - mean(linAcc_up(1:1000)); % zero about mean of first 10 seconds of data
    % figure(1)
    % plot(linAcc_ENU.Values.Time, linAcc_up, 'DisplayName', dataFiles(caseInds(q)).name); %sprintf('Case %d', caseInds(q)));

    % Wave tank (Y axis) is oriented facing 308 degrees NW.
    % Need to rotate East axis so that it aligns with wave tank X axis
    % (308+90 degrees).
    % Also means rotating such that North aligns with wave tank front
    % direction (308 degrees).
    % So, rotate about Z axis by (360-308) degrees
    waveTankOrientationAngle = 308; % degrees, compass orientation of wave tank
    linAcc_ENU_reshaped = reshape(linAcc_ENU.Values.Data(:,:,:), 3, [])';
    linAcc_waveTankAxes = linAcc_ENU_reshaped*rotz(360-waveTankOrientationAngle);
    figure(3)
    subplot(3,1,1)
    plot(linAcc_ENU.Values.Time, linAcc_waveTankAxes(:,1), 'DisplayName', dataFiles(caseInds(q)).name)

    subplot(3,1,2)
    plot(linAcc_ENU.Values.Time, linAcc_waveTankAxes(:,2))

    subplot(3,1,3)
    plot(linAcc_ENU.Values.Time, linAcc_waveTankAxes(:,3))

    % flow rate, pressure, mechanical power
    flowrate = get(data, 'liter_per_sec');
    liters_exp = get(data, 'liters_exp');
    pressure = get(data, 'pressure');  % PSI
    pressure.Values.Data(pressure.Values.Data < -10) = 0;
    %pressure.Values.Data = pressure.Values.Data - mean(pressure.Values.Data(1:1000));
    figure(2)
    subplot(3,1,1)
    plot(pressure.Values.Time, pressure.Values.Data, 'DisplayName', dataFiles(caseInds(q)).name);

    subplot(3,1,2)
    plot(flowrate.Values.Time, reshape(flowrate.Values.Data, [], 1))
    yyaxis right
    plot(liters_exp.Values.Time, reshape(liters_exp.Values.Data, [], 1))
    ylabel('Total pump throughput (L)')

    subplot(3,1,3)
    flowrate_m3_per_sec = reshape(flowrate.Values.Data, [], 1)/1000; % L/s -> m3/s
    pressure_Pa = pressure.Values.Data*6894.76; % PSI -> Pa
    mechanical_power_W = flowrate_m3_per_sec.*pressure_Pa;
    plot(flowrate.Values.Time, mechanical_power_W)
    avg_power_W = mean(mechanical_power_W(flowrate.Values.Time > expStartTime & flowrate.Values.Time < expStartTime + 60));
    fprintf('Buoy %d, wave height %.2f m, wave period %.2f s, pump length %.1f in, regulator setting %.1f PSI, Avg. power %.2f mW\n', ...
        testMatrix(caseInds(q), 1), testMatrix(caseInds(q), 2), testMatrix(caseInds(q), 3), testMatrix(caseInds(q), 4), testMatrix(caseInds(q), 5), avg_power_W*1000)

    euler = get(data, 'euler');
    euler_reshaped = reshape(euler.Values.Data(:,:,:), 3, [])';
    euler_waveTankAxes = func_adjust_euler_angles(euler_reshaped, waveTankOrientationAngle); % [pitch, roll, yaw]
    figure(4)
    subplot(3,1,1)
    plot(euler.Values.Time, euler_waveTankAxes(:,1), 'DisplayName', dataFiles(caseInds(q)).name);

    subplot(3,1,2)
    plot(euler.Values.Time, euler_waveTankAxes(:,2), 'DisplayName', dataFiles(caseInds(q)).name);

    subplot(3,1,3)
    plot(euler.Values.Time, euler_waveTankAxes(:,3), 'DisplayName', dataFiles(caseInds(q)).name);
end

linkaxes([ax21 ax22 ax23], 'x');
linkaxes([ax31 ax32 ax33], 'x');
linkaxes([ax41 ax42 ax43], 'x');