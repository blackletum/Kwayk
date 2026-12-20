// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

#define PI 3.14159265359

VARYING vec4 lightStyle;

#include "lightMap.glsl"

void MAIN()
{
    BASE_COLOR = vec4(1.0);
    METALNESS = 0.0;
    ROUGHNESS = 1.0;
    SPECULAR_AMOUNT = 0.0;
    EMISSIVE_COLOR = emissiveColor.rgb * emissiveIntensity;
}

void AMBIENT_LIGHT()
{
}

void DIRECTIONAL_LIGHT()
{
}

void POINT_LIGHT()
{
    DIFFUSE += LIGHT_COLOR * LIGHT_ATTENUATION;
}

void SPOT_LIGHT()
{
    DIFFUSE += LIGHT_COLOR * LIGHT_ATTENUATION * SPOT_FACTOR;
}

void POST_PROCESS()
{
    // Quake turbulent UV: sine offset on the flipped texture coordinate.
    vec2 uv = vec2(UV1.x, 1.0 - UV1.y) + vec2(sin(UV1.y * PI + time), sin(UV1.x * PI + time)) * 0.125;
    vec3 baseColor = texture(colorTex, uv).rgb;

    vec3 light = sampleBlocklight(UV0, lightStyle) + DIFFUSE.rgb;
    COLOR_SUM = vec4(baseColor * light + EMISSIVE, alpha);
}
