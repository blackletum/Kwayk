// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/helpers.js" as Helpers
import "qrc:/Kwayk/Core/js/math.js" as M

Monster {
    id: root

    readonly property alias ragdoll: ragdoll

    property var tongue: null
    property real tongueLength: 0
    property real swayFinished: 0
    property var victim: null
    property var grip: null
    property var holder: null
    property var hold: null
    property vector3d caughtPoint
    property vector3d gripOffset

    classname: "monster_barnacle"
    side: "alienTraps"
    modelComponent: Assets.Barnacle {}
    health: 25
    takedamage: damageYes
    pain: null
    movetype: "none"
    mins: Qt.vector3d(-0.16, -0.32, -0.16)
    maxs: Qt.vector3d(0.16, 0, 0.16)

    die: () => root.dieOnCeiling()

    bodyParts: [
        { name: "studio", models: ["studio_0"] },
        { name: "tongue", models: ["", "studio_0_node"] }
    ]

    TongueTouch {
        tip: () => root.tongueTip()
        busy: pull.running || chew.running
        onSensed: data => root.grab(data.ent, data.part)
    }

    Pull {
        id: pull
        onFinished: root.startAction(chew)
        onFailed: reason => root.letGo()
    }

    Chew {
        id: chew
        onBite: number => root.bite(number)
        onFinished: root.swallow()
        onFailed: reason => root.letGo()
    }

    Combat {
        id: combat
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: BarnacleRagdoll {}
    }

    Sound {
        id: bclAlert2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 2.8
        source: Qt.resolvedUrl("../../Assets/sounds/barnacle/bcl_alert2.wav")
    }

    Sound {
        id: bclBite3Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.6
        source: Qt.resolvedUrl("../../Assets/sounds/barnacle/bcl_bite3.wav")
    }

    Sound {
        id: bclChew1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 2.4
        source: Qt.resolvedUrl("../../Assets/sounds/barnacle/bcl_chew1.wav")
    }

    Sound {
        id: bclChew2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 2.2
        source: Qt.resolvedUrl("../../Assets/sounds/barnacle/bcl_chew2.wav")
    }

    Sound {
        id: bclChew3Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/barnacle/bcl_chew3.wav")
    }

    Sound {
        id: bclDie1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 4.1
        source: Qt.resolvedUrl("../../Assets/sounds/barnacle/bcl_die1.wav")
    }

    Sound {
        id: bclDie3Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 2.5
        source: Qt.resolvedUrl("../../Assets/sounds/barnacle/bcl_die3.wav")
    }

    Component {
        id: holderComponent
        Body {
            shape: SphereShape { diameter: 0.02 }
            motionType: Body.Kinematic
            objectLayer: Layers.NonSolid
        }
    }

    Component {
        id: holdComponent
        PointConstraint {
            id: link
            property vector3d point
            settings: PointConstraintSettings {
                space: PhysicsTwoBodyConstraintSettings.WorldSpace
                point1: link.point
                point2: link.point
            }
        }
    }

    Component {
        id: tongueComponent
        Rope {
            count: 12
            thickness: 0.016
            texture: Qt.resolvedUrl("../../Assets/models/barnacle/maps/tounge.png")
            lightPoint.fromAbove: true
        }
    }

    Component.onCompleted: {
        tongue = tongueComponent.createObject(world, {
            origin: position,
            length: Qt.binding(() => Math.max(0, root.tongueLength - 0.15))
        })
    }

    Component.onDestruction: {
        hold?.destroy()
        holder?.destroy()
        tongue?.destroy()
    }

    onModelItemChanged: {
        if (modelItem)
            modelItem.lightPoint.fromAbove = true
    }

    function decide() {
        if (time >= swayFinished) {
            swayFinished = time + 2
            tongue.push(Qt.vector3d(Math.random() * 2 - 1, 0, Math.random() * 2 - 1).times(0.1))
        }
        if (pull.running || chew.running)
            return
        tongueLength = Math.min(tongueLength + 0.08, floorDistance())
    }

    function grab(ent, part) {
        if (ent === player)
            grabPlayer()
        else
            grabMonster(ent, part)
        startAction(pull, { from: caughtPoint })
        if (victim && !dead && health > 0)
            bclAlert2Sound.play()
    }

    function grabMonster(ent, part) {
        ent.health = 0
        combat.killed(ent, root)
        victim = ent
        grip = part
        const center = part.getCenterOfMassPosition()
        caughtPoint = center
        holder = holderComponent.createObject(world, { position: center, kinematicPosition: center })
        hold = holdComponent.createObject(world, { body1: holder, body2: part, point: center })
        tongue.hold = () => grip.getCenterOfMassPosition()
    }

    function grabPlayer() {
        const eyes = player.position.plus(player.view_ofs)
        const delta = tongueTip().minus(player.position)
        const across = Qt.vector3d(delta.x, 0, delta.z)
        const side = across.length() > 0.01 ? across.normalized() : player.forward
        gripOffset = side.times(0.08)
        victim = player
        caughtPoint = eyes.plus(gripOffset)
        player.caught = true
        player.characterContactListener.addRejectedBodies([body.bodyID])
        tongue.hold = () => player.position.plus(player.view_ofs).plus(gripOffset)
    }

    function mouth() {
        const half = (victim.maxs.y - victim.mins.y) / 2
        const height = victim === player ? position.y - 0.36 : position.y - 0.36 + half
        return Qt.vector3d(position.x, height, position.z)
    }

    function moveVictim(point) {
        if (victim === player && !tryPullPlayer(point.minus(gripOffset).minus(player.view_ofs)))
            return false
        if (victim !== player)
            holder.kinematicPosition = point
        tongueLength = point.minus(position).length() + 0.15
        return true
    }

    function bite(number) {
        if (number === 0)
            bclBite3Sound.play()
        else
            Helpers.randomItem([bclChew1Sound, bclChew2Sound, bclChew3Sound]).play()
        if (victim === player)
            combat.t_damage(player, world, root, player.health + player.armorvalue, "crush")
    }

    function swallow() {
        if (!victim)
            return
        if (victim !== player) {
            eat()
            return
        }
        if (player.godMode) {
            startAction(chew)
            return
        }
        player.health = 0
        combat.killed(player, root)
        letGo()
    }

    function tryPullPlayer(pos) {
        player.velocity = pos.minus(player.position).times(1 / frameTime)
        player.updateSettings.walkStairsStepUp = Qt.vector3d(0, 0, 0)
        player.updateSettings.stickToFloorStepDown = Qt.vector3d(0, 0, 0)
        player.updatePosition()
        return player.position.minus(pos).length() < 0.05
    }

    function lost() {
        if (victim === player)
            return player.health <= 0
        return victim.removed || !victim.ragdoll.body
    }

    function eat() {
        const eaten = victim
        const yellow = eaten.yellowBlood
        const parts = [eaten.randomGib(), eaten.randomGib(), eaten.randomGib()]
        releaseVictim()
        eaten.ragdoll.destroyBody()
        eaten.subRemove()
        for (const part of parts) {
            const pos = position.plus(Qt.vector3d(M.crandom() * 0.05, -0.4, M.crandom() * 0.05))
            makeGib(part, yellow, pos, Qt.vector3d(M.crandom(), -1, M.crandom()))
        }
        Helpers.randomItem([bclChew1Sound, bclChew2Sound, bclChew3Sound]).play()
    }

    function releaseVictim() {
        if (victim === player) {
            player.caught = false
            player.characterContactListener.removeRejectedBodies([body.bodyID])
        } else {
            victim?.ragdoll.body?.activate()
        }
        tongue.hold = null
        hold?.destroy()
        holder?.destroy()
        hold = null
        holder = null
        grip = null
        victim = null
    }

    function letGo() {
        const killed = victim === player && player.health <= 0
        releaseVictim()
        if (killed)
            startAction(chew)
    }

    function dieOnCeiling() {
        if (dead)
            return
        for (const child of root.data) {
            if (child instanceof Sound && child.channel === Defs.chanWeapon)
                child.stop()
        }
        releaseVictim()
        tongueLength = floorDistance()
        becomeDead()
        takedamage = damageYes
        solid = false
        animate("death", "ONCE")
        Helpers.randomItem([bclDie1Sound, bclDie3Sound]).play()
    }

    // nothing tears it to pieces
    function gib() {
    }

    function tongueTip() {
        return tongue.points[tongue.points.length - 1].position
    }

    function floorDistance() {
        const down = Qt.vector3d(0, -20.48, 0)
        return physicsSystem.castRay(position, down, Layers.World, []).fraction * 20.48
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 4000, fps: 15, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 4000, fps: 15, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1, events: [{ frame: 11, event: 1, options: "" }, { frame: 27, event: 1, options: "" }] },
        { name: "idle3", index: 2, startFrame: 0, endFrame: 10000, fps: 15, numFrames: 151, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 15 },
        { name: "flinch_sm", index: 3, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "attack1", index: 4, startFrame: 0, endFrame: 1667, fps: 30, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "chewcycle", index: 5, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 35, actWeight: 1 },
        { name: "death", index: 6, startFrame: 0, endFrame: 6667, fps: 15, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1, events: [{ frame: 11, event: 2, options: "" }, { frame: 29, event: 2, options: "" }, { frame: 32, event: 2, options: "" }, { frame: 36, event: 2, options: "" }] }
    ]
}
