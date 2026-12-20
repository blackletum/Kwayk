// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Weapon {
    id: root

    readonly property int rpgIdle: 0
    readonly property int rpgFidget: 1
    readonly property int rpgReload: 2
    readonly property int rpgFire: 3
    readonly property int rpgHolster1: 4
    readonly property int rpgDraw1: 5
    readonly property int rpgHolster2: 6
    readonly property int rpgDraw2: 7
    readonly property int rpgIdle2: 8
    readonly property int rpgFidget2: 9

    readonly property alias dot: dot

    property bool laserOn: true
    property real laserFinished: 0
    property real dotHiddenFinished: 0
    property var rocket: null

    canHolster: !(laserOn && rocket?.guided)
    item: Defs.itRpg
    priority: 4
    loudness: 10
    crosshair: Qt.rect(24, 48, 24, 24)
    weaponSprite: "640hud2.png"
    weaponSelectedSprite: "640hud5.png"
    weaponRect: Qt.rect(0, 45, 170, 45)
    hasAmmo: player.rpgClip > 0 || player.ammoRockets > 0
    ammoType: "ammoRockets"
    maxAmmo: 5
    clipName: "rpgClip"
    clipSize: 1
    ammoIcon: Qt.rect(120, 72, 24, 24)

    studio: vRpg

    sequences: [
        { name: "idle", index: 0, startFrame: 0, endFrame: 6000, fps: 15, numFrames: 91, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fidget", index: 1, startFrame: 0, endFrame: 6000, fps: 15, numFrames: 91, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "reload", index: 2, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fire", index: 3, startFrame: 0, endFrame: 800, fps: 30, numFrames: 25, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster1", index: 4, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw1", index: 5, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster2", index: 6, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw2", index: 7, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "idle2", index: 8, startFrame: 0, endFrame: 6000, fps: 15, numFrames: 91, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fidget2", index: 9, startFrame: 0, endFrame: 6000, fps: 15, numFrames: 91, linearMovement: Qt.vector3d(0, 0, 0), loop: true }
    ]

    Assets.V_rpg {
        id: vRpg
    }

    Sound {
        id: rocketfire1Sound
        ent: player
        channel: Defs.chanWeapon
        volume: 0.9
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/weapons/rocketfire1.wav")
    }

    Sound {
        id: glauncherSound
        ent: player
        channel: Defs.chanItem
        volume: 0.7
        length: 1.3
        source: Qt.resolvedUrl("../Assets/sounds/weapons/glauncher.wav")
    }

    Component {
        id: rocketComponent
        RpgRocket {}
    }

    Component {
        id: trailComponent

        TrailFollow {
            sprite: Qt.resolvedUrl("../Assets/sprites/smoke.png")
            frameCount: 5
            frameWidth: 32
            frameHeight: 64
            frameRate: 10
        }
    }

    SpriteModel {
        id: dot
        parent: world
        visible: root.visible && root.laserOn && time >= root.pauseFinished && time >= root.dotHiddenFinished
        source: Qt.resolvedUrl("../Assets/sprites/laserdot.png")
        renderMode: RenderMode.Add
        width: 0.16
        height: 0.16
        depthOffset: 0.08
    }

    Connections {
        target: world
        enabled: root.visible
        function onPhysics() {
            if (time < root.pauseFinished)
                return
            const eyes = player.position.plus(player.view_ofs)
            const trace = physicsSystem.castRay(eyes, player.forward.times(root.range), Layers.Normal, [player.body])
            dot.position = trace.fraction < 1 && trace.body ? trace.position : eyes.plus(player.forward.times(root.range))
        }
    }

    function draw() {
        play(player.rpgClip > 0 ? rpgDraw1 : rpgDraw2)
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

        idle()

        if (playerController.button1 && time >= laserFinished) {
            laserOn = !laserOn
            laserFinished = time + 0.2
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

        if (player.rpgClip === 0) {
            if (time >= attackFinished)
                reload()
        }
    }

    function primaryAttack() {
        if (player.rpgClip === 0) {
            playEmptySound()
            attackFinished = time + 0.2
            return
        }

        const eyes = player.position.plus(player.view_ofs)
        const angles = player.eulerRotation
        const up = Quaternion.fromEulerAngles(angles.x + 30, angles.y, 0).times(Qt.vector3d(0, 0, -1))
        const along = player.forward.times(player.velocity.dotProduct(player.forward))
        const fired = rocketComponent.createObject(world, {
            position: eyes.plus(player.forward.times(0.16)).plus(player.right.times(0.08)).plus(player.up.times(-0.08)),
            eulerRotation: Qt.vector3d(angles.x, angles.y, 0),
            velocity: up.times(2.5).plus(along),
            owner: player,
            launcher: root,
            trailComponent: trailComponent
        })
        rocket = fired
        fired.release.connect(() => {
            if (root.rocket === fired)
                root.rocket = null
            fired.destroy()
        })

        play(rpgFire)
        rocketfire1Sound.play()
        glauncherSound.play()
        player.makeNoise(loudness)
        player.punchAxis(0, -5)
        player.rpgClip = 0
        nextAttack(1.5)
        idleTime = time + 1.5
    }

    function reload() {
        if (player.ammoRockets <= 0 || player.rpgClip > 0)
            return

        nextAttack(0.5)
        if (laserOn && rocket?.guided)
            return
        if (laserOn) {
            dotHiddenFinished = time + 2.1
            laserFinished = time + 2.1
        }

        play(rpgReload)
        pauseFinished = time + 2
        idleTime = time + 10 + Math.random() * 5

        th.think = () => {
            player.rpgClip = 1
            player.ammoRockets -= 1
        }
        th.nextthink = time + 2
    }

    function idle() {
        if (time < idleTime)
            return
        if (player.ammoRockets <= 0) {
            idleTime = time + 1
            return
        }

        const loaded = player.rpgClip > 0
        if (laserOn || Math.random() <= 0.75) {
            play(loaded ? rpgIdle : rpgIdle2)
            idleTime = time + 6
        } else {
            play(loaded ? rpgFidget : rpgFidget2)
            idleTime = time + 3
        }
    }
}
