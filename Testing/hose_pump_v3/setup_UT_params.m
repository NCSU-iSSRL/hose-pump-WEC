clear;clc;

% for C:\Users\cmmcguir\OneDrive - North Carolina State
% University\iSSRL\Research\variable-stiffness-WEC\Source\Libraries\Units\hose_pump_unit_v3.slx

hose_pump_max_stretch = 3.8583/100;
HP_unstretched_length = 29/100;
HP_unstretched_radius = 2.95/2/100; 
L0 = hose_pump_max_stretch + HP_unstretched_length;
fiber_angle_alpha_unstr = 48.5*pi/180; %54.7356  
fiber_angle_alpha = acos(L0 * cos(fiber_angle_alpha_unstr) / HP_unstretched_length);
HP_stretched_radius = HP_unstretched_radius * sin(fiber_angle_alpha) / sin(fiber_angle_alpha_unstr);
% Patm = 101325; %Pa
Rt = 0.14/100; %0.32/100; %cm--m, wall radial thickness
mu = 0.001; %Pa*s
Lt = 150/100; %cm--m
% t = linspace(0,42,10000);
HP_spring_stiffness = 1170.8; %N/m  1219

regulator_set_pressure_PSI = 30; % Pressure regulator setting

simu.dt = 0.01;  