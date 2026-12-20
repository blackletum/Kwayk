// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

BeamFollow {
    id: root

    property Node startEntity: null
    property real life: 4
    property real spacing: 0.32
    property var points: []

    Connections {
        target: world
        function onPhysics() {
            root.step()
        }
    }

    function detach() {
        startEntity = null
    }

    function step() {
        points = points.filter(point => time - point.time < life)
        if (startEntity) {
            const pos = Qt.vector3d(startEntity.position.x, startEntity.position.y, startEntity.position.z)
            if (!points.length || pos.minus(points[0].pos).length() >= spacing)
                points.unshift({ pos, time })
        }

        if (!startEntity && !points.length) {
            destroy()
            return
        }

        const positions = points.map(point => point.pos)
        const fades = points.map(point => 1 - (time - point.time) / life)
        fades[fades.length - 1] = 0
        if (startEntity) {
            positions.unshift(startEntity.position)
            fades.unshift(1)
        }
        rebuild(positions, fades)
    }
}
