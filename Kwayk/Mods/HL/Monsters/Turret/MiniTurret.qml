// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Turret {
    id: root

    classname: "monster_miniturret"
    modelComponent: Assets.Miniturret {}
    bodyShape: MiniTurretShape {
        monster: root
    }
    health: 40
    damage: 5
    bodyWidth: 0.32
    bodyHeight: 0.32
    eyeHeight: 0.13
    flashOptions: 31
    turretRecords: ({
        alert: ["turret/tu_alert"],
        deploy: ["turret/tu_deploy"],
        ping: ["turret/tu_ping"],
        shot: ["weapons/hks1", "weapons/hks2", "weapons/hks3"]
    })
    deathRecords: ["turret/tu_die", "turret/tu_die2", "turret/tu_die3"]

    sequences: [
        { name: "idle_off", index: 0, startFrame: 0, endFrame: 0, fps: 1, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "fire", index: 1, startFrame: 0, endFrame: 636, fps: 33, numFrames: 22, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0, events: [{ frame: 0, event: 5001, options: "31" }, { frame: 2, event: 5001, options: "31" }, { frame: 5, event: 5001, options: "41" }, { frame: 8, event: 5001, options: "31" }, { frame: 11, event: 5001, options: "31" }, { frame: 14, event: 5001, options: "41" }, { frame: 17, event: 5001, options: "31" }] },
        { name: "spin", index: 2, startFrame: 0, endFrame: 0, fps: 1, numFrames: 1, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "deploy", index: 3, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "retire", index: 4, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "die", index: 5, startFrame: 0, endFrame: 2000, fps: 30, numFrames: 61, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
