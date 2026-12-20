// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Monster {
    id: root

    property int pose: 0
    property var poses: []

    side: ""
    health: 8
    takedamage: damageYes
    movetype: "none"
    posed: true

    Connections {
        target: root.ragdoll
        function onStarted() {
            if (!root.ragdoll.loose)
                root.lieInPose()
        }
    }

    Component.onCompleted: {
        layDead()
        world.callLater(() => {
            if (removed || ragdoll.loose || ragdoll.restingPose)
                return
            const start = position.plus(Qt.vector3d(0, 0.1, 0))
            const hit = physicsSystem.castRay(start, Qt.vector3d(0, -2.66, 0), Layers.World, [body])
            if (hit.fraction < 1)
                teleport(hit.position)
        })
    }

    function layDead() {
        becomeDead()
        takedamage = damageYes
        solid = false
    }

    function lieInPose() {
        posed = false
        const name = poses[pose] ?? ""
        animate(findSequence(name) >= 0 ? name : sequences[0].name, "FIRST_FRAME")
    }

    function fallAtHit() {
        ragdoll.fall()
    }

    function restoreOwnState(state, shift) {
        restoreMonster(state, shift)
        if (removed || state.pose)
            return
        layDead()
        if (ragdoll.mapped)
            lieInPose()
    }
}
