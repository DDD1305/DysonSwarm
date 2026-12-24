function testCircularOrbit(dt, duration)

    c = constants();

    results = runSimulation(dt, duration);

    Nearth = vecnorm(results.earth.position, 2, 2);

    NSatellite = vecnorm(results.satellite.position, 2, 2);


    r0_earth = c.AU;
    r0_satellite = c.AU*0.75;

    E_earth = (Nearth - r0_earth)/r0_earth *100;

    E_satellite = (NSatellite - r0_satellite)*100/r0_satellite;


    figure;
    hold on;


    plot(results.time / 86400, E_earth, 'b', 'LineWidth', 1.5);
    plot(results.time / 86400, E_satellite, 'r', 'LineWidth', 1.5);

    xlabel('Time (days)');
    ylabel('Relative Error (%)');

    title('Orbital Radius Stability');

    legend('Earth','Satellite');

    grid on;
    hold off;

    fprintf('Earth maximum error : %.6f %%\n', ...
        max(abs(E_earth)));

    fprintf('Satellite maximum error : %.6f %%\n', ...
        max(abs(E_satellite)));


end