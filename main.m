clear;
clc;
close all;

%% Dependencies
addpath('physics');
addpath('rendering');
addpath('objects');
addpath('config');

%% Initialization
c = constants();

sun = createSun();
earth = createEarth(c);
satellite = createSatellite(c);

%% Rendering
figure;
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

hSun = drawSun(sun);
hEarth = drawEarth(earth);
hSatellite = drawSatellite(satellite);

vEarth= circularVelocity(earth, sun, c);

earth.velocity = [0 vEarth 0];

VSatellite = circularVelocity(satellite, sun, c);

satellite.velocity=[0 VSatellite 0];

dt = 3600;

dt = dt *10;

bodies = {earth, satellite};
displacement={0,0};
hBodies = {hEarth, hSatellite};

while isgraphics(hEarth)

    % Physics

    

    for i = 1:numel(bodies)        
        acceleration = gravitationalAcceleration(bodies{i}, sun, c);
    
        bodies{i}.velocity = bodies{i}.velocity + acceleration * dt;
    
        displacement{i} = bodies{i}.velocity * dt;
    
        bodies{i}.position = bodies{i}.position + displacement{i};
    end

    % Rendering
    for i = 1:numel(hBodies)

        h = hBodies{i};
        d = displacement{i};

        if isgraphics(h, 'patch')
            h.Vertices = h.Vertices + d;
        else
            h.XData = h.XData + d(1);
            h.YData = h.YData + d(2);
            h.ZData = h.ZData + d(3);
        end

    end
    
    drawnow;
    pause(0.01);
end