// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    readonly property int eventJump: 3
    readonly property int eventShot: 1

    property var gun: null
    property vector3d seenAt

    property vector3d peak
    property bool flown: false

    name: "jump"

    onSequenceEvent: (event, options) => {
        if (!root.flown && event === root.eventJump)
            root.liftOff()
        else if (root.flown && event === root.eventShot)
            root.gun.fire(root.target)
        else if (root.flown && event === 5001)
            root.gun.showFlash(parseInt(options))
    }

    Connections {
        target: root.monster
        enabled: root.running

        function onOnGroundChanged() {
            if (!root.monster.onGround)
                root.flown = true
            else if (root.flown)
                root.finish()
        }

        function onSequenceFinished(name) {
            if (root.flown)
                root.fly()
            else
                root.finish()
        }
    }

    BoxShape {
        id: box
    }

    function ready(enemy, anywhere = false) {
        if (!monster.onGround || time < pauseFinished)
            return false
        const across = Math.hypot(enemy.position.x - monster.position.x, enemy.position.z - monster.position.z)
        if (!anywhere && across >= range)
            return false
        return findPeak()
    }

    function findPeak() {
        const angle = Math.random() * 2 * Math.PI
        const aside = Math.random() * 0.65
        const pos = monster.position
        const point = pos.plus(Qt.vector3d(Math.cos(angle) * aside, 1.6, Math.sin(angle) * aside))

        box.extents = monster.maxs.minus(monster.mins).minus(Qt.vector3d(0.02, 0.02, 0.02))
        const trans = Qt.matrix4x4()
        trans.translate(pos.plus(Qt.vector3d(0, (monster.mins.y + monster.maxs.y) / 2 + 0.02, 0)))
        const ignored = [monster.body].concat((monster.ragdoll?.body?.parts ?? []).map(part => part.body))
        if (physicsSystem.castShape(box, trans, point.minus(pos), Qt.vector3d(0, 0, 0), Layers.Normal, ignored, 1).length)
            return false
        peak = point
        return true
    }

    function playAnimation(params) {
        flown = false
        mode = ""
        pauseFinished = time + 3
        monster.animate("jump", "ONCE")
    }

    function liftOff() {
        const pos = monster.position
        const g = -physicsSystem.gravity.y * monster.gravity
        const up = Math.sqrt(2 * g * (peak.y - pos.y))
        const rise = up / g
        monster.toss(Qt.vector3d((peak.x - pos.x) / rise, up, (peak.z - pos.z) / rise))
    }

    function fly() {
        const name = monster.velocity.y > 0 ? "fly_up" : sees() ? "fly_attack" : "fly_down"
        monster.animate(name, "ONCE")
    }

    function update(dt) {
        monster.idealYaw = monster.yawTo(seenAt)
    }
}
