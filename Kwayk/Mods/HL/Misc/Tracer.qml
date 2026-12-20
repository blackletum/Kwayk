// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root

    readonly property real speed: 60

    property vector3d startPos
    property vector3d endPos
    readonly property vector3d dir: endPos.minus(startPos).normalized()
    readonly property real pathLength: endPos.minus(startPos).length()
    property real offset: 0
    property real born: 0

    Component.onCompleted: {
        offset = 0.2 + Math.random() * 0.19
        born = time
        if (offset < pathLength)
            update()
        else
            visible = false
    }

    BeamPoints {
        id: beam

        sprite: Qt.resolvedUrl("../Assets/sprites/laserbeam.png")
        beamColor: Qt.rgba(102 / 255, 102 / 255, 51 / 255, 1)
        beamWidth: 0.015
    }

    Connections {
        target: world

        function onPhysics() {
            root.update()
        }
    }

    function update() {
        const travelled = offset + speed * (time - born)
        const left = (pathLength - travelled) / speed
        if (left <= 0) {
            destroy()
            return
        }
        const reach = speed * 0.8 * Math.min(left, 0.1)
        beam.startPos = startPos.plus(dir.times(travelled))
        beam.endPos = beam.startPos.plus(dir.times(reach))
        beam.rebuild()
    }
}
