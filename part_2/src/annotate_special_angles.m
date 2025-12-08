
function specials = annotate_special_angles(results)
    n1 = results.info.n1; n2 = results.info.n2;
    thB = NaN; thC = NaN;
    
    % Brewster angle (TM), only meaningful for n2>n1 (reflection zero in TM)
    if n2 > n1
        thB = atan(n2/n1);
        xB = thB*180/pi;
        yl = ylim;
        plot([xB xB], yl, 'k--', 'LineWidth',1.0);
        text(xB, yl(2), '  Brewster Angle (TM)','VerticalAlignment','top','FontSize',9);
    end
    
    % Critical angle (TIR), only when n1>n2
    if n1 > n2
        thC = asin(n2/n1);
        xC = thC*180/pi;
        yl = ylim;
        plot([xC xC], yl, 'r--', 'LineWidth',1.0);
        text(xC, yl(2), '  Critical Angle','VerticalAlignment','top','Color','r','FontSize',9);
    end
    
    specials = struct('thetaB_rad', thB, 'thetaC_rad', thC, ...
                      'thetaB_deg', thB*180/pi, 'thetaC_deg', thC*180/pi);
end
