// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec2 texCoord;
VARYING vec3 vertColor;

void MAIN()
{
    texCoord = UV0;
    if (flipU)
        texCoord.x = 1.0 - texCoord.x;
    if (flipV)
        texCoord.y = 1.0 - texCoord.y;
    vertColor = COLOR.rgb;
    POSITION = MODELVIEWPROJECTION_MATRIX * vec4(VERTEX, 1.0);
}
