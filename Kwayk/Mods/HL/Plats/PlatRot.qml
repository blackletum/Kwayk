// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Plat {
    id: root

    readonly property int platRoll: 64
    readonly property int platPitch: 128

    property real rotationAngle: 0

    property vector3d angle1: Qt.vector3d(0, 0, 0)

    classname: "func_platrot"

    Component.onCompleted: {
        axis = (spawnflags & platRoll) ? Qt.vector3d(0, 0, -1)
             : (spawnflags & platPitch) ? Qt.vector3d(-1, 0, 0)
             : Qt.vector3d(0, 1, 0)
        angle1 = axis.times(rotationAngle)

        if (targetname)
            root.eulerRotation = angle1
    }

    function moveTo(dest, done) {
        const angle = __state === "TO_POS1" ? angle1 : Qt.vector3d(0, 0, 0)
        mover.calcMove(dest, speed, () => {
            root.eulerRotation = angle
            avelocity = Qt.vector3d(0, 0, 0)
            done()
        })

        const traveltime = th.nextthink - ltime
        avelocity = angle.minus(root.eulerRotation).times(1 / traveltime)
    }
}
