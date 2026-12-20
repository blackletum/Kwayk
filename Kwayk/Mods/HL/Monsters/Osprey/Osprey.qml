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

    readonly property real turnTilt: 0.25

    property real ropesFinished: 0
    property int squadSize: -1
    property var rappellers: []
    property real approachSpeed: 2
    property real leftTilt: 0
    property real rightTilt: 0
    property real wakeFinished: 0

    property var ropes: []

    property real leftSmokeFinished: 0
    property real rightSmokeFinished: 0
    property real armorHitAt: -1
    property int gibsAlive: 0
    property real fallFinished: 0
    property real nextBlast: 0
    property bool fallen: false
    property real spinYaw: 0
    property real spinRoll: 0
    property real crashTime: 0

    classname: "monster_osprey"
    side: "machines"
    modelComponent: Assets.Osprey {}
    health: 400
    takedamage: damageYes
    bleeds: false
    mins: Qt.vector3d(-4, -0.66, -4)
    maxs: Qt.vector3d(4, 0.66, 4)
    objectLayer: Layers.Vehicle

    bodyShape: OspreyShape {
        monster: root
    }

    fallGravity: 1 / 3
    drag: 0.9
    maxLean: 15
    leanTime: 0.8
    controllerValues: [-leftTilt, -rightTilt, 0, 0]

    die: () => root.startFall()
    armor: (trace, damage, kind) => root.armorHit(trace, damage, kind === "blast")

    onDeadChanged: {
        if (dead)
            apRotor4Sound.stop()
    }

    Combat {
        id: combat
    }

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
        id: apRotor4Sound
        ent: root
        attenuationType: 0.15
        loops: -1
        length: 3.9
        source: Qt.resolvedUrl("../../Assets/sounds/apache/ap_rotor4.wav")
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
        id: tailGibs
        Assets.Osprey_tailgibs {}
    }

    Component {
        id: bodyGibs
        Assets.Osprey_bodygibs {}
    }

    Component {
        id: shockwaveComponent
        Shockwave {}
    }

    Component {
        id: gruntComponent
        HumanGrunt {}
    }

    Component {
        id: ropeComponent
        Rope {
            count: 12
            thickness: 0.016
            texture: Qt.resolvedUrl("../../Assets/sprites/rope.png")
        }
    }

    Component.onCompleted: {
        followCorners(target)
        wakeFinished = time + 1
        apRotor4Sound.play()
        const tops = [Qt.vector3d(-0.9, 0.1, -0.3), Qt.vector3d(-0.9, 0.1, 0.6), Qt.vector3d(0.9, 0.1, -0.3), Qt.vector3d(0.9, 0.1, 0.6)]
        ropes = tops.map(top => ropeComponent.createObject(world, {
            origin: Qt.binding(() => root.position.plus(root.rotation.times(root.center.plus(top))))
        }))
    }

    Component.onDestruction: removeRopes()

    function dropRopes() {
        const down = Qt.vector3d(0, -20.48, 0)
        for (const rope of ropes) {
            const ground = physicsSystem.castRay(rope.origin, down, Layers.World, []).fraction * 20.48
            rope.length = ground - 0.1
        }
    }

    function removeRopes() {
        for (const rope of ropes)
            rope.destroy()
        ropes = []
    }

    function decide() {
        if (dead || falling || time < wakeFinished)
            return
        if (squadSize < 0)
            squadSize = soldiersAlive()
        steer()
        smoke()
    }

    function armorHit(trace, damage, blast) {
        if (blast)
            return damage
        const group = trace.body.shape.getSubShapeUserData(trace.subShapeID2)
        const smokeTime = time + 0.3 + 0.02 * damage
        if (group === 3)
            leftSmokeFinished = Math.max(leftSmokeFinished, smokeTime)
        else if (group === 2)
            rightSmokeFinished = Math.max(rightSmokeFinished, smokeTime)
        if (damage > 50 || group === 1 || group === 2 || group === 3)
            return damage
        if (armorHitAt !== time)
            particles.sparkEffect(trace.position)
        armorHitAt = time
        return 0
    }

    function smoke() {
        engineSmoke("EngineL", leftSmokeFinished)
        engineSmoke("EngineR", rightSmokeFinished)
    }

    function engineSmoke(bone, smokeFinished) {
        const wound = time < smokeFinished
        const burning = health < 200 && Math.random() < (200 - health) / 200
        if (!wound && !burning)
            return
        particles.smokeSprite(findNode(bone).scenePosition, 2 + Math.random() * 0.9)
    }

    function startFall() {
        removeRopes()
        stopAction(flyTo)
        apRotor4Sound.stop()
        body.objectLayer = Layers.Gib
        falling = true
        fallFinished = time + 4
        nextBlast = time
        fallen = false
        spinYaw = M.crandom() * 50
        spinRoll = M.crandom() * 20
        fall()
    }

    function fall() {
        if (fallen || time >= fallFinished) {
            crash(fallen)
            return
        }
        const faster = Math.pow(1.2, 0.1)
        spinYaw *= faster
        spinRoll *= faster
        const spin = Qt.vector3d(0, spinYaw, 0).plus(forward.times(spinRoll)).times(Math.PI / 180)
        body.setAngularVelocity(spin)
        smoke()
        if (time >= nextBlast) {
            nextBlast += 0.2
            const velocity = body.getLinearVelocity()
            const middle = position.plus(center)
            const spot = Qt.vector3d(M.crandom() * 1.5, -0.5 - Math.random(), M.crandom() * 1.5)
            const pos = middle.plus(velocity.times(0.2)).plus(spot)
            particles.fireballSprite(pos, 3 + Math.random() * 3)
            particles.smokeSprite(pos, 10)
            const record = Helpers.randomItem(["explode3", "explode4", "explode5"])
            blastComponent.createObject(world, {
                position: pos,
                source: Qt.resolvedUrl("../../Assets/sounds/weapons/" + record + ".wav")
            })
            breakModel(tailGibs, 8, middle, Qt.vector3d(8, 1.3, 8), velocity, 5, 20, 8)
        }
        th.next(fall)
    }

    function crash(fallen) {
        becomeDead()
        mortarhitSound.play()
        const middle = position.plus(center)
        const velocity = body.getLinearVelocity()
        particles.bigFireball(middle.plus(Qt.vector3d(0, 5, 0)), 25)
        shockwaveComponent.createObject(world, {
            position: position.plus(Qt.vector3d(0, mins.y, 0)),
            color: Qt.rgba(1, 1, 192 / 255, 1),
            endRadius: 20,
            life: 0.4
        })
        combat.t_radiusDamage({ position: middle }, root, 300, 7.5)
        const pieces = middle.plus(Qt.vector3d(0, 0.64, 0))
        const flying = Qt.vector3d(velocity.x, Math.abs(velocity.y) / 4, velocity.z)
        breakModel(bodyGibs, 17, pieces, Qt.vector3d(8, 1.3, 8), flying, 4, 20, 100)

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
    function breakModel(model, parts, pos, size, velocity, spread, life, count) {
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
                model,
                part: Math.floor(Math.random() * parts),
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

    function pullRopes() {
        for (const rope of ropes)
            rope.length = Math.max(0, rope.length - 0.25)
    }

    function dropSoldiers() {
        const free = ropes.filter(rope => !taken(rope.origin.minus(Qt.vector3d(0, 1.1, 0))))
        const count = Math.min(free.length, dropCount())
        rappellers = free.slice(0, count).map(rope => {
            const grunt = gruntComponent.createObject(world, {
                position: rope.origin.minus(Qt.vector3d(0, 1.1, 0)),
                eulerRotation: Qt.vector3d(0, eulerRotation.y, 0),
                passes: [body]
            })
            grunt.startRappel(1.3 + Math.random() * 0.7)
            rope.hold = () => {
                if (grunt.health <= 0 || !grunt.rappel.running)
                    return null
                return grunt.findNode("Bip01 Pelvis").scenePosition
            }
            return grunt
        })
    }

    function taken(pos) {
        const down = Qt.vector3d(0, -20.48, 0)
        const ground = physicsSystem.castRay(pos, down, Layers.World, []).position
        const height = Math.max(pos.y - ground.y, 0.01)
        column.extents = Qt.vector3d(0.32, height, 0.32)
        const trans = Qt.matrix4x4()
        trans.translate(pos.minus(Qt.vector3d(0, height / 2, 0)))
        const hits = physicsSystem.collideShape(column, trans, Qt.vector3d(0, 0, 0), Layers.Agent, [body], 8)
        return hits.some(hit => hit.body2?.userData?.health > 0)
    }

    BoxShape {
        id: column
    }

    onCornerReached: point => {
        if (point.speed !== 0)
            return
        if (dropCount() === 0)
            return
        dropRopes()
        ropesFinished = time + 2
    }

    function soldiersAlive() {
        return world.find("classname", "monster_human_grunt").filter(grunt => grunt.health > 0).length
    }

    function dropCount() {
        return Math.max(squadSize - soldiersAlive(), 0)
    }

    function steer() {
        while (corner?.speed < 4 && dropCount() === 0)
            nextCorner()
        if (!corner) {
            stopAction(flyTo)
            return
        }
        if (ropesFinished > 0 && time >= ropesFinished) {
            ropesFinished = 0
            dropSoldiers()
        }
        const rappelling = rappellers.some(grunt => grunt.health > 0 && grunt.rappel.running)
        if (ropesFinished > 0 || rappelling) {
            const down = Qt.vector3d(0, -20.48, 0)
            const ground = physicsSystem.castRay(position.plus(center), down, Layers.World, []).position
            world.danger(root, ground, 4)
            return
        }
        pullRopes()
        const stops = corner.speed === 0
        if (!stops)
            approachSpeed = corner.speed
        flyTowards(corner.position, approachSpeed, true, stops ? 0.5 : 2.5)
        const delta = corner.position.minus(position)
        if (Math.hypot(delta.x, delta.z) > 2.5)
            idealYaw = yawTo(corner.position)
    }

    function showThrust(thrust) {
        const ahead = Qt.vector3d(forward.x, 0, forward.z).normalized()
        const push = Math.atan2(thrust.dotProduct(ahead), Math.max(thrust.y, 0.1)) * 180 / Math.PI
        const together = M.bound(-30, push, 90)
        const apart = yawRate * turnTilt * (1 - Math.abs(together) / 90)
        const step = 30 * frameTime
        leftTilt += M.bound(-step, M.bound(-30, together + apart, 90) - leftTilt, step)
        rightTilt += M.bound(-step, M.bound(-30, together - apart, 90) - rightTilt, step)
    }

    controllers: [
        { bone: "leftEngine", type: 0x0010, axis: Qt.vector3d(0, 0, -1), index: 0, start: -90, end: 30 },
        { bone: "rightEngine", type: 0x0010, axis: Qt.vector3d(0, 0, -1), index: 1, start: -90, end: 30 }
    ]

    sequences: [
        { name: "rotor", index: 0, startFrame: 0, endFrame: 588, fps: 17, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 }
    ]
}
