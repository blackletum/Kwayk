// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Helpers

import Kwayk.Core

Node {
    readonly property var bulletSources: [
        Qt.resolvedUrl("Assets/decals/bullet_0.png"),
        Qt.resolvedUrl("Assets/decals/bullet_1.png"),
        Qt.resolvedUrl("Assets/decals/bullet_2.png"),
        Qt.resolvedUrl("Assets/decals/bullet_3.png"),
        Qt.resolvedUrl("Assets/decals/bullet_4.png"),
        Qt.resolvedUrl("Assets/decals/bullet_5.png"),
        Qt.resolvedUrl("Assets/decals/bullet_6.png"),
        Qt.resolvedUrl("Assets/decals/bullet_7.png")
    ]

    readonly property var bloodSources: [
        Qt.resolvedUrl("Assets/decals/blood_0.png"),
        Qt.resolvedUrl("Assets/decals/blood_1.png"),
        Qt.resolvedUrl("Assets/decals/blood_2.png"),
        Qt.resolvedUrl("Assets/decals/blood_3.png"),
        Qt.resolvedUrl("Assets/decals/blood_4.png"),
        Qt.resolvedUrl("Assets/decals/blood_5.png"),
        Qt.resolvedUrl("Assets/decals/blood_6.png"),
        Qt.resolvedUrl("Assets/decals/blood_7.png")
    ]

    Decals {
        id: bulletMarks
        rotationVariation: Qt.vector3d(0, 0, 180)
        lifeSpan: 25000
        lifeSpanVariation: 5000
    }

    Decals {
        id: explosionMarks
        rotationVariation: Qt.vector3d(0, 0, 180)
        lifeSpan: 25000
        lifeSpanVariation: 5000
    }

    Decals {
        id: bloodMarks
        rotationVariation: Qt.vector3d(0, 0, 180)
        lifeSpan: 25000
        lifeSpanVariation: 5000
    }

    function spawn(decals, sources, org, normal, size) {
        decals.source = sources[Math.floor(Math.random() * sources.length)];
        const rotation = Quaternion.lookAt(Qt.vector3d(0, 0, 0), normal).toEulerAngles();
        decals.spawn(org, rotation, size, []);
    }

    function spawnBulletHole(org, normal) {
        spawn(bulletMarks, bulletSources, org, normal, Qt.vector3d(0.06, 0.06, 0.06));
    }

    function spawnExplosionDecal(org, normal) {
        spawn(explosionMarks, bulletSources, org, normal, Qt.vector3d(1.02, 1.02, 1.02));
    }

    function spawnBloodDecal(org, normal) {
        const scale = 0.32 + Math.random() * 0.16;
        spawn(bloodMarks, bloodSources, org, normal, Qt.vector3d(scale, scale, scale));
    }
}
