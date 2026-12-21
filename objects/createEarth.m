function earth = createEarth(c)
    earth.mass = 5.9722e24;
    earth.radius = 6.31e6;
    earth.velocity = [0 0 0];
    earth.position = [c.AU 0 0];
end