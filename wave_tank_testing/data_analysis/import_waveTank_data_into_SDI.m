clear;clc;

folder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\mat\waveHeight_0100_mm\';
%addpath(genpath(folder))
%Simulink.sdi.clear

runID1 = Simulink.sdi.createRun("CV_05PSI_T_1.5s");
Simulink.sdi.addToRun(runID1, 'file', [folder, 'reg_05\buoy_P3_waveHeight-m_0.10_wavePeriod-s_1.5_hosePumpLength-in_15.0_regulatorSetting_05.mat']);
