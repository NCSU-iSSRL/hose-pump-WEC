% clear;clc;
simu.dt = 0.01;
HP_max_stretch = 3.8583/100;
%HP_unstretched_length = 29/100;
HP_unstretched_length = 0.4064; % 16"
HP_unstretched_radius = 0.0223/2; % 22.3 mm OD 
%HP_unstretched_fiber_angle = 48.5*pi/180; %54.7356  
HP_unstretched_fiber_angle = 52.3*pi/180; % measured from HP
R_inlet = 0.2/100; %0.32/100; %cm--m, inlet tube radius
%R_inlet = 0.003; % inlet tube radius, 1/4" ID
mu = 0.001; %Pa*s
L_inlet = 150/100; %cm--m, inlet tube length
HP_bladder_elastic_modulus = 3e6; %1.2e6; %2.3e6; % value from Kothera text  
HP_unstretched_wall_thickness = 0.002; % m
HP_flowrate_damping_coefficient = 2.4e4; % N/(m3/s)

ACV_disk_radius = 0.007;
ACV_throat_length = 0.005;
ACV_inlet_length = 0.015;
ACV_expansion_factor = 1.02;

% regulator_set_pressure_PSI = 15; % old name, check valve cracking pressure

power_avg_start_time = 30;
PTO_capacity_W = inf;

bodyMass = 10; % kg

% forceRampTime = 10; % set to -1 for 0 ramp up time (step input)
% forceAmp = 50;
% forceBias = 100;
% forceFreq = 2*pi / 3;

% cubic fits - p1*x^3 + p2*x^2 + p3*x + p4; [p1 p2 p3 p4]
switch regulator_set_pressure_PSI
    case 5
    %%% 05 PSI
    ACV_fit_coeffs = [1.088e5, -9030, 378.2, 1.061]*6895; % PSI -> Pa
    
    case 10
    %%% 10 PSI
    ACV_fit_coeffs = [2.577e5, -2.135e4, 679, 5.299]*6895; % PSI -> Pa
    
    case 15
    %%% 15 PSI
    ACV_fit_coeffs = [2.407e5, -2.089e4, 699.9, 10.11]*6895; % PSI -> Pa
end

% simOut = sim("hose_pump_v4_inertial_body.slx");