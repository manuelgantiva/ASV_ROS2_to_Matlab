function figuraMLC(error_data, ref_mlc_data, ref_llc_data)
directorio_destino = fullfile(pwd, 'Plots');
fig = figure('Name', 'Path Metrics', 'NumberTitle', 'off');
% Primer subplot: Velocidad deseada
subplot(2,1,1);
hold on
plot(ref_mlc_data.tiempo, ref_mlc_data.u_d, 'r', 'LineWidth', 1.5);
plot(ref_llc_data.tiempo, ref_llc_data.u_tar, 'b', 'LineWidth', 1.5);
grid on
ylim([0 2.0]);
xlim([0 inf]);
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('$u_d~(m/s)$','Interpreter','latex','FontSize',12);
leg1 = legend('$u_{des}$', '$u_{tar}$' );
set(leg1,'Interpreter','latex');
set(leg1,'FontSize',10);
title('Desired Velocity','Interpreter','latex','FontSize',15);

% Segundo subplot: Variable parametrizada
subplot(2,1,2);
plot(error_data.tiempo, error_data.w, 'b', 'LineWidth', 1.5);
grid on
xlim([0 inf]);
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('$w$','Interpreter','latex','FontSize',12);
leg2 = legend('$w$');
set(leg2,'Interpreter','latex');
set(leg2,'FontSize',10);
title('Current $w$','Interpreter','latex','FontSize',15);
savefig(fullfile(directorio_destino, 'ud.fig'));

%% 
fig = figure('Name', 'Path following errors', 'NumberTitle', 'off');
plot(error_data.tiempo,error_data.xe, 'b', 'LineWidth', 1.5);
hold on
plot(error_data.tiempo,error_data.ye, 'r', 'LineWidth', 1.5);
hold off
grid on
xlim([0 inf]);
xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
ylabel('Error $(m)$','Interpreter','latex','FontSize',12);
leg1 = legend('$x_{e}$ Longitudinal Error','$y_{e}$ Latteral Error');
set(leg1,'Interpreter','latex');
set(leg1,'FontSize',10);
title('Longitudinal and Lateral Error','Interpreter','latex','FontSize',15);
savefig(fullfile(directorio_destino, 'Error_mlc.fig'));
end