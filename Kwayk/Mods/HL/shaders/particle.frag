// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec2 texCoord;
VARYING vec4 particleColor;

float particleTexel(ivec2 texel)
{
    const int corner = 1;
    if (texel.x < corner || texel.x >= 4 + corner || texel.y < corner || texel.y >= 4 + corner)
        return 0.0;
    if ((texel.x == corner || texel.x == 3 + corner) && (texel.y == corner || texel.y == 3 + corner))
        return 0.0;
    return 1.0;
}

float particleAlpha(vec2 st)
{
    vec2 p = st * 8.0 - 0.5;
    ivec2 i = ivec2(floor(p));
    vec2 f = fract(p);
    ivec2 lo = clamp(i, ivec2(0), ivec2(7));
    ivec2 hi = clamp(i + 1, ivec2(0), ivec2(7));
    float top = mix(particleTexel(ivec2(lo.x, lo.y)), particleTexel(ivec2(hi.x, lo.y)), f.x);
    float bottom = mix(particleTexel(ivec2(lo.x, hi.y)), particleTexel(ivec2(hi.x, hi.y)), f.x);
    return mix(top, bottom, f.y);
}

void MAIN()
{
    FRAGCOLOR = vec4(particleColor.rgb, particleColor.a * particleAlpha(texCoord));
}
