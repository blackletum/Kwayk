// SPDX-License-Identifier: GPL-3.0-or-later

#version 440

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec4 color;
    float brightness;
};
layout(binding = 1) uniform sampler2D source;

// alpha 0: additive
void main() {
    vec4 texel = texture(source, qt_TexCoord0);
    fragColor = vec4(texel.rgb * color.rgb * (brightness / 255.0), 0.0) * qt_Opacity;
}
