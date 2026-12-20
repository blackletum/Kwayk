// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

Weapon {
    id: root

    readonly property int glockIdle1: 0
    readonly property int glockIdle2: 1
    readonly property int glockIdle3: 2
    readonly property int glockShoot: 3
    readonly property int glockShootEmpty: 4
    readonly property int glockReload: 5
    readonly property int glockReloadNotEmpty: 6
    readonly property int glockDraw: 7
    readonly property int glockHolster: 8

    item: Defs.itGlock
    priority: 2
    loudness: 6
    crosshair: Qt.rect(24, 0, 24, 24)
    weaponSprite: "640hud1.png"
    weaponSelectedSprite: "640hud4.png"
    weaponRect: Qt.rect(0, 45, 170, 45)
    hasAmmo: player.glockClip > 0 || player.ammo9mm > 0
    ammoType: "ammo9mm"
    maxAmmo: 250
    clipName: "glockClip"
    clipSize: 17
    ammoIcon: Qt.rect(0, 72, 24, 24)
    ammoIconBottom: 17

    studio: vGlock

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 3750, fps: 16, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 2500, fps: 16, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "idle3", index: 2, startFrame: 0, endFrame: 3500, fps: 14, numFrames: 50, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "shoot", index: 3, startFrame: 0, endFrame: 560, fps: 25, numFrames: 15, linearMovement: Qt.vector3d(0, 0, 0), events: [{ frame: 0, event: 5001, options: "11" }] },
        { name: "shoot_empty", index: 4, startFrame: 0, endFrame: 560, fps: 25, numFrames: 15, linearMovement: Qt.vector3d(0, 0, 0), events: [{ frame: 0, event: 5001, options: "11" }] },
        { name: "reload", index: 5, startFrame: 0, endFrame: 2278, fps: 18, numFrames: 42, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "reload_noshot", index: 6, startFrame: 0, endFrame: 2278, fps: 18, numFrames: 42, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw", index: 7, startFrame: 0, endFrame: 938, fps: 16, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster", index: 8, startFrame: 0, endFrame: 938, fps: 16, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "add_silencer", index: 9, startFrame: 0, endFrame: 3333, fps: 18, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0) }
    ]

    bodyParts: [
        { name: "studio", models: ["studio_0"] },
        { name: "studio", models: ["studio_0"] },
        { name: "silencer", models: ["", "silencer_1"] }
    ]

    Assets.V_9mmhandgun {
        id: vGlock
    }

    Sound {
        id: plGun3Sound
        ent: player
        channel: Defs.chanWeapon
        length: 0.6
        source: Qt.resolvedUrl("../Assets/sounds/weapons/pl_gun3.wav")
    }

    Sound {
        id: clip9mm2Sound
        ent: player
        channel: Defs.chanItem
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/items/9mmclip2.wav")
    }

    Sound {
        id: clip9mm1Sound
        ent: player
        channel: Defs.chanItem
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/items/9mmclip1.wav")
    }

    function draw() {
        play(glockDraw)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        idleTime = time + 1
    }

    function holster() {
        th.think = null
        th.nextthink = 0
    }

    function weaponFrame() {
        if (time < pauseFinished)
            return

        if (playerController.button1 && time >= attackFinished) {
            secondaryAttack()
            return
        }

        if (playerController.button0 && time >= attackFinished) {
            primaryAttack()
            return
        }

        if (playerController.reload) {
            reload()
            return
        }

        if (playerController.button0 || playerController.button1)
            return

        if (player.glockClip === 0 && player.ammo9mm > 0) {
            if (time >= attackFinished)
                reload()
            return
        }

        idle()
    }

    function primaryAttack() {
        if (player.glockClip === 0) {
            playEmptySound()
            attackFinished = time + 0.2
            return
        }
        fire(0.01)
        nextAttack(0.3)
    }

    function secondaryAttack() {
        if (player.glockClip === 0) {
            playEmptySound()
            return
        }
        fire(0.1)
        attackFinished = time + 0.2
    }

    function fire(spread) {
        player.glockClip -= 1
        play(player.glockClip === 0 ? glockShootEmpty : glockShoot)
        plGun3Sound.volume = M.random(0.92, 1)
        plGun3Sound.play()
        player.punchAxis(0, -2)
        shoot(spread)
        player.makeNoise(loudness)
        ejectShell()
        idleTime = time + 10 + Math.random() * 5
    }

    function reload() {
        if (player.ammo9mm <= 0 || player.glockClip >= clipSize)
            return

        play(player.glockClip === 0 ? glockReload : glockReloadNotEmpty)
        pauseFinished = time + 1.5
        attackFinished = pauseFinished
        idleTime = time + 10 + Math.random() * 5

        th.think = clipOut
        th.nextthink = time + 0.2
    }

    function clipOut() {
        clip9mm2Sound.play()
        th.think = clipIn
        th.nextthink = time + 1.1
    }

    function clipIn() {
        clip9mm1Sound.play()
        th.think = fillClip
        th.nextthink = time + 0.2
    }

    function fillClip() {
        const rounds = Math.min(clipSize - player.glockClip, player.ammo9mm)
        player.glockClip += rounds
        player.ammo9mm -= rounds
    }

    function idle() {
        if (time < idleTime || player.glockClip === 0)
            return

        const r = Math.random()
        if (r <= 0.3) {
            play(glockIdle3)
            idleTime = time + 49 / 16
        } else if (r <= 0.6) {
            play(glockIdle1)
            idleTime = time + 60 / 16
        } else {
            play(glockIdle2)
            idleTime = time + 40 / 16
        }
    }
}
