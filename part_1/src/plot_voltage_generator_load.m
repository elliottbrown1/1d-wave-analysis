function plot_voltage_generator_load(animation_params, physical_params)
    v_record = run_FDTD(animation_params, physical_params);
    v_gen = physical_params.V_gen;
    t_recorded = animation_params.t_recorded;
    t = animation_params.t;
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
    hold off
end