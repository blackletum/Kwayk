// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

Weapon {
    id: root

    readonly property int crossbowIdle1: 0
    readonly property int crossbowIdle2: 1
    readonly property int crossbowFidget1: 2
    readonly property int crossbowFidget2: 3
    readonly property int crossbowFire1: 4
    readonly property int crossbowFire2: 5
    readonly property int crossbowFire3: 6
    readonly property int crossbowReload: 7
    readonly property int crossbowDraw1: 8
    readonly property int crossbowDraw2: 9
    readonly property int crossbowHolster1: 10
    readonly property int crossbowHolster2: 11

    property real zoomFinished: 0

    item: Defs.itCrossbow
    priority: 2
    loudness: 2
    crosshair: Qt.rect(72, 0, 24, 24)
    zoomCrosshair: Qt.rect(24, 96, 104, 16)
    weaponSprite: "640hud2.png"
    weaponSelectedSprite: "640hud5.png"
    hasAmmo: player.crossbowClip > 0 || player.ammoBolts > 0
    ammoType: "ammoBolts"
    maxAmmo: 50
    clipName: "crossbowClip"
    clipSize: 5
    ammoIcon: Qt.rect(96, 72, 24, 24)
    ammoIconBottom: 23

    studio: vCrossbow

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 3000, fps: 30, numFrames: 91, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true },
        { name: "fidget1", index: 2, startFrame: 0, endFrame: 2667, fps: 30, numFrames: 81, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fidget2", index: 3, startFrame: 0, endFrame: 3000, fps: 30, numFrames: 91, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fire1", index: 4, startFrame: 0, endFrame: 1833, fps: 60, numFrames: 111, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fire2", index: 5, startFrame: 0, endFrame: 5500, fps: 30, numFrames: 166, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "fire3", index: 6, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "reload", index: 7, startFrame: 0, endFrame: 4500, fps: 30, numFrames: 136, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw1", index: 8, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "draw2", index: 9, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster1", index: 10, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) },
        { name: "holster2", index: 11, startFrame: 0, endFrame: 500, fps: 30, numFrames: 16, linearMovement: Qt.vector3d(0, 0, 0) }
    ]

    Assets.V_crossbow {
        id: vCrossbow
    }

    Sound {
        id: xbowFire1Sound
        ent: player
        channel: Defs.chanWeapon
        length: 0.6
        source: Qt.resolvedUrl("../Assets/sounds/weapons/xbow_fire1.wav")
    }

    Sound {
        id: xbowReload1Sound
        ent: player
        channel: Defs.chanItem
        length: 0.6
        source: Qt.resolvedUrl("../Assets/sounds/weapons/xbow_reload1.wav")
    }

    Component {
        id: boltComponent
        Bolt {}
    }

    function draw() {
        play(player.crossbowClip > 0 ? crossbowDraw1 : crossbowDraw2)
        pauseFinished = time + 0.5
        attackFinished = pauseFinished
        idleTime = time + 1
    }

    function holster() {
        th.think = null
        th.nextthink = 0
        player.fov = 0
    }

    function weaponFrame() {
        if (time < pauseFinished)
            return

        if (playerController.button1 && time >= zoomFinished) {
            zoom()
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

        if (player.crossbowClip === 0 && player.ammoBolts > 0) {
            if (time >= attackFinished)
                reload()
            return
        }

        idle()
    }

    function primaryAttack() {
        if (player.crossbowClip === 0) {
            playEmptySound()
            return
        }

        player.crossbowClip -= 1
        play(player.crossbowClip > 0 ? crossbowFire1 : crossbowFire3)
        xbowFire1Sound.play()
        xbowReload1Sound.volume = M.random(0.95, 1)
        xbowReload1Sound.play()
        player.punchAxis(0, -2)

        const speed = player.waterlevel === 3 ? 10 : 20
        const bolt = boltComponent.createObject(world, {
            position: vCrossbow.muzzle.scenePosition,
            velocity: player.forward.times(speed),
            owner: player
        })
        bolt.release.connect(() => bolt.destroy())
        player.makeNoise(loudness)

        nextAttack(0.75)
        zoomFinished = time + 0.75
        idleTime = player.crossbowClip > 0 ? time + 5 : time + 0.75
    }

    function zoom() {
        player.fov = player.fov ? 0 : 20
        zoomFinished = time + 1
    }

    function reload() {
        if (player.ammoBolts <= 0 || player.crossbowClip >= clipSize)
            return

        player.fov = 0
        play(crossbowReload)
        xbowReload1Sound.volume = M.random(0.95, 1)
        xbowReload1Sound.play()
        pauseFinished = time + 4.5
        attackFinished = pauseFinished
        idleTime = pauseFinished

        th.think = () => {
            const bolts = Math.min(clipSize - player.crossbowClip, player.ammoBolts)
            player.crossbowClip += bolts
            player.ammoBolts -= bolts
        }
        th.nextthink = time + 4.5
    }

    function idle() {
        if (time < idleTime)
            return

        const loaded = player.crossbowClip > 0
        if (Math.random() <= 0.75)
            play(loaded ? crossbowIdle1 : crossbowIdle2)
        else
            play(loaded ? crossbowFidget1 : crossbowFidget2)
        idleTime = time + 10 + Math.random() * 5
    }
}
