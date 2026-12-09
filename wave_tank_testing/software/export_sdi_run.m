clc
runIDs = Simulink.sdi.getAllRunIDs;
runID = runIDs(end);
%folder = 'C:\Users\cmmcguir\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\test_data\2025-02-20\P3\mat\waveHeight_0100_mm\reg_06\';
folder = 'C:\Users\cmmcguir\Documents\CSI_wave_tank_testing\reg_06\';
filename = 'buoy_P3_waveHeight-m_0.10_wavePeriod-s_1.3_hosePumpLength-in_15.0_regulatorSetting_06.mat';
Simulink.sdi.exportRun(runID, 'to', 'file', 'filename', [folder, filename]);