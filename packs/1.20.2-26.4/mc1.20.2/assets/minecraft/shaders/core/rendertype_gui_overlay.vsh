#version 150

in vec3 Position;
in vec4 Color;

uniform mat4 ModelViewMat;
uniform mat4 ProjMat;

out vec4 vertexColor;
out vec2 slotHoverUV;
out float slotHover;

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    vertexColor = Color;
    slotHover = all(lessThan(abs(Color - vec4(1.0, 1.0, 1.0, 128.0 / 255.0)), vec4(0.5 / 255.0))) ? 1.0 : 0.0;
    int corner = gl_VertexID % 4;
    slotHoverUV = vec2(corner >= 2 ? 1.0 : 0.0, (corner == 1 || corner == 2) ? 1.0 : 0.0);
}
