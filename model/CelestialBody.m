classdef CelestialBody < PhysicalBody

    properties (SetAccess = private)
        radius
    end

    methods
        function obj = CelestialBody(mass, position, velocity, radius)

            obj@PhysicalBody(mass, position, velocity);

            obj.radius = radius;
        end
    end
end