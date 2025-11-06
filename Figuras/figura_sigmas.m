function figura_sigmas(obs_guille, obs_zono, sigmas_zono, sigmas_mod)
directorio_destino = fullfile(pwd, 'Plots');
fig = figure('Name', 'Disturbances estimated', 'NumberTitle', 'off');
%% 
subplot(3,1,1);
grid on
plot(obs_guille.tiempo,obs_guille.su_hat, 'r', 'LineWidth', 1.5, 'DisplayName', 'Bejarano et al.');
hold on
plot(obs_zono.tiempo,obs_zono.su_hat, 'k', 'LineWidth', 1.5, 'DisplayName', '$\hat{\sigma}^{e}_{u}$');
plot(sigmas_zono.tiempo,sigmas_zono.s_u, 'b', 'LineWidth', 1.5, 'DisplayName', '$\hat{\sigma}^{t}_{u}$');
plot(sigmas_mod.tiempo,sigmas_mod.s_u, 'm', 'LineWidth', 1.5, 'DisplayName', '$\hat{\sigma}^{m}_{u}$');
xlim([0 inf]);
grid on
hold off
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('$\sigma_u~(m~s^{-2})$','Interpreter','latex','FontSize',12);
leg1 = legend();
set(leg1,'Interpreter','latex');
set(leg1,'FontSize',10);
title('Estimation of $\sigma_u$','Interpreter','latex','FontSize',15)
%% 
subplot(3,1,2);
grid on
plot(obs_guille.tiempo,obs_guille.sv_hat, 'r', 'LineWidth', 1.5, 'DisplayName', 'Bejarano et al.');
hold on
plot(obs_zono.tiempo,obs_zono.sv_hat, 'k', 'LineWidth', 1.5, 'DisplayName', '$\hat{\sigma}^{e}_{v}$');
plot(sigmas_zono.tiempo,sigmas_zono.s_v, 'b', 'LineWidth', 1.5, 'DisplayName', '$\hat{\sigma}^{t}_{v}$');
plot(sigmas_mod.tiempo,sigmas_mod.s_v, 'm', 'LineWidth', 1.5, 'DisplayName', '$\hat{\sigma}^{m}_{v}$');

xlim([0 inf]);
grid on
hold off
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('$\sigma_v~(m~s^{-2})$','Interpreter','latex','FontSize',12);
leg1 = legend();
set(leg1,'Interpreter','latex');
set(leg1,'FontSize',10);
title('Estimation of $\sigma_v$','Interpreter','latex','FontSize',15)
%% 
subplot(3,1,3);
grid on
plot(obs_guille.tiempo,obs_guille.sr_hat, 'r', 'LineWidth', 1.5, 'DisplayName', 'Bejarano et al.');
hold on
plot(obs_zono.tiempo,obs_zono.sr_hat, 'k', 'LineWidth', 1.5, 'DisplayName', '$\hat{\sigma}^{e}_{r}$');
plot(sigmas_zono.tiempo,sigmas_zono.s_r, 'b', 'LineWidth', 1.5, 'DisplayName', '$\hat{\sigma}^{t}_{r}$');
plot(sigmas_mod.tiempo,sigmas_mod.s_r, 'm', 'LineWidth', 1.5, 'DisplayName', '$\hat{\sigma}^{m}_{r}$');
xlim([0 inf]);
grid on
hold off
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('$\sigma_r~(rad~s^{-2})$','Interpreter','latex','FontSize',12);
leg1 = legend();
set(leg1,'Interpreter','latex');
set(leg1,'FontSize',10);
title('Estimation of $\sigma_r$','Interpreter','latex','FontSize',15)


% Obtener los manejadores de los ejes de todos los subplots
ax = findall(gcf, 'Type', 'axes');
% Enlazar los ejes x de todos los subplots
linkaxes(ax, 'x');
savefig(fullfile(directorio_destino, 'Sigmas.fig'));
end

