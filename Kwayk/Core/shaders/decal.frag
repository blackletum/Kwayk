// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec2 texCoord;
VARYING float fade;

void MAIN()
{
    vec4 color = texture(colorTex, texCoord);
    FRAGCOLOR = vec4(color.rgb, color.a * alpha * fade);
}
