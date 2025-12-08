
function fresnel_params = set_fresnel_parameters(epsr1, epsr2)
    fresnel_params.epsr1 = epsr1;
    fresnel_params.epsr2 = epsr2;
    mur1 = 1;
    mur2 = 2;
    % Refractive indices (assuming non-magnetic or specified mu_r)
    fresnel_params.n1 = sqrt(epsr1*mur1);
    fresnel_params.n2 = sqrt(epsr2*mur2);
end
