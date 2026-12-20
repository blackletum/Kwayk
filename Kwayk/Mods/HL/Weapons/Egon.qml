// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Weapon {
    id: root

    readonly property int egonIdle: 0
    readonly property int egonFidget: 1
    readonly property int egonFire1: 5
    readonly property int egonFire2: 6
    readonly property int egonFire3: 7
    readonly property int egonFire4: 8
    readonly property int egonDraw: 9
    readonly property int egonHolster: 10

    readonly property color beamColor: "#232358"
    readonly property url beamSprite: Qt.resolvedUrl("../Assets/sprites/xbeam1.png")

    property bool firing: false
    property bool reanimated: false
    property real fireStart: 0
    property real nextAmmo: 0
    property real nextShake: 0
    property real flashOff: -1
    property vector3d endPoint: Qt.vector3d(0, 0, 0)
    property var beamTrace: null

    readonly property real flashFade: flashOff < 0 ? 1 : Math.max(0, 1 - (time - flashOff) / 0.5)

    item: Defs.itEgon
    priority: 4
    loudness: 4.5
    crosshair: Qt.rect(72, 48, 24, 24)
    weaponSprite: "640hud2.png"
    weaponSelectedSprite: "640hud5.png"
    weaponRect: Qt.rect(0, 135, 170, 45)
    hasAmmo: player.egonAmmo > 0
    ammoType: "egonAmmo"
    maxAmmo: 100
    ammoIcon: Qt.rect(0, 96, 24, 24)
    ammoIconBottom: 19

    studio: vEgon
    range: 20.48

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fidget1", index: 1, startFrame: 0, endFrame: 2667, fps: 30, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "altfireon", index: 2, startFrame: 0, endFrame: 1500, fps: 30, numFrames: 46, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "altfirecycle", index: 3, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "altfireoff", index: 4, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fire1", index: 5, startFrame: 0, endFrame: 0, fps: 30, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fire2", index: 6, startFrame: 0, endFrame: 0, fps: 30, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fire3", index: 7, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fire4", index: 8, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "draw", index: 9, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster", index: 10, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) }
    ]

    Assets.V_egon {
        id: vEgon
    }

    Sound {
        id: egonWindup2Sound
        ent: player
        channel: Defs.chanWeapon
        volume: 0.98
        length: 4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/egon_windup2.wav")
    }

    Sound {
        id: egonRun3Sound
        ent: player
        volume: 0.98
        loops: -1
        source: Qt.resolvedUrl("../Assets/sounds/weapons/egon_run3.wav")
    }

    Sound {
        id: egonOff1Sound
        ent: player
        channel: Defs.chanWeapon
        volume: 0.98
        length: 3.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/egon_off1.wav")
    }

    BeamPoints {
        id: thinBeam
        parent: world
        visible: root.firing
        sprite: root.beamSprite
        beamColor: root.beamColor
        beamWidth: 0.035
        amplitude: 0.2
        sineNoise: true
        speed: 5.5
        freq: time * speed
    }

    BeamPoints {
        id: wideBeam
        parent: world
        visible: root.firing
        sprite: root.beamSprite
        beamColor: root.beamColor
        beamWidth: 0.05
        amplitude: 0.08
        speed: 2.5
        freq: time * speed
    }

    SpriteModel {
        id: flash
        parent: world
        visible: root.firing || (root.flashOff >= 0 && root.flashFade > 0)
        source: Qt.resolvedUrl("../Assets/sprites/xspark1.png")
        frameCount: 11
        frameRate: 10
        running: root.firing
        renderMode: RenderMode.Add
        depthOffset: 0.08
        alphaFactor: root.flashFade
        width: 0.32 * (root.firing || root.flashOff < 0 ? 1 : 1 + Math.floor((time - root.flashOff) / 0.1))
        height: width
    }

    Shake {
        id: shake
        parent: world
        amplitude: 5
        frequency: 150
        duration: 0.75
        radius: 2.5
    }

    function draw() {
        play(egonDraw)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        idleTime = time + 1
    }

    function holster() {
        stopFire()
    }

    function weaponFrame() {
        if (time < pauseFinished)
            return

        if (playerController.button0) {
            if (firing) {
                fireFrame()
                return
            }
            if (time >= attackFinished)
                startFire()
            return
        }

        stopFire()
        if (!playerController.button1)
            idle()
    }

    function randomFire() {
        const anims = [egonFire1, egonFire2, egonFire3, egonFire4]
        play(anims[Math.floor(Math.random() * anims.length)])
    }

    function startFire() {
        if (player.waterlevel === 3)
            return
        if (player.egonAmmo <= 0) {
            playEmptySound()
            attackFinished = time + 0.25
            return
        }

        randomFire()
        egonWindup2Sound.play()
        firing = true
        reanimated = false
        fireStart = time
        nextAmmo = time + 0.1
        nextShake = time + 0.1
        flashOff = -1
        idleTime = time + 0.1
        updateBeam()
    }

    function fireFrame() {
        if (player.waterlevel === 3) {
            stopFire()
            return
        }

        const strikes = time >= nextAmmo
        if (strikes) {
            player.egonAmmo -= 1
            nextAmmo += 0.1
        }

        if (player.egonAmmo <= 0) {
            stopFire()
            attackFinished = time + 1
            return
        }

        player.makeNoise(loudness)

        if (!reanimated && time >= fireStart + 2) {
            randomFire()
            reanimated = true
            egonRun3Sound.play()
        }

        updateBeam()
        if (strikes)
            strike()

        if (time >= nextShake) {
            shake.position = endPoint
            shake.use(player, root, shake.useOn, 0)
            nextShake = time + 1.5
        }
    }

    function stopFire() {
        if (!firing)
            return
        flash.currentFrame = Math.floor((time - flash.animationStartTime) * flash.frameRate) % flash.frameCount
        firing = false
        flashOff = time
        egonRun3Sound.stop()
        egonOff1Sound.play()
        attackFinished = time + 0.5
        idleTime = time + 2
    }

    function updateBeam() {
        const eyes = player.position.plus(player.view_ofs)
        const dir = player.forward

        const trace = physicsSystem.castRay(eyes, dir.times(range), Layers.Shot, [player.hitbox])
        beamTrace = trace
        endPoint = trace.fraction < 1 && trace.body ? trace.position : eyes.plus(dir.times(range))

        flash.position = endPoint
    }

    function update() {
        if (!firing)
            return

        const muzzle = vEgon.muzzle.scenePosition
        thinBeam.startPos = muzzle
        thinBeam.endPos = endPoint
        thinBeam.rebuild()
        wideBeam.startPos = muzzle
        wideBeam.endPos = endPoint
        wideBeam.rebuild()
    }

    function strike() {
        pushableHit(beamTrace, player.forward, 14)
        const target = beamTrace.body?.userData
        if (!target?.takedamage)
            return
            
        t_damage(target, player, player, hitPart(beamTrace, player.forward, 14, "beam"), "beam")
        if (target.removed || !target.dead || target.script || !target.monster)
            return

        if (!target.dead || target.health < -40)
            gibMonster(target)
    }

    function idle() {
        if (time < idleTime)
            return

        if (Math.random() <= 0.5) {
            play(egonIdle)
            idleTime = time + 10 + Math.random() * 5
        } else {
            play(egonFidget)
            idleTime = time + 3
        }
    }
}
