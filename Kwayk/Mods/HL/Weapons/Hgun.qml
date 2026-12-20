// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../js/helpers.js" as Helpers

Weapon {
    id: root

    readonly property int hgunIdle: 0
    readonly property int hgunSway: 1
    readonly property int hgunShake: 2
    readonly property int hgunDown: 3
    readonly property int hgunUp: 4
    readonly property int hgunShoot: 5

    property real rechargeTime: 0
    property real secondaryFinished: 0
    property int fastPhase: 0

    item: Defs.itHgun
    priority: 3
    loudness: 6
    crosshair: Qt.rect(72, 24, 24, 24)
    weaponSprite: "640hud2.png"
    weaponSelectedSprite: "640hud5.png"
    weaponRect: Qt.rect(0, 180, 170, 45)
    hasAmmo: player.hornetAmmo > 0
    ammoType: "hornetAmmo"
    maxAmmo: 8
    ammoIcon: Qt.rect(24, 96, 24, 24)
    ammoIconBottom: 22

    studio: vHgun
    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 1875, fps: 16, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fidgetSway", index: 1, startFrame: 0, endFrame: 2500, fps: 16, numFrames: 41, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fidgetShake", index: 2, startFrame: 0, endFrame: 2188, fps: 16, numFrames: 36, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "down", index: 3, startFrame: 0, endFrame: 1125, fps: 16, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "up", index: 4, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "Shoot", index: 5, startFrame: 0, endFrame: 417, fps: 24, numFrames: 11, linearMovement: Qt.vector3d(0, 0, 0) }
    ]

    Assets.V_hgun { id: vHgun }

    Sound {
        id: agFire1Sound
        ent: player
        channel: Defs.chanWeapon
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/agrunt/ag_fire1.wav")
    }

    Sound {
        id: agFire2Sound
        ent: player
        channel: Defs.chanWeapon
        length: 0.4
        source: Qt.resolvedUrl("../Assets/sounds/agrunt/ag_fire2.wav")
    }

    Sound {
        id: agFire3Sound
        ent: player
        channel: Defs.chanWeapon
        length: 0.4
        source: Qt.resolvedUrl("../Assets/sounds/agrunt/ag_fire3.wav")
    }

    Component {
        id: hornetComponent
        Hornet {}
    }

    // the trail and the flash outlive the hornet
    Component {
        id: trailComponent
        HornetTrail {}
    }

    Component {
        id: flashComponent
        HornetFlash {}
    }

    function draw() {
        play(hgunUp)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        secondaryFinished = pauseFinished
        idleTime = time + 1
    }

    function holster() {
        play(hgunDown)
        if (player.hornetAmmo === 0)
            player.hornetAmmo = 1
    }

    function recharge() {
        while (player.hornetAmmo < 8 && time > rechargeTime) {
            ++player.hornetAmmo
            rechargeTime += 0.5
        }
    }

    function weaponFrame() {
        if (time < pauseFinished)
            return
        if (playerController.button1 && time >= secondaryFinished) {
            secondaryAttack()
            return
        }
        if (playerController.button0 && time >= attackFinished) {
            primaryAttack()
            return
        }
        if (playerController.button0 || playerController.button1)
            return
        recharge()
        idle()
    }

    function primaryAttack() {
        if (!fire(false))
            return
        attackFinished += 0.25
        if (attackFinished < time)
            attackFinished = time + 0.25
    }

    function secondaryAttack() {
        if (!fire(true))
            return
        attackFinished = time + 0.1
        secondaryFinished = attackFinished
    }

    function fire(fast) {
        recharge()
        if (player.hornetAmmo === 0)
            return false

        let pos = player.position.plus(player.view_ofs).plus(player.forward.times(0.16))
            .plus(player.right.times(0.08)).minus(player.up.times(0.12))
        if (fast) {
            const offsets = [[0, 1], [1, 1], [1, 0], [1, -1], [0, -1], [-1, -1], [-1, 0], [-1, 1]]
            const offset = offsets[fastPhase]
            pos = pos.plus(player.right.times(offset[0] * 0.08)).plus(player.up.times(offset[1] * 0.08))
            fastPhase = (fastPhase + 1) % 8
        }
        const hornet = hornetComponent.createObject(world, {
            position: pos,
            eulerRotation: Qt.vector3d(-player.eulerRotation.x, player.eulerRotation.y, player.eulerRotation.z),
            velocity: player.forward.times(fast ? 12 : 3),
            owner: player,
            fast,
            trailComponent,
            flashComponent
        })
        hornet.release.connect(() => hornet.destroy())
        player.makeNoise(loudness)

        --player.hornetAmmo
        rechargeTime = time + 0.5
        play(hgunShoot)
        Helpers.randomItem([agFire1Sound, agFire2Sound, agFire3Sound]).play()
        player.punchAxis(0, Math.floor(Math.random() * 3))
        idleTime = time + 10 + Math.random() * 5
        return true
    }

    function idle() {
        if (time < idleTime)
            return
        const r = Math.random()
        if (r <= 0.75) {
            play(hgunIdle)
            idleTime = time + 3.75
        } else if (r <= 0.875) {
            play(hgunSway)
            idleTime = time + 2.5
        } else {
            play(hgunShake)
            idleTime = time + 2.1875
        }
    }
}
