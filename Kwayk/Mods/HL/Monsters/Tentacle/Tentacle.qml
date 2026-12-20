// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../../js/helpers.js" as Helpers

Monster {
    id: root

    readonly property int stalkGroup: 1
    readonly property int tipGroup: 3
    readonly property real fullHealth: 75

    readonly property var levelHeights: [0, 2.56, 4.48, 6.4]
    readonly property var levelNames: ["Floor", "Lev1", "Lev2", "Lev3"]
    readonly property var levelMoves: ["Floor_to_Lev1", "Lev1_to_Lev2", "Lev2_to_Lev3"]
    readonly property alias memory: memory

    readonly property var knockRecords: [
        ["tentacle/te_strike1", "tentacle/te_strike2"],
        ["player/pl_dirt1", "player/pl_dirt2", "player/pl_dirt3", "player/pl_dirt4"],
        ["player/pl_slosh1", "player/pl_slosh2", "player/pl_slosh3", "player/pl_slosh4"]
    ][sound] ?? []

    readonly property var roarRecords: ["tentacle/te_roar1", "tentacle/te_roar2"]
    readonly property var moveRecords: ["tentacle/te_move1", "tentacle/te_move2"]

    property real sweeparc: 130
    property int sound: 0
    property real minHealth: 1

    property int level: 0
    property int goalLevel: 0
    property real startYaw: 0
    property bool burning: false
    property real hurtFinished: 0
    property real knockFinished: 0
    property int knockCount: 0
    property real singFinished: 0
    readonly property real noiseOff: Math.abs(M.angleDistance(memory.yaw, startYaw))

    classname: "monster_tentacle"
    side: "alienMonsters"
    modelComponent: Assets.Tentacle2 {}
    health: fullHealth
    takedamage: burning ? damageNo : damageYes
    yellowBlood: true
    pain: null
    movetype: "none"
    mins: Qt.vector3d(-0.32, 0, -0.32)
    maxs: Qt.vector3d(0.32, 0.64, 0.32)
    idleActivity: 1010
    yawSpeed: 20

    use: (activator, caller, useType, value) => root.tentacleUse(activator, useType)
    hitDamage: (trace, damage) => root.damageAt(trace, damage)

    onRemovedChanged: {
        if (!removed)
            return
        fliesSound.stop()
        squirm2Sound.stop()
    }

    NoiseMemory {
        id: memory
        ear: () => root.head()
        deaf: sink.running || root.burning
        onSensed: data => root.turn()
    }

    Rest {
        id: rest
        onFinished: root.next()
    }

    ChangeLevel {
        id: changeLevel
        onFinished: root.next()
    }

    Rise {
        id: rise
        onFinished: root.next()
    }

    Rear {
        id: rear
        onFinished: root.next()
    }

    Tap {
        id: tap
        onFinished: root.next()
    }

    Strike {
        id: strike
        onFinished: root.next()
    }

    Sink {
        id: sink
        onFinished: root.next()
    }

    Thrash {
        id: thrash
    }

    Burn {
        id: burn
        onFinished: root.vanish()
    }

    Sound {
        id: teSing1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 5.6
        source: Qt.resolvedUrl("../../Assets/sounds/tentacle/te_sing1.wav")
    }

    Sound {
        id: teSing2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 5.6
        source: Qt.resolvedUrl("../../Assets/sounds/tentacle/te_sing2.wav")
    }

    Sound {
        id: fliesSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        loops: -1
        length: 8.8
        source: Qt.resolvedUrl("../../Assets/sounds/ambience/flies.wav")
    }

    Sound {
        id: squirm2Sound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        loops: -1
        length: 5.2
        source: Qt.resolvedUrl("../../Assets/sounds/ambience/squirm2.wav")
    }

    // the longest, te_move2, lasts 1.9 s
    Component {
        id: pointSoundComponent

        Node {
            id: point

            property alias source: pointSound.source
            property alias volume: pointSound.volume

            Sound {
                id: pointSound
                ent: point
                attenuationType: Defs.attnNorm
                length: 1.9
                autoPlay: true
            }

            Think {
                Component.onCompleted: next(() => point.destroy(), 2)
            }
        }
    }

    Think {
        id: fliesThink
    }

    Connections {
        target: root

        function onSequenceEvent(event, options) {
            if (event === 1)
                root.soundAt(root.tipPosition(), root.knockRecords, 1)
            else if (event === 2 || event === 6)
                root.soundAt(root.tapPoint(), root.knockRecords, 0.4)
            else if (event === 7)
                root.soundAt(root.head(), root.roarRecords, 1)
            else if (event === 9)
                root.soundAt(root.head(), root.moveRecords, 1)
        }
    }

    Connections {
        target: world
        enabled: root.knockFinished > 0

        function onPhysics() {
            root.sparkAtTip()
        }
    }

    onScriptChanged: {
        if (!script)
            return
        idealYaw = startYaw
        eulerRotation.y = startYaw
        animationSpeed = 1
    }

    onHealthChanged: {
        if (health <= minHealth && !sink.running)
            startAction(sink, {}, 1)
    }

    Combat {
        id: combat
    }

    SphereShape {
        id: touchSphere
        diameter: 0.12
    }

    Connections {
        target: root.body
        enabled: root.body !== null

        function onCharacterContact(other, position, normal) {
            root.touch(other?.userData, position)
        }
    }

    Component.onCompleted: {
        startYaw = eulerRotation.y
        memory.yaw = startYaw
        fliesThink.next(startFlies, 0.2)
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
            shape: TentacleShape {
                monster: root
            }
        }
    }

    function createBody() {
        body = bodyComponent.createObject(world)
        createObstacle()
    }

    function teleport(pos) {
        position = pos
    }

    function moveToAnimationEnd() {
        playIdle()
    }

    function decide() {
        if (isBodyFree)
            next()
    }

    function head() {
        return position.plus(Qt.vector3d(0, levelHeights[Math.max(level, 0)], 0))
    }

    function noiseBehind() {
        return memory.remembers() && noiseOff > sweeparc
    }

    function turn() {
        if (burning) {
            idealYaw = M.anglemod(startYaw + 180)
            return
        }
        if (script)
            return
        const half = sweeparc / 2
        const off = M.angleDistance(memory.yaw, startYaw)
        let yaw = M.bound(-half, off, half)
        if (rear.running && !rear.returning)
            yaw = off < 0 ? -half : half
        idealYaw = M.anglemod(startYaw + yaw)
    }

    function moveSpeed() {
        const since = time - memory.heardAt
        let speed = 1
        if (since < 2)
            speed = 1.5
        else if (since < 5)
            speed = 1.5 - 0.5 * (since - 2) / 3
        return speed * M.random(0.8, 1.2)
    }

    function playMove(name, mode = "ONCE") {
        animationSpeed = moveSpeed()
        animate(name, mode)
    }

    function next() {
        if (script)
            return
        const remembers = memory.remembers()
        if (!remembers)
            memory.driftTo(startYaw)
        turn()

        if (level < 0) {
            startAction(remembers ? rise : rest)
            return
        }

        if (remembers)
            goalLevel = memory.level
        else if (Math.random() < 1 / 16)
            goalLevel = Math.floor(Math.random() * 4)
        if (goalLevel !== level) {
            startAction(changeLevel, { up: goalLevel > level })
            return
        }

        if (noiseBehind()) {
            startAction(rear)
            turn()
            return
        }
        if (remembers && noiseOff <= sweeparc / 2 + 30) {
            startAction(strike)
            return
        }
        if (!remembers)
            sing()
        if (remembers || Math.random() < 1 / 4) {
            startAction(tap)
            return
        }
        startAction(rest)
    }

    function sing() {
        if (time < singFinished)
            return
        singFinished = time + M.random(10, 20)
        Helpers.randomItem([teSing1Sound, teSing2Sound]).play()
    }

    function startFlies() {
        const index = world.find("classname", "monster_tentacle").indexOf(root)
        if (index === 0)
            fliesSound.play()
        else if (index === 1)
            squirm2Sound.play()
    }

    function soundAt(pos, records, volume) {
        if (records.length === 0)
            return
        const record = Helpers.randomItem(records)
        pointSoundComponent.createObject(world, {
            position: pos,
            source: Qt.resolvedUrl("../../Assets/sounds/" + record + ".wav"),
            volume
        })
    }

    function tipPosition() {
        for (let i = 0; i < body.shape.shapes.length; ++i) {
            const box = body.shape.shapes[i]
            if (box.userData === tipGroup)
                return body.position.plus(body.rotation.times(box.position))
        }
        return head()
    }

    function tapPoint() {
        const distance = tap.running ? tap.distance : 3.36
        return head().plus(forward.times(distance))
    }

    function tentacleUse(activator, useType) {
        if (useType === useOn) {
            if (activator)
                world.addNoise(activator.position, 10, 1)
            return
        }
        if (burn.running)
            return
        if (useType === useOff) {
            const thrashing = thrash.running
            burning = true
            turn()
            startAction(burn, { thrashing }, 2)
            return
        }
        if (thrash.running)
            return
        burning = true
        turn()
        startAction(thrash, {}, 2)
    }

    function engineMoves() {
        const moves = []
        if (level < 0)
            moves.push("rise_to_Temp1", "Temp1_to_Floor")
        for (let next = Math.max(level, 0); next < 3; ++next)
            moves.push(levelMoves[next])
        const name = sequences[sequence].name
        const reared = level === 3 && (name === "Lev3_Rear" || name === "Lev3_Rear_Idle")
        if (!reared)
            moves.push("Lev3_Rotate", "Lev3_Rear")
        moves.push("Lev3_to_Engine")
        level = 3
        return moves
    }

    function vanish() {
        becomeDead()
        subRemove()
    }

    function touch(other, position) {
        if (time < hurtFinished)
            return
        if (!other || !other.takedamage || !(other.health > 0))
            return
        hurtFinished = time + 0.5
        const damage = partAt(position) === tipGroup && strike.swinging ? 200 : 20
        combat.t_damage(other, root, root, damage, "crush")
    }

    function knock(count) {
        knockCount = count
        knockFinished = time + 0.3
        sparkAtTip()
    }

    function sparkAtTip() {
        if (time >= knockFinished) {
            knockFinished = 0
            return
        }
        let best = null
        for (const hit of tipHits(Layers.World)) {
            if (!best || hit.penetrationDepth > best.penetrationDepth)
                best = hit
        }
        if (!best)
            return
        particles.sparkEffect(best.contactPointOn2, knockCount)
        knockFinished = 0
    }

    // each box asked alone
    function tipHits(layer) {
        const hits = []
        for (let i = 0; i < body.shape.shapes.length; ++i) {
            const box = body.shape.shapes[i]
            if (box.userData !== tipGroup)
                continue
            const trans = bodyTransform()
            trans.translate(box.position)
            trans.rotate(box.rotation)
            for (const hit of physicsSystem.collideShape(box, trans, Qt.vector3d(0, 0, 0), layer, [body], 16))
                hits.push(hit)
        }
        return hits
    }

    function bodyTransform() {
        const trans = Qt.matrix4x4()
        trans.translate(body.position)
        trans.rotate(body.rotation)
        return trans
    }

    function partAt(position) {
        const trans = Qt.matrix4x4()
        trans.translate(position)
        const hits = physicsSystem.collideShape(touchSphere, trans, Qt.vector3d(0, 0, 0), Layers.Agent, [], 16)
        const hit = hits.find(item => item.body2 === body)
        return hit ? body.shape.getSubShapeUserData(hit.subShapeID2) : 0
    }

    function strikeAll() {
        const struck = []
        for (const hit of tipHits(Layers.Agent)) {
            const other = hit.body2?.userData
            if (!other || struck.includes(other))
                continue
            if (!other.takedamage || !(other.health > 0))
                continue
            struck.push(other)
            combat.t_damage(other, root, root, 200, "crush")
        }
        if (struck.length)
            hurtFinished = time + 0.5
    }

    function damageAt(trace, damage) {
        if (trace.body.shape.getSubShapeUserData(trace.subShapeID2) === stalkGroup)
            return damage * 3
        return damage
    }

    sequences: [
        { name: "Pit_Idle", index: 0, startFrame: 0, endFrame: 0, fps: 15, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "rise_to_Temp1", index: 1, startFrame: 0, endFrame: 4000, fps: 15, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 23, event: 6, options: "" }, { frame: 23, event: 5002, options: "4" }, { frame: 30, event: 6, options: "" }, { frame: 30, event: 5002, options: "4" }] },
        { name: "Temp1_to_Floor", index: 2, startFrame: 0, endFrame: 1167, fps: 30, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0, events: [{ frame: 26, event: 2, options: "" }, { frame: 26, event: 5002, options: "4" }] },
        { name: "Floor_Idle", index: 3, startFrame: 0, endFrame: 4000, fps: 10, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1010, actWeight: 5, events: [{ frame: 0, event: 6, options: "" }, { frame: 0, event: 5002, options: "2" }] },
        { name: "Floor_Fidget_Pissed", index: 4, startFrame: 0, endFrame: 4500, fps: 10, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1010, actWeight: 1, events: [{ frame: 0, event: 6, options: "" }, { frame: 0, event: 5002, options: "2" }, { frame: 5, event: 7, options: "" }] },
        { name: "Floor_Fidget_SmallRise", index: 5, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1010, actWeight: 1, events: [{ frame: 0, event: 6, options: "" }, { frame: 0, event: 5002, options: "2" }] },
        { name: "Floor_Fidget_Wave", index: 6, startFrame: 0, endFrame: 4000, fps: 10, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1010, actWeight: 1, events: [{ frame: 0, event: 6, options: "" }, { frame: 0, event: 5002, options: "2" }] },
        { name: "Floor_Strike", index: 7, startFrame: 0, endFrame: 1000, fps: 15, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), activity: 1030, actWeight: 1, events: [{ frame: 0, event: 5002, options: "2" }, { frame: 6, event: 3, options: "" }, { frame: 8, event: 1, options: "" }, { frame: 8, event: 5002, options: "8" }, { frame: 12, event: 4, options: "" }] },
        { name: "Floor_Tap", index: 8, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1020, actWeight: 1, blendType: [1, 0], blendStart: [86, 0], blendEnd: [366, 0], events: [{ frame: 7, event: 6, options: "" }, { frame: 7, event: 5002, options: "4" }, { frame: 13, event: 6, options: "" }, { frame: 13, event: 5002, options: "4" }, { frame: 20, event: 6, options: "" }, { frame: 20, event: 5002, options: "4" }] },
        { name: "Floor_Rotate", index: 9, startFrame: 0, endFrame: 800, fps: 25, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Floor_Rear", index: 10, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Floor_Rear_Idle", index: 11, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1040, actWeight: 1 },
        { name: "Floor_to_Lev1", index: 12, startFrame: 0, endFrame: 833, fps: 30, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev1_Idle", index: 13, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1011, actWeight: 5 },
        { name: "Lev1_Fidget_Claw", index: 14, startFrame: 0, endFrame: 5000, fps: 10, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1011, actWeight: 1, events: [{ frame: 11, event: 7, options: "" }, { frame: 16, event: 2, options: "" }, { frame: 29, event: 7, options: "" }, { frame: 35, event: 6, options: "" }] },
        { name: "Lev1_Fidget_Shake", index: 15, startFrame: 0, endFrame: 5000, fps: 10, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1011, actWeight: 1, events: [{ frame: 16, event: 9, options: "" }, { frame: 38, event: 9, options: "" }] },
        { name: "Lev1_Fidget_Snap", index: 16, startFrame: 0, endFrame: 5000, fps: 10, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1011, actWeight: 1, events: [{ frame: 5, event: 9, options: "" }, { frame: 16, event: 9, options: "" }, { frame: 23, event: 9, options: "" }, { frame: 33, event: 9, options: "" }] },
        { name: "Lev1_Strike", index: 17, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 1031, actWeight: 1, events: [{ frame: 9, event: 3, options: "" }, { frame: 11, event: 1, options: "" }, { frame: 11, event: 5002, options: "8" }, { frame: 20, event: 4, options: "" }] },
        { name: "Lev1_Tap", index: 18, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1021, actWeight: 1, blendType: [1, 0], blendStart: [226, 0], blendEnd: [376, 0], events: [{ frame: 7, event: 6, options: "" }, { frame: 7, event: 5002, options: "4" }, { frame: 13, event: 6, options: "" }, { frame: 13, event: 5002, options: "4" }] },
        { name: "Lev1_Rotate", index: 19, startFrame: 0, endFrame: 800, fps: 25, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev1_Rear", index: 20, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev1_Rear_Idle", index: 21, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1041, actWeight: 1 },
        { name: "Lev1_to_Lev2", index: 22, startFrame: 0, endFrame: 1167, fps: 30, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev2_Idle", index: 23, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1012, actWeight: 5 },
        { name: "Lev2_Fidget_Shake", index: 24, startFrame: 0, endFrame: 4000, fps: 10, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1012, actWeight: 1, events: [{ frame: 10, event: 7, options: "" }] },
        { name: "Lev2_Fidget_Swing", index: 25, startFrame: 0, endFrame: 3500, fps: 10, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 17, event: 5, options: "" }] },
        { name: "Lev2_Fidget_Tut", index: 26, startFrame: 0, endFrame: 5500, fps: 10, numFrames: 56, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1012, actWeight: 1 },
        { name: "Lev2_Strike", index: 27, startFrame: 0, endFrame: 1000, fps: 25, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 1032, actWeight: 1, events: [{ frame: 13, event: 3, options: "" }, { frame: 16, event: 1, options: "" }, { frame: 16, event: 5002, options: "8" }, { frame: 20, event: 4, options: "" }] },
        { name: "Lev2_Tap", index: 28, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1022, actWeight: 1, blendType: [1, 0], blendStart: [226, 0], blendEnd: [376, 0], events: [{ frame: 7, event: 6, options: "" }, { frame: 7, event: 5002, options: "4" }, { frame: 13, event: 6, options: "" }, { frame: 13, event: 5002, options: "4" }] },
        { name: "Lev2_Rotate", index: 29, startFrame: 0, endFrame: 800, fps: 25, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev2_Rear", index: 30, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev2_Rear_Idle", index: 31, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1042, actWeight: 1 },
        { name: "Lev2_to_Lev3", index: 32, startFrame: 0, endFrame: 1333, fps: 30, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev3_Idle", index: 33, startFrame: 0, endFrame: 2500, fps: 10, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1013, actWeight: 5 },
        { name: "Lev3_Fidget_Shake", index: 34, startFrame: 0, endFrame: 4000, fps: 10, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1013, actWeight: 1 },
        { name: "Lev3_Fidget_Side", index: 35, startFrame: 0, endFrame: 4000, fps: 10, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1013, actWeight: 1 },
        { name: "Lev3_Fidget_Swipe", index: 36, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 12, event: 5, options: "" }, { frame: 16, event: 7, options: "" }, { frame: 3, event: 0, options: "" }] },
        { name: "Lev3_Strike", index: 37, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 1033, actWeight: 1, events: [{ frame: 1, event: 5, options: "" }, { frame: 6, event: 3, options: "" }, { frame: 10, event: 1, options: "" }, { frame: 10, event: 5002, options: "8" }, { frame: 12, event: 4, options: "" }] },
        { name: "Lev3_Tap", index: 38, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1023, actWeight: 1, blendType: [1, 0], blendStart: [226, 0], blendEnd: [376, 0], events: [{ frame: 7, event: 6, options: "" }, { frame: 7, event: 5002, options: "4" }, { frame: 13, event: 6, options: "" }, { frame: 13, event: 5002, options: "4" }] },
        { name: "Lev3_Rotate", index: 39, startFrame: 0, endFrame: 800, fps: 25, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev3_Rear", index: 40, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev3_Rear_Idle", index: 41, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1043, actWeight: 1 },
        { name: "Lev1_Door_reach", index: 42, startFrame: 0, endFrame: 5333, fps: 15, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Lev3_to_Engine", index: 43, startFrame: 0, endFrame: 833, fps: 30, numFrames: 26, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Engine_Idle", index: 44, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1044, actWeight: 1 },
        { name: "Engine_Sway", index: 45, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1044, actWeight: 1 },
        { name: "Engine_Swat", index: 46, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1044, actWeight: 1, events: [{ frame: 8, event: 1, options: "" }, { frame: 8, event: 5002, options: "12" }] },
        { name: "Engine_Bob", index: 47, startFrame: 0, endFrame: 1333, fps: 15, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1044, actWeight: 1 },
        { name: "Engine_death1", index: 48, startFrame: 0, endFrame: 5000, fps: 15, numFrames: 76, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Engine_death2", index: 49, startFrame: 0, endFrame: 5000, fps: 15, numFrames: 76, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "Engine_death3", index: 50, startFrame: 0, endFrame: 5000, fps: 15, numFrames: 76, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "tentacle_grab_idle", index: 51, startFrame: 0, endFrame: 0, fps: 1, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "tentacle_grab", index: 52, startFrame: 0, endFrame: 11333, fps: 15, numFrames: 171, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }

    ]
}
