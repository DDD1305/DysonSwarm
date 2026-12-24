function testPositionError(dt, duration)

    c = constants();
    
    results = runSimulation(dt, duration);
    
    sun = createSun();
    earth = createEarth(c);
    satellite = createSatellite(c);

    rEarth = earth.distanceTo(sun);
    rSatellite = satellite.distanceTo(sun);

    w_earth = sqrt(c.G*sun.mass/ rEarth^3);
    w_satellite = sqrt(c.G*sun.mass / rSatellite^3);

    X_earth = results.time*w_earth;
    X_earth = cos(X_earth)*rEarth;

    Y_earth = results.time*w_earth;
    Y_earth = sin(Y_earth)*rEarth;


    X_satellite = results.time*w_satellite;
    X_satellite = cos(X_satellite)*rSatellite;

    Y_satellite = results.time*w_satellite;
    Y_satellite = sin(Y_satellite)*rSatellite;

    PositionEarth = [X_earth, Y_earth, zeros(size(results.time))];
    PositionSatellite = [X_satellite, Y_satellite, zeros(size(results.time))];

    E_earth = vecnorm(results.earth.position - PositionEarth, 2, 2)/1000;
    E_satellite = vecnorm(results.satellite.position - PositionSatellite, 2,2)/1000;

    
    
    figure;
    hold on;
    
    
    plot(results.time / 86400, E_earth, 'b', 'LineWidth', 1.5);
    plot(results.time / 86400, E_satellite, 'r', 'LineWidth', 1.5);
    
    xlabel('Time (days)');
    ylabel('Position Error (km)');
    
    title('Position Error');
    
    legend('Earth','Satellite');
    
    grid on;
    hold off;



end



