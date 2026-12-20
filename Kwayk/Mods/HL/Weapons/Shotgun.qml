// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../js/helpers.js" as Helpers

Weapon {
    id: root

    readonly property int shotgunIdle: 0
    readonly property int shotgunFire: 1
    readonly property int shotgunFire2: 2
    readonly property int shotgunReload: 3
    readonly property int shotgunPump: 4
    readonly property int shotgunStartReload: 5
    readonly property int shotgunDraw: 6
    readonly property int shotgunHolster: 7
    readonly property int shotgunIdle4: 8
    readonly property int shotgunIdleDeep: 9

    readonly property int reloadNone: 0
    readonly property int reloadReady: 1
    readonly property int reloadInsert: 2

    property int reloading: reloadNone

    item: Defs.itShotgun
    priority: 3
    loudness: 10
    crosshair: Qt.rect(48, 24, 24, 24)
    weaponSprite: "640hud1.png"
    weaponSelectedSprite: "640hud4.png"
    weaponRect: Qt.rect(0, 180, 170, 45)
    hasAmmo: player.shotgunClip > 0 || player.ammoBuckshot > 0
    ammoType: "ammoBuckshot"
    maxAmmo: 125
    clipName: "shotgunClip"
    clipSize: 8
    ammoIcon: Qt.rect(72, 72, 24, 24)
    ammoIconBottom: 20

    studio: vShotgun
    damage: 5
    range: 20.48

    sequences: [
        { name: "sm_idle", index: 0, startFrame: 0, endFrame: 2222, fps: 9, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "shoot", index: 1, startFrame: 0, endFrame: 1000, fps: 20, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), events: [{ frame: 0, event: 5001, options: "31" }] },
        { name: "shoot_big", index: 2, startFrame: 0, endFrame: 1538, fps: 13, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), events: [{ frame: 0, event: 5001, options: "41" }] },
        { name: "reload", index: 3, startFrame: 0, endFrame: 563, fps: 16, numFrames: 10, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "pump", index: 4, startFrame: 0, endFrame: 769, fps: 13, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "start_reload", index: 5, startFrame: 0, endFrame: 667, fps: 12, numFrames: 9, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw", index: 6, startFrame: 0, endFrame: 500, fps: 24, numFrames: 13, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "reholster", index: 7, startFrame: 0, endFrame: 333, fps: 30, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "idle4", index: 8, startFrame: 0, endFrame: 2222, fps: 9, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "deepidle", index: 9, startFrame: 0, endFrame: 5000, fps: 12, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), loop: true }
    ]

    Assets.V_shotgun {
        id: vShotgun
    }

    Sound {
        id: sbarrel1Sound
        ent: player
        channel: Defs.chanWeapon
        length: 1.1
        source: Qt.resolvedUrl("../Assets/sounds/weapons/sbarrel1.wav")
    }

    Sound {
        id: dbarrel1Sound
        ent: player
        channel: Defs.chanWeapon
        length: 1.4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/dbarrel1.wav")
    }

    Sound {
        id: scock1Sound
        ent: player
        channel: Defs.chanItem
        length: 0.6
        source: Qt.resolvedUrl("../Assets/sounds/weapons/scock1.wav")
    }

    Sound {
        id: reload1Sound
        ent: player
        channel: Defs.chanItem
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/reload1.wav")
    }

    Sound {
        id: reload3Sound
        ent: player
        channel: Defs.chanItem
        length: 0.7
        source: Qt.resolvedUrl("../Assets/sounds/weapons/reload3.wav")
    }

    Component {
        id: shotgunShellComponent

        Shell {
            id: shotgunShell
            hull: Qt.resolvedUrl("../Assets/models/shotgunshell/meshes/studio_shell_0_mesh.mesh")
            loudness: 0.5

            Assets.Shotgunshell {}

            Sound {
                id: sshell1Sound
                ent: shotgunShell
                attenuationType: Defs.attnNorm
                length: 0.8
                source: Qt.resolvedUrl("../Assets/sounds/weapons/sshell1.wav")
            }

            Sound {
                id: sshell2Sound
                ent: shotgunShell
                attenuationType: Defs.attnNorm
                length: 0.6
                source: Qt.resolvedUrl("../Assets/sounds/weapons/sshell2.wav")
            }

            Sound {
                id: sshell3Sound
                ent: shotgunShell
                attenuationType: Defs.attnNorm
                length: 1
                source: Qt.resolvedUrl("../Assets/sounds/weapons/sshell3.wav")
            }

            function bounceSounds() {
                return [sshell1Sound, sshell2Sound, sshell3Sound]
            }
        }
    }

    function draw() {
        play(shotgunDraw)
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

        if (player.shotgunClip === 0) {
            if (player.ammoBuckshot > 0) {
                if (time >= attackFinished) {
                    reload()
                    return
                }
            }
        }

        idle()
    }

    function primaryAttack() {
        if (player.waterlevel === 3) {
            attackFinished = time + 0.15
            return
        }
        if (player.shotgunClip <= 0) {
            playEmptySound()
            reload()
            return
        }

        player.shotgunClip -= 1
        play(shotgunFire)
        sbarrel1Sound.volume = M.random(0.95, 1)
        sbarrel1Sound.play()
        th.next(() => scock1Sound.play(), 0.5)
        player.punchAxis(0, -5)
        buckshot(6)
        player.makeNoise(loudness)
        ejectShell(0.32, 0.06, shotgunShellComponent)

        reloading = reloadNone
        nextAttack(0.75)
        idleTime = player.shotgunClip === 0 ? time + 0.75 : time + 5
    }

    function secondaryAttack() {
        if (player.waterlevel === 3) {
            attackFinished = time + 0.15
            return
        }
        if (player.shotgunClip <= 1) {
            if (player.shotgunClip === 0)
                playEmptySound()
            reload()
            return
        }

        player.shotgunClip -= 2
        play(shotgunFire2)
        dbarrel1Sound.volume = M.random(0.98, 1)
        dbarrel1Sound.play()
        th.next(() => scock1Sound.play(), 0.95)
        player.punchAxis(0, -10)
        buckshot(12)
        player.makeNoise(loudness)
        ejectShell(0.32, 0.06, shotgunShellComponent)
        ejectShell(0.32, 0.06, shotgunShellComponent)

        reloading = reloadNone
        attackFinished = time + 1.5
        idleTime = player.shotgunClip === 0 ? time + 1.5 : time + 6
    }

    function buckshot(count) {
        const spread = 0.08716
        clearMultiDamage()
        for (let i = 0; i < count; ++i) {
            let x
            let y
            do {
                x = Math.random() - 0.5 + Math.random() - 0.5
                y = Math.random() - 0.5 + Math.random() - 0.5
            } while (x * x + y * y > 1)
            bullet(player.forward.plus(player.right.times(x * spread)).plus(player.up.times(y * spread)))
        }
        applyMultiDamage(player)
    }

    function hitSound(trace, dir) {
        if (trace.body)
            ricochet(trace)
    }

    function reload() {
        if (player.ammoBuckshot <= 0 || player.shotgunClip >= clipSize)
            return
        if (time < attackFinished)
            return

        if (reloading === reloadNone) {
            play(shotgunStartReload)
            reloading = reloadReady
            pauseFinished = time + 0.6
            idleTime = time + 0.6
            nextAttack(1)
            return
        }

        if (reloading === reloadReady) {
            if (time < idleTime)
                return
            play(shotgunReload)
            Helpers.randomItem([reload1Sound, reload3Sound]).play()
            reloading = reloadInsert
            idleTime = time + 0.5
            return
        }

        player.shotgunClip += 1
        player.ammoBuckshot -= 1
        reloading = reloadReady
    }

    function idle() {
        if (time < idleTime)
            return

        if (reloading === reloadNone) {
            if (player.shotgunClip === 0) {
                if (player.ammoBuckshot > 0) {
                    reload()
                    return
                }
            }
        }

        if (reloading !== reloadNone) {
            if (player.shotgunClip < clipSize) {
                if (player.ammoBuckshot > 0) {
                    reload()
                    return
                }
            }
            play(shotgunPump)
            scock1Sound.play()
            reloading = reloadNone
            idleTime = time + 1.5
            return
        }

        const r = Math.random()
        if (r <= 0.8) {
            play(shotgunIdleDeep)
            idleTime = time + 5
        } else if (r <= 0.95) {
            play(shotgunIdle)
            idleTime = time + 20 / 9
        } else {
            play(shotgunIdle4)
            idleTime = time + 20 / 9
        }
    }
}
