// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec2 texCoord;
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
    float facing = max(dot(NORMAL, TO_LIGHT_DIR), 0.0);
    DIFFUSE += LIGHT_COLOR * LIGHT_ATTENUATION * spotLightShape(TO_LIGHT_DIR, SPOT_FACTOR, VIEW_MATRIX) * facing * SHADOW_CONTRIB;
}

void POST_PROCESS()
{
    vec3 albedo = texture(colorTex, texCoord).rgb;
    vec3 light = (sampleBlocklight(lightmapUV, lightStyle) * shadeDot * sunShadow + DIFFUSE.rgb) * brightness;
    COLOR_SUM = vec4(applyFog(albedo * light + EMISSIVE), alpha);
}
