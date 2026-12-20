// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec3 texCoord;

void MAIN()
{
    vec3 pos = VERTEX;
    texCoord = pos - CAMERA_POSITION;
    texCoord.y *= 3.0;
    POSITION = MODELVIEWPROJECTION_MATRIX * vec4(pos, 1.0f);
}
