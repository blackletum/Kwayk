// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Weapon {
    id: root

    property bool holding: false
    property real pullTime: 0
    property bool thrown: false

    canHolster: !holding
    item: Defs.itHandGrenade
    priority: 1
    weaponSprite: "640hud3.png"
    weaponSelectedSprite: "640hud6.png"
    hasAmmo: player.handGrenadeAmmo > 0
    ammoType: "handGrenadeAmmo"
    maxAmmo: 10
    ammoIcon: Qt.rect(48, 96, 24, 24)
    ammoIconBottom: 21

    studio: vGrenade
    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 3000, fps: 30, numFrames: 91, loop: true },
        { name: "fidget", index: 1, startFrame: 0, endFrame: 2500, fps: 30, numFrames: 76, loop: true },
        { name: "pinpull", index: 2, startFrame: 0, endFrame: 533, fps: 45, numFrames: 25 },
        { name: "throw1", index: 3, startFrame: 0, endFrame: 1385, fps: 13, numFrames: 19 },
        { name: "throw2", index: 4, startFrame: 0, endFrame: 900, fps: 20, numFrames: 19 },
        { name: "throw3", index: 5, startFrame: 0, endFrame: 600, fps: 30, numFrames: 19 },
        { name: "holster", index: 6, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16 },
        { name: "draw", index: 7, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16 }
    ]

    Assets.V_grenade { id: vGrenade }

    Component {
        id: grenadeComponent
        TimedGrenade {}
    }

    function draw() {
        play(7)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        idleTime = time + 1
        thrown = false
    }

    function holster() {
        holding = false
        play(6)
        if (player.handGrenadeAmmo === 0)
            player.items &= ~Defs.itHandGrenade
    }

    function weaponFrame() {
        if (time < pauseFinished || playerController.button1)
            return
        if (holding) {
            if (!playerController.button0 && time >= pullTime + 0.5)
                throwGrenade()
            return
        }
        if (playerController.button0) {
            if (time >= attackFinished && player.handGrenadeAmmo > 0) {
                holding = true
                thrown = false
                pullTime = time
                play(2)
            }
            return
        }
        if (time < idleTime)
            return
        if (player.handGrenadeAmmo === 0) {
            player.changeSpentWeapon()
            return
        }
        if (thrown) {
            thrown = false
            play(7)
            idleTime = time + 10 + Math.random() * 5
            return
        }
        if (Math.random() < 0.75) {
            play(0)
            idleTime = time + 10 + Math.random() * 5
        } else {
            play(1)
            idleTime = time + 2.5
        }
    }

    function throwGrenade() {
        // Qt pitch points up
        const pitch = -(player.eulerRotation.x + player.punchangle.x)
        const angle = -10 + pitch * (pitch < 0 ? 80 / 90 : 100 / 90)
        const speed = Math.min(10, (90 - angle) * 0.065)
        const dir = Quaternion.fromEulerAngles(-angle, player.eulerRotation.y + player.punchangle.y, 0)
            .times(Qt.vector3d(0, 0, -1))
        const pos = vGrenade.muzzle.scenePosition
        const vel = dir.times(speed).plus(player.velocity)
        const fuse = Math.max(1, 3 - (time - pullTime))
        const grenade = grenadeComponent.createObject(world, {
            position: pos,
            rotation: vel.length() > 0 ? Quaternion.lookAt(pos, pos.plus(vel)) : Qt.quaternion(1, 0, 0, 0),
            velocity: vel,
            owner: player,
            fuse
        })
        grenade.release.connect(() => grenade.destroy())
        holding = false
        thrown = true
        --player.handGrenadeAmmo
        play(speed < 5 ? 3 : speed < 10 ? 4 : 5)
        nextAttack(0.5)
        idleTime = time + 0.5
        if (player.handGrenadeAmmo === 0)
            pauseFinished = time + 0.5
    }
}
