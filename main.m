clear;
clc;
close all;

%% Dependencies
addpath('physics', "physics/integrator");
addpath('rendering');
addpath('model');
addpath('config');
addpath("initialization");

%% Initialization
c = constants();

dt = 3600;
dt = dt *10;

sun = createSun();
earth = createEarth(c);
satellite = createSatellite(c);

engine = PhysicsEngine(c, dt);

%% Rendering
fig = figure;
hold on;
axis equal;
grid on;
view(3);

xlabel('X (m)');
ylabel('Y (m)');
zlabel('Z (m)');

xlim([-1.2 1.2] * c.AU);
ylim([-1.2 1.2] * c.AU);
zlim([-1.2 1.2] * c.AU);

title('Dyson Swarm Simulation');

sunRenderer = SphereRenderer(sun, [1 0.65 0], 30);
earthRenderer = SphereRenderer(earth, [0 0 1], 1200);
satelliteRenderer = CubeRenderer(satellite, [1 0 0], 3e9);


engine.initVelocity(earth, sun);
engine.initVelocity(satellite, sun);



bodies = {earth, satellite};
renderer = {sunRenderer ,earthRenderer, satelliteRenderer};


while isgraphics(fig)


    % Physics
    engine.step(sun, bodies);

    % Rendering
    for i = 1:numel(renderer)
        renderer{i}.update()
    end

    drawnow;
    pause(0.01);
end