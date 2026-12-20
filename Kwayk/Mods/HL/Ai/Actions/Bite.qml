// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Melee {
    id: root

    property vector2d yank: Qt.vector2d(0, 0)
    property real mouth: 0
    property int bubbles: 0

    name: "bite"

    turns: false
    // Jolt wants a box no thinner than its rounding
    box: Qt.vector3d(0.1, 0.1, 0.1)

    Connections {
        target: root

        function onSequenceEvent(event, options) {
            if (!root.bubbles || !root.blows.some(blow => blow.event === event))
                return
            const nose = root.monster.axes().forward
            particles.bubbles(root.monster.middle().plus(nose.times(root.mouth)), 0.08, root.bubbles)
        }
    }

    function distanceTo(enemy) {
        const from = monster.middle()
        const low = enemy.position.plus(enemy.mins)
        const high = enemy.position.plus(enemy.maxs)
        const nearest = Qt.vector3d(M.bound(low.x, from.x, high.x), M.bound(low.y, from.y, high.y),
                                    M.bound(low.z, from.z, high.z))
        return nearest.minus(from).length()
    }

    function inReach(enemy) {
        return distanceTo(enemy) < range
    }

    function ahead(enemy) {
        const delta = enemy.position.minus(monster.position)
        const across = Qt.vector3d(delta.x, 0, delta.z).normalized()
        const nose = monster.axes().forward
        const level = Qt.vector3d(nose.x, 0, nose.z).normalized()
        return across.dotProduct(level) >= Math.cos(angle * Math.PI / 180)
    }

    function mayAttack(enemy) {
        return !running && suits(enemy)
    }

    function playAnimation(params) {
        mode = "LOOP"
        monster.animate(pickSequence(), "LOOP")
    }

    function update(dt) {
        if (!(target?.health > 0) || !inReach(target))
            finish()
    }

    function strikes(ent) {
        return ent.health > 0 && sees() && inReach(ent) && ahead(ent)
    }

    function punchView(toward) {
        player.punchAxis(0, viewPunch)
        player.punchAxis(2, -viewRoll)
        const rotation = playerController.playerRotation
        const pitch = M.bound(game.cl_minpitch.value, rotation.x + M.random(-yank.y, yank.y), game.cl_maxpitch.value)
        playerController.playerRotation = Qt.vector3d(pitch, rotation.y + M.random(-yank.x, yank.x), rotation.z)
    }
}
