classdef SemiImplicitEuler < Integrator

    methods 
        function obj = SemiImplicitEuler(dt)
            obj@Integrator(dt);
        end

        function step(obj, bodies, acceleration)

            for i = 1:numel(bodies)

                newVelocity = bodies{i}.velocity + acceleration(i,:) * obj.dt;

                newPosition = bodies{i}.position + newVelocity * obj.dt;

                bodies{i}.updateState(newPosition, newVelocity);
            end
        end
    end
end

