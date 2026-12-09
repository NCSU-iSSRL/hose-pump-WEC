clear;clc;

% for C:\Users\cmmcguir\OneDrive - North Carolina State
% University\iSSRL\Research\variable-stiffness-WEC\Source\Libraries\Units\hose_pump_unit_v3.slx

hose_pump_max_stretch = 3.8583/100;
HP_unstretched_length = 29/100;
HP_unstretched_radius = 2.95/2/100; 
HP_unstretched_fiber_angle = 48.5*pi/180; %54.7356  
% Patm = 101325; %Pa
R_inlet = 0.14/100; %0.32/100; %cm--m, inlet tube radius
mu = 0.001; %Pa*s
L_inlet = 150/100; %cm--m, inlet tube length
HP_bladder_elastic_modulus = 1.2e6; % Pa
HP_unstretched_wall_thickness = 0.002; % m

regulator_set_pressure_PSI = 1; % Pressure regulator setting

simu.dt = 0.01;  