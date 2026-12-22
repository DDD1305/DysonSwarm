classdef Satellite < PhysicalBody

    properties (SetAccess = private)
        edge
    end

    methods
        function obj = Satellite(mass, position, velocity, edge)

            obj@PhysicalBody(mass, position, velocity);

            obj.edge = edge;
        end
    end
end