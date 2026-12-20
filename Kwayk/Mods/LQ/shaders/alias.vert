// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

VARYING float shadeDot;

float avertexnormalDot(vec3 normal)
{
    float d = dot(normalize(mat3(MODEL_MATRIX) * normal), normalize(vec3(0.0, 1.0, -1.0)));
    if (d < 0.0)
        return 1.0 + d * (13.0 / 44.0);
    return 1.0 + d;
}

void MAIN()
{
    shadeDot = mix(avertexnormalDot(NORMAL), avertexnormalDot(TANGENT), blend);

    VERTEX = mix(VERTEX, BINORMAL, blend);
    NORMAL = mix(NORMAL, TANGENT, blend);
}
