// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

function crandom() {
    return 2 * (Math.random() - 0.5);
}

function random(from, to) {
    return from + Math.random() * (to - from);
}

function bound(min, num, max) {
    return num >= min ? (num < max ? num : max) : min;
}

function saturate(x) {
    return bound(0, x, 1);
}

function smoothstep(t) {
    const x = saturate(t);
    return x * x * (3 - 2 * x);
}

function anglemod(v) {
    while (v >= 360)
        v = v - 360;
    while (v < 0)
        v = v + 360;

    return v;
}

function angleDistance(next, cur) {
    const delta = anglemod(next - cur);
    return delta > 180 ? delta - 360 : delta;
}

function vectoyaw(dir) {
    return Quaternion.lookAt(Qt.vector3d(0, 0, 0), dir).toEulerAngles().y;
}

function vectoangles(dir) {
    return Quaternion.lookAt(Qt.vector3d(0, 0, 0), dir).toEulerAngles();
}

function makevectors(angles) {
    const q = Quaternion.fromEulerAngles(angles);

    return {
        forward: q.times(Qt.vector3d(0, 0, -1)),
        up: q.times(Qt.vector3d(0, 1, 0)),
        right: q.times(Qt.vector3d(1, 0, 0))
    }
}

function vecLerp(a, b, t) {
    return a.plus(b.minus(a).times(t));
}

function quatAngle(a, b) {
    const cosine = b === undefined ? a.scalar : a.dotProduct(b);
    return 2 * Math.acos(Math.min(1, Math.abs(cosine))) * 180 / Math.PI;
}

function quatSlerp(a, b, t) {
    let bx = b.x, by = b.y, bz = b.z, bw = b.scalar;
    let dot = a.dotProduct(b);
    if (dot < 0) {
        bx = -bx; by = -by; bz = -bz; bw = -bw;
        dot = -dot;
    }
    if (dot > 0.9995) {
        const x = a.x + (bx - a.x) * t;
        const y = a.y + (by - a.y) * t;
        const z = a.z + (bz - a.z) * t;
        const w = a.scalar + (bw - a.scalar) * t;
        const inv = 1.0 / Math.sqrt(x * x + y * y + z * z + w * w);
        return Qt.quaternion(w * inv, x * inv, y * inv, z * inv);
    }
    const theta0 = Math.acos(Math.min(1, Math.max(-1, dot)));
    const theta = theta0 * t;
    const sinTheta = Math.sin(theta);
    const sinTheta0 = Math.sin(theta0);
    const s0 = Math.cos(theta) - dot * sinTheta / sinTheta0;
    const s1 = sinTheta / sinTheta0;
    return Qt.quaternion(a.scalar * s0 + bw * s1,
                         a.x * s0 + bx * s1,
                         a.y * s0 + by * s1,
                         a.z * s0 + bz * s1);
}
