// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec3 skyDir;

void MAIN()
{
    FRAGCOLOR = vec4(texture(skyMap, normalize(skyDir) * vec3(-1.0, 1.0, 1.0)).rgb, 1.0);
}
