// SPDX-License-Identifier: GPL-3.0-or-later

vec3 addDynamicLight(vec3 pos, int i)
{
    vec4 origin = texelFetch(dynamicLightTex, ivec2(i * 3 + 0, 0), 0);
    vec4 color  = texelFetch(dynamicLightTex, ivec2(i * 3 + 1, 0), 0);

    if (dot(color.rgb, color.rgb) == 0.0)
        return vec3(0.0);

    vec4 falloff = texelFetch(dynamicLightTex, ivec2(i * 3 + 2, 0), 0);

    float dist = length(pos - origin.xyz) * 100.0;
    float radius = falloff.x * 100.0;
    float minlight = falloff.y * 100.0;
    if (dist > radius - minlight)
        return vec3(0.0);

    float brightness = (radius - dist) / 256.0;
    return color.rgb * brightness;
}

float spotLightShape(vec3 toLight, float spotFactor, mat4 viewMatrix)
{
    if (!useSpotLightCookie)
        return spotFactor;

    vec3 viewRight = vec3(viewMatrix[0][0], viewMatrix[1][0], viewMatrix[2][0]);
    vec3 viewUp = vec3(viewMatrix[0][1], viewMatrix[1][1], viewMatrix[2][1]);
    vec3 viewForward = -vec3(viewMatrix[0][2], viewMatrix[1][2], viewMatrix[2][2]);

    vec3 dir = -toLight;
    float f = dot(dir, viewForward);
    if (f <= 0.0)
        return 0.0;

    float x = dot(dir, viewRight);
    float y = dot(dir, viewUp);
    vec2 uv = vec2(0.5 + 0.5 * x / f / 0.5774,
                   0.5 - 0.5 * y / f / 0.5774);
    if (uv.x < 0.0 || uv.x > 1.0)
        return 0.0;
    if (uv.y < 0.0 || uv.y > 1.0)
        return 0.0;
    return textureLod(spotLightCookieTex, uv, 0.0).r;
}

vec3 sampleBlocklight(vec2 uv, vec4 lightStyle)
{
    if (!useLightmap)
        return vec3(1.0);
    if (uv.x < 0.0)
        return vec3(1.0);

    vec4 style0 = texture(lightStyleColorTex, vec2(lightStyle.r * 255.0 / 64.0 + 1.0 / 128.0, 0.0));
    vec4 style1 = texture(lightStyleColorTex, vec2(lightStyle.g * 255.0 / 64.0 + 1.0 / 128.0, 0.0));
    vec4 style2 = texture(lightStyleColorTex, vec2(lightStyle.b * 255.0 / 64.0 + 1.0 / 128.0, 0.0));
    vec4 style3 = texture(lightStyleColorTex, vec2(lightStyle.a * 255.0 / 64.0 + 1.0 / 128.0, 0.0));

    float scale0 = style0.r * 255.0 + style0.g * 255.0 * 256.0;
    float scale1 = style1.r * 255.0 + style1.g * 255.0 * 256.0;
    float scale2 = style2.r * 255.0 + style2.g * 255.0 * 256.0;
    float scale3 = style3.r * 255.0 + style3.g * 255.0 * 256.0;

    vec3 lightmap0 = texture(lightmapColorTex, vec2(uv.x * 0.25, uv.y)).rgb;
    vec3 lightmap1 = texture(lightmapColorTex, vec2((uv.x + 1.0) * 0.25, uv.y)).rgb;
    vec3 lightmap2 = texture(lightmapColorTex, vec2((uv.x + 2.0) * 0.25, uv.y)).rgb;
    vec3 lightmap3 = texture(lightmapColorTex, vec2((uv.x + 3.0) * 0.25, uv.y)).rgb;

    vec3 light = (lightmap0 * scale0 + lightmap1 * scale1 + lightmap2 * scale2 + lightmap3 * scale3) / 128.0;
    if (dynamicLighting) {
        for (int i = 0; i < maxNumDynamicLights; ++i)
            light += addDynamicLight(qt_varWorldPos, i);
    }
    return light;
}

vec3 applyFog(vec3 color)
{
    float visible = exp(-fogDensity * length(qt_cameraPosition - qt_varWorldPos));
    return mix(fogColor.rgb, color, visible);
}
