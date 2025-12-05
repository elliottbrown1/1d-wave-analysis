clear all
%% Physical Parameters
L_per_unit_len=2.5e-9; % Per Unit Length Inductance
C_per_unit_len=1e-12; % Per Unit Length Capacitance
R_per_unit_len=0; % Per Unit Length Series Resistance
wave_speed=1/sqrt(L_per_unit_len*C_per_unit_len); % speed of the wave

%% FDTD Grid
tstop=400e-12; zstop=1.5; % final time/space coordinate
time_oversample=30; % oversampling rate in time (making this too small (<6 or so) makes the code blow up haha)
dt=.01e-13; dz=wave_speed*dt*time_oversample; % time/space step size 
t=0:dt:tstop; Nt=length(t); z=0:dz:zstop; Nz=length(z);
L_lumped=L_per_unit_len*dz; C_lumped=C_per_unit_len*dz; R_lumped=R_per_unit_len*dz;

%% Animation Recording Logistics
N_plot_frames_approx=601; % approx. number of frames for the final animated plot
steps_per_frame=round(Nt/N_plot_frames_approx); % number of time steps per frame
N_frames=sum(mod(0:Nt-1,steps_per_frame)==0); % recalculate the number of animated frames
t_recorded=t(mod(0:Nt-1,steps_per_frame)==0);
frame_cnt=0; % initialize frame counter

%% Generator/Load Settings
% Try changing the generator and load resistance to see how it affects the
% wave propagation
R_generator=10; R_load=10;
% Settings for the generator
delay=50e-12;
% sigma_gen=10e-12; v_gen=exp(-(t-delay).^2./sigma_gen^2); % Guassian Pulse
sigma_gen=.3e-12; v_gen=2./(exp(-(t-delay)/sigma_gen)+1); % Step Function

%% Algorithm
% Initialization
i_last=zeros(1,Nz); v_last=zeros(1,Nz); i_next=zeros(1,Nz); v_next=zeros(1,Nz);
v_record=zeros(N_frames,Nz);
% FDTD Algorithm
for l=1:Nt
    i_next(1:end-1)=i_last(1:end-1).*(1-dt.*R_lumped./L_lumped)-dt./L_lumped.*diff(v_last); % Faraday's law
    i_next(end)=v_last(end)/R_load; % Load Boundary Condition
    v_next(2:end)=v_last(2:end)-dt./C_lumped.*diff(i_next); % Ampere's law
    v_next(1)=v_gen(l)-i_next(1).*R_generator; % Generator Boundary Condition
    i_last=i_next; v_last=v_next;
    if mod(l-1,steps_per_frame)==0 % check to see if this is a frame we record
        frame_cnt=frame_cnt+1; v_record(frame_cnt,:)=v_next;
    end
end


%% Plotting - Generator, Load
figure(1); clf(1); hold on
plot(t,v_gen,'k')
plot(t_recorded,v_record(:,1),'r-.')
plot(t_recorded,v_record(:,end),'b--')
grid on
ylim([-1,1].*2.1)
legend('Generator','Input','Load')
xlabel('t'); ylabel('Voltage');
title('Time-Domain Plots for the Generator and Load Voltage')
print(gcf,'./time_domain_gen_load','-djpeg','-r300')

%% Plotting - Space-Time Plot
figure(2); clf(2);
surf(z,t_recorded*1e12,v_record,'LineStyle','none')
zlim([-1,1].*2)
xlabel('distance (m)'); ylabel('time (psec)');
title('Space-Time Voltage Profile')
print(gcf,'./space_time_mesh','-djpeg','-r300')

%% Plotting - Animation
figure(3); clf(3); hold off
pl=plot(z,v_record(1,:));
grid on
xlim(z([1,end])); xticks(0:0.25:z(end));
ylim(2.*[-1,1])
xlabel('z (m)'); ylabel('Voltage');
title('Time Evolution of the Voltage')
if sum(sum(isnan(v_record)))==0 && sum(sum(isinf(v_record)))==0 % prevents code from freezing the event the voltage contains numerical error
    for l=1:N_frames; pl.YData=v_record(l,:); drawnow; pause(0.002); end
else
    fprintf('Code failed to converge\n')
end
print(gcf,'./final_line_potential','-djpeg','-r300')
