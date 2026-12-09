clear;clc;

parentFolder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\waveGauge\';

sumPowerResults = [];
figure(11)
clf
for q = 1:4
    subplot(2,2,q)
    hold on
    xlabel('Period (s)')
    ylabel('Sum power per unit crest (W/m)')
    title(sprintf('Sensor %d', q))

    plot(0.9:0.1:1.7, 1000*9.81^2/64/pi * 0.1^2 .* [0.9:0.1:1.7], 'DisplayName', 'Expected (H = 0.1m)');
    %legend
end

for reg = [1 3 5 7 10]
    regFolder = sprintf('reg_%02.0f\\', reg);
    
    for period = 0.9:0.1:1.7
        file = sprintf('wavePeriod-s_%01.1f_*.txt', period);
        filename = [parentFolder, regFolder, file];
        
        plotSelect = 0;
        [sumPower, constPeriods, constAmps] = func_estimate_wave_power(filename, 120, plotSelect);

        sumPowerResults(end+1,:) = [reg, period, sumPower];
    end

    figure(11)
    inds = sumPowerResults(:,1) == reg;
    for q = 1:4
        subplot(2,2,q)
        plot(sumPowerResults(inds, 2), sumPowerResults(inds, 2+q), '*--', 'DisplayName', sprintf('Regulator = %.0f PSI', reg))
        ylim([4 24])
    end
end

figure(11)
subplot(2,2,1)
legend('Location','northwest')