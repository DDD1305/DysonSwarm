function v = circularVelocity(body, centralBody, c)

% Calcul de la distance 
distance = norm(centralBody.position - body.position);

% Calcul de la vitesse circulaire

v = sqrt ( c.G * centralBody.mass / distance);

end 