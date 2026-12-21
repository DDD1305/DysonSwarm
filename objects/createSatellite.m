function satellite = createSatellite(c)
satellite.mass = 1000;
satellite.edge = 2;
satellite.velocity = [0 0 0];
satellite.position = [0.75*c.AU 0 0];
end