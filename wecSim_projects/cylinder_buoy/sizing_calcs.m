clear;clc;
% sizing calcs for simple cylindrical buoy
target_mass = 500; % kg
target_nat_period = 5; % sec
target_resting_waterline = 0.5; % fraction of total buoy height

wn = 2*pi/target_nat_period;
k_buoyancy_req = wn^2 * target_mass;
CSA_req = k_buoyancy_req / 1000 / 9.81;
radius_req = sqrt(CSA_req / pi);
subsea_height_req = target_mass / 1000 / CSA_req;
total_height_req = subsea_height_req / target_resting_waterline;
topside_height_req = total_height_req - subsea_height_req;

AR = total_height_req / (2*radius_req); % b^2/S = b/d

%% target AR
clear;clc;

%%% setup equations
syms target_nat_period
syms target_AR
syms target_resting_waterline
syms mass_req_sym

wn = 2*pi/target_nat_period;
k_buoyancy_req = wn^2 * mass_req_sym;
CSA_req = k_buoyancy_req / 1000 / 9.81;
radius_req = sqrt(CSA_req / pi);

total_height_req = target_AR * 2*radius_req; % AR = b^2/s = b^2 / (b*d) = b/d
subsea_height_req = total_height_req * target_resting_waterline;
topside_height_req = total_height_req * (1 - target_resting_waterline);

eq1 = mass_req_sym == 1000 * subsea_height_req * CSA_req;
mass_req_eqn = solve(eq1, mass_req_sym)

%%% constraints
% target_nat_period = 5; % sec
% target_AR = 6; 
% target_resting_waterline = 0.75; % fraction of total buoy height

target_nat_period = 7; % sec
target_AR = 12.8; 
target_resting_waterline = 0.75; % fraction of total buoy height

%%% solve
mass_req = eval(mass_req_eqn(2))

wn = 2*pi/target_nat_period;
k_buoyancy_req = wn^2 * mass_req;
CSA_req = k_buoyancy_req / 1000 / 9.81;
radius_req = sqrt(CSA_req / pi);

total_height_req = target_AR * 2*radius_req; % AR = b^2/s = b^2 / (b*d) = b/d
subsea_height_req = total_height_req * target_resting_waterline;
topside_height_req = total_height_req * (1 - target_resting_waterline);

%% bottom plunger section sizing
clear;clc;
volume = 4.64; % m3, maintain this volume
r1 = 1.38/2; % base radius
angleChamfer = 45; % deg, angle of chamfer/loft from base radius to max radius

targetHeight = 1; % m

syms rMax hFrust hCyl

eq1 = targetHeight == hFrust + hCyl;
eq2 = rMax == r1 + tand(45)*hFrust;
eq3 = volume == (pi * rMax^2 * hCyl) + (1/3 * pi * hFrust * (r1^2 + rMax^2 + r1*rMax));

sol = solve([eq1 eq2 eq3])

%% target wn and cylinder radius
clear;clc;

target_nat_period_in = 1:0.05:8;
target_radius = 1.27 / 2;
target_resting_waterline = 0.75;

results = []; % [target nat period, height req, mass req, AR]

for target_nat_period = target_nat_period_in
    wn = 2*pi/target_nat_period;
    CSA = pi*target_radius^2;
    k_buoyancy_req = CSA * 1000 * 9.81;
    mass_req = k_buoyancy_req / wn^2;
    
    subsea_height_req = mass_req / 1000 / CSA;
    total_height_req = subsea_height_req / target_resting_waterline;
    
    AR = total_height_req / (2*target_radius);

    if rem(target_nat_period, 1) == 0
        callout = 1;
    else
        callout = nan;
    end

    results(end+1,:) = [target_nat_period, total_height_req, mass_req, AR, callout];
end

figure(1)
clf
sgtitle('Cylinder buoy with D = 1.27 m')
figFontSize = 14;
ax11 = subplot(3,1,1);
plot(results(:,1), results(:,2))
hold on
%plot(results(:,1), results(:,2).*results(:,5), 'r*', 'MarkerSize', 10)
ylabel('Required height (m)')
fontsize(figFontSize, "points")

ax12 = subplot(3,1,2);
plot(results(:,1), results(:,3))
hold on
%plot(results(:,1), results(:,3).*results(:,5), 'r*', 'MarkerSize', 10)
ylabel('Required mass (kg)')
fontsize(figFontSize, "points")

ax13 = subplot(3,1,3);
plot(results(:,1), results(:,4))
hold on
%plot(results(:,1), results(:,4).*results(:,5), 'r*', 'MarkerSize', 10)
ylabel('AR')
xlabel('Target natural period (s)')
fontsize(figFontSize, "points")

linkaxes([ax11 ax12 ax13], 'x')

