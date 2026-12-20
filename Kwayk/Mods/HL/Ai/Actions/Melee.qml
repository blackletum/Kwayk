// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    property var blows: []
    property real reach: 0
    property vector3d box: Qt.vector3d(0, 0, 0)
    property real viewPunch: 0
    property real viewRoll: 0
    property real viewTurn: 0
    property var suits: enemy => true
    property var strikeFrom: () => root.center(root.monster)

    property var shake: null

    property var fired: ({})

    signal struck(bool hit, int event)

    name: "melee"

    onRunningChanged: {
        if (running)
            fired = {}
    }

    BoxShape {
        id: hitBox
        extents: Qt.vector3d(root.box.x, root.box.y, root.reach + root.box.z / 2)
    }

    Combat {
        id: combat
    }

    Component {
        id: shakeComponent
        Shake {}
    }

    Component.onDestruction: shake?.destroy()

    onSequenceEvent: (event, options) => {
        const count = root.fired[event] ?? 0
        root.fired[event] = count + 1
        const blows = root.blows.filter(blow => blow.event === event)
        if (!blows.length)
            return
        const hit = root.hit(blows[Math.min(count, blows.length - 1)])
        root.struck(hit, event)
    }

    function mayAttack(enemy) {
        return suits(enemy)
    }

    function hit(blow) {
        if (!target || target.removed || !strikes(target))
            return false

        if (blow.shake)
            shakeAt(target.position, blow.shake)

        const pushed = target === player || !blow.playerPushOnly
        const push = pushed ? pushOf(blow) : Qt.vector3d(0, 0, 0)
        target.velocity = target.velocity.plus(push)
        // off the floor or it loses the push at once
        if (target.monster && push.length() > 0)
            target.onGround = false

        if (blow.hand && target.bleeds)
            combat.spawnBlood(monster.modelItem[blow.hand].scenePosition, blow.damage, target.yellowBlood,
                              target.bloodScale)

        if (target === player)
            punchView(blow.swing ? monster.right.times(blow.swing) : push)
        if (!blow.damage)
            return true
        if (target.monster)
            target.flinchActivity = target.activitySmallFlinch
        combat.t_damage(target, monster, monster, blow.damage)
        return true
    }

    function shakeAt(pos, settings) {
        if (!shake)
            shake = shakeComponent.createObject(world)
        shake.amplitude = settings.amplitude
        shake.frequency = settings.frequency
        shake.duration = settings.duration
        shake.radius = settings.radius
        shake.position = pos
        shake.use(monster, monster, shake.useOn, 0)
    }

    function pushOf(blow) {
        const side = monster.right.times(blow.side ?? 0)
        const forward = monster.forward.times(blow.forward ?? 0)
        const up = Qt.vector3d(0, blow.up ?? 0, 0)
        return side.plus(forward).plus(up)
    }

    function punchView(toward) {
        if (viewPunch)
            player.punchAxis(0, viewPunch)
        const across = Qt.vector3d(toward.x, 0, toward.z)
        if (across.length() === 0)
            return
        const right = Qt.vector3d(player.right.x, 0, player.right.z).normalized()
        const aside = across.normalized().dotProduct(right)
        if (viewRoll)
            player.punchAxis(2, viewRoll * aside)
        if (viewTurn)
            player.punchAxis(1, -viewTurn * aside)
    }

    function strikes(ent) {
        return inBox(ent) && reachable(ent)
    }

    function inBox(ent) {
        const trans = Qt.matrix4x4()
        trans.translate(strikeFrom().plus(monster.forward.times((reach + box.z / 2) / 2)))
        trans.rotate(monster.eulerRotation.y, Qt.vector3d(0, 1, 0))
        const results = physicsSystem.collideShape(hitBox, trans, Qt.vector3d(0, 0, 0), Layers.Agent, [monster.body],
                                                   16)
        return results.some(result => result.body2?.userData === ent)
    }

    function reachable(ent) {
        const from = strikeFrom()
        return physicsSystem.castRay(from, center(ent).minus(from), Layers.World, []).fraction >= 1
    }
}
