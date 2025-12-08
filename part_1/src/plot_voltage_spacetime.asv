function plot_voltage_spacetime(animation_params, physical_params)
    t_recorded = animation_params.t_recorded;
    v_record = run_FDTD(animation_params, physical_params);
    z = animation_params.z;
    figure(2); clf(2);
    surf(z,t_recorded*1e12,v_record,'LineStyle','none')
    zlim([-1,1].*2)
    xlabel('distance (m)'); ylabel('time (psec)');
    title('Space-Time Voltage Profile')
    print(gcf,'./space_time_mesh','-djpeg','-r300')
    hold off
end