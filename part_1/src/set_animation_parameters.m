function params = set_animation_parameters(physical_params, frames_approx, tstop, zstop)
    time_oversample=30; % oversampling rate in time (making this too small (<6 or so) makes the code blow up haha)
    wave_speed = physical_params.wave_speed;
    % time steps
    dt=.01e-13;
    t=0:dt:tstop; 
    Nt=length(t); 
    % time/space steps
    dz=wave_speed*dt*time_oversample; 
    z =0:dz:zstop; 
    Nz=length(z);
    
    steps_per_frame=round(Nt/frames_approx); % number of time steps per frame
    if (length(physical_params.R_load)>1)
        
    end    
    params.lumped = [physical_params.L_unit*dz physical_params.C_unit*dz physical_params.R_unit*dz physical_params.G_unit]; %L, C, R lumped
    params.dt = dt; %time differential
    params.Nz = Nz; %z steps
    params.N_frames =sum(mod(0:Nt-1,steps_per_frame)==0); % recalculate the number of animated frames
    params.t = t;
    params.t_recorded = t(mod(0:Nt-1,steps_per_frame)==0); % t recorded
    params.z = z; %z values
    params.Nt = Nt;
    params.steps_per_frame = steps_per_frame;
end
    