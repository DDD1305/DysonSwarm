function earth = createEarth(c)
    earth = CelestialBody(5.9722e24, [c.AU 0 0], [0 0 0], 6.371e6);
end