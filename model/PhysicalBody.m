classdef (Abstract) PhysicalBody < handle
    %PHYSICALBODY Summary of this class goes here
    %   Detailed explanation goes here

    properties (SetAccess = private)
        mass
        position
        velocity
    end

    methods
        function obj = PhysicalBody(mass, position, velocity)
            obj.mass = mass;
            obj.position = position;
            obj.velocity = velocity;
        end

        function d = distanceTo(obj, other)
            d = norm(obj.position - other.position);
        end
    end

    methods (Access = {?PhysicsEngine})

        function updateState(obj, position, velocity)
            obj.position = position;
            obj.velocity = velocity;
        end

        
    end
end