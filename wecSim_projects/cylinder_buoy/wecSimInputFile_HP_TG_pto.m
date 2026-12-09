%% Simulation Data
simu = simulationClass();                       % Initialize simulationClass
simu.simMechanicsFile = 'cylinder_buoy_1D_HP_TG_sim.slx';              % Simulink Model File
simu.mode = 'normal';                   % Specify Simulation Mode ('normal','accelerator','rapid-accelerator')
if ~exist("simSweep", "var")
    simSweep = 0;
end
if ~simSweep
    simu.explorer = 'off';                   % Turn SimMechanics Explorer (on/off)
    simu.endTime = 300;                               % Simulation End Time [s]
    a = 1;
else
    simu.explorer = 'off';                   % Turn SimMechanics Explorer (on/off)
    simu.endTime = 60;                               % Simulation End Time [s]
end
simu.startTime = 0;                             % Simulation Start Time [s]
simu.rampTime = 90;                         	% Wave Ramp Time [s]
simu.dt = 0.005;                                  % Simulation time-step [s]
simu.domainSize = 2;
simu.solver = 'ode1be'; % ode1be hose-pump flowrate values match closest to experiment (ode4 also matches with very small simu.dt), integrator errors with obe1be
%simu.solver = 'ode4'; % noisy signal in ACV with ode4
simu.saveWorkspace = 0;
simu.cicEndTime = 4;

toWorkspaceSignalDecimation = 10;

%% Wave Information  
% Regular Waves 
waves = waveClass("regularCIC");                   % Initialize waveClass
%waves.spectrumType = 'PM';
if ~simSweep
    waves.height = 1;                                  % Wave Height [m]
    waves.period = 4.5;                                    % Wave Period [s]
    charLength = 1.38; % characteristic length for wave pow eqn, lower cylinder diameter
    wavePower = 1000*9.81^2/64/pi * waves.height^2 * waves.period * charLength;
    % waves.marker.location = linspace(-3, 3, 30)';
    % waves.marker.location(:,2) = 0;
    
else
    waves.height = waveHeight;
    waves.period = wavePeriod;
end

%% Body Data
% Float
% Note: Body origin is at CG location set in AQWA
%%% 8m tall buoy
body(1) = bodyClass('hydroData/cylinder_buoy.h5');        % Initialize bodyClass for Float, rev1 = plunger revision
body(1).geometryFile = 'geometry/cylinder_buoy.stl';    % Geometry File
%body(1) = bodyClass('hydroData/cylinder_buoy_rev1.h5');        % Initialize bodyClass for Float, rev1 = plunger revision
%body(1).geometryFile = 'geometry/cylinder_buoy_rev1.stl';    % Geometry File

body(1).mass = 9455;
body(1).inertia = [55143 55143 2250];  % Moment of Inertia [kg*m^2]   
body(1).initial.displacement = [0 0 -1.5];
%body(1).nonlinearHydro = 2;
%%%

%%% 3m tall buoy, wn ~= 3.25 sec
% body(1) = bodyClass('hydroData/cylinder_buoy_3sec_wn.h5');        % Initialize bodyClass for Float, rev1 = plunger revision
% body(1).geometryFile = 'geometry/cylinder_buoy_3sec_wn.stl';    % Geometry File
% 
% body(1).mass = 2833;
% body(1).inertia = [16522 16522 674];  % Moment of Inertia [kg*m^2]   
% body(1).initial.displacement = [0 0 -1.25];
% %body(1).nonlinearHydro = 2;
%%%

%body.quadDrag.area = [0.0771 0.0771 pi/4*(0.305^2) 0 0.041 0] * 3.2808399^2;
body.quadDrag.area = [0 0 pi * (1.27/2)^2 0 0 0];
body.quadDrag.cd = [0 0 0.1 0 0 0];

%% Hose pump parameters
%HP_max_stretch = 3.8583/100;
HP_unstretched_length = 8; % m, 2026-05-28 value = 10
HP_unstretched_radius = 0.2; % m, 2026-05-28 value = 0.06
HP_unstretched_fiber_angle = 0.94;%0.85; % rad, 2026-05-28 value = 0.85, try 54 deg
R_inlet = 0.02; % m, inlet tube radius
mu = 0.001; %Pa*s
L_inlet = 0.1; %m, inlet tube length
HP_bladder_elastic_modulus = 2e6; 
HP_unstretched_wall_thickness = 0.006; % m
HP_flowrate_damping_coefficient = 0; % N/(m3/s)
numHPs = 1;

load("HP_bias_pressure_val.mat"); % (workaround for PCT runs)
% HP_bias_pressure_Pa = 6894.7 * 10;
if HP_bias_pressure_Pa == -1
    use_static_bias_press = 0;
    bias_press_static = 0;
    simu.endTime = 4800; % max allowable runtime for sims that seek out best bias pressure, they usually converge before this time
else
    use_static_bias_press = 1;
    bias_press_static = HP_bias_pressure_Pa;
end

% NeuMotors 3805/18/522
kV = 522; % RPM/V
kT = 0.0183; % Nm/A
Rm = 0.261; % Ohm

% NeuMotors 2515 I/3.25D/339
% kV = 339; % RPM/V
% kT = 0.028225; % Nm/A
% Rm = 0.013; % Ohm

use_static_RL = 1;
R_load_static = 10; % 0.8375; % Ohm, 2026-05-28 value = 2
gen_eta = 1; % generator efficiency, <=1
turbine_D = 1 / (5*1.5 * 1000); % 1 / (rev/L * L/m3) --> m3/rev, 2026-05-28 value = 1 / (5 * 1000)

PTO_capacity_W = 2e5;

% if ~simSweep
%     turbine_gear_ratio = 4;
%     ptoEnabled = 1;
% else % set G or reg. setting from sweep script
% end

ptoEnabled = 1;
load("turbine_gear_ratio_val.mat"); % loads turbine_gear_ratio (workaround for PCT runs)

if turbine_gear_ratio == -1 
    use_static_G = 0;
    G_static = 0;
    simu.endTime = 9600; % max allowable runtime for sims that seek out best G, they usually converge before this time
else
    use_static_G = 1;
    G_static = turbine_gear_ratio;
end
power_avg_start_time = simu.rampTime; 

%% PTO and Constraint Parameters
% rotational joint at reaction plate
constraint(1) = constraintClass('Constraint1'); % Initialize constraintClass for Constraint1
%constraint(1).location = [0 0 -1];

% bridle at bottom of buoy
constraint(2) = constraintClass('Constraint2'); % Initialize constraintClass for Constraint1
constraint(2).location = [0 0 -6.21] + body.initial.displacement;  % Constraint Location [m]

constraint(1).location = constraint(2).location + [0 0 -6];

% Translational PTO
pto(1) = ptoClass('PTO1');                      % Initialize ptoClass for PTO1
pto(1).stiffness = 0;%534;                                   % PTO Stiffness [N/m]
pto(1).damping = 30;                             % PTO Damping [N/(m/s)]
%pto(1).location = [0 0 -0.1341-0.1] + body.initial.displacement;       % PTO Location [m]
pto(1).location = constraint(1).location;
%pto(1).hardStops.upperLimitSpecify = 'on';
%pto(1).hardStops.upperLimitBound = 0.05;
%pto(1).initial.displacement = [0 0 HP_unstretched_length];
%pto(1).hardStops.upperLimitBound = 0.1;%0.95*(HP_max_stretch);

cable(1) = cableClass('Cable1', 'pto(1)',  'constraint(2)');
cable(1).stiffness = 100000;
cable(1).damping = 100;
cable(1).cableLength = norm(constraint(2).location - constraint(1).location);