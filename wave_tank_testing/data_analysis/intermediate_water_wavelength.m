clear;clc;

periods = 0.9:0.1:6;
waveHeight = 0.1;
waterDepth = 1.33; % m

syms lambda k

results = []; % [period, waveLength (full eqn.), waveLength (deep water assumption), wave number, phase velocity, group velocity]
% below equations from table at: https://en.wikipedia.org/wiki/Dispersion_(water_waves)#Dispersion_relation
% equations derived from Airy (linear) wave theory; assumes inviscid, incompressible, and irrotational fluid
for T = periods
    eq1 = (2*pi/T)^2 == 2*pi*9.81/lambda * tanh(2*pi*waterDepth/lambda); % this equation holds for all water depths (deep, intermed, shallow)
    sol = vpasolve(eq1); % vpasolve will find +/-lambda, the eq. solves identically for pos or neg values of lambda
    waveLength_num = abs(sol);
    waveLength_deepWater = 9.81/2/pi * T^2;
    
    % find wave number, k, using wave dispersion relation
    eq2 = sqrt(9.81*k*tanh(k*waterDepth)) == sqrt(2*pi*9.81/waveLength_num * tanh(2*pi*waterDepth/waveLength_num));
    waveNum = abs(vpasolve(eq2));
    
    % solve phase and group vel.
    %phaseVel = sqrt(9.81/waveNum * tanh(waveNum * waterDepth));
    %groupVel = 1/2 * phaseVel * (1 + 2*waveNum*waterDepth / sinh(2*waveNum*waterDepth));

    phaseVel = sqrt(9.81 * waveLength_num / 2 / pi * tanh(2 * pi * waterDepth / waveLength_num));
    groupVel = 1/2 * phaseVel * (1 + 4 * pi * waterDepth / waveLength_num / sinh(4 * pi * waterDepth / waveLength_num));

    % solve power
    E = 1/16 * 1000 * 9.81 * waveHeight^2;
    interPower = E * groupVel;
    deepPower = 1000 * 9.81^2 / 64 / pi * waveHeight^2 * T;
    shallowPower = E * sqrt(9.81 * waterDepth);

    % breaking wave power - handbook of coastal engineering
    Cb = 8.02 * sqrt(waveHeight);
    breakingPower = 1000 * 9.81 / 16 * waveHeight^2 * Cb;

    results(end+1,:) = [T, waveLength_num, waveLength_deepWater, waveNum, phaseVel, groupVel, shallowPower, interPower, deepPower, breakingPower];
end

figure(1)
clf
plot(periods, results(:,7))
hold on
plot(periods, results(:,8))
plot(periods, results(:,9))
xlabel('Wave period (s)')
ylabel('Available power (W/m)')
legend('Shallow', 'Interm.', 'Deep')