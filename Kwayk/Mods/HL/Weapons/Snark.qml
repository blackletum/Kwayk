// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "../js/helpers.js" as Helpers

Weapon {
    id: root

    property bool thrown: false

    item: Defs.itSnark
    priority: 1
    hasAmmo: player.snarkAmmo > 0
    ammoType: "snarkAmmo"
    maxAmmo: 15
    ammoIcon: Qt.rect(96, 96, 24, 24)
    ammoIconBottom: 20
    loudness: 2
    weaponSprite: "640hud3.png"
    weaponSelectedSprite: "640hud6.png"
    weaponRect: Qt.rect(0, 135, 170, 45)

    studio: vSqueak
    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 1875, fps: 16, numFrames: 31, loop: true },
        { name: "fidgetfit", index: 1, startFrame: 0, endFrame: 4375, fps: 16, numFrames: 71 },
        { name: "fidgetnip", index: 2, startFrame: 0, endFrame: 5000, fps: 16, numFrames: 81 },
        { name: "down", index: 3, startFrame: 0, endFrame: 1250, fps: 16, numFrames: 21 },
        { name: "up", index: 4, startFrame: 0, endFrame: 1667, fps: 30, numFrames: 51 },
        { name: "throw", index: 5, startFrame: 0, endFrame: 542, fps: 24, numFrames: 14 }
    ]

    Assets.V_squeak { id: vSqueak }

    Sound {
        id: sqkHunt2Sound
        ent: player
        channel: Defs.chanWeapon
        length: 0.2
        source: Qt.resolvedUrl("../Assets/sounds/squeek/sqk_hunt2.wav")
    }

    Sound {
        id: sqkHunt3Sound
        ent: player
        channel: Defs.chanWeapon
        length: 0.2
        source: Qt.resolvedUrl("../Assets/sounds/squeek/sqk_hunt3.wav")
    }

    Component {
        id: snarkComponent
        SnarkMonster {}
    }

    function draw() {
        play(4)
        Helpers.randomItem([sqkHunt2Sound, sqkHunt3Sound]).play()
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        idleTime = time + 1.7
        thrown = false
        player.makeNoise(loudness)
    }

    function holster() {
        if (player.snarkAmmo === 0)
            player.items &= ~Defs.itSnark
    }

    function weaponFrame() {
        if (time < pauseFinished)
            return
        if (playerController.button0) {
            if (time >= attackFinished && player.snarkAmmo > 0)
                throwSnark()
            return
        }
        if (time < idleTime)
            return
        if (thrown) {
            if (player.snarkAmmo === 0) {
                player.changeSpentWeapon()
                return
            }
            thrown = false
            play(4)
            idleTime = time + 10 + Math.random() * 5
            return
        }
        const pick = Math.random()
        if (pick < 0.75) {
            play(0)
            idleTime = time + 3.75
        } else if (pick < 0.875) {
            play(1)
            idleTime = time + 4.38
        } else {
            play(2)
            idleTime = time + 5
        }
    }

    function throwSnark() {
        const center = player.position
        const yaw = player.eulerRotation.y
        const ahead = Quaternion.fromEulerAngles(0, yaw, 0).times(Qt.vector3d(0, 0, -1))
        const start = center.plus(ahead.times(0.24))
        if (physicsSystem.castRay(center, start.minus(center), Layers.Normal, [player.body]).fraction < 1)
            return

        const line = center.plus(player.forward.times(0.6)).minus(start)
        const trace = physicsSystem.castRay(start, line, Layers.Normal, [player.body])
        const length = line.length()
        const along = Math.max(0, trace.fraction * length - (trace.fraction < 1 ? 0.06 : 0))
        const middle = start.plus(line.times(along / length))

        // Qt pitch points up
        const down = Math.max(0, -(player.eulerRotation.x + player.punchangle.x))
        const tip = down * (90 - down) / 90
        const dir = Quaternion.fromEulerAngles(-tip, yaw, 0).times(Qt.vector3d(0, 0, -1))

        const snark = snarkComponent.createObject(world, {
            position: middle.minus(Qt.vector3d(0, 0.04, 0)),
            eulerRotation: Qt.vector3d(0, yaw, 0),
            velocity: dir.times(2).plus(player.velocity),
            thrower: player,
            passes: [player.body]
        })
        snark.release.connect(() => snark.destroy())
        player.passes = player.passes.concat([snark.body])

        --player.snarkAmmo
        play(5)
        Helpers.randomItem([sqkHunt2Sound, sqkHunt3Sound]).play()
        nextAttack(0.3)
        idleTime = time + 1
        thrown = true
        player.makeNoise(loudness)
    }
}
