function figura_mpc_state(Mpc_llc_stata)
% Crear carpeta de destino
directorio_destino = fullfile(pwd, 'Plots');
if ~exist(directorio_destino, 'dir')
    mkdir(directorio_destino);
end

% Crear figura
fig = figure('Name', 'MPC LLC Statistics', 'NumberTitle', 'off');

% Subplot 1: Cost function (J)
subplot(3,1,1);
plot(Mpc_llc_stata.tiempo, Mpc_llc_stata.J, 'b', 'LineWidth', 1.5);
grid on;
xlim([0 inf]);
xlabel('Time $(s)$', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('$J$', 'Interpreter', 'latex', 'FontSize', 12);
title('Cost Function $J$', 'Interpreter', 'latex', 'FontSize', 15);

% Subplot 2: Number of iterations
subplot(3,1,2);
stem(Mpc_llc_stata.tiempo, Mpc_llc_stata.n_iter, 'r', 'LineWidth', 0.2);
grid on;
xlim([0 inf]);
xlabel('Time $(s)$', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('Iterations', 'Interpreter', 'latex', 'FontSize', 12);
title('Solver Iterations', 'Interpreter', 'latex', 'FontSize', 15);

% Subplot 3: Success flag
subplot(3,1,3);
stem(Mpc_llc_stata.tiempo, Mpc_llc_stata.t_suc, 'k', 'LineWidth', 0.2);
grid on;
xlim([0 inf]);
xlabel('Time $(s)$', 'Interpreter', 'latex', 'FontSize', 12);
ylabel('Computational time $(ms)$', 'Interpreter', 'latex', 'FontSize', 12);
title('Optimization Computational Time', 'Interpreter', 'latex', 'FontSize', 15);

% Enlazar los ejes x de todos los subplots
ax = findall(gcf, 'Type', 'axes');
linkaxes(ax, 'x');

% Guardar la figura
savefig(fullfile(directorio_destino, 'mpc_llc.fig'));
end
