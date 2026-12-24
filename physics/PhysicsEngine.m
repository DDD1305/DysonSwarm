classdef PhysicsEngine < handle

    properties

        constants
        integrator

    end

    methods (Access = public)
        function obj = PhysicsEngine(c, dt)
            obj.constants =c;
            obj.integrator = SemiImplicitEuler(dt);
        end

        function step(obj,sun, bodies)
            acceleration=zeros(numel(bodies), 3);
           
            for i = 1:numel(bodies)        
                acceleration(i,:) = obj.gravitationalAcceleration(bodies{i}, sun);

            end
            obj.integrator.step(bodies, acceleration);
        end

        function initVelocity(obj,body, centralBody)
            v = [0 (obj.circularVelocity(body, centralBody)) 0];

            body.updateState(body.position, v);
        end

    end



    methods (Access = private)
        function v = circularVelocity(obj, body, centralBody)
            distance = centralBody.distanceTo(body);
            v = sqrt ( obj.constants.G * centralBody.mass / distance);
        end 

        function a = gravitationalAcceleration(obj, body, centralBody)

            r = centralBody.position - body.position;

            distance = centralBody.distanceTo(body);

            a = obj.constants.G * centralBody.mass * r / distance^3;

        end
    end

end
