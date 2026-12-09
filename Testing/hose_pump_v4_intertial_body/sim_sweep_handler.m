clear;clc;

forceRampTime = 10; % set to -1 for 0 ramp up time (step input)
forceAmp = 25;
forceBias = 25;
forceFreqs = linspace(0, 25, 40);

setPressureIn = [5 10 15];

results = [];

for regulator_set_pressure_PSI = setPressureIn
    for forceFreq = forceFreqs
        setup_params
        simOut = sim("hose_pump_v4_inertial_body.slx");

        ACV_energy_J = get(simOut.logsout, 'ACV_energy_J');
        ind = find(ACV_energy_J.Values.Time == power_avg_start_time);
        ACV_avg_power = (ACV_energy_J.Values.Data(end) - ACV_energy_J.Values.Data(ind)) / (ACV_energy_J.Values.Time(end) - power_avg_start_time);

        results(end+1, :) = [regulator_set_pressure_PSI, forceFreq, ACV_avg_power];

    end
end

%% plot
figure(1)
clf
ax11 = subplot(2,1,1);
hold on
%xlabel('Forcing frequency (Hz)')
ylabel('Avg. dissipated power (W)')
powerMat = [];
q = 1;
for regulator_set_pressure_PSI = setPressureIn
    inds = find(results(:,1) == regulator_set_pressure_PSI);
    plot(results(inds, 2)/2/pi, results(inds, 3), 'DisplayName', sprintf('ACV cracking press. = %.0f PSI', regulator_set_pressure_PSI))
    powerMat(:,q) = results(inds, 3);
    q = q+1;
end
set(gca, 'FontSize', 16)
legend()

ax12 = subplot(2,1,2);
hold on
maxPower = max(powerMat, [], 2);
plot(results(inds, 2)/2/pi, (maxPower - powerMat(:,1)) ./ powerMat(:,1) * 100)
%plot(results(inds, 2)/2/pi, (maxPower - powerMat(:,2)) ./ powerMat(:,2) * 100)
%plot(results(inds, 2)/2/pi, (maxPower - powerMat(:,3)) ./ powerMat(:,3) * 100)
ylim([0 150])
xlabel('Forcing frequency (Hz)')
ylabel('Power increase (%)')
set(gca, 'FontSize', 16)
set(gcf, 'Position', [200 200 1000 600])
linkaxes([ax11 ax12], 'x')
xlim([0.5 3])