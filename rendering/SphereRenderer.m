classdef SphereRenderer < Renderer


    properties
        color
        scaleFactor
    end

    methods
        function obj = SphereRenderer(body, color, scaleFactor)
            obj@Renderer(body);
            obj.color = color;
            obj.scaleFactor = scaleFactor;

            displayRadius = body.radius * scaleFactor;

            [x,y,z]= sphere(100);
            surf(x * displayRadius, ...
                 y * displayRadius, ...
                 z * displayRadius, ...
                 'Parent', obj.transform, ...
                 'FaceColor', color, ...
                 'EdgeColor','none');
        end
    end
end