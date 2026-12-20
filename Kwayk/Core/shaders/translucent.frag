// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec2 texCoord;
VARYING vec3 vertColor;

#include "renderMode.glsl"

void MAIN()
{
    vec4 c = applyRenderMode(texture(colorTex, texCoord));
    FRAGCOLOR = vec4(c.rgb * vertColor, c.a);
}
