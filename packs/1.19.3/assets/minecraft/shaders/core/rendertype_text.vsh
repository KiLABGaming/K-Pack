#version 150

#moj_import <fog.glsl>

in vec3 Position;
in vec4 Color;
in vec2 UV0;
in ivec2 UV2;

uniform sampler2D Sampler2;

uniform mat4 ModelViewMat;
uniform mat4 ProjMat;
uniform mat3 IViewRotMat;
uniform int FogShape;

out float vertexDistance;
out vec4 vertexColor;
out vec2 texCoord0;

vec4 kpackLabel(vec4 c) {
    if (all(lessThan(abs(c.rgb - vec3(64.0 / 255.0)), vec3(0.5 / 255.0)))) {
        c.rgb = vec3(0.7765, 0.7922, 0.8392);
    }
    return c;
}

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    vertexDistance = fog_distance(ModelViewMat, IViewRotMat * Position, FogShape);
    vertexColor = kpackLabel(Color) * texelFetch(Sampler2, UV2 / 16, 0);
    texCoord0 = UV0;
}
