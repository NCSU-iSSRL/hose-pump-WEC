clear;clc;
dataFile = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2024-09-23\free_response_p2.mat';
load(dataFile)

acc_ENU = get(data, "linAcc_ENU");
acc_ENU.Values.Data = reshape(acc_ENU.Values.Data, [3, length(acc_ENU.Values.Time)])';
figure(1)
clf
hold on
grid on
plot(acc_ENU.Values.Time, acc_ENU.Values.Data(:,3))
xlabel('Time (s)')
ylabel('Vertical acc. (m/s2)')

acc_UP_filt = movmean(acc_ENU.Values.Data(:,3), 10);
plot(acc_ENU.Values.Time, acc_UP_filt, 'r')
legend('Original', 'Mov-mean smoothing')

figure(2)
clf
hold on
grid on
plot(acc_ENU.Values.Time, acc_UP_filt, 'r')
xlabel('Time (s)')
ylabel('Vertical acc. (smoothed) (m/s2)')

inds = acc_ENU.Values.Time > 300 & acc_ENU.Values.Time < 400;
offSet1 = mean(acc_UP_filt(inds));
inds = acc_ENU.Values.Time > 700 & acc_ENU.Values.Time < 800;
offSet2 = mean(acc_UP_filt(inds));

%% 
% log decrement
startingVals = [0.450 0.451 0.486 0.509 0.507]; % probed starting values from decay plot
startingVals(1:3) = startingVals(1:3) - offSet1;
startingVals(4:5) = startingVals(4:5) - offSet2;
endingVals = [0.216 0.232 0.222 0.188 0.185]; % probed ending values from decay plot
endingVals(1:3) = endingVals(1:3) - offSet1;
endingVals(4:5) = endingVals(4:5) - offSet2;
n = [4 4 4 4 4]; % number of periods for each sample
delta = 1./n .* log(startingVals./endingVals);
zeta = delta ./ sqrt(4*pi^2 + delta.^2);

simStartVal = 0.331;
simEndVal = 0.078;
nSim = 2;
deltaSim = 1/nSim * log(simStartVal/simEndVal);
zetaSim = deltaSim / sqrt(4*pi^2 + deltaSim^2)

%% log fit
figure(3)
clf
hold on
grid on
plot(acc_ENU.Values.Time, acc_UP_filt)
xlabel('Time (s)')
ylabel('Vertical acc. (smoothed) (m/s2)')

windowSize = 1; % s
window = [0 windowSize];
maxInds = [];

while window(2) <= acc_ENU.Values.Time(end)
    searchInds = acc_ENU.Values.Time > window(1) & acc_ENU.Values.Time < window(2);
    [~, maxInd] = max(acc_UP_filt(searchInds));
    startInd = find(searchInds);
    startInd = startInd(1) - 1;
    maxInds(end+1, 1) = maxInd + startInd;

    window = window + windowSize/4;
    searchInds = acc_ENU.Values.Time > window(1) & acc_ENU.Values.Time < window(2);
    [~, maxInd] = max(acc_UP_filt(searchInds));
    startInd = find(searchInds);
    startInd = startInd(1) - 1;
    maxInds(end, 2) = maxInd + startInd;

    window = window + windowSize/4;
end

% any time the maxInds agree along a row corresponds to a local maximum
maxInds(maxInds(:,1) ~= maxInds(:,2), :) = [];
maxInds = maxInds(:,1); % both cols are now the same
acc_UP_filt_adj = acc_UP_filt - movmean(acc_ENU.Values.Data(:,3), 1000);
plot(acc_ENU.Values.Time, acc_UP_filt_adj)
maxInds(acc_UP_filt_adj(maxInds) < 0.05, :) = [];
plot(acc_ENU.Values.Time(maxInds), acc_UP_filt_adj(maxInds), 'ro')