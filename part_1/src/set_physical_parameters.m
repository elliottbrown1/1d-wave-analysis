function params = set_physical_parameters(L_unit, C_unit, R_unit, V_gen, R_generator, R_load, G_unit)
    wave_speed=1/sqrt(L_unit*C_unit);
    % sigma_gen=10e-12; v_gen=exp(-(t-delay).^2./sigma_gen^2); % Guassian Pulse
    if nargin < 7
        G_unit = 0;
    end
    params.L_unit = L_unit;
    params.C_unit = C_unit;
    params.R_unit = R_unit;
    params.G_unit = G_unit;
    params.R_generator = R_generator;
    params.R_load = R_load;
    params.V_gen = V_gen;
    params.wave_speed = wave_speed;
    
end
