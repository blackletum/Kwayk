// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec4 lightStyle;
VARYING float underwater;

#define SSR_SCREEN_TEXTURE SCREEN_TEXTURE
#define SSR_DEPTH_TEXTURE DEPTH_TEXTURE
#define SSR_VIEW_MATRIX VIEW_MATRIX
#define SSR_PROJECTION_MATRIX PROJECTION_MATRIX
#define SSR_INVERSE_PROJECTION_MATRIX INVERSE_PROJECTION_MATRIX
#define SSR_NEAR_CLIP_VALUE NEAR_CLIP_VALUE
#define SSR_FRAMEBUFFER_Y_UP FRAMEBUFFER_Y_UP
#define SSR_NDC_Y_UP NDC_Y_UP

#include "material_screenspacereflections.glsllib"
#include "lightMap.glsl"

float traceReflection(vec3 worldPosition, vec3 viewVector, vec3 normal, out vec2 hitUV);

vec3 refraction;
vec3 reflection;
float fog;
float surfaceAlpha;
float fresnel;
float visibility;

float linearDepth(float depth)
{
    float n = CAMERA_PROPERTIES.x;
    float f = CAMERA_PROPERTIES.y;
    return n * f / (f - depth * (f - n));
}

void MAIN()
{
    EMISSIVE_COLOR = emissiveColor.rgb * emissiveIntensity;

    vec2 slope = vec2(0.0);
    if (ripples) {
        vec2 uv = VAR_WORLD_POSITION.xz * rippleScale;
        vec3 n1 = texture(normalMap, uv * 0.5 + vec2(time * rippleSpeed, 0.0)).xyz * 2.0 - 1.0;
        vec3 n2 = texture(normalMap, uv * 0.7 - vec2(0.0, time * rippleSpeed * 0.75)).xyz * 2.0 - 1.0;
        vec2 uv45 = vec2(uv.x + uv.y, uv.y - uv.x);
        vec3 n3 = texture(normalMap, uv45 * 0.15 + vec2(time * rippleSpeed * 0.3)).xyz * 2.0 - 1.0;
        slope = n1.xy + n2.xy + n3.xy * 2.0;
    }
    vec2 ripple = slope * rippleStrength;
    vec3 rippleNormal = normalize(vec3(slope.x * rippleTilt, 1.0, slope.y * rippleTilt));

    vec2 screenUV = FRAGCOORD.xy / vec2(textureSize(SCREEN_TEXTURE, 0));
    float surfaceDistance = linearDepth(FRAGCOORD.z);
    float bottomDistance = linearDepth(texture(DEPTH_TEXTURE, screenUV).r);

    if (abs(bottomDistance - surfaceDistance) <= 0.001)
        discard;

    vec2 refractUV = screenUV + ripple * clamp((bottomDistance - surfaceDistance) / refractFade, 0.0, 1.0);
    float refractDistance = linearDepth(texture(DEPTH_TEXTURE, refractUV).r);
    if (refractDistance < surfaceDistance) {
        refractUV = screenUV;
        refractDistance = bottomDistance;
    }

    refraction = texture(SCREEN_TEXTURE, refractUV).rgb;
    fog = 1.0 - exp(-max(refractDistance - surfaceDistance, 0.0) / fogDistance);
    if (bottomDistance < surfaceDistance)
        fog = 1.0;
    surfaceAlpha = alpha;

    if (underwater > 0.5) {
        fog = 0.0;
        surfaceAlpha = underwaterAlpha;
        fresnel = 0.0;
        visibility = 0.0;
        reflection = vec3(0.0);
        return;
    }

    if (!reflections || reflectivity <= 0.0) {
        fresnel = 0.0;
        visibility = 0.0;
        reflection = vec3(0.0);
        return;
    }

    vec3 toCamera = normalize(CAMERA_POSITION - VAR_WORLD_POSITION);
    fresnel = 0.02 + 0.98 * pow(1.0 - max(dot(toCamera, rippleNormal), 0.0), 5.0);

    vec2 hitUV;
    visibility = traceReflection(VAR_WORLD_POSITION, VIEW_VECTOR, rippleNormal, hitUV);
    reflection = texture(SCREEN_TEXTURE, hitUV + ripple).rgb;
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
}

void POST_PROCESS()
{
    vec3 light = sampleBlocklight(UV0, lightStyle) + DIFFUSE.rgb;
    vec3 water = waterColor.rgb * light;
    vec3 deep = mix(refraction, water, fog);
    vec3 color = mix(deep, water, surfaceAlpha);
    COLOR_SUM = vec4(applyFog(mix(color, reflection, fresnel * visibility * reflectivity) + EMISSIVE), 1.0);
}
