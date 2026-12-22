classdef PhysicsEngine < handle

    properties

        constants

    end

    methods (Access = public)
        function obj = PhysicsEngine(c)
            obj.constants =c;
        end

        function step(obj,sun, bodies, dt)
            acceleration=zeros(numel(bodies), 3);
           
            for i = 1:numel(bodies)        
                acceleration(i,:) = obj.gravitationalAcceleration(bodies{i}, sun);

            end
            for i = 1:numel(bodies)

                newVelocity = bodies{i}.velocity + acceleration(i,:) * dt;

                newPosition = bodies{i}.position + newVelocity * dt;

                bodies{i}.updateState(newPosition, newVelocity);
            end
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
