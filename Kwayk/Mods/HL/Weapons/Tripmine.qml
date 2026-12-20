// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Weapon {
    id: root

    item: Defs.itTripmine
    priority: -1
    weaponSprite: "640hud3.png"
    weaponSelectedSprite: "640hud6.png"
    weaponRect: Qt.rect(0, 90, 170, 45)
    hasAmmo: player.tripmineAmmo > 0
    ammoType: "tripmineAmmo"
    maxAmmo: 5
    ammoIcon: Qt.rect(120, 96, 24, 24)
    ammoIconBottom: 19

    studio: vTripmine

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 3000, fps: 30, numFrames: 91, loop: true },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, loop: true },
        { name: "arm1", index: 2, startFrame: 0, endFrame: 1000, fps: 60, numFrames: 61 },
        { name: "place", index: 3, startFrame: 0, endFrame: 333, fps: 30, numFrames: 11 },
        { name: "fidget", index: 4, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, loop: true },
        { name: "holster", index: 5, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16 },
        { name: "draw", index: 6, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16 }
    ]

    bodyParts: [
        { name: "hands", models: ["hands_0", ""] },
        { name: "mine", models: ["mine_0", "mine_1"] }
    ]

    Assets.V_tripmine { id: vTripmine }

    Component {
        id: mineComponent
        TripmineMine {}
    }

    function draw() {
        play(6)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        idleTime = time + 1
    }

    function holster() {
        play(5)
        if (player.tripmineAmmo === 0)
            player.items &= ~Defs.itTripmine
    }

    function weaponFrame() {
        if (time < pauseFinished || playerController.button1)
            return
        if (playerController.button0) {
            if (time >= attackFinished)
                attack()
            return
        }
        idle()
    }

    function attack() {
        if (player.tripmineAmmo <= 0)
            return

        const eyes = player.position.plus(player.view_ofs)
        const angles = player.eulerRotation.plus(player.punchangle)
        const dir = Quaternion.fromEulerAngles(angles).times(Qt.vector3d(0, 0, -1))
        const trace = physicsSystem.castRay(eyes, dir.times(1.28), Layers.Normal, [player.body])
        if (trace.body && trace.fraction < 1) {
            if (player.tripmineAmmo > 1)
                play(6)
            const pos = trace.position.plus(trace.normal.times(0.08))
            const mine = mineComponent.createObject(world, {
                owner: player,
                position: pos,
                rotation: Quaternion.lookAt(pos, pos.plus(trace.normal)),
                support: trace.body
            })
            mine.release.connect(() => mine.destroy())
            if (trace.body.userData?.onConveyor)
                mine.detach()
            --player.tripmineAmmo
            if (player.tripmineAmmo === 0) {
                player.changeSpentWeapon()
                return
            }
        }
        nextAttack(0.3)
        idleTime = time + 10 + Math.random() * 5
    }

    function idle() {
        if (time < idleTime)
            return
        const r = Math.random()
        if (r < 0.25) {
            play(0)
            idleTime = time + 3
        } else if (r < 0.75) {
            play(1)
            idleTime = time + 2
        } else {
            play(4)
            idleTime = time + 100 / 30
        }
    }
}
