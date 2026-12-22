classdef (Abstract) Renderer < handle
    %RENDERER Summary of this class goes here
    %   Detailed explanation goes here

    properties (SetAccess = private, GetAccess = protected)
        body
        transform

    end

    methods
        function obj = Renderer(body)
            obj.body = body;
            obj.transform = hgtransform;

            obj.update();

        end

        function update(obj)
            obj.transform.Matrix = makehgtform(...
                'translate', obj.body.position);
        end
    end
end