// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

DynamicLight {
    id: root

    property real baseRadius: 2.0
    property real randomRadius: 0.32
    property real lifetime: 0.001

    property real decay: 0
    property real die: 0

    radius: 0

    signal expired()

    Connections {
        target: world
        enabled: root.lit
        function onPhysics() {
            sync();
        }
    }

    Connections {
        target: world
        enabled: root.radius > 0 && (root.decay > 0 || root.die > 0)
        function onPhysics() {
            if (root.die > 0 && root.die < time) {
                root.radius = 0;
                root.expired();
                return;
            }
            if (!root.decay)
                return;
            const next = root.radius - frameTime * root.decay;
            root.radius = next > 0 ? next : 0;
            if (root.radius <= 0)
                root.expired();
        }
    }

    function update() {
        radius = baseRadius + Math.random() * randomRadius;
        die = time + lifetime;
        decay = 0;
    }
}
