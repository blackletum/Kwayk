// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../../js/helpers.js" as Helpers

WalkingMonster {
    id: root

    readonly property int eventHunt: 1
    readonly property int eventPain3: 4
    readonly property int eventPain1: 5
    readonly property int eventBlink: 7

    readonly property alias ragdoll: ragdoll
    property real idleFinished: 0
    property real huntFinished: 0
    property var alertedEnemy: null

    property var pack: null
    property bool gathered: false
    readonly property int packSize: pack ? pack.filter(member => member && member.health > 0).length : 1

    property int eye: 0
    property url eyeSource

    classname: "monster_houndeye"
    componentUrl: Qt.resolvedUrl("Houndeye.qml")
    side: "alienMonsters"
    modelComponent: Assets.Houndeye {}
    health: 20
    takedamage: damageYes
    yellowBlood: true
    mins: Qt.vector3d(-0.16, 0, -0.16)
    maxs: Qt.vector3d(0.16, 0.36, 0.16)
    view_ofs: Qt.vector3d(0, 0.27, 0)
    busy: hostile.enemy !== null

    pain: (attacker, damage) => hostile.pain(attacker, damage)

    die: () => {
        if (root.dead)
            return
        for (const child of root.data) {
            if (child instanceof Sound && child.channel === Defs.chanVoice)
                child.stop()
        }
        Helpers.randomItem([heDie1Sound, heDie2Sound, heDie3Sound]).play()
        ragdoll.fall()
    }

    moveTo {
        walk: "walk2"
        walkYawSpeed: 90
        run: "run"
        runYawSpeed: 90
        standYawSpeed: 60
        turnLeft: "180l"
        turnRight: "180r"
    }

    Sight {
        id: sight
        range: 20.48
        fov: 60
        rangeNear: 1.2
    }

    Chase {
        id: chase
        agent: world.humanAgent
        run: "run"
        runYawSpeed: 90
    }

    // 15 alone, 16.5 more for each other
    Sonic {
        id: sonic
        activity: 28
        range: 1.92
        angle: 72.5
        yawSpeed: 90
    }

    Hearing {
        onSensed: data => hostile.listen(data.position)
    }

    Hostile {
        id: hostile
        senses: [sight]
        actions: [moveTo, chase, sonic]
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: HoundeyeRagdoll {}
    }

    Sound {
        id: heAlert1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_alert1.wav")
    }

    Sound {
        id: heAlert2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 2.6
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_alert2.wav")
    }

    Sound {
        id: heAlert3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_alert3.wav")
    }

    Sound {
        id: heIdle1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_idle1.wav")
    }

    Sound {
        id: heIdle2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_idle2.wav")
    }

    Sound {
        id: heIdle3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.2
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_idle3.wav")
    }

    Sound {
        id: heHunt1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.2
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_hunt1.wav")
    }

    Sound {
        id: heHunt2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.2
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_hunt2.wav")
    }

    Sound {
        id: heHunt3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.2
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_hunt3.wav")
    }

    Sound {
        id: hePain1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_pain1.wav")
    }

    Sound {
        id: hePain3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_pain3.wav")
    }

    Sound {
        id: hePain4Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.6
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_pain4.wav")
    }

    Sound {
        id: hePain5Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_pain5.wav")
    }

    Sound {
        id: heDie1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.4
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_die1.wav")
    }

    Sound {
        id: heDie2Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_die2.wav")
    }

    Sound {
        id: heDie3Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.3
        source: Qt.resolvedUrl("../../Assets/sounds/houndeye/he_die3.wav")
    }

    SphereShape {
        id: packShape
        diameter: 20.48
    }

    Think {
        id: blinkThink
        running: !root.dead
    }

    Component.onCompleted: {
        blinkThink.next(blink)
        idleFinished = time + 5 + Math.random() * 5
    }

    Connections {
        target: chase

        function onRunningChanged() {
            if (chase.running)
                root.huntFinished = time + 0.25 + Math.random() * 0.5
        }
    }

    Connections {
        target: hostile

        function onEnemyVisibleChanged() {
            if (!hostile.enemyVisible || !hostile.enemy || root.alertedEnemy === hostile.enemy)
                return
            if (root.script || root.waitsForScript || root.dead || root.health <= 0)
                return
            root.alertedEnemy = hostile.enemy
            root.huntFinished = time + 0.25 + Math.random() * 0.5
            Helpers.randomItem([heAlert1Sound, heAlert2Sound, heAlert3Sound]).play()
        }
    }

    Connections {
        target: root

        function onHurt(attacker) {
            if (root.dead || root.health <= 0 || time < root.painFinished)
                return
            root.painFinished = time + 0.6
            root.idleFinished = time + 5 + Math.random() * 5
            root.huntFinished = time + 0.25 + Math.random() * 0.5
            Helpers.randomItem([hePain3Sound, hePain4Sound, hePain5Sound]).play()
        }
    }

    function blink() {
        blinkThink.next(blink)
        if (eye > 0)
            eye -= 1
        else if (Math.random() < 1 / 128)
            eye = 2
    }

    onSequenceEvent: (event, options) => {
        if (event === eventBlink)
            eye = 2
        if (dead || health <= 0)
            return
        if (event === eventHunt)
            Helpers.randomItem([heHunt1Sound, heHunt2Sound, heHunt3Sound]).play()
        else if (event === eventPain3)
            hePain3Sound.play()
        else if (event === eventPain1)
            hePain1Sound.play()
    }

    onEyeChanged: {
        for (const obj of modelItem?.data ?? []) {
            if (obj.objectName !== "images/eye.png")
                continue
            if (!eyeSource.toString())
                eyeSource = obj.source
            obj.source = eyeSource.toString().replace(/eye\.png$/, ["eye.png", "eye1.png", "eye2.png"][eye])
        }
    }

    function gatherPack() {
        const found = [root]
        const trans = Qt.matrix4x4()
        trans.translate(position)
        const eyes = position.plus(view_ofs)
        for (const hit of physicsSystem.collideShape(packShape, trans, Qt.vector3d(0, 0, 0), Layers.Agent, [], 64)) {
            const other = hit.body2?.userData
            if (found.length >= 4)
                break
            if (!other || found.includes(other) || other.classname !== classname)
                continue
            if (other.pack || other.health <= 0 || other.script)
                continue
            if (other.position.minus(position).length() > 10.24)
                continue
            const theirs = other.position.plus(other.view_ofs)
            if (physicsSystem.castRay(eyes, theirs.minus(eyes), Layers.World, []).fraction < 1)
                continue
            found.push(other)
        }
        if (found.length < 2)
            return
        for (const member of found)
            member.pack = found
    }

    function decide() {
        if (!gathered) {
            gathered = true
            if (!pack)
                gatherPack()
        }
        hostile.decide()
        if (!hostile.enemy)
            patrol()
        if (script || waitsForScript || dead || health <= 0)
            return
        if (chase.running && hostile.enemy && time >= huntFinished) {
            huntFinished = time + 0.25 + Math.random() * 0.5
            Helpers.randomItem([heHunt1Sound, heHunt2Sound, heHunt3Sound]).play()
        }
        if (!hostile.enemy && time >= idleFinished) {
            idleFinished = time + 5 + Math.random() * 5
            Helpers.randomItem([heIdle1Sound, heIdle2Sound, heIdle3Sound]).play()
        }
    }

    function goTo(params) {
        startAction(moveTo, params)
        return moveTo
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 1500, fps: 30, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 20 },
        { name: "idle3", index: 2, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "run", index: 3, startFrame: 0, endFrame: 600, fps: 30, numFrames: 19, linearMovement: Qt.vector3d(245.75314331054688, 0, 0), loop: true, activity: 4, actWeight: 4 },
        { name: "run2", index: 4, startFrame: 0, endFrame: 600, fps: 30, numFrames: 19, linearMovement: Qt.vector3d(245.75314331054688, 0, 0), loop: true, activity: 4, actWeight: 2 },
        { name: "run3", index: 5, startFrame: 0, endFrame: 600, fps: 30, numFrames: 19, linearMovement: Qt.vector3d(245.75314331054688, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "die", index: 6, startFrame: 0, endFrame: 500, fps: 20, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1, events: [{ frame: 5, event: 2001, options: "" }] },
        { name: "die1", index: 7, startFrame: 0, endFrame: 900, fps: 20, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0), activity: 38, actWeight: 1, events: [{ frame: 10, event: 2001, options: "" }] },
        { name: "die2", index: 8, startFrame: 0, endFrame: 800, fps: 20, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 2, events: [{ frame: 8, event: 2001, options: "" }] },
        { name: "die3", index: 9, startFrame: 0, endFrame: 800, fps: 20, numFrames: 17, linearMovement: Qt.vector3d(0, 0, 0), activity: 37, actWeight: 1, events: [{ frame: 7, event: 2001, options: "" }] },
        { name: "attack", index: 10, startFrame: 0, endFrame: 2360, fps: 25, numFrames: 60, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 5, event: 2, options: "" }, { frame: 59, event: 3, options: "" }] },
        { name: "flinch_small", index: 11, startFrame: 0, endFrame: 600, fps: 30, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "flinch_small2", index: 12, startFrame: 0, endFrame: 300, fps: 30, numFrames: 10, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "die_crumple", index: 13, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1 },
        { name: "walk_limp", index: 14, startFrame: 0, endFrame: 733, fps: 30, numFrames: 23, linearMovement: Qt.vector3d(38.711307525634766, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "walk2", index: 15, startFrame: 0, endFrame: 1167, fps: 30, numFrames: 36, linearMovement: Qt.vector3d(38.03468322753906, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "leaderlook", index: 16, startFrame: 0, endFrame: 4000, fps: 30, numFrames: 121, linearMovement: Qt.vector3d(0, 0, 0), activity: 2, actWeight: 1, events: [{ frame: 10, event: 1, options: "" }, { frame: 20, event: 1, options: "" }] },
        { name: "sleep", index: 17, startFrame: 0, endFrame: 1333, fps: 30, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 18, actWeight: 1 },
        { name: "gotosleep", index: 18, startFrame: 0, endFrame: 10000, fps: 30, numFrames: 301, linearMovement: Qt.vector3d(0, 0, 0), activity: 17, actWeight: 1 },
        { name: "sleeptostand", index: 19, startFrame: 0, endFrame: 767, fps: 30, numFrames: 24, linearMovement: Qt.vector3d(0, 0, 0), activity: 19, actWeight: 1 },
        { name: "madidle", index: 20, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 47, actWeight: 2 },
        { name: "madidle2", index: 21, startFrame: 0, endFrame: 1216, fps: 37, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 47, actWeight: 3, events: [{ frame: 7, event: 4, options: "" }, { frame: 7, event: 7, options: "" }, { frame: 17, event: 4, options: "" }, { frame: 17, event: 7, options: "" }, { frame: 34, event: 5, options: "" }, { frame: 34, event: 7, options: "" }] },
        { name: "madidle3", index: 22, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 47, actWeight: 1 },
        { name: "inspect", index: 23, startFrame: 0, endFrame: 6000, fps: 10, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 46, actWeight: 1 },
        { name: "eat", index: 24, startFrame: 0, endFrame: 8233, fps: 30, numFrames: 248, linearMovement: Qt.vector3d(0, 0, 0), activity: 35, actWeight: 1 },
        { name: "180l", index: 25, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 15, actWeight: 1 },
        { name: "180r", index: 26, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 16, actWeight: 1 },
        { name: "jumpback", index: 27, startFrame: 0, endFrame: 933, fps: 30, numFrames: 29, linearMovement: Qt.vector3d(0, 0, -2.075145721435547), activity: 8, actWeight: 1, events: [{ frame: 6, event: 6, options: "" }] },
        { name: "wakefast", index: 28, startFrame: 0, endFrame: 767, fps: 30, numFrames: 24, linearMovement: Qt.vector3d(0, 0, 0), activity: 7, actWeight: 1 },
        { name: "whimper", index: 29, startFrame: 0, endFrame: 857, fps: 35, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "jumpwindow", index: 30, startFrame: 0, endFrame: 1286, fps: 28, numFrames: 37, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
