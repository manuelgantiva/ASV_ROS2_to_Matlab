function figuraDatacore(data_core)
directorio_destino = fullfile(pwd, 'Plots');
var_names = {'x','y','psi','r','dif','med','beta'};
y_labels = {'X Position (m)', 'Y Position (m)', ...
            'Yaw Angle $\psi$ (rad)', 'Yaw Rate $r$ (rad/s)', ...
            'Difference', 'Mean', 'Slip Angle $\beta$ (rad)'};

for i = 1:numel(var_names)
    fig = figure('Name', var_names{i}, 'NumberTitle', 'off');
    plot(data_core.tiempo, data_core.(var_names{i}), 'b', 'LineWidth', 1.5);
    grid on;
    xlabel('Time $(s)$','Interpreter','latex','FontSize',12);
    ylabel(y_labels{i}, 'Interpreter','latex','FontSize',12);
    title(sprintf('Time evolution of %s', var_names{i}), ...
        'Interpreter','latex','FontSize',14);
end
savefig(fullfile(directorio_destino, 'IG.fig'));
end