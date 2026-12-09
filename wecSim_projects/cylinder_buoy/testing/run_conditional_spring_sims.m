clear;clc;

% vel_cutIn = 0; % cut-in velocity for conditional springs (enabled when
%    xDot > v_cutIn) (set to -inf for always enabled)

results = [];
figure(2)
clf
hold on
set(gca, 'FontSize', 16)
xlabel('Num. additional springs, N')
ylabel('Resonant freq. (Hz)')
for vel_cutIn = [-inf 0]
    for numCondSprings = 0:10
        out = sim("conditional_enabled_spring_testing.slx");
        
        x = get(out.logsout, "x");
        freq_Hz = get(out.logsout, "freq_Hz");
        
        x.Values.Data(out.tout < 120) = 0;
        
        [~, maxInd] = max(abs(x.Values.Data));
        resonantFreq = freq_Hz.Values.Data(maxInd);
    
        results(end+1, :) = [numCondSprings, vel_cutIn, resonantFreq];
    end
    inds = results(:,2) == vel_cutIn;
    plot(results(inds,1), results(inds,3), 'o--')
end

%inds = find(results(:,2) == -inf);
%plot(results(inds,1), results(inds(1),3) .* sqrt(results(inds,1)+1), 'ro')
legend('Added springs always enabled', 'Conditional springs')

% figure(1)
% clf
% x.Values.plot
% hold on
% plot(out.tout(maxInd), x.Values.Data(maxInd), 'ro')

