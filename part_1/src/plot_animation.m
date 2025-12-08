function plot_animation(animation_params, physical_params)
    z = animation_params.z;
    N_frames = animation_params.N_frames;
    v_record = run_FDTD(animation_params, physical_params);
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
    print(gcf,'./final_line_potential','-djpeg','-r300')\
    hold off
end
