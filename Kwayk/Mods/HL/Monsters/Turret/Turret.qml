// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Monster {
    id: root

    readonly property int autoStart: 32
    readonly property int startOff: 64

    readonly property real searchSpeed: 45

    property int orientation: 0
    readonly property bool ceiling: orientation === 1

    property real bodyWidth: 0.32
    property real bodyHeight: 0.32
    property real eyeHeight: 0.13
    property real damage: 0
    property real pitchUp: 90
    property real pitchDown: 15
    property int pitchType: 0x0020
    property vector3d pitchAxis: Qt.vector3d(0, 0, 1)
    property real pitchStart: -90
    property real pitchEnd: 15
    property bool folds: true
    property bool wakes: false
    property real spinUp: 0
    property int flashOptions: 0
    property real sparksTime: 5
    property bool collapses: false
    property var fallOver: null
    property Shape bodyShape: null
    property bool deployed: false
    property bool autoOn: (spawnflags & autoStart) !== 0 && !(spawnflags & startOff)
    property real decided: 0

    property bool spinning: false
    property real spinRate: 0
    property real spunAt: 0
    property real spinDownStarted: -1

    property real armorHitAt: -1
    property real smokeFinished: 0
    property real sparksFinished: 0

    property var turretRecords: ({ alert: [], deploy: [], ping: [], shot: [] })
    property real shotAttenuation: Defs.attnNorm
    property real pingFinished: 0
    readonly property alias sight: sight
    readonly property alias search: search
    readonly property alias fire: fire
    readonly property alias fold: fold
    readonly property alias gun: gun

    side: deployed && !dead ? "machines" : ""
    movetype: "none"
    monster: false
    bleeds: false
    takedamage: damageYes
    pain: null
    mins: Qt.vector3d(-bodyWidth / 2, -bodyHeight / 2, -bodyWidth / 2)
    maxs: Qt.vector3d(bodyWidth / 2, bodyHeight / 2, bodyWidth / 2)
    view_ofs: Qt.vector3d(0, ceiling ? -eyeHeight : eyeHeight, 0)
    controllerValues: [gun.yaw + gun.sweepYaw, gun.pitch, 0, 0]

    die: attacker => root.breakDown(attacker)
    use: (activator, caller, useType, value) => root.turretUse(useType)
    armor: (trace, damage, kind, dir) => root.armorHit(trace)

    controllers: [
        { bone: "yawBone", type: 0x8010, axis: Qt.vector3d(0, 1, 0), index: 0, start: 0, end: 360 },
        { bone: "pitchBone", type: pitchType, axis: pitchAxis, index: 1, start: pitchStart, end: pitchEnd }
    ]

    onSequenceChanged: {
        const name = sequences[sequence]?.name
        if (name === "deploy" || name === "retire")
            playOneOf(deploySound, turretRecords.deploy)
    }

    Sight {
        id: sight
        range: 12
        fov: 180
        enemy: fire.running ? fire.target : null
    }

    MountedGun {
        id: gun
        monster: root
        aimSpeed: 180
        maxYaw: 180
        maxUp: root.pitchUp
        maxDown: root.pitchDown
        fireAngle: 30
        bulletRange: 12
        damage: root.damage
        flashOptions: root.flashOptions
        onShotFired: root.playOneOf(shotSound, root.turretRecords.shot)
    }

    Sound {
        id: alertSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.5
    }

    Sound {
        id: deploySound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 4
    }

    Sound {
        id: pingSound
        ent: root
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
    }

    // the longest, tu_fire1, lasts 1.4 s
    Sound {
        id: shotSound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: root.shotAttenuation
        length: 1.4
    }

    Search {
        id: search
    }

    Fire {
        id: fire
    }

    Connections {
        target: fire
        function onFiringChanged() {
            if (fire.running)
                root.animate(fire.firing ? "fire" : "spin", "LOOP")
        }
    }

    Fold {
        id: fold
        onFinished: {
            root.deployed = false
            root.animate("idle_off")
        }
    }

    BoxShape {
        id: touchBox
        extents: root.size.plus(Qt.vector3d(0.08, 0.08, 0.08))
    }

    Component {
        id: bodyComponent

        Body {
            // a fresh body's is undefined, Entity would not set it
            userData: root
            objectLayer: Layers.Vehicle
            motionType: Body.Static
            position: root.position
            rotation: root.rotation
            shape: root.bodyShape
        }
    }

    Connections {
        target: root
        function onModelItemChanged() { root.turnOver() }
    }

    Component.onCompleted: turnOver()

    function createBody() {
        body = bodyComponent.createObject(world)
        if (!ceiling)
            createObstacle()
    }

    function teleport(pos) {
        position = pos
    }

    function turnOver() {
        if (!modelItem || !ceiling)
            return
        modelItem.eulerRotation = Qt.vector3d(0, 0, 180)
        modelItem.lightPoint.fromAbove = true
    }

    function middle(ent) {
        return ent.position.plus(ent.center)
    }

    function eyes() {
        return position.plus(view_ofs)
    }

    function playOnce(name) {
        animate(name, "ONCE")
        const seq = sequences[findSequence(name)]
        return seq ? (seq.numFrames - 1) / seq.fps : 0
    }

    function setRate(rate) {
        if (frameRate === rate)
            return
        if (frameRate > 0)
            animTime = time - (time - animTime) * frameRate / Math.max(rate, 0.001)
        else
            animTime = time
        frameRate = rate
    }

    function isEnemy(ent) {
        const relation = Relations.of({ side: "machines" }, ent)
        return relation === "attack" || relation === "hate"
    }

    function nearestEnemy() {
        let best = null
        let bestDist = Infinity
        for (const ent of sight.seen) {
            if (!isEnemy(ent))
                continue
            const distance = middle(ent).minus(eyes()).length()
            if (distance < bestDist) {
                best = ent
                bestDist = distance
            }
        }
        return best
    }

    function touchedByAnyone() {
        const trans = Qt.matrix4x4()
        trans.translate(middle(root))
        const hits = physicsSystem.collideShape(touchBox, trans, Qt.vector3d(0, 0, 0), Layers.Agent, [body], 8)
        return hits.some(hit => hit.body2?.userData?.health > 0)
    }

    function turretUse(useType) {
        const on = useType === useOn || (useType !== useOff && !deployed)
        if (on) {
            if (spawnflags & autoStart)
                autoOn = true
            if (!deployed)
                deploy()
        } else if (deployed && !fold.running) {
            autoOn = false
            startAction(fold)
        }
    }

    function wake() {
        if (wakes && !deployed && !dead)
            deploy()
    }

    function armorHit(trace) {
        if (trace.body.shape.getSubShapeUserData(trace.subShapeID2) !== 10)
            return null
        if (armorHitAt !== time)
            particles.sparkEffect(trace.position)
        armorHitAt = time
        return 0
    }

    function decide() {
        const dt = M.bound(0, time - decided, 0.2)
        decided = time
        updateSpin(dt)

        if (!deployed) {
            if (wakes && touchedByAnyone()) {
                deploy()
            } else if (autoOn && nearestEnemy()) {
                playOneOf(alertSound, turretRecords.alert)
                deploy()
            }
            return
        }
        const body = channelOwners.body
        if (body === play || body === fold || body === fire)
            return
        const found = nearestEnemy()
        if (found) {
            startAction(fire, { target: found })
            spinUpBarrel()
            animate("spin", "LOOP")
            return
        }
        if (!search.running)
            startAction(search)
        if (time >= pingFinished) {
            pingFinished = time + 1
            playOneOf(pingSound, turretRecords.ping)
        }
        if (time - search.started >= 5)
            spinDown()
        if (folds && time - search.started >= 15)
            startAction(fold)
    }

    function deploy() {
        deployed = true
        gun.yaw = 0
        gun.pitch = 0
        startAction(play, { name: "deploy" })
        activator = root
        useTargets(useOn)
    }

    function spinUpBarrel() {
        if (spinUp === 0)
            return
        spinDownStarted = -1
        if (!spinning) {
            spinning = true
            spunAt = time + spinUp
        }
    }

    function barrelReady() {
        return spinUp === 0 || (spinning && time >= spunAt)
    }

    function spinDown() {
        if (spinning && spinDownStarted < 0)
            spinDownStarted = time
    }

    function updateSpin(dt) {
        if (spinUp === 0)
            return
        if (spinDownStarted >= 0) {
            spinRate = Math.max(0, 1 - (time - spinDownStarted) / 5)
            if (spinRate === 0) {
                spinning = false
                spinDownStarted = -1
            }
        } else if (spinning) {
            spinRate = M.bound(0, 1 - (spunAt - time) / spinUp, 1)
        } else {
            spinRate = 0
        }
        if (search.running || fire.running || (fold.running && !fold.folding))
            setRate(spinRate)
    }

    function breakDown(attacker) {
        becomeDead()
        th.next(smoulder)
        spinning = false
        smokeFinished = time + 2
        sparksFinished = time + sparksTime
        if (!ceiling)
            particles.fireball(eyes(), 0)
        if (ceiling) {
            animate("die", "ONCE")
        } else if (collapses) {
            fallOver?.(attacker)
            animate("die", "ONCE")
        } else {
            posed = true
        }
    }

    function monsterDeathUse(attacker) {
        activator = root
        useTargets(useOn)
    }

    function smoulder() {
        const playsDeath = ceiling || collapses
        const wreckPitch = ceiling ? -90 : 0
        if (playsDeath) {
            const step = searchSpeed * 0.1
            gun.pitch += M.bound(-step, wreckPitch - gun.pitch, step)
        }
        const point = modelItem?.yawBone.scenePosition ?? eyes()
        // under the head, or it starts in the ceiling
        if (time < smokeFinished && Math.random() < 0.5)
            particles.smoke(point, 0, ceiling ? -0.2 : 0.2)
        if (time < sparksFinished && Math.random() < 0.3) {
            const spot = Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).times(bodyWidth / 2)
            particles.sparkEffect(point.plus(spot), 4)
        }
        const done = time >= sparksFinished && (!playsDeath || gun.pitch === wreckPitch)
        if (!done)
            th.next(smoulder)
    }
}
