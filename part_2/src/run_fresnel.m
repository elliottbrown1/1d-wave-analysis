
function results = run_fresnel(angle_params, fresnel_params)
    th1 = angle_params.theta_rad;
    n1  = fresnel_params.n1;
    n2  = fresnel_params.n2;
    
    % Snell's law: n1 sin th1 = n2 sin th2
    sin_th2 = (n1./n2).*sin(th1);
    
    % Allow beyond-critical angles: keep complex where |sin_th2|>1
    sin_th2_clipped = min(max(real(sin_th2), -1), 1);
    th2_real = asin(sin_th2_clipped);
    th2 = th2_real;
    mask = abs(sin_th2) > 1;
    if any(mask)
        th2(mask) = asin(sin_th2(mask));  % complex result for TIR region
    end
    
    % cos(theta2) that properly handles complex values
    cos_th2 = cos(th2);
    cos_th1 = cos(th1);
    
    
    rho_TE = (n1.*cos_th1 - n2.*cos_th2) ./ (n1.*cos_th1 + n2.*cos_th2);
    rho_TM = (n2.*cos_th1 - n1.*cos_th2) ./ (n2.*cos_th1 + n1.*cos_th2);
    
    results.rho_TE = rho_TE;
    results.rho_TM = rho_TM;
    results.mag_TE = abs(rho_TE);
    results.mag_TM = abs(rho_TM);
    results.th1    = th1;
    results.th2    = th2;
    
    results.info = struct('n1', n1, 'n2', n2, ...
                          'epsr1', fresnel_params.epsr1, 'epsr2', fresnel_params.epsr2);
end
