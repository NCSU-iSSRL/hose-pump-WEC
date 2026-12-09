caseTimeStamp = datestr(now, 'YYYY_mm_DD_HH_MM_ss_fff');
load("data_save_folder_root.mat")
%%% normal 
% if saveLargeData
%     filename = sprintf('%s%s_cylinder_buoy_HP_TG_waveHeight_%.2f_m_wavePeriod_%.2f_s_G_%.2f.mat', largeDataSaveFolder, caseTimeStamp, waves.height, waves.period, turbine_gear_ratio);
%     save(filename, "waveHeight", "wavePeriod", "turbine_gear_ratio", "wecSimInputScript", "logsout", '-v7'); % -v7 instead of -v7.3 saves storage space since dataset and cell requires extra overhead, see online documentation
% end

%%% PCT
stop_sim_RL = get(logsout, "stop_sim_RL");
stop_sim_bias_press = get(logsout, "stop_sim_bias_press");
stop_sim_G = get(logsout, "stop_sim_G");
if (output.wave.time(end) > 0.9*simu.endTime) || stop_sim_RL.Values.Data(end) || stop_sim_bias_press.Values.Data(end) || stop_sim_G.Values.Data(end) % check that sim fully executed
    if use_static_bias_press
        HP_bias_pressure_Pa = bias_press_static;
    else
        HP_bias_pressure_Pa = -1;
    end
    filename = sprintf('%sPCT_temp_dir\\%s_cylinder_buoy_HP_TG_waveHeight_%.2f_m_wavePeriod_%.2f_s_G_%.2f_biasPress_%.2f.mat', dataSaveFolderRoot, caseTimeStamp, waves.height, waves.period, turbine_gear_ratio, HP_bias_pressure_Pa);
    output_sel = struct();
    output_sel.bodies = output.bodies;
    output_sel.ptos = output.ptos;
    output = output_sel;
    clear output_sel
    %save(filename, "waves", "turbine_gear_ratio", "HP_bias_pressure_Pa", "logsout", "output", "simu", '-v7'); % -v7 instead of -v7.3 saves storage space since dataset and cell requires extra overhead, see online documentation
    save(filename, '-v7'); % save everything in workspace
else
    warning('Simulation did not complete, not saving data.')
end