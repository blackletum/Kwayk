// SPDX-License-Identifier: GPL-3.0-or-later

void MAIN()
{
    vec4 col = texture(INPUT, INPUT_UV);
    if (modulate)
        col.rgb *= mix(vec3(1.0), color.rgb, color.a);
    else
        col.rgb = mix(col.rgb, color.rgb, color.a);
    FRAGCOLOR = col;
}
