// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL

Cycler {
    id: root

    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.72, 0.16)

    body: hull

    Body {
        id: hull

        shape: BoxShape {
            extents: root.size
        }

        position: root.center

        objectLayer: Layers.Vehicle
        motionType: Body.Static
    }

    NavigationBoxObstacle {
        position: root.center
        extents: root.size.plus(Qt.vector3d(0.08, 0, 0.08))
        enabled: !root.removed
    }
}
