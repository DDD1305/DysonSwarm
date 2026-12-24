classdef (Abstract) Integrator < handle

    properties (SetAccess = protected)
        dt
    end

    methods (Access = protected)
        function obj = Integrator(dt)
            obj.dt = dt;
        end
    end

    methods (Abstract)
        step(obj,bodies, acceleration)
    
    end



end