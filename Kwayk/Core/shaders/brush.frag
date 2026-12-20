// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec4 lightStyle;

#include "lightMap.glsl"
#include "renderMode.glsl"

float sunShadow = 1.0;

// the face's own gradient: the mip level does not jump
vec4 stripTexture(sampler2D tex, vec2 uv, int stripFrame)
{
    vec2 scale = vec2(1.0 / float(currentFrameCount), 1.0);
    vec2 stripUV = vec2((fract(uv.x) + float(stripFrame)) * scale.x, uv.y);
    return textureGrad(tex, stripUV, dFdx(uv) * scale, dFdy(uv) * scale);
}

void MAIN()
{
    vec4 baseColor1 = stripTexture(colorTex1, UV1 + uvOffset, stripFrame1);
    vec4 baseColor2 = stripTexture(colorTex2, UV1 + uvOffset, stripFrame2);
    float texAlpha = mix(baseColor1.a, baseColor2.a, fract(time));

    BASE_COLOR = vec4(1.0, 1.0, 1.0, texAlpha);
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
    vec4 baseColor1 = stripTexture(colorTex1, UV1 + uvOffset, stripFrame1);
    vec4 baseColor2 = stripTexture(colorTex2, UV1 + uvOffset, stripFrame2);
    float blendFactor = fract(time);
    vec4 c = applyRenderMode(mix(baseColor1, baseColor2, blendFactor));

    if (!hasLightmap) {
        COLOR_SUM = vec4(applyFog(c.rgb), c.a);
        return;
    }

    vec3 fb1 = useFullbright1 ? stripTexture(fullbrightColorTex1, UV1 + uvOffset, stripFrame1).rgb : vec3(0.0);
    vec3 fb2 = useFullbright2 ? stripTexture(fullbrightColorTex2, UV1 + uvOffset, stripFrame2).rgb : vec3(0.0);

    vec3 light = sampleBlocklight(UV0, lightStyle) * sunShadow + DIFFUSE.rgb;
    COLOR_SUM.rgb = applyFog(c.rgb * light + mix(fb1, fb2, blendFactor) + EMISSIVE);
}
