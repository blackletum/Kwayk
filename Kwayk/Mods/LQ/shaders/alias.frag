// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

VARYING float shadeDot;

#include "lightMap.glsl"

float sunShadow = 1.0;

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
    float shade = clamp(dot(NORMAL, TO_LIGHT_DIR) * 4.0, 0.0, 1.0);
    sunShadow = min(sunShadow, mix(1.0, SHADOW_CONTRIB, shade));
}

void POINT_LIGHT()
{
    DIFFUSE += LIGHT_COLOR * LIGHT_ATTENUATION * SHADOW_CONTRIB;
}

void SPOT_LIGHT()
{
    DIFFUSE += LIGHT_COLOR * LIGHT_ATTENUATION * SPOT_FACTOR * SHADOW_CONTRIB;
}

void POST_PROCESS()
{
    vec3 albedo = texture(colorTex, vec2(UV0.x, 1.0 - UV0.y)).rgb;

    vec3 block = sampleBlocklight(lightmapUV, lightStyle);
    if (minLight > 0.0)
        block = max(block, vec3(minLight / 100.0));

    vec3 light = block * shadeDot * sunShadow + DIFFUSE.rgb;
    COLOR_SUM = vec4(applyFog(albedo * light + EMISSIVE), alpha);
}
