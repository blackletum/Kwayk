// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Helpers
import QtQuick3D.JoltPhysics

import Kwayk.Mods.LQ
import Kwayk.Core

Node {
    id: root

    property vector3d endpos: Qt.vector3d(0, 0, 0)
    property var bolts: []
    property int count: 0

    property int type: 2

    eulerRotation: Quaternion.lookAt(position, endpos).toEulerAngles()

    Component {
        id: boltComponent
        Alias {
            mdl.source: Qt.resolvedUrl("../Assets/progs/bolt" + (type === 3 ? "3" : type === 2 ? "2" : "") + ".mdl")
            skin.source: Qt.resolvedUrl("../Assets/progs/skins/bolt" + (type === 3 ? "3" : type === 2 ? "2" : "") + ".png")
            active: false
            receivesShadows: false
            minLight: 100
            lightPoint.visible: false
        }
    }

    Think {
        id: updateTimer
        running: false
        think: root.update
    }

    function update() {
        const dist = endpos.minus(position)
        count = Math.floor(dist.length() / 0.3)

        const org = Qt.vector3d(0, 0, -0.3 * bolts.length)
        while (bolts.length < count) {
            bolts.push(boltComponent.createObject(root, { position: org }))
            org.z -= 0.3
        }

        for (let i = 0; i < bolts.length; ++i) {
            const bolt = bolts[i]
            bolt.visible = i < count
            if (bolt.visible)
                bolt.eulerRotation.z = Math.random() * 360
        }

        updateTimer.nextthink = time + 0.016
    }

    Think {
        id: removeTimer
        running: false
        think: remove
    }

    function remove() {
        updateTimer.running = false
        updateTimer.nextthink = -1
        removeTimer.running = false
        removeTimer.nextthink = -1
        for (const bolt of bolts)
            bolt.destroy()
        bolts = []
    }

    function fire() {
        if (removeTimer.running) {
            removeTimer.nextthink = time + 0.2
            return
        }

        removeTimer.nextthink = time + 0.2
        removeTimer.running = true
        updateTimer.nextthink = time + 0.016
        updateTimer.running = true
        update()
    }
}
