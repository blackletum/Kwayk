// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL

import "qrc:/Kwayk/Core/js/math.js" as M

Entity {
    id: root

    readonly property int cameraAcquirePlayer: 4

    property real wait: 0
    property bool active: false
    property var targetEnt: null
    property real returnTime: 0

    classname: "trigger_camera"
    solid: false

    use: () => {
        if (active)
            stop()
        else
            acquireCamera()
    }

    Connections {
        target: world
        enabled: root.active
        function onPhysics() { root.follow() }
    }

    Component.onDestruction: {
        if (active)
            releaseCamera()
    }

    function follow() {
        if (player.health <= 0) {
            releaseCamera()
            return
        }
        if (time >= returnTime) {
            stop()
            return
        }

        const center = targetEnt.absmin.plus(targetEnt.size.times(0.5))
        const wanted = M.vectoangles(center.minus(position))
        const pitch = M.angleDistance(wanted.x, eulerRotation.x)
        const yaw = M.angleDistance(wanted.y, eulerRotation.y)
        eulerRotation = Qt.vector3d(eulerRotation.x + pitch * 0.4 * frameTime,
                                    eulerRotation.y + yaw * 0.4 * frameTime, 0)
    }

    function stop() {
        releaseCamera()
        useTargets()
    }

    function acquireCamera() {
        targetEnt = world.find("targetname", target)[0] ?? null
        if (!targetEnt)
            return
        active = true
        returnTime = time + wait
        player.viewEntity = root
        if (spawnflags & cameraAcquirePlayer)
            player.cameraAcquired = true
    }

    function releaseCamera() {
        active = false
        if (player.viewEntity === root)
            player.viewEntity = null
        player.cameraAcquired = false
    }
}
