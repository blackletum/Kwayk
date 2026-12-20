// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec4 particleColor;

void MAIN()
{
    FRAGCOLOR = particleColor;
}
