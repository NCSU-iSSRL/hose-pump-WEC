clear;clc;
% parameters from Olivia's SMASIS paper
l0 = 0.21; % m
alpha0 = 47.5 * pi/180; % deg -> rad
r0 = 0.019; % m

l_min = 0.18; % m
strain = (l0 - l_min)/l0;
r_min = r0 / sin(alpha0) * sqrt(1 - cos(alpha0)^2 * (1-strain)^2);
alpha_min = asin(r_min/r0 * sin(alpha0));


a = 3 / tan(alpha0)^2;
b = 1 / sin(alpha0)^2;

k = 1.2e6 * pi * (0.018^2 - 0.016^2) / 0.18;

cracking_press = 40e3; % Pa
l_pipe = 1.5;
r_pipe = 0.0023;
mu = 0.001;
cv = 0.4;
rho_f = 1000;
Avmax = 0.196/100^2;

%%
t = 0:0.01:20;
x = 0.015 + 0.015*sin(2*pi/4*t - pi/2);
xDot = diff(x)./diff(t);
x(1) = [];
t(1) = [];

Av = 1/2*Avmax;

% SMASIS paper eqns
Fe_intake = 8*pi*mu*l_pipe * (r0/r_pipe)^4 * (3*(x+l_min).^2 / (l0*tan(alpha0))^2 - 1/sin(alpha0)^2) .^2 .*xDot + k.*x;
Fe_output = rho_f * pi^3 * r0^6 / 2 / Av^2 / cv^2 * (3*(x+l_min).^2 / (l0*tan(alpha0))^2 - 1/sin(alpha0)^2) .^3 .*xDot.^2 + k.*x;
Q = pi * r0^2 * (-3*(x+l_min).^2 / (l0*tan(alpha0))^2 + 1/sin(alpha0)^2) .*xDot;
P_intake = Q * 8 * mu * l_pipe / pi / r_pipe^4;
P_intake(Q <= 0) = 0;
P_output = (Q/Av/cv).^2 * rho_f / 2;
P_output(Q > 0) = 0;
F = Fe_intake;
F(Q > 0) = Fe_output(Q > 0);

% Meller paper eqns
l = x + l_min;
epsilon = (l0 - l) / l0;
V_f2mc = pi * r0^2 * l0 * ((1-epsilon)/sin(alpha0)^2 - (1-epsilon).^3 / tan(alpha0)^2);
Q_meller = diff(V_f2mc)./diff(t);
P_intake_meller = Q_meller * 8 * mu * l_pipe / pi / r_pipe^4;
P_intake_meller(Q_meller <= 0) = 0;
P_output_meller = (Q_meller/Av/cv).^2 * rho_f / 2;
P_output_meller(Q_meller > 0) = 0;

% re-derivation for stretching hose-pump (starting from L_min)
l = x + l_min;
epsilon = (l - l_min) / l_min;
V_f2mc_2 = pi * r_min^2 * l_min * ((1+epsilon)/sin(alpha_min)^2 - (1+epsilon).^3 / tan(alpha_min)^2);

figure(2)
clf
plot(t, V_f2mc)
hold on
plot(t(100:end), V_f2mc_2(100:end))

figure(1)
clf
subplot(5,1,1)
plot(t, x)
hold on
plot(t, xDot)
legend('Position (m)', 'Velocity (m/s)')

subplot(5,1,2)
plot(t, Q*100^3)
hold on
plot(t(2:end), Q_meller*100^3)
legend('SMASIS', 'Meller')
ylabel('Flow rate (CC/s)')

subplot(5,1,3)
plot(t, P_output/1000)
hold on
plot(t(2:end), P_output_meller/1000)
legend('SMASIS', 'Meller')
ylabel('Output pressure (kPa)')

subplot(5,1,4)
plot(t, P_intake/1000)
hold on
plot(t(2:end), P_intake_meller/1000)
legend('SMASIS', 'Meller')
ylabel('Intake pressure (kPa)')

subplot(5,1,5)
plot(t, F)
ylabel('Force (N)')
xlabel('Time (s)')

%% checking different init state values
clear;clc;
l0 = 0.21; % m
l_min = 0.18; % m
alpha0 = 47.5 * pi/180; % deg -> rad
r0 = 0.019; % m

strain = (l0 - l_min)/l0;
r_min = r0 / sin(alpha0) * sqrt(1 - cos(alpha0)^2 * (1-strain)^2)
alpha_min = asin(r_min/r0 * sin(alpha0))

% alternate method using _min values as starting points
L_start = l_min;
r_start = r_min;
alpha_start = alpha_min;

L_end = l0;

strain2 = (L_end - L_start)/L_start;
r_end = r_start / sin(alpha_start) * sqrt(1 - cos(alpha_start)^2 * (1+strain2)^2) % strain term changed from (1-strain) to (1+strain)
alpha_end = asin(r_end/r_start * sin(alpha_start))