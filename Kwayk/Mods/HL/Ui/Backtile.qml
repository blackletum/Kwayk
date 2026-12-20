// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root

    parent: view.scene
    visible: currentState === menuState && !gameRunning

    PerspectiveCamera {
        id: camera

        position: Qt.vector3d(-7.76153, 3.46885, -0.47073)
        eulerRotation: Qt.vector3d(-30.0222, 220.535, 0)
    }

    Loader3D {
        id: map

        active: root.visible
        source: Qt.resolvedUrl("../Maps/C2a5.qml")

        onLoaded: {
            const player = item.player
            player.visible = false
            player.solid = false
            player.noTarget = true
            player.godMode = true
            player.takedamage = player.damageNo
            player.cameraAcquired = true
            player.viewEntity = camera
            player.viewModel.visible = false
            player.teleport(camera.position)
            player.velocity = Qt.vector3d(0, 0, 0)

            for (const ent of item.children) {
                if (ent instanceof Trigger) {
                    ent.solid = false
                    ent.use = null
                }
                if (ent instanceof Monster)
                    ent.maySleep = false
            }
            for (const apache of item.find("targetname", "apache"))
                apache.appear()

            Qt.callLater(() => {
                if (map.active)
                    physicsSystem.running = true
            })
        }
    }

    Connections {
        target: physicsSystem
        enabled: map.active && map.status === Loader3D.Ready

        function onFrameDone() {
            map.item.physics()
        }
    }

    Binding {
        target: view
        property: "layer.enabled"
        when: root.visible
        value: false
    }
}
