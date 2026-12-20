// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.RecastNavigation

import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int doorStartOpen: 1
    readonly property int doorNotSolid: 8
    readonly property int doorToggle: 32
    readonly property int doorNoTouch: 256
    readonly property int doorNoMonsters: 512

    NavigationMeshObstacle {
        readonly property bool closed: root.__state === ((root.spawnflags & root.doorStartOpen) ? "TOP" : "BOTTOM")
        readonly property bool locked: !!root.targetname
                                       || !!(root.spawnflags & (root.doorNoTouch | root.doorNoMonsters))

        parent: root.body
        source: root.body?.shape?.source ? Qt.resolvedUrl(root.body.shape.source, root.body.shape) : ""
        flags: Defs.navigationLockedDoor
        enabled: !root.removed && root.solid && closed && locked
    }
}
