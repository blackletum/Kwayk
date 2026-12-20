// SPDX-License-Identifier: GPL-3.0-or-later

VARYING vec2 texCoord;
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
    if (WEIGHTS != vec4(0.0)) {
        mat4 skinMatrix = BONE_TRANSFORMS[JOINTS.x] * WEIGHTS.x
                        + BONE_TRANSFORMS[JOINTS.y] * WEIGHTS.y
                        + BONE_TRANSFORMS[JOINTS.z] * WEIGHTS.z
                        + BONE_TRANSFORMS[JOINTS.w] * WEIGHTS.w;
        mat3 normalMatrix = mat3(BONE_NORMAL_TRANSFORMS[JOINTS.x]) * WEIGHTS.x
                          + mat3(BONE_NORMAL_TRANSFORMS[JOINTS.y]) * WEIGHTS.y
                          + mat3(BONE_NORMAL_TRANSFORMS[JOINTS.z]) * WEIGHTS.z
                          + mat3(BONE_NORMAL_TRANSFORMS[JOINTS.w]) * WEIGHTS.w;
        VERTEX = (skinMatrix * vec4(VERTEX, 1.0)).xyz;
        NORMAL = normalMatrix * NORMAL;
    }

    POSITION = MODELVIEWPROJECTION_MATRIX * vec4(VERTEX, 1.0);
    shadeDot = avertexnormalDot(NORMAL);

    if (!chrome) {
        texCoord = UV0;
        return;
    }

    vec3 bindOrigin = texelFetch(jointOriginTex, ivec2(JOINTS.x, 0), 0).xyz;
    vec3 boneOrigin = (BONE_TRANSFORMS[JOINTS.x] * vec4(bindOrigin, 1.0)).xyz;
    vec3 normal = normalize(NORMAL_MATRIX * NORMAL);
    vec3 tmp = normalize(boneOrigin - CAMERA_POSITION);
    // the camera's right: the first row of the view matrix
    vec3 viewRight = vec3(VIEW_MATRIX[0][0], VIEW_MATRIX[1][0], VIEW_MATRIX[2][0]);
    vec3 chromeUp = normalize(cross(tmp, viewRight));
    vec3 chromeRight = normalize(cross(chromeUp, tmp));

    float s = (dot(normal, chromeRight) + 1.0) * 32.0;
    float t = (dot(normal, chromeUp) + 1.0) * 32.0;

    vec2 size = vec2(textureSize(colorTex, 0));
    texCoord = vec2(s / size.x, 1.0 - t / size.y);
}
