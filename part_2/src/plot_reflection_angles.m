
function plot_reflection_angles(angle_params, results)
    title_str = sprintf('|\\rho| vs \\theta_1  (n_1=%.3g, n_2=%.3g)', results.info.n1, results.info.n2);
    
    theta_deg = angle_params.theta_deg(:);
    magTE = results.mag_TE(:);
    magTM = results.mag_TM(:);
    
    figure; hold on;
    plot(theta_deg, magTE, 'LineWidth', 1.5);
    plot(theta_deg, magTM, 'LineWidth', 1.5);
    grid on;
    xlabel('\theta_1 [deg]'); ylabel('|\rho|');
    legend('TE','TM','Location','best');
    title(title_str);
end
