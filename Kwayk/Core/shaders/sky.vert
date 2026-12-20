// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec3 skyDir;

void MAIN()
{
    skyDir = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz - CAMERA_POSITION;
    POSITION = MODELVIEWPROJECTION_MATRIX * vec4(VERTEX, 1.0);
}
