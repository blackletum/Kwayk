// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec3 texCoord;

void MAIN()
{
    // the Quake x and y of the view direction
    vec2 uv = -normalize(texCoord).zx * (189.0 / 64.0);

    vec4 alpha_color = texture(alphaColorTex, uv + time1);
    vec4 solid_color = texture(solidColorTex, uv + time2);

    FRAGCOLOR = vec4(mix(solid_color.rgb, alpha_color.rgb, alpha_color.a), 1.0);
}
