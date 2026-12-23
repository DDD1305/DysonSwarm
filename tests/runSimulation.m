function results = runSimulation(dt, duration)

% timerTotal = tic;

%% Initialization Body
c = constants();

sun = createSun();
earth = createEarth(c);
satellite = createSatellite(c);

engine = PhysicsEngine(c);

%% Initialization Velocity

engine.initVelocity(earth, sun);
engine.initVelocity(satellite, sun);

%% Initialization results

N = floor(duration / dt) +1;

results.earth.position = zeros(N, 3);
results.earth.velocity = zeros(N, 3);
results.satellite.position = zeros(N, 3);
results.satellite.velocity = zeros(N, 3);
results.time = (0:N-1)' *dt;

bodies = {earth, satellite};
% timerPhysics = tic;
for i = 1:N


    engine.step(sun, bodies, dt);

    
    results.time(i,:) = i;
    results.earth.position(i, :) = earth.position;
    results.earth.velocity(i, :) = earth.velocity;
    results.satellite.position(i, :) = satellite.position;
    results.satellite.velocity(i, :) = satellite.velocity;

end
% physicsTime = toc(timerPhysics);
% totalTime = toc(timerTotal);
% 
% fprintf('Total      : %.6f s\n', totalTime);
% fprintf('Physics    : %.6f s\n', physicsTime);
% fprintf('Other      : %.6f s\n', totalTime - physicsTime);
% fprintf('Physics    : %.2f %%\n', physicsTime / totalTime * 100);
end

