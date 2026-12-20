// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Pusher {
    id: root

    readonly property int momentaryStartOpen: 1

    property real speed: 1
    property real lip: 0
    property int movesnd: 0
    property int stopsnd: 0

    classname: "momentary_door"

    use: doorUse

    DoorSounds {
        id: doorSounds
        door: root
    }

    Component.onCompleted: {
        const movedirAbs = Qt.vector3d(Math.abs(movedir.x), Math.abs(movedir.y), Math.abs(movedir.z))
        pos1 = root.position
        pos2 = pos1.plus(movedir.times(movedirAbs.dotProduct(size) - lip))

        if (spawnflags & momentaryStartOpen) {
            root.position = pos2
            pos2 = pos1
            pos1 = root.position
        }
    }

    function doorUse(activator, caller, useType, value) {
        if (useType !== useSet)
            return

        const part = Math.min(Math.max(value, 0), 1)
        const dest = pos1.plus(pos2.minus(pos1).times(part))
        if (dest.fuzzyEquals(root.position))
            return
        // or it would never get there
        const moving = !velocity.fuzzyEquals(Qt.vector3d(0, 0, 0))
        if (moving && dest.fuzzyEquals(mover.finaldest))
            return

        if (!moving)
            doorSounds.move()
        mover.calcMove(dest, dest.minus(root.position).length() / 0.1, doorSounds.stop)
    }
}
