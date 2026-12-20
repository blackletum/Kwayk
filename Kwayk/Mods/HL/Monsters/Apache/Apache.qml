// Adapted from Xash3D FWGS, original code Copyright (C) 2009 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../../js/helpers.js" as Helpers

FlyingMonster {
    id: root

    readonly property int apacheWaitForTrigger: 4
    readonly property int apacheShortFall: 8
    readonly property int monsterWaitForTrigger: 64

    property bool waiting: (spawnflags & (apacheWaitForTrigger | monsterWaitForTrigger)) !== 0
    property real wakeFinished: 0
    property vector3d home
    property real homeYaw: 0

    property var enemy: null
    property vector3d enemySeenAt
    property real enemySeenTime: -1000
    property real enemyNoticedTime: -1000

    property int rocketsLeft: 10
    property real nextRocket: 0

    property real smokeFinished: 0
    property real armorHitAt: -1
    property int gibsAlive: 0
    property real crashTime: 0
    property real fallFinished: 0
    property real nextBlast: 0
    property bool fallen: false
    readonly property var metalRecords: ["metal1", "metal2", "metal3", "metal4", "metal5", "metal6"]
        .map(name => Qt.resolvedUrl("../../Assets/sounds/debris/" + name + ".wav"))

    readonly property alias sight: sight
    readonly property alias gun: gun

    classname: "monster_apache"
    side: "military"
    modelComponent: Assets.Apache {}
    health: 250
    takedamage: waiting ? damageNo : damageYes
    bleeds: false
    visible: !waiting
    solid: !waiting
    mins: Qt.vector3d(-1.5, -1.72, -1.5)
    maxs: Qt.vector3d(1.5, 0.08, 1.5)
    view_ofs: Qt.vector3d(0, -0.82, 0)
    objectLayer: Layers.Vehicle

    bodyShape: ApacheShape {
        monster: root
    }

    fallGravity: 1 / 3
    maxLean: 90
    leanTime: 0.3
    controllerValues: [gun.yaw + gun.sweepYaw, gun.pitch, 0, 0]

    pain: (attacker, damage) => root.wounded(damage)
    die: () => root.startFall()
    armor: (trace, damage, kind) => root.armorHit(trace, damage, kind === "blast")
    use: (activator, caller, useType, value) => root.appear()

    Sight {
        id: sight
        range: 40
        fov: 135
        enemy: root.enemy
    }

    Fire {
        id: fire
        lostTime: 1
    }

    Launch {
        id: launch
    }

    Combat {
        id: combat
    }

    MountedGun {
        id: gun
        monster: root
        aimSpeed: 120
        maxYaw: 90
        maxUp: 10
        maxDown: 45
        fireAngle: 10
        spread: 0.035
        bulletRange: 81.92
        damage: 10
        flashOptions: 50

        onShotFired: tuFire1Sound.play()
    }

    controllers: [
        { bone: "yawBone", type: 0x0010, axis: Qt.vector3d(0, 1, 0), index: 0, start: -90, end: 90 },
        { bone: "pitchBone", type: 0x0020, axis: Qt.vector3d(0, 0, 1), index: 1, start: -10, end: 45 }
    ]

    Connections {
        target: root.body
        enabled: root.falling && !root.dead

        function onBodyContact(body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) {
            if (body?.objectLayer === Layers.Solid)
                root.fallen = true
        }
    }

    Component {
        id: debrisComponent
        Debris {}
    }

    Sound {
        id: apRotor2Sound
        ent: root
        attenuationType: Defs.attnBlast
        loops: -1
        length: 3.1
        source: Qt.resolvedUrl("../../Assets/sounds/apache/ap_rotor2.wav")
    }

    Sound {
        id: tuFire1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnBlast
        length: 1.4
        source: Qt.resolvedUrl("../../Assets/sounds/turret/tu_fire1.wav")
    }

    Sound {
        id: mortarhitSound
        ent: root
        attenuationType: Defs.attnBlast
        length: 3.7
        source: Qt.resolvedUrl("../../Assets/sounds/weapons/mortarhit.wav")
    }

    Component {
        id: blastComponent

        Node {
            id: blast

            property alias source: explodeSound.source

            Sound {
                id: explodeSound
                ent: blast
                attenuationType: Defs.attnBlast
                length: 1.4
                autoPlay: true
            }

            Think {
                Component.onCompleted: next(() => blast.destroy(), 1.5)
            }
        }
    }

    Component {
        id: gibModel
        Assets.Metalplategibs_green {}
    }

    Component {
        id: shockwaveComponent
        Shockwave {}
    }

    Component.onCompleted: {
        home = position
        homeYaw = eulerRotation.y
        followCorners(target)
        wakeFinished = time + 1
        animate("idle", "LOOP")
        if (!waiting)
            apRotor2Sound.play()
    }

    onDeadChanged: {
        if (dead)
            apRotor2Sound.stop()
    }

    onRemovedChanged: {
        if (removed)
            apRotor2Sound.stop()
    }

    function appear() {
        if (!waiting || dead)
            return
        waiting = false
        wakeFinished = time
        apRotor2Sound.play()
    }

    function decide() {
        if (waiting || dead || falling || time < wakeFinished)
            return
        chooseEnemy()
        fireGun()
        launchRockets()
        steer()
        smoke()
    }

    function armorHit(trace, damage, blast) {
        if (blast)
            return damage * 2
        if (damage > 50)
            return damage
        const group = trace.body.shape.getSubShapeUserData(trace.subShapeID2)
        if (group === 1 || group === 2)
            return damage
        if (armorHitAt !== time) {
            particles.sparkEffect(trace.position)
            materialSounds.ric(trace.position)
        }
        armorHitAt = time
        return 0
    }

    function wounded(damage) {
        if (damage > 0)
            smokeFinished = Math.max(smokeFinished, time + 0.3 + 0.02 * damage)
    }

    function smoke() {
        const wound = time < smokeFinished
        const burning = health < 100 && Math.random() < (100 - health) / 100
        if (!wound && !burning)
            return
        const hub = findNode("Bone14")
        particles.smokeSprite(hub.scenePosition, 2 + Math.random() * 0.9)
    }

    function startFall() {
        apRotor2Sound.stop()
        stopAction(flyTo)
        stopAction(fire)
        stopAction(launch)
        gun.aimPoint = null
        body.objectLayer = Layers.Gib
        falling = true
        fallFinished = time + (spawnflags & apacheShortFall ? 4 : 15)
        nextBlast = time
        fallen = false
        fall()
    }

    function fall() {
        if (fallen || time >= fallFinished) {
            crash(fallen)
            return
        }
        yawRate *= Math.pow(1.2, 0.1)
        const spin = body.getAngularVelocity()
        body.setAngularVelocity(Qt.vector3d(spin.x, yawRate * Math.PI / 180, spin.z))
        if (time >= nextBlast) {
            nextBlast += 0.2
            const spot = Qt.vector3d(M.crandom() * 1.5, -0.5 - Math.random(), M.crandom() * 1.5)
            const pos = position.plus(spot)
            particles.fireballSprite(pos, 3 + Math.random() * 3)
            particles.smokeSprite(pos, 10)
            const record = Helpers.randomItem(["explode3", "explode4", "explode5"])
            blastComponent.createObject(world, {
                position: pos,
                source: Qt.resolvedUrl("../../Assets/sounds/weapons/" + record + ".wav")
            })
            breakModel(position.plus(center), Qt.vector3d(4, 1.3, 4), body.getLinearVelocity(), 5, 3, 4)
        }
        th.next(fall)
    }

    function crash(fallen) {
        becomeDead()
        mortarhitSound.play()
        const middle = position.plus(center)
        particles.bigFireball(middle.plus(Qt.vector3d(0, 2.56, 0)), 12)
        particles.smokeSprite(middle.plus(Qt.vector3d(0, 5.12, 0)), 25)
        shockwaveComponent.createObject(world, {
            position: position.plus(Qt.vector3d(0, mins.y, 0)),
            color: Qt.rgba(1, 1, 192 / 255, 1),
            endRadius: 20,
            life: 0.4
        })
        combat.t_radiusDamage({ position: middle }, root, 300, 7.5)
        const pieces = middle.plus(Qt.vector3d(0, 0.64, 0))
        breakModel(pieces, Qt.vector3d(4, 1.3, 4), Qt.vector3d(0, 2, 0), 3, 20, 50)

        if (!fallen) {
            visible = false
            position = position
            rotation = rotation
            const hull = body
            body = null
            hull.destroy()
            return
        }
        body.gravityFactor = 1
        posed = true
        for (const obj of modelItem.data) {
            if (obj instanceof StudioMaterial)
                obj.brightness = 0.3
        }
        crashTime = time
        th.next(smoulder)
    }

    function smoulder() {
        const left = 1 - (time - crashTime) / 5
        if (left <= 0)
            return
        if (Math.random() < left) {
            const spot = Qt.vector3d(M.crandom() * 2, 0, M.crandom() * 2)
            particles.smokeSprite(position.plus(spot), 5 + Math.random() * 5)
        }
        th.next(smoulder)
    }

    // Adapted from xash3d-fwgs (GPLv3): engine/client/cl_tent.c, R_BreakModel
    function breakModel(pos, size, velocity, spread, life, count) {
        for (let i = 0; i < count && gibsAlive < 500; ++i) {
            const spot = Qt.vector3d(M.crandom() * size.x, M.crandom() * size.y, M.crandom() * size.z).times(0.5)
            const kick = Qt.vector3d(M.crandom() * spread, Math.random() * spread, M.crandom() * spread)
            const spinning = Math.random() < 200 / 256
            const spin = spinning ? Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).times(256)
                                  : Qt.vector3d(0, 0, 0)
            const ent = debrisComponent.createObject(world, {
                position: pos.plus(spot),
                velocity: velocity.plus(kick),
                life: life + Math.random(),
                model: gibModel,
                part: Math.floor(Math.random() * 13),
                hitRecords: metalRecords,
                spin,
                scale: Qt.vector3d(1, 1, 1).times(1 + Math.random()),
                rendermode: RenderMode.Normal,
                renderamt: 255
            })
            gibsAlive += 1
            ent.release.connect(() => {
                root.gibsAlive -= 1
                ent.destroy()
            })
        }
    }

    function saveGlobal() {
        return health > 0 ? null : { shotDown: true }
    }

    function restoreGlobal(state, shift) {
        if (state.shotDown)
            subRemove()
    }

    function hitBodyIDs() {
        return body ? [body.bodyID] : []
    }

    function isEnemy(ent) {
        const relation = Relations.of(root, ent)
        return relation === "hate" || relation === "attack"
    }

    function chooseEnemy() {
        let best = null
        let bestDist = Infinity
        for (const ent of sight.seen) {
            if (!isEnemy(ent))
                continue
            const dist = ent.position.minus(position).length()
            if (dist < bestDist) {
                best = ent
                bestDist = dist
            }
        }
        if (best) {
            if (time - enemySeenTime > 5)
                enemyNoticedTime = time
            enemy = best
            enemySeenAt = best.position.plus(best.center)
            enemySeenTime = time
        } else if (enemy && !(enemy.health > 0)) {
            enemy = null
        }
    }

    function steer() {
        const goal = corner ? corner.position : home
        const speed = gun.firing ? 4 : 8
        if (attacking(goal)) {
            const target = Qt.vector3d(enemySeenAt.x, goal.y, enemySeenAt.z)
            flyTowards(target, speed, false, 0)
            idealYaw = yawTo(target)
        } else if (corner) {
            flyTowards(goal, speed, true, 2.5)
            idealYaw = yawTo(goal)
        } else {
            stopAction(flyTo)
            idealYaw = homeYaw
        }
    }

    function fireGun() {
        if (!modelItem)
            return
        const seen = enemy && sight.seen.includes(enemy)
        if (seen && (!fire.running || fire.target !== enemy))
            startAction(fire, { target: enemy, delay: Math.max(0, enemyNoticedTime + 2 - time) })
        if (fire.running)
            return
        const ahead = modelItem.mapDirectionToScene(Qt.vector3d(0, 0, -1))
        gun.aimPoint = enemy ? enemySeenAt : modelItem.yawBone.scenePosition.plus(ahead)
    }

    function launchRockets() {
        if (launch.running || time < nextRocket || !rocketAimed())
            return
        startAction(launch)
        rocketsLeft -= 2
        nextRocket = time + 0.1 + (rocketsLeft > 0 ? 0.5 : 10)
        if (rocketsLeft === 0)
            rocketsLeft = 10
    }

    function rocketAimed() {
        if (!enemy || time - enemySeenTime > 60 || !modelItem)
            return false
        if (pitch >= 0 || plannedVelocity.dotProduct(forward) <= 0)
            return false
        const nose = modelItem.mapDirectionToScene(Qt.vector3d(0, 0, -1))
        const delta = enemySeenAt.minus(position)
        if (nose.dotProduct(delta.normalized()) < Math.cos(15 * Math.PI / 180))
            return false
        const line = physicsSystem.castRay(position, delta, Layers.World, [])
        return line.fraction >= 1
    }

    function attacking(goal) {
        if (!enemy || time - enemySeenTime > 90)
            return false
        const toEnemy = Qt.vector3d(enemySeenAt.x - position.x, 0, enemySeenAt.z - position.z)
        const toGoal = Qt.vector3d(goal.x - position.x, 0, goal.z - position.z)
        if (toEnemy.length() < 0.01)
            return false
        if (toGoal.length() < 0.01)
            return true
        return toEnemy.normalized().dotProduct(toGoal.normalized()) >= Math.cos(75 * Math.PI / 180)
    }

    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 353, fps: 17, numFrames: 7, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 }
    ]
}
