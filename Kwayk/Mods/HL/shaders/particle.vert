// SPDX-License-Identifier: GPL-3.0-or-later

#include "tonemapping.glsllib"

VARYING vec2 texCoord;
VARYING vec4 particleColor;

void MAIN()
{
    vec3 org = (INSTANCE_MODEL_MATRIX * vec4(0.0, 0.0, 0.0, 1.0)).xyz;
    float side = length(INSTANCE_MODEL_MATRIX[0].xyz) * 100.0;
    vec3 right = vec3(VIEW_MATRIX[0][0], VIEW_MATRIX[1][0], VIEW_MATRIX[2][0]);
    vec3 up = vec3(VIEW_MATRIX[0][1], VIEW_MATRIX[1][1], VIEW_MATRIX[2][1]);

    vec3 position = org + (up * (0.5 - UV0.x) + right * (0.5 - UV0.y)) * side;
    texCoord = UV0;
    
    particleColor = qt_linearTosRGB(INSTANCE_COLOR);
    POSITION = VIEWPROJECTION_MATRIX * vec4(position, 1.0);
}
