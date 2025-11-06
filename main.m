%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Autor: Manuel Gantiva and Thalia Morel 
% Proyecto AQUATRONIC
% Escuela Técnica Superior de Ingeniería 
% Universidad Loyola Andalucía
% Fecha: 30.07.2025
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Code that converts rosbag data to MATLAB data. All data and figures
% are saved in the Data and plots folders, which can be changed in
% destination_directory.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
close all;clc;clear;
folder = 'Rosbags 30-10-25\bag_files AGX1\ASV0-30-10-bag-0';
asv = "ASV0";

addpath Extraer\
addpath Figuras\


% GENERAR DATOS Y GUARDAR EN CARPETA DATA

% Extract observer data
obs_bejarano = extract_state_observer(folder, asv + "/observer/state_observer_bejarano");          %asv_msgs/msg/StateObserver
obs_liu = extract_state_observer(folder, asv + "/observer/state_observer_liu");                    %asv_msgs/msg/StateObserver
obs_zono = extract_state_observer(folder, asv + "/observer/state_observer");                       %asv_msgs/msg/StateObserver
obs_zono_min = extract_state_observer(folder, asv + "/observer/state_observer_zono_min");          %asv_msgs/msg/StateObserver
obs_zono_max = extract_state_observer(folder, asv + "/observer/state_observer_zono_max");          %asv_msgs/msg/StateObserver
sigmas_zono = extract_vector3(folder, asv + "/observer/sigmas_zono");                              %geometry_msgs/msg/Vector3
data_core = extract_FloatArray(folder, asv + "/observer/data_sensors");                            %std_msgs/msg/Float32MultiArray

% Medidas  
odometry_gps = extract_Odometry(folder, asv + "/mavros/global_position/local");         %nav_msgs/msg/Odometry
pose_gps = extract_Pose(folder, asv + "/mavros/local_position/pose");                   %geometry_msgs/msg/pose_stamped
data_gps = extract_NavSatFix(folder, asv + "/mavros/global_position/global");           %sensor_msgs/msg/NavSatFix
psi_data = extract_Float(folder,asv +  "/mavros/global_position/compass_hdg");          %std_msgs/msg/float64
linvel_data = extract_TwistStamped(folder,asv +  "/mavros/local_position/velocity_body");    %geometry_msgs/msg/twist_stamped

% Acceleraciones
accel_data = extract_IMU(folder,asv +  "/mavros/imu/data");                        %sensor_msgs/msg/imu -> velocidades lineales y cuaterniones  
accel_data_raw = extract_IMU(folder,asv +  "/mavros/imu/data_raw");                %sensor_msgs/msg/imu -> velocidades lineales y cuaterniones
accel_data_ext = extract_IMU(folder,asv +  "/comunication/imu_ext/data");          %sensor_msgs/msg/imu -> velocidades lineales y cuaterniones 
accel_plane = extract_Twist(folder,asv +  "/control/accel_imu");                   %geometry_msgs/msg/twist -> Acceleraciones lineales y angulos
accel_plane_ext = extract_Twist(folder,asv +  "/control/accel_imu_ext");           %geometry_msgs/msg/twist -> Acceleraciones lineales y angulos

% RC data
RC_data_out = extract_RC(folder,asv +  "/mavros/rc/out");                             %mavros_msgs/msg/rc_out
RC_data_in = extract_RC(folder,asv +  "/mavros/rc/in");                               %mavros_msgs/msg/rc_in
RC_data_over = extract_RCO(folder,asv +  "/mavros/rc/override");                      %mavros_msgs/msg/override_rc_in

% Dynamic Control
ref_llc_data = extract_ref_llc(folder,asv +  "/control/reference_llc");                   %asv_msgs/msg/referencesllc
IG_data = extract_vector3(folder,asv +  "/control/IG_ifac");                              %geometry_msgs/msg/vector3
mpc_llc_state = extract_vector3(folder,asv +  "/control/mpc_state_llc");                  %geometry_msgs/msg/vector3
ref_PWM = extract_PWM(folder,asv +  "/control/pwm_values");                               %asv_interfaces/msg/pwm_values
ref_APM_data = extract_Twist(folder,asv + "/mavros/setpoint_velocity/cmd_vel_unstamped"); %geometry_msgs/msg/twist

% Path Following Control
ref_mlc_data = extract_Float(folder,asv +  "/control/reference_mlc");                   %std_msgs/msg/float64
error_data = extract_vector3(folder,asv +  "/control/error_mlc");                       %geometry_msgs/msg/vector3
mpc_mlc_state = extract_vector3(folder,asv +  "/control/mpc_state_mlc");                %geometry_msgs/msg/vector3

% PF Coordinated Control
% w_pred = extract_FloatArrayDyn(folder, asv +  "/control/w_pred");                    %std_msgs/msg/Float32MultiArray
clear asv folder 

%% 
valorInicial = RC_data_in(1,3);

% Iterate through each matrix and subtract valorInicial from the last column

obs_bejarano(:,end)    = obs_bejarano(:,end)    - valorInicial;
obs_liu(:,end)         = obs_liu(:,end)         - valorInicial;
obs_zono(:,end)        = obs_zono(:,end)        - valorInicial;
obs_zono_min(:,end)    = obs_zono_min(:,end)    - valorInicial;
obs_zono_max(:,end)    = obs_zono_max(:,end)    - valorInicial;
sigmas_zono(:,end)     = sigmas_zono(:,end)     - valorInicial;
data_core(:,end)       = data_core(:,end)       - valorInicial;
odometry_gps(:,end)    = odometry_gps(:,end)    - valorInicial;
pose_gps(:,end)        = pose_gps(:,end)        - valorInicial;
data_gps(:,end)        = data_gps(:,end)        - valorInicial;
psi_data(:,end)        = psi_data(:,end)        - valorInicial;
linvel_data(:,end)     = linvel_data(:,end)     - valorInicial;
accel_data(:,end)      = accel_data(:,end)      - valorInicial;
accel_data_raw(:,end)  = accel_data_raw(:,end)  - valorInicial;
accel_data_ext(:,end)  = accel_data_ext(:,end)  - valorInicial;
accel_plane(:,end)     = accel_plane(:,end)     - valorInicial;
accel_plane_ext(:,end) = accel_plane_ext(:,end) - valorInicial;
RC_data_out(:,end)     = RC_data_out(:,end)     - valorInicial;
RC_data_in(:,end)      = RC_data_in(:,end)      - valorInicial;
RC_data_over(:,end)    = RC_data_over(:,end)    - valorInicial;
ref_llc_data(:,end)    = ref_llc_data(:,end)    - valorInicial;
IG_data(:,end)         = IG_data(:,end)         - valorInicial;
mpc_llc_state(:,end)   = mpc_llc_state(:,end)   - valorInicial;
ref_PWM(:,end)         = ref_PWM(:,end)         - valorInicial;
ref_APM_data(:,end)    = ref_APM_data(:,end)    - valorInicial;
ref_mlc_data(:,end)    = ref_mlc_data(:,end)    - valorInicial;
error_data(:,end)      = error_data(:,end)      - valorInicial;
mpc_mlc_state(:,end)   = mpc_mlc_state(:,end)   - valorInicial;
% w_pred(:,end)          = w_pred(:,end)          - valorInicial;

% sigmas_mod = [obs_zono(:, 7)-sigmas_zono(:,1), obs_zono(:, 8)-sigmas_zono(:,2), obs_zono(:, 9)-sigmas_zono(:,3), obs_zono(:, end)];     % True
sigmas_mod = [sigmas_zono(:,1)-obs_zono(:, 7), sigmas_zono(:,2)-obs_zono(:, 8), sigmas_zono(:,3)-obs_zono(:, 9), obs_zono(:, end)];     % False

clear valorInicial

%% Correct IMU reference frame

%linvel_data(:, 2) = -1* linvel_data(:, 2);
accel_data(:,6) = -1 * accel_data(:,6);
accel_data_raw(:,6) = -1 * accel_data_raw(:,6);
accel_data_ext(:,6) = -1 * accel_data_ext(:,6);


%% Convert the read data into tables

obs_bejarano = table(obs_bejarano(:,1),obs_bejarano(:,2),obs_bejarano(:,3),obs_bejarano(:,4),obs_bejarano(:,5),obs_bejarano(:,6),obs_bejarano(:,7),obs_bejarano(:,8),obs_bejarano(:,9),obs_bejarano(:,10), 'VariableNames', {'x_hat','y_hat','psi_hat','u_hat','v_hat','r_hat','su_hat','sv_hat','sr_hat','tiempo'});
obs_liu = table(obs_liu(:,1),obs_liu(:,2),obs_liu(:,3),obs_liu(:,4),obs_liu(:,5),obs_liu(:,6),obs_liu(:,7),obs_liu(:,8),obs_liu(:,9),obs_liu(:,10), 'VariableNames', {'x_hat','y_hat','psi_hat','u_hat','v_hat','r_hat','su_hat','sv_hat','sr_hat','tiempo'});         
obs_zono = table(obs_zono(:,1),obs_zono(:,2),obs_zono(:,3),obs_zono(:,4),obs_zono(:,5),obs_zono(:,6),obs_zono(:,7),obs_zono(:,8),obs_zono(:,9),obs_zono(:,10), 'VariableNames', {'x_hat','y_hat','psi_hat','u_hat','v_hat','r_hat','su_hat','sv_hat','sr_hat','tiempo'});
obs_zono_min  = table(obs_zono_min(:,1),obs_zono_min(:,2),obs_zono_min(:,3),obs_zono_min(:,4),obs_zono_min(:,5),obs_zono_min(:,6),obs_zono_min(:,7),obs_zono_min(:,8),obs_zono_min(:,9),obs_zono_min(:,10), 'VariableNames', {'x_hat','y_hat','psi_hat','u_hat','v_hat','r_hat','su_hat','sv_hat','sr_hat','tiempo'});
obs_zono_max = table(obs_zono_max(:,1),obs_zono_max(:,2),obs_zono_max(:,3),obs_zono_max(:,4),obs_zono_max(:,5),obs_zono_max(:,6),obs_zono_max(:,7),obs_zono_max(:,8),obs_zono_max(:,9),obs_zono_max(:,10), 'VariableNames', {'x_hat','y_hat','psi_hat','u_hat','v_hat','r_hat','su_hat','sv_hat','sr_hat','tiempo'});  
sigmas_mod = table(sigmas_mod(:,1),sigmas_mod(:,2),sigmas_mod(:,3),sigmas_mod(:,4), 'VariableNames', {'s_u','s_v','s_r','tiempo'});
sigmas_zono = table(sigmas_zono(:,1),sigmas_zono(:,2),sigmas_zono(:,3),sigmas_zono(:,4), 'VariableNames', {'s_u','s_v','s_r','tiempo'});
data_core = table(data_core(:,1),data_core(:,2),data_core(:,3),data_core(:,4),data_core(:,5),data_core(:,6),data_core(:,7),data_core(:,8), 'VariableNames', {'x','y','psi','r','dif','med','beta','tiempo'});
odometry_gps = table(odometry_gps(:,1),odometry_gps(:,2),odometry_gps(:,3),odometry_gps(:,4),'VariableNames',{'x','y','psi','tiempo'});
pose_gps = table(pose_gps(:,1),pose_gps(:,2),pose_gps(:,3),pose_gps(:,4),'VariableNames',{'x','y','psi','tiempo'});
data_gps = table(data_gps(:,1),data_gps(:,2),data_gps(:,3),data_gps(:,4),'VariableNames',{'lan','lon','alt','tiempo'});
psi_data = table(psi_data(:,1),psi_data(:,2), 'VariableNames', {'psi_grados', 'tiempo'});
linvel_data = table(linvel_data(:,1),linvel_data(:,2),linvel_data(:,7), 'VariableNames', {'u_imu','v_imu','tiempo'});
accel_data = table(accel_data(:,1),accel_data(:,2),accel_data(:,3),accel_data(:,6), accel_data(:,10), 'VariableNames', {'a_u', 'a_v', 'a_z', 'v_r', 'tiempo'});
accel_data_raw = table(accel_data_raw(:,1),accel_data_raw(:,2),accel_data_raw(:,3),accel_data_raw(:,6), accel_data_raw(:,10), 'VariableNames', {'a_u', 'a_v', 'a_z', 'v_r', 'tiempo'});
accel_data_ext = table(accel_data_ext(:,1),accel_data_ext(:,2),accel_data_ext(:,3),accel_data_ext(:,6), accel_data_ext(:,10), 'VariableNames', {'a_u', 'a_v', 'a_z', 'v_r', 'tiempo'});
accel_plane = table(accel_plane(:,1),accel_plane(:,2),accel_plane(:,3),accel_plane(:,4),accel_plane(:,5),accel_plane(:,6),accel_plane(:,7),  'VariableNames', {'a_u', 'a_v', 'a_z', 'roll', 'pitch', 'yaw', 'tiempo'});
accel_plane_ext = table(accel_plane_ext(:,1),accel_plane_ext(:,2),accel_plane_ext(:,3),accel_plane_ext(:,4),accel_plane_ext(:,5),accel_plane_ext(:,6),accel_plane_ext(:,7),  'VariableNames', {'a_u', 'a_v', 'a_z', 'roll', 'pitch', 'yaw', 'tiempo'});
RC_data_out = table(RC_data_out(:,1),RC_data_out(:,2),RC_data_out(:,3), 'VariableNames', {'left','right','tiempo'});
RC_data_in = table(RC_data_in(:,1),RC_data_in(:,2),RC_data_in(:,3), 'VariableNames', {'left','right','tiempo'});
RC_data_over = table(RC_data_over(:,1),RC_data_over(:,2),RC_data_over(:,3), 'VariableNames', {'left','right','tiempo'});
ref_llc_data =  table(ref_llc_data(:,1),ref_llc_data(:,2),ref_llc_data(:,3),ref_llc_data(:,4),ref_llc_data(:,5), 'VariableNames', {'u_ref','r_ref','psi_ref','u_tar','tiempo'});
IG_data = table(IG_data(:,1),IG_data(:,2),IG_data(:,3),IG_data(:,4), 'VariableNames', {'IGu','IGr','zone','tiempo'});
mpc_llc_state = table(mpc_llc_state(:,1),mpc_llc_state(:,2),mpc_llc_state(:,3),mpc_llc_state(:,4), 'VariableNames', {'J','n_iter','t_suc','tiempo'});
ref_PWM = table(ref_PWM(:,1),ref_PWM(:,2),ref_PWM(:,3), 'VariableNames', {'left','right','tiempo'});
ref_APM_data = table(ref_APM_data(:,1),ref_APM_data(:,2),ref_APM_data(:,3), 'VariableNames', {'u_ref','r_ref','tiempo'});
ref_mlc_data =  table(ref_mlc_data(:,1),ref_mlc_data(:,2), 'VariableNames', {'u_d','tiempo'});
error_data = table(error_data(:,1),error_data(:,2),error_data(:,3),error_data(:,4), 'VariableNames', {'xe','ye','w','tiempo'});
mpc_mlc_state = table(mpc_mlc_state(:,1),mpc_mlc_state(:,2),mpc_mlc_state(:,3),mpc_mlc_state(:,4), 'VariableNames', {'J','n_iter','t_suc','tiempo'});

%% Save files .mat
% clear obs_liu obs_bejarano accel_data accel_data_raw accel_plane accel_plane_ext IG_data pose_gps ref_APM_data
% directorio_destino = fullfile(pwd, 'Data');
% save(fullfile(directorio_destino, 'test.mat'));
% clear directorio_destino

%% Plot figuras
addpath Figuras/

% figura_accel(accel_data, obs_bejarano, linvel_data)
% figuraDatacore(data_core)
figuraRC(RC_data_out, RC_data_in)
% figura_v_d(accel_data_ext, linvel_data, obs_bejarano, obs_zono, obs_zono_min,obs_zono_max)
figura_sigmas(obs_bejarano, obs_zono, sigmas_zono,sigmas_mod)
figuraRefu(ref_llc_data, obs_bejarano, obs_zono, obs_zono_min,obs_zono_max, accel_data_ext,linvel_data)
% figuraIG(IG_data)
figura_mpc_state(mpc_llc_state)
figura_mpc_state(mpc_mlc_state)
figuraMLC(error_data, ref_mlc_data, ref_llc_data)

%% Link the timelines of all created figures

% figures = findall(0, 'Type', 'figure');
% axesList = [];
% for i = 1:length(figures)
%     ax = findall(figures(i), 'Type', 'axes');
%     axesList = [axesList; ax];
% end
% linkaxes(axesList, 'x');

%% Plot Mapas
addpath Mapas/
% trayectoria(odometry_gps, obs_zono,1,1)  %path , lake
Mapa_real(odometry_gps, obs_zono,3,4,false)
% % Lake = 0 Mapa Lago de la Vida Grande % %
% % Lake = 1 Mapa Lago del Alamillo Izquierda % %
% % Lake = 2 Mapa Lago del Alamillo Derecha % %
% % Lake = 3 Mapa Lago de la Vida Pequeño % %
% % Lake = 4 Mapa simulacion % %
% % Lake = 5 Mapa Gelves % %