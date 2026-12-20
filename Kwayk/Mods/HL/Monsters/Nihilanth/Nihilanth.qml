// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

FlyingMonster {
    id: root

    readonly property int shellGroup: 1
    readonly property int brainGroup: 2

    property real minHealth: headOpen && spheres.length === 0 && brainStruck ? 0 : 1
    property bool headOpen: false
    property bool brainStruck: false
    property var spheres: []
    property real healFinished: 0
    property real hiddenSince: -1
    property real wantedHeight: position.y
    property bool awake: false
    property bool charging: false
    property int drawing: 0
    property bool dying: false
    property real diedAt: 0
    property bool deadLit: false
    property real nextJerk: 0
    property real nextSpark: 0
    property var deathBolt: null
    readonly property bool attacking: volley.running || single.running || portal.running
    readonly property real glow: dying ? Math.max(0, 1 - (time - diedAt) / 13) : 1
    property real laughFinished: 0

    classname: "monster_nihilanth"
    side: "alienMilitary"
    modelComponent: Assets.Nihilanth { lightPoint.visible: false }
    health: 800
    takedamage: damageYes
    yellowBlood: true
    bloodScale: 8
    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: Qt.vector3d(0.32, 0.64, 0.32)
    view_ofs: Qt.vector3d(0, 3, 0)
    objectLayer: Layers.Vehicle
    bodyShape: NihilanthShape {}
    allowedDOFs: Body.TranslationY | Body.RotationY
    yawSpeed: 90
    acceleration: 6
    climbSpeed: 3
    animationSpeed: 2 - Math.max(health, 0) / 800
    maySleep: false

    armor: (trace, damage, kind) => root.armorHit(trace, damage)

    pain: (attacker, damage) => {
        root.laughOrMoan()
        root.hurt(attacker)
    }

    use: (activator, caller, useType, value) => root.switched(useType)
    die: () => root.startDying()

    onSequenceEvent: (event, options) => {
        if (event === volley.eventShot) {
            xBallattack1Sound.play()
            if (Math.random() < 0.2)
                playOneOf(xAttackSound, ["x/x_attack1", "x/x_attack2", "x/x_attack3"])
        } else if (event === portal.eventShot) {
            playOneOf(xAttackSound, ["x/x_attack1", "x/x_attack2", "x/x_attack3"])
        }
    }

    Sight {
        id: sight
        range: 40
        fov: 180
    }

    Hostile {
        id: hostile
        senses: [sight]
        forgetTime: 15
    }

    Volley {
        id: volley
        sees: () => root.sawLately()
    }

    SingleBall {
        id: single
        sees: () => root.sawLately()
    }

    PortalThrow {
        id: portal
        sees: () => root.sawLately()
    }

    Recharge {
        id: recharge

        onRunningChanged: {
            if (running)
                root.playOneOf(xRechargeSound, ["x/x_recharge1", "x/x_recharge2", "x/x_recharge3"])
        }
    }

    // as far as 50.00
    Sound {
        id: xAttackSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.2
        length: 7.7
    }

    Sound {
        id: xBallattack1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: 0.2
        length: 2.3
        source: Qt.resolvedUrl("../../Assets/sounds/x/x_ballattack1.wav")
    }

    Sound {
        id: xRechargeSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.2
        length: 4
    }

    Sound {
        id: xLaughSound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.2
        length: 3.5
    }

    // as far as 100.00
    Sound {
        id: xDie1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: 0.1
        length: 17.2
        source: Qt.resolvedUrl("../../Assets/sounds/x/x_die1.wav")
    }

    Node {
        id: brain
        position: Qt.vector3d(0, 1.9, -0.88)
        visible: root.headOpen && root.glow > 0

        SpriteModel {
            source: Qt.resolvedUrl("../../Assets/sprites/tele1.png")
            frameCount: 25
            frameRate: 10
            running: true
            renderMode: RenderMode.Add
            alphaFactor: root.glow
            width: 3.2
            height: 3.2
        }

        Dlight {
            color: Qt.rgba(1, 0.5, 0, 1)
            radius: 2.5 * root.glow
        }
    }

    Component {
        id: boltComponent
        BeamPoints {
            sprite: Qt.resolvedUrl("../../Assets/sprites/lgtning.png")
            frameCount: 3
            beamWidth: 0.1
            amplitude: 0.5
        }
    }

    Component {
        id: emberComponent
        NihilanthEmber {}
    }

    Component {
        id: sphereComponent
        NihilanthSphere {}
    }

    Component.onCompleted: {
        for (let i = 0; i < 20; ++i)
            addSphere(i * 2 * Math.PI / 20)
    }

    Component.onDestruction: {
        for (const sphere of spheres)
            sphere.destroy()
        deathBolt?.destroy()
    }

    function addSphere(angle, from = null) {
        const sphere = sphereComponent.createObject(world, { owner: root, angle, from, position: from ?? position })
        spheres = spheres.concat([sphere])
    }

    function hitBodyIDs() {
        return body ? [body.bodyID] : []
    }

    function switched(useType) {
        if (useType !== useOff) {
            awake = !dying
            return
        }
        const carried = hostile.enemy ?? (player?.health > 0 ? player : null)
        if (carried)
            world.find("targetname", "n_ending")[0]?.teleportTouch(carried)
    }

    function sawLately() {
        return time - hostile.enemySeenTime < 5
    }

    function noseYaw() {
        return idealYaw
    }

    function decide() {
        if (dying) {
            dyingStep()
            return
        }
        const charger = chargerNeeded()
        if (drawing && charger?.crystal !== drawing)
            drawFrom(0)
        const enemy = hostile.track() ? hostile.enemy : null
        if (charger) {
            idealYaw = yawTo(charger.point.position)
            charge(charger)
        } else if (enemy) {
            idealYaw = yawTo(enemy.position)
            fight(enemy)
        }
        keepHeight(charger?.point)
        heal()
    }

    function chargerNeeded() {
        if (health < 400 || spheres.length < 10)
            charging = true
        else if (spheres.length >= 20)
            charging = false
        if (!charging)
            return null
        for (let crystal = 1; crystal <= 3; ++crystal) {
            const points = world.find("targetname", "n_recharger" + crystal)
            if (points.length) {
                const point = points.reduce((a, b) => distanceTo(a) <= distanceTo(b) ? a : b)
                return { point, crystal }
            }
        }
        headOpen = true
        charging = false
        return null
    }

    function distanceTo(ent) {
        return ent.position.minus(position).length()
    }

    function charge(charger) {
        if (recharge.running || attacking || Math.abs(charger.point.position.y - position.y) > 1.3)
            return
        startAction(recharge, { charger: charger.point, crystal: charger.crystal })
    }

    function fight(enemy) {
        if (!awake || attacking || recharge.running || Math.abs(wantedHeight - position.y) > 2.5)
            return
        let attack = volley
        if (headOpen && health < 400)
            attack = single
        else if (Math.random() < 0.5 && portal.ready(enemy))
            attack = portal
        if (attack.ready(enemy))
            startAction(attack, { target: enemy })
    }

    function keepHeight(charger) {
        if (!player)
            return
        const sees = sight.isVisible(player)
        if (sees)
            hiddenSince = -1
        else if (hiddenSince < 0)
            hiddenSince = time
        const over = sees ? 5 : Math.min(10, 5 + time - hiddenSince)
        const low = world.find("targetname", "n_min")[0]
        const high = world.find("targetname", "n_max")[0]
        let height = charger ? charger.position.y : player.position.y + over
        if (high)
            height = Math.min(height, high.position.y)
        if (low)
            height = Math.max(height, low.position.y)
        wantedHeight = height
        if (Math.abs(height - position.y) > 0.05)
            flyTowards(Qt.vector3d(position.x, height, position.z), 0, true, 0.05)
    }

    function heal() {
        if (health >= 800 || health <= 0 || spheres.length === 0 || time < healFinished)
            return
        healFinished = time + 0.1
        const sphere = spheres[0]
        spheres = spheres.slice(1)
        sphere.draw()
        health = Math.min(health + 40, 800)
    }

    function drawFrom(crystal) {
        if (drawing === crystal)
            return
        if (drawing)
            useTarget("n_draw" + drawing, useToggle)
        if (crystal)
            useTarget("n_draw" + crystal, useToggle)
        drawing = crystal
    }

    function laughOrMoan() {
        if (dying || time < laughFinished)
            return
        laughFinished = time + M.random(2, 5)
        if (health > 400)
            playOneOf(xLaughSound, ["x/x_laugh1", "x/x_laugh2"])
        else if (headOpen)
            playOneOf(xLaughSound, ["x/x_pain1", "x/x_pain2"])
    }

    function startDying() {
        dying = true
        diedAt = time
        xDie1Sound.play()
        awake = false
        stopActions()
        drawFrom(0)
        for (const sphere of spheres)
            sphere.destroy()
        spheres = []
        yawSpeed = 100
        animate("die1", "LOOP")
    }

    function dyingStep() {
        const high = world.find("targetname", "n_max")[0]
        const top = high ? high.position.y : position.y
        if (Math.abs(top - position.y) > 0.05) {
            flyTowards(Qt.vector3d(position.x, top, position.z), 0, true, 0.05)
        } else if (!deadLit) {
            deadLit = true
            activator = root
            useTarget("n_dead")
        }
        if (time >= nextJerk) {
            nextJerk = time + 0.5
            idealYaw = eulerRotation.y + M.random(-50, 50)
        }
        if (time >= nextSpark) {
            nextSpark = time + 0.1
            leap()
            emberComponent.createObject(world, {
                position: brain.scenePosition,
                velocity: Qt.vector3d(M.crandom(), 1, M.crandom()).normalized().times(6)
            })
        }
    }

    function leap() {
        deathBolt?.destroy()
        const spots = [modelItem.leftHand, modelItem.rightHand, brain]
        const start = spots[Math.floor(Math.random() * spots.length)].scenePosition
        const dir = Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).normalized()
        const hit = physicsSystem.castRay(start, dir.times(40), Layers.World, [])
        const end = hit.fraction < 1 ? hit.position : start.plus(dir.times(40))
        deathBolt = boltComponent.createObject(world, { startPos: start, endPos: end })
    }

    function animateFlight() {
        if (dying || !isBodyFree)
            return
        let name = headOpen ? "float_open" : "float"
        if (Math.abs(plannedVelocity.y) > 0.3)
            name = plannedVelocity.y > 0 ? "walk_u" : "walk_d"
        else if (Math.abs(yawRate) > 10)
            name = yawRate > 0 ? "walk_l" : "walk_r"
        if (idling || sequences[sequence]?.name !== name)
            animate(name, "LOOP")
    }

    function armorHit(trace, damage) {
        let group = trace.body.shape.getSubShapeUserData(trace.subShapeID2)
        if (headOpen && group === shellGroup)
            group = brainGroup
        brainStruck = group === brainGroup && damage > 2
        return null
    }

    sequences: [
        { name: "float", index: 0, startFrame: 0, endFrame: 3750, fps: 8, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 4 },
        { name: "attack1", index: 1, startFrame: 0, endFrame: 6250, fps: 8, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1, events: [{ frame: 35, event: 2, options: "" }] },
        { name: "attack2", index: 2, startFrame: 0, endFrame: 6250, fps: 8, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1, events: [{ frame: 39, event: 3, options: "" }] },
        { name: "throw", index: 3, startFrame: 0, endFrame: 2250, fps: 20, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "block", index: 4, startFrame: 0, endFrame: 1667, fps: 15, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "recharge", index: 5, startFrame: 0, endFrame: 6250, fps: 8, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1, events: [{ frame: 0, event: 5, options: "" }, { frame: 10, event: 4, options: "" }, { frame: 13, event: 4, options: "" }, { frame: 16, event: 4, options: "" }, { frame: 21, event: 4, options: "" }, { frame: 24, event: 4, options: "" }, { frame: 27, event: 4, options: "" }, { frame: 30, event: 4, options: "" }, { frame: 33, event: 4, options: "" }, { frame: 36, event: 4, options: "" }, { frame: 39, event: 4, options: "" }] },
        { name: "float_open", index: 6, startFrame: 0, endFrame: 3750, fps: 8, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 4 },
        { name: "attack1_open", index: 7, startFrame: 0, endFrame: 6250, fps: 8, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1, events: [{ frame: 35, event: 6, options: "" }] },
        { name: "attack2_open", index: 8, startFrame: 0, endFrame: 6250, fps: 8, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1, events: [{ frame: 39, event: 6, options: "" }] },
        { name: "flinch1", index: 9, startFrame: 0, endFrame: 400, fps: 20, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 26, actWeight: 1 },
        { name: "flinch2", index: 10, startFrame: 0, endFrame: 2000, fps: 20, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 27, actWeight: 1 },
        { name: "fall", index: 11, startFrame: 0, endFrame: 2500, fps: 8, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "die1", index: 12, startFrame: 0, endFrame: 1800, fps: 5, numFrames: 10, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 36, actWeight: 1, events: [{ frame: 0, event: 7, options: "" }, { frame: 2, event: 7, options: "" }, { frame: 3, event: 7, options: "" }, { frame: 5, event: 7, options: "" }, { frame: 7, event: 7, options: "" }] },
        { name: "walk_f", index: 13, startFrame: 0, endFrame: 2250, fps: 8, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "walk_b", index: 14, startFrame: 0, endFrame: 3125, fps: 8, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "walk_u", index: 15, startFrame: 0, endFrame: 2875, fps: 8, numFrames: 24, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "walk_d", index: 16, startFrame: 0, endFrame: 3375, fps: 8, numFrames: 28, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "walk_r", index: 17, startFrame: 0, endFrame: 2500, fps: 8, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "walk_l", index: 18, startFrame: 0, endFrame: 2500, fps: 8, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "walk", index: 19, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "shoot", index: 20, startFrame: 0, endFrame: 4667, fps: 15, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 45, event: 1, options: "" }] }
    ]
}
