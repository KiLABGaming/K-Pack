#version 150

in vec4 vertexColor;
in vec2 slotHoverUV;
in float slotHover;

uniform vec4 ColorModulator;

out vec4 fragColor;

void main() {
    vec4 color = vertexColor;
    if (slotHover > 0.5) {
        vec2 p = clamp(floor(slotHoverUV * 16.0), 0.0, 15.0);
        bool edgeX = p.x == 0.0 || p.x == 15.0;
        bool edgeY = p.y == 0.0 || p.y == 15.0;
        if (edgeX && edgeY) {
            discard;
        }
        color = (edgeX || edgeY) ? vec4(0.6157, 0.3020, 1.0000, 0.8627) : vec4(0.3725, 0.1529, 0.8039, 0.3137);
    }
    if (color.a == 0.0) {
        discard;
    }
    fragColor = color * ColorModulator;
}
