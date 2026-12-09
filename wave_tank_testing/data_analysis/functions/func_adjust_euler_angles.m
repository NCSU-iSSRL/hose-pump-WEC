function euler_adj = func_adjust_euler_angles(euler, wave_tank_face_degrees)
% Adjusts euler angles pitch and roll to be about wave tank axes
euler_adj = euler.*nan;
% the BNO055 block reports euler angles as [heading, pitch, roll]
% to change to [X,Y,Z] -> [pitch, roll, heading] ([2 3 1])
for q = 1:length(euler)
    buoyOrientation_ENU = rotz(-double(euler(q,1))) * roty(-double(euler(q,2))) * rotx(-double(euler(q,3))) * [0; 0; 1];%[pitch_deg; roll_deg; yaw_deg];
    rotationAngle = 360 - wave_tank_face_degrees; % angle to rotate orientation vector in deg
    buoyZVec_waveTankAxes = rotz(double(rotationAngle))*buoyOrientation_ENU; % buoy Z axis transformed to wave tank axes
    %buoyOrientation_waveTankAxes = buoyOrientation_ENU;
    buoyOrientation_waveTankAxes = [-acosd(buoyZVec_waveTankAxes(1))+90; -acosd(buoyZVec_waveTankAxes(2))+90; euler(q,1) + 0*wave_tank_face_degrees];
    euler_adj(q,:) = buoyOrientation_waveTankAxes;
end

end

