% methods from "A Fourier approximation method for steady water waves"
clear;clc;

period = 1.3;
height = 0.1; % find mean height from wave gauge data
d = 1.33; % depth of wave tank

fid = fopen("C:\Users\Carson\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\data_analysis\Fourier_wave_solver\Data.dat", "w");
fprintf(fid, 'NCSU wave tank testing\n%.4f\nPeriod\n%.4f\n2\n0\n20\n1\nFINISH\n', height/d, period * sqrt(9.81/d));
fclose(fid);

system("C:\Users\Carson\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\data_analysis\Fourier_wave_solver\Fourier.exe &");

import java.awt.*;
import java.awt.event.*;
rob=Robot;
rob.keyPress(KeyEvent.VK_C)
pause(0.1)
rob.keyRelease(KeyEvent.VK_C)
pause(0.1)
rob.keyPress(KeyEvent.VK_ALT)
rob.keyPress(KeyEvent.VK_F4)
rob.keyRelease(KeyEvent.VK_F4)
rob.keyRelease(KeyEvent.VK_ALT)

fid = fopen("C:\Users\Carson\OneDrive - North Carolina State University\iSSRL\Research\variable-stiffness-WEC\wave_tank_testing\data_analysis\Fourier_wave_solver\Solution-Flat.res", "r");
while ~feof(fid)
    tline = fgetl(fid);
    fields = strsplit(tline);
    if str2double(fields{1}) == 19 % wave power, F
        F = str2double(fields{3});
        P = F * 1000 * 9.81^1.5 * d^2.5; % convert to power/unit width
        break
    end
end
fclose(fid);