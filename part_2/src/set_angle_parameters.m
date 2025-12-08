
function params = set_angle_parameters(theta_min_deg, theta_max_deg, N)
    params.theta_deg = linspace(theta_min_deg, theta_max_deg, N);  % row
    params.theta_rad = params.theta_deg * pi/180;
end
