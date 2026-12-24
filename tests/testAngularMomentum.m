function testAngularMomentum(dt, duration)
    c = constants();
    
    results = runSimulation(dt, duration);
    
    
    earth = createEarth(c);
    satellite = createSatellite(c);
    
    L_earth = cross(results.earth.position,...
        results.earth.velocity,2) .* earth.mass;
    
    L_satellite = cross(results.satellite.position, ...
        results.satellite.velocity,2) .* satellite.mass;
    
    L_0earth =cross(results.earth.position(1,:), ...
        results.earth.velocity(1,:),2) * earth.mass;
    
    L_0satellite = cross(results.satellite.position(1,:), ...
        results.satellite.velocity(1,:),2) * satellite.mass;
    
    E_earth= vecnorm((L_earth-L_0earth), 2,2)*100/norm(L_0earth);
    E_satellite= vecnorm((L_satellite-L_0satellite),2,2)*100/norm(L_0satellite);
    
    figure;
    hold on;
    
    
    plot(results.time / 86400, E_earth, 'b', 'LineWidth', 1.5);
    plot(results.time / 86400, E_satellite, 'r', 'LineWidth', 1.5);
    
    xlabel('Time (days)');
    ylabel('Relative Error (%)');
    
    title('Angular Momentum Conservation');
    
    legend('Earth','Satellite');
    
    grid on;
    hold off;


end