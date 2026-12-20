// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

Weapon {
    id: root

    readonly property int pythonIdle1: 0
    readonly property int pythonFidget: 1
    readonly property int pythonFire1: 2
    readonly property int pythonReload: 3
    readonly property int pythonHolster: 4
    readonly property int pythonDraw: 5
    readonly property int pythonIdle2: 6
    readonly property int pythonIdle3: 7

    item: Defs.itPython
    priority: 3
    loudness: 10
    crosshair: Qt.rect(48, 0, 24, 24)
    weaponSprite: "640hud1.png"
    weaponSelectedSprite: "640hud4.png"
    weaponRect: Qt.rect(0, 90, 170, 45)
    hasAmmo: player.pythonClip > 0 || player.ammo357 > 0
    ammoType: "ammo357"
    maxAmmo: 36
    clipName: "pythonClip"
    clipSize: 6
    ammoIcon: Qt.rect(24, 72, 24, 24)
    ammoIconBottom: 22

    studio: vPython
    damage: 40

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2333, fps: 30, numFrames: 71, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fidget1", index: 1, startFrame: 0, endFrame: 5667, fps: 30, numFrames: 171, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fire1", index: 2, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), events: [{ frame: 0, event: 5001, options: "31" }] },
        { name: "reload", index: 3, startFrame: 0, endFrame: 3056, fps: 36, numFrames: 111, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster", index: 4, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw", index: 5, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "idle2", index: 6, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "idle3", index: 7, startFrame: 0, endFrame: 2933, fps: 30, numFrames: 89, linearMovement: Qt.vector3d(0, 0, 0), loop: true }
    ]

    bodyParts: [
        { name: "gun", models: ["gun_0"] },
        { name: "bullets", models: ["bullets_0"] },
        { name: "speedload", models: ["speedload_0"] },
        { name: "hands", models: ["hands_0"] },
        { name: "scope", models: ["", "scope_1"] }
    ]

    Assets.V_357 {
        id: vPython
    }

    Sound {
        id: shot357Sound1
        ent: player
        channel: Defs.chanWeapon
        length: 1.1
        source: Qt.resolvedUrl("../Assets/sounds/weapons/357_shot1.wav")
    }

    Sound {
        id: shot357Sound2
        ent: player
        channel: Defs.chanWeapon
        length: 1.1
        source: Qt.resolvedUrl("../Assets/sounds/weapons/357_shot2.wav")
    }

    Sound {
        id: reload357Sound
        ent: player
        channel: Defs.chanItem
        length: 0.6
        source: Qt.resolvedUrl("../Assets/sounds/weapons/357_reload1.wav")
    }

    function draw() {
        play(pythonDraw)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        idleTime = time + 1
    }

    function holster() {
        th.think = null
        th.nextthink = 0
    }

    // the zoom is for multiplayer only
    function weaponFrame() {
        if (time < pauseFinished)
            return

        if (playerController.button0 && time >= attackFinished) {
            primaryAttack()
            return
        }

        if (playerController.reload) {
            reload()
            return
        }

        if (playerController.button0)
            return

        if (player.pythonClip === 0 && player.ammo357 > 0) {
            if (time >= attackFinished)
                reload()
            return
        }

        idle()
    }

    function primaryAttack() {
        if (player.waterlevel === 3 || player.pythonClip === 0) {
            if (player.pythonClip === 0)
                playEmptySound()
            attackFinished = time + 0.15
            return
        }

        player.pythonClip -= 1
        play(pythonFire1)
        const shot = Math.random() < 0.5 ? shot357Sound1 : shot357Sound2
        shot.volume = M.random(0.8, 0.9)
        shot.play()
        player.punchAxis(0, -10)
        shoot(0.00873)
        player.makeNoise(loudness)

        attackFinished = time + 0.75
        idleTime = time + 10 + Math.random() * 5
    }

    function reload() {
        if (player.ammo357 <= 0 || player.pythonClip >= clipSize)
            return

        play(pythonReload)
        pauseFinished = time + 2
        attackFinished = pauseFinished
        idleTime = time + 3

        th.think = cylinderIn
        th.nextthink = time + 1.9
    }

    function cylinderIn() {
        reload357Sound.play()
        th.think = fillCylinder
        th.nextthink = time + 0.1
    }

    function fillCylinder() {
        const rounds = Math.min(clipSize - player.pythonClip, player.ammo357)
        player.pythonClip += rounds
        player.ammo357 -= rounds
    }

    function idle() {
        if (time < idleTime)
            return

        const r = Math.random()
        if (r <= 0.5) {
            play(pythonIdle1)
            idleTime = time + 70 / 30
        } else if (r <= 0.7) {
            play(pythonIdle2)
            idleTime = time + 60 / 30
        } else if (r <= 0.9) {
            play(pythonIdle3)
            idleTime = time + 88 / 30
        } else {
            play(pythonFidget)
            idleTime = time + 170 / 30
        }
    }
}
