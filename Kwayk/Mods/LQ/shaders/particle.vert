// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#include "tonemapping.glsllib"

VARYING vec4 particleColor;

void MAIN()
{
    particleColor = qt_linearTosRGB(INSTANCE_COLOR);
    POSITION = INSTANCE_MODELVIEWPROJECTION_MATRIX * vec4(VERTEX, 1.0);
}
