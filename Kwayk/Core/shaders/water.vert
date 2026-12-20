// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec4 lightStyle;
VARYING float underwater;

void MAIN()
{
    lightStyle = COLOR;
    NORMAL = normalize(mat3(MODEL_MATRIX) * NORMAL);

    if (abs(NORMAL.y) < 0.9) {
        POSITION = vec4(2.0, 2.0, 2.0, 1.0);
        return;
    }

    vec3 worldPos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
    underwater = worldPos.y > CAMERA_POSITION.y ? 1.0 : 0.0;

    POSITION = VIEWPROJECTION_MATRIX * vec4(worldPos, 1.0);
}
