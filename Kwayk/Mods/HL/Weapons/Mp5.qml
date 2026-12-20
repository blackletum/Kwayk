// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Weapon {
    id: root

    readonly property int mp5LongIdle: 0
    readonly property int mp5Idle1: 1
    readonly property int mp5Launch: 2
    readonly property int mp5Reload: 3
    readonly property int mp5Deploy: 4
    readonly property int mp5Fire1: 5
    readonly property int mp5Fire2: 6
    readonly property int mp5Fire3: 7

    property int bullets: 0

    item: Defs.itMp5
    priority: 3
    loudness: 6
    crosshair: Qt.rect(0, 48, 24, 24)
    weaponSprite: "640hud1.png"
    weaponSelectedSprite: "640hud4.png"
    weaponRect: Qt.rect(0, 135, 170, 45)
    hasAmmo: player.mp5Clip > 0 || player.ammo9mm > 0 || player.mp5Grenades > 0
    ammoType: "ammo9mm"
    maxAmmo: 250
    ammo2Type: "mp5Grenades"
    maxAmmo2: 10
    clipName: "mp5Clip"
    clipSize: 50
    ammoIcon: Qt.rect(0, 72, 24, 24)
    ammoIconBottom: 17
    ammo2Icon: Qt.rect(48, 72, 24, 24)
    ammo2IconBottom: 19

    studio: vMp5
    damage: 5

    sequences: [
        { name: "longidle", index: 0, startFrame: 0, endFrame: 5000, fps: 8, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "idle1", index: 1, startFrame: 0, endFrame: 3143, fps: 35, numFrames: 111, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "grenade", index: 2, startFrame: 0, endFrame: 1100, fps: 30, numFrames: 34, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "reload", index: 3, startFrame: 0, endFrame: 1533, fps: 30, numFrames: 47, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "deploy", index: 4, startFrame: 0, endFrame: 917, fps: 12, numFrames: 12, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "shoot", index: 5, startFrame: 0, endFrame: 600, fps: 10, numFrames: 7, linearMovement: Qt.vector3d(0, 0, 0), events: [{ frame: 0, event: 5001, options: "20" }] },
        { name: "shoot", index: 6, startFrame: 0, endFrame: 600, fps: 10, numFrames: 7, linearMovement: Qt.vector3d(0, 0, 0), events: [{ frame: 0, event: 5001, options: "20" }] },
        { name: "shoot", index: 7, startFrame: 0, endFrame: 600, fps: 10, numFrames: 7, linearMovement: Qt.vector3d(0, 0, 0), events: [{ frame: 0, event: 5001, options: "20" }] }
    ]

    Assets.V_9mmar {
        id: vMp5
    }

    Sound {
        id: hks1Sound
        ent: player
        channel: Defs.chanWeapon
        length: 1.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/hks1.wav")
    }

    Sound {
        id: hks2Sound
        ent: player
        channel: Defs.chanWeapon
        length: 1.2
        source: Qt.resolvedUrl("../Assets/sounds/weapons/hks2.wav")
    }

    Sound {
        id: glauncherSound
        ent: player
        channel: Defs.chanWeapon
        length: 1.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/glauncher.wav")
    }

    Sound {
        id: glauncher2Sound
        ent: player
        channel: Defs.chanWeapon
        length: 1.4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/glauncher2.wav")
    }

    Sound {
        id: clipreleaseSound
        ent: player
        channel: Defs.chanItem
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/items/cliprelease1.wav")
    }

    Sound {
        id: clipinsertSound
        ent: player
        channel: Defs.chanItem
        length: 0.6
        source: Qt.resolvedUrl("../Assets/sounds/items/clipinsert1.wav")
    }

    Component {
        id: grenadeComponent
        ContactGrenade {}
    }

    function draw() {
        play(mp5Deploy)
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

        if (player.mp5Clip === 0 && player.ammo9mm > 0) {
            if (time >= attackFinished)
                reload()
            return
        }

        idle()
    }

    function primaryAttack() {
        if (player.waterlevel === 3 || player.mp5Clip === 0) {
            if (player.mp5Clip === 0)
                playEmptySound()
            attackFinished = time + 0.15
            return
        }

        player.mp5Clip -= 1
        play(mp5Fire1 + Math.floor(Math.random() * 3))
        if (Math.random() < 0.5)
            hks1Sound.play()
        else
            hks2Sound.play()
        player.punchAxis(0, Math.random() * 4 - 2)
        shoot(0.02618)
        player.makeNoise(loudness)
        ejectShell()
        nextAttack(0.1)
        idleTime = time + 10 + Math.random() * 5
    }

    function secondaryAttack() {
        if (player.waterlevel === 3 || player.mp5Grenades === 0)
            return

        player.mp5Grenades -= 1
        play(mp5Launch)
        if (Math.random() < 0.5)
            glauncherSound.play()
        else
            glauncher2Sound.play()
        player.punchAxis(0, -10)

        const eyes = player.position.plus(player.view_ofs)
        const grenade = grenadeComponent.createObject(world, {
            position: eyes.plus(player.forward.times(0.16)),
            velocity: player.forward.times(8),
            owner: player
        })
        grenade.release.connect(() => grenade.destroy())
        player.makeNoise(loudness)

        nextAttack(1)
        idleTime = time + 5
    }

    function reload() {
        if (player.ammo9mm <= 0 || player.mp5Clip >= clipSize)
            return

        play(mp5Reload)
        pauseFinished = time + 1.5
        attackFinished = pauseFinished
        idleTime = time + 3

        th.think = clipOut
        th.nextthink = time + 0.2
    }

    function clipOut() {
        clipreleaseSound.play()
        th.think = clipIn
        th.nextthink = time + 0.6
    }

    function clipIn() {
        clipinsertSound.play()
        th.think = fillClip
        th.nextthink = time + 0.7
    }

    function fillClip() {
        const rounds = Math.min(clipSize - player.mp5Clip, player.ammo9mm)
        player.mp5Clip += rounds
        player.ammo9mm -= rounds
    }

    function hitSound(trace, dir) {
        bullets += 1
        if (bullets % 2 === 0)
            materialSound(trace, dir)
    }

    function idle() {
        if (time < idleTime)
            return

        play(Math.random() < 0.5 ? mp5LongIdle : mp5Idle1)
        idleTime = time + 10 + Math.random() * 5
    }
}
