function v_record = run_FDTD(animation_params, physical_params)
    L_lumped = animation_params.lumped(1);
    C_lumped = animation_params.lumped(2);
    R_lumped = animation_params.lumped(3);
    G_lumped = animation_params.lumped(4);
    dt = animation_params.dt;
    Nz = animation_params.Nz;
    N_frames = animation_params.N_frames;
    Nt = animation_params.Nt;
    i_last=zeros(1,Nz); 
    v_last=zeros(1,Nz); 
    i_next=zeros(1,Nz); 
    v_next=zeros(1,Nz);
    v_record=zeros(N_frames,Nz);
    R_generator = physical_params.R_generator;
    R_load = physical_params.R_load;
    v_gen = physical_params.V_gen;
    steps_per_frame = animation_params.steps_per_frame;
    frame_cnt = 0;

    % FDTD Algorithm
    for l=1:Nt
        i_next(1:end-1)=i_last(1:end-1).*(1-dt.*R_lumped./L_lumped)-dt./L_lumped.*diff(v_last); % Faraday's law
        i_next(end)=v_last(end)/R_load; % Load Boundary Condition
        v_next(2:end)= v_last(2:end) .* (1 - dt .* G_lumped ./ C_lumped) - dt ./ C_lumped .* diff(i_next);
        v_next(1)=v_gen(l)-i_next(1).*R_generator; % Generator Boundary Condition
        i_last=i_next; v_last=v_next;
        if mod(l-1,steps_per_frame)==0 % check to see if this is a frame we record
            frame_cnt=frame_cnt+1; 
            v_record(frame_cnt,:)=v_next;
        end
    end
end