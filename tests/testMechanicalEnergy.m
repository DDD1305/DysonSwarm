function testMechanicalEnergy(dt, duration)
    c = constants();

    results = runSimulation(dt, duration);

    Nearth = vecnorm(results.earth.position, 2, 2);

    NSatellite = vecnorm(results.satellite.position, 2, 2);


    Vearth = vecnorm(results.earth.velocity, 2, 2);
    Vsatellite = vecnorm(results.satellite.velocity, 2, 2);

    sun = createSun();
    earth = createEarth(c);
    satellite = createSatellite(c);

    E_mEerth = (1/2)*earth.mass*(Vearth.^2) - c.G * sun.mass * earth.mass * (1./Nearth);
    E_mSatellite = (1/2)*satellite.mass*(Vsatellite.^2) - c.G * sun.mass * satellite.mass * (1./NSatellite);

    E_m0Earth = (1/2)*earth.mass*(Vearth(1)^2) - c.G * sun.mass * earth.mass * (1/Nearth(1));
    E_m0Satellite = (1/2)*satellite.mass*(Vsatellite(1)^2) - c.G * sun.mass * satellite.mass * (1/NSatellite(1));

    E_earth= (E_mEerth-E_m0Earth)*100/abs(E_m0Earth);
    E_satellite= (E_mSatellite-E_m0Satellite)*100/abs(E_m0Satellite);

    figure;
    hold on;


    plot(results.time / 86400, E_earth, 'b', 'LineWidth', 1.5);
    plot(results.time / 86400, E_satellite, 'r', 'LineWidth', 1.5);

    xlabel('Time (days)');
    ylabel('Relative Error (%)');

    title('Mechanical Energy conservative');

    legend('Earth','Satellite');

    grid on;
    hold off;


end