function figuraRefu(ref_llc, obs, obs_zono, obs_zono_min,obs_zono_max, accel_data_ext,linvel_data)
directorio_destino = fullfile(pwd, 'Plots');
fig = figure('Name', 'Reference Surge', 'NumberTitle', 'off');
plot(ref_llc.tiempo,ref_llc.u_ref, 'b', 'LineWidth', 1.5, 'DisplayName','$u_{ref}$');
hold on
% plot(obs.tiempo,obs.u_hat, 'r', 'LineWidth', 1.5, 'DisplayName','Bejarano et al.');
plot(obs_zono.tiempo,obs_zono.u_hat, 'k', 'LineWidth', 1.5, 'DisplayName','Orihuela el al.');
plot(linvel_data.tiempo,linvel_data.u_imu, 'm', 'LineWidth', 1.5, 'DisplayName','$u_{apm}$');
% plot(obs_zono_min.tiempo,obs_zono_min.u_hat, '--g', 'LineWidth', 1);
% plot(obs_zono_max.tiempo,obs_zono_max.u_hat, '--g', 'LineWidth', 1);
hold off
grid on
xlim([0 inf]);
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('Surge $(m~s^{-1})$','Interpreter','latex','FontSize',12);

legend show
set(legend,'Interpreter','latex','FontSize', 10);

title('Surge controller performance','Interpreter','latex','FontSize',15)
savefig(fullfile(directorio_destino, 'surge_llc.fig'));

%% 
fig = figure('Name', 'Reference Sway', 'NumberTitle', 'off');
% plot(obs.tiempo,obs.v_hat, 'r', 'LineWidth', 1.5, 'DisplayName','Bejarano et al.');
hold on
plot(obs_zono.tiempo,obs_zono.v_hat, 'k', 'LineWidth', 1.5, 'DisplayName','Orihuela el al.');
plot(linvel_data.tiempo,linvel_data.v_imu, 'm', 'LineWidth', 1.5, 'DisplayName','$v_{apm}$');
% plot(obs_zono_min.tiempo,obs_zono_min.v_hat, '--g', 'LineWidth', 1);
% plot(obs_zono_max.tiempo,obs_zono_max.v_hat, '--g', 'LineWidth', 1);
hold off
grid on
xlim([0 inf]);
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('Sway $(m~s^{-1})$','Interpreter','latex','FontSize',12);
legend show
set(legend,'Interpreter','latex','FontSize', 10);
title('Sway controller performance','Interpreter','latex','FontSize',15)
savefig(fullfile(directorio_destino, 'sway_llc.fig'));

%% 
fig = figure('Name', 'Reference Yaw', 'NumberTitle', 'off');
grid on
plot(ref_llc.tiempo,ref_llc.r_ref, 'b', 'LineWidth', 1.5, 'DisplayName','$r_{ref}$');
hold on
% plot(obs.tiempo,obs.r_hat, 'r', 'LineWidth', 1.5, 'DisplayName','Bejarano et al.');
plot(obs_zono.tiempo,obs_zono.r_hat, 'k', 'LineWidth', 1.5, 'DisplayName','Orihuela el al.');
plot(accel_data_ext.tiempo,accel_data_ext.v_r, 'm', 'LineWidth', 1.5, 'DisplayName','$r_{imu}$');
% plot(obs_zono_min.tiempo,obs_zono_min.r_hat, '--g', 'LineWidth', 1);
% plot(obs_zono_max.tiempo,obs_zono_max.r_hat, '--g', 'LineWidth', 1);
hold off
grid on
xlim([0 inf]);
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('Yaw $(rad~s^{-1})$','Interpreter','latex','FontSize',12);
legend show
set(legend,'Interpreter','latex','FontSize', 10);
title('Yaw controller performance','Interpreter','latex','FontSize',15)
savefig(fullfile(directorio_destino, 'yaw_llc.fig'));

%% 
fig = figure('Name', 'Reference Heading', 'NumberTitle', 'off');
plot(ref_llc.tiempo,ref_llc.psi_ref, 'b', 'LineWidth', 1.5, 'DisplayName','$\psi_{ref}$');
hold on
% plot(obs.tiempo,obs.psi_hat, 'r', 'LineWidth', 1.5, 'DisplayName','Bejarano et al.');
plot(obs_zono.tiempo,obs_zono.psi_hat, 'k', 'LineWidth', 1.5, 'DisplayName','Orihuela el al.');
hold off
grid on
xlim([0 inf]);
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('$\psi~(rad)$','Interpreter','latex','FontSize',12);
legend show
set(legend,'Interpreter','latex','FontSize', 10);
title('Heading controller performance','Interpreter','latex','FontSize',15)
savefig(fullfile(directorio_destino, 'head_llc.fig'));
end