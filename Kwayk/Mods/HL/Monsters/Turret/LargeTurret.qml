// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Turret {
    id: root

    property real blinkedAt: -10
    readonly property real eyeBrightness: Math.max(0, 1 - (time - blinkedAt))
    readonly property bool spun: spinning && spinDownStarted < 0 && time >= spunAt

    classname: "monster_turret"
    modelComponent: Assets.Turret {}

    bodyShape: LargeTurretShape {
        monster: root
    }

    health: 50
    damage: 10
    bodyWidth: 0.64
    bodyHeight: 0.32
    eyeHeight: 0.13
    spinUp: 2
    flashOptions: 51

    turretRecords: ({
        alert: ["turret/tu_alert"],
        deploy: ["turret/tu_deploy"],
        ping: ["turret/tu_ping"],
        shot: ["turret/tu_fire1"]
    })

    deathRecords: ["turret/tu_die", "turret/tu_die2", "turret/tu_die3"]
    shotAttenuation: 0.6

    onSpinningChanged: {
        if (spinning)
            tuSpinupSound.play()
    }

    onSpunChanged: {
        if (spun)
            tuActive2Sound.play()
        else
            tuActive2Sound.stop()
    }

    onSpinDownStartedChanged: {
        if (spinDownStarted >= 0)
            tuSpindownSound.play()
    }

    sequences: [
        { name: "idle_off", index: 0, startFrame: 0, endFrame: 0, fps: 1, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "fire", index: 1, startFrame: 0, endFrame: 200, fps: 150, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 0, event: 5001, options: "51" }, { frame: 10, event: 5001, options: "51" }, { frame: 20, event: 5001, options: "51" }] },
        { name: "spin", index: 2, startFrame: 0, endFrame: 333, fps: 33, numFrames: 12, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "deploy", index: 3, startFrame: 0, endFrame: 1667, fps: 30, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "retire", index: 4, startFrame: 0, endFrame: 5000, fps: 10, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "die", index: 5, startFrame: 0, endFrame: 667, fps: 30, numFrames: 21, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]

    Connections {
        target: world
        enabled: root.search.running

        function onPhysics() {
            if (time - root.blinkedAt >= 1)
                root.blinkedAt = time
        }
    }

    Connections {
        target: root
        function onDeadChanged() {
            if (root.dead)
                root.blinkedAt = time
        }
    }

    Sound {
        id: tuSpinupSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 1.6
        source: Qt.resolvedUrl("../../Assets/sounds/turret/tu_spinup.wav")
    }

    // on no channel: the ping does not break them off
    Sound {
        id: tuActive2Sound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.5
        loops: -1
        source: Qt.resolvedUrl("../../Assets/sounds/turret/tu_active2.wav")
    }

    Sound {
        id: tuSpindownSound
        ent: root
        attenuationType: Defs.attnNorm
        volume: 0.5
        length: 1.2
        source: Qt.resolvedUrl("../../Assets/sounds/turret/tu_spindown.wav")
    }

    SpriteModel {
        parent: world
        visible: root.eyeBrightness > 0 && root.modelItem
        position: root.modelItem ? root.modelItem.eye.scenePosition : root.position
        source: Qt.resolvedUrl("../../Assets/sprites/flare3.png")
        renderMode: RenderMode.Add
        color: "#ff0000"
        alphaFactor: root.eyeBrightness
        width: 0.24
        height: 0.24
    }
}
