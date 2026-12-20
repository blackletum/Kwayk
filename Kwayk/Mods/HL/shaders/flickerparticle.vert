// SPDX-License-Identifier: GPL-3.0-or-later

#define PI 3.14159265359

VARYING vec2 texCoord;
VARYING vec4 particleColor;

const vec3 sparkRamp[9] = vec3[9](
    vec3(255.0, 255.0, 255.0), // 0xfe
    vec3(255.0, 247.0, 199.0), // 0xfd
    vec3(255.0, 243.0, 147.0), // 0xfc
    vec3(255.0, 243.0, 27.0),  // 0x6f
    vec3(239.0, 203.0, 31.0),  // 0x6e
    vec3(223.0, 171.0, 39.0),  // 0x6d
    vec3(207.0, 143.0, 43.0),  // 0x6c
    vec3(127.0, 59.0, 43.0),   // 0x67
    vec3(35.0, 19.0, 7.0)      // 0x60
);

void MAIN()
{
    vec3 org = (INSTANCE_MODEL_MATRIX * vec4(0.0, 0.0, 0.0, 1.0)).xyz;
    float side = length(INSTANCE_MODEL_MATRIX[0].xyz) * 100.0;
    vec3 right = vec3(VIEW_MATRIX[0][0], VIEW_MATRIX[1][0], VIEW_MATRIX[2][0]);
    vec3 up = vec3(VIEW_MATRIX[0][1], VIEW_MATRIX[1][1], VIEW_MATRIX[2][1]);
    vec3 position = org + (up * (0.5 - UV0.x) + right * (0.5 - UV0.y)) * side;
    texCoord = UV0;

    vec3 axis = INSTANCE_MODEL_MATRIX[0].xyz;
    float phase = fract(atan(axis.y, axis.x) / (2.0 * PI));
    vec3 color = sparkRamp[min(int(phase * 9.0), 8)] / 255.0;

    bool drawn = (INSTANCE_INDEX + group) % 4 == 0;
    particleColor = vec4(color, drawn ? INSTANCE_COLOR.a : 0.0);

    POSITION = VIEWPROJECTION_MATRIX * vec4(position, 1.0);
}
