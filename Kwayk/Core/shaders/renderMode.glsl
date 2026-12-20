// SPDX-License-Identifier: GPL-3.0-or-later

vec4 applyRenderMode(vec4 texel)
{
    vec4 c = (useTexture ? texel : vec4(1.0)) * renderColor;
    if (alphaTest && c.a <= alphaRef)
        discard;
    return c;
}
