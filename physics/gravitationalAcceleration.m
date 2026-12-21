function a = gravitationalAcceleration(body, centralBody, c)

r = centralBody.position - body.position;

distance = norm(r);

a = c.G * centralBody.mass * r / distance^3;

end