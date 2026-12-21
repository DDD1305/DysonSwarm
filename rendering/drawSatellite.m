function h = drawSatellite(satellite)

edge = satellite.edge;

X1 = [0 0 0];
X2 = [edge 0 0];
X3 = [edge edge 0];
X4 = [0 edge 0];

X5 = [0 0 edge];
X6 = [edge 0 edge];
X7 = [edge edge edge];
X8 = [0 edge edge];


V = [X1; X2; X3; X4; X5; X6; X7; X8];

F = [1 2 6 5;
    2 3 7 6;
    3 4 8 7;
    4 1 5 8;
    1 4 3 2;
    5 6 7 8];

displayScale= 3e9;

V = (V - edge/2)* displayScale + satellite.position;


h = patch('Vertices', V, ...
    'Faces', F, ...
    'FaceColor', [1 0 0], ...
    'EdgeColor', 'black');
end