// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

DynamicLight {
    id: root

    property real decay: 0
    property real die: 0
    signal expired()

    brightness: 1
    radius: 0

    Connections {
        target: world
        enabled: root.lit
        function onPhysics() {
            root.sync()
        }
    }

    Connections {
        target: world
        enabled: root.radius > 0 && (root.decay > 0 || root.die > 0)
        function onPhysics() {
            if (root.die > 0 && root.die < time) {
                root.radius = 0
                root.expired()
                return
            }
            if (!root.decay)
                return
            root.radius = Math.max(root.radius - frameTime * root.decay, 0)
            if (root.radius <= 0)
                root.expired()
        }
    }
}
