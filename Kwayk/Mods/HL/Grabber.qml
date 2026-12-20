// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick as QQ
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

QQ.Item {
    id: root

    property var player: null
    property var ent: null
    property real distance: 0
    property bool attackReleased: true
    property var pending: null
    property real pendingDistance: 0

    SphereShape {
        id: ball
        diameter: 0.1
    }

    Hand {
        id: hand
        onReleased: {
            root.ent.grabbed = false
            root.ent = null

            if (!root.player.ladder.holstered) {
                root.player.viewModel.visible = true
                root.player.viewModel.current?.draw()
            }
        }
    }

    Connections {
        target: root.ent
        function onRelease() {
            hand.body = null
        }
    }

    Connections {
        target: root.pending?.body ?? null
        function onBodyIDChanged() {
            const crate = root.pending
            root.pending = null
            root.take(crate, root.pendingDistance)
        }
    }

    function grab() {
        const eyes = player.position.plus(player.view_ofs)
        const trans = Qt.matrix4x4()
        trans.translate(eyes)
        const hits = physicsSystem.castShape(ball, trans, player.forward.times(0.64), Qt.vector3d(0, 0, 0),
                                             Layers.Grab, [player.body], 1)
        const other = hits[0]?.body2?.userData
        if (other?.classname !== "func_pushable" && other?.classname !== "loose_can")
            return false
        if (other.classname === "func_pushable" && !other.grabbable)
            return false

        const across = Math.hypot(other.size.x, other.size.z)
        take(other, Math.max(other.position.minus(eyes).length(), 0.16 + across / 2 + 0.05))
        return true
    }

    function take(crate, distance) {
        if (!crate.body.bodyID) {
            pending = crate
            pendingDistance = distance
            return
        }

        ent = crate
        ent.thrower = null
        ent.grabbed = true
        root.distance = distance

        hand.grab(ent.body, player.eulerRotation.y)

        player.ladder.ent = null
        if (!player.ladder.holstered) {
            player.viewModel.current?.holster()
            player.viewModel.visible = false
        }
    }

    function release(thrown) {
        if (thrown) {
            ent.thrower = player
            hand.release(player.forward.times(6).plus(player.velocity), player.right.times(1.5))
        } else {
            hand.release(player.velocity, Qt.vector3d(0, 0, 0))
        }
    }

    function update() {
        if (!playerController.button0)
            attackReleased = true
        if (!ent)
            return
        if (hand.releasing)
            return

        if (player.health <= 0 || ent.removed) {
            release(false)
            return
        }
        if (playerController.button0) {
            release(true)
            attackReleased = false
            return
        }

        const eyes = player.position.plus(player.view_ofs)
        const point = eyes.plus(player.forward.times(distance))
        const lowest = player.position.y + player.mins.y + ent.size.y / 2 + 0.05
        if (point.y < lowest)
            point.y = lowest

        if (ent.position.minus(point).length() > 1) {
            release(false)
            return
        }

        hand.moveTo(point, player.eulerRotation.y)
    }
}
