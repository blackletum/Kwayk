// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Headcrab {
    id: root

    classname: "monster_babycrab"
    componentUrl: Qt.resolvedUrl("Babycrab.qml")
    modelComponent: Assets.Baby_headcrab {}
    rendermode: RenderMode.Texture
    renderamt: 0.75 * 255
    health: 2.5
    view_ofs: Qt.vector3d(0, 0.08, 0)
    aimOffset: Qt.vector3d(0, 0.03, 0)
    soundVolume: 0.8
    chase.runYawSpeed: 120
    hostile.attackPause: 0

    ragdoll.bodyComponent: BabycrabRagdoll {}

    moveTo {
        walkYawSpeed: 120
        runYawSpeed: 120
        standYawSpeed: 120
    }

    leap {
        range: 1.8
        angle: 55
        yawSpeed: 120
        damage: 3
        pause: 0
        urgent: () => root.groundEntity === player || root.groundEntity?.monster === true
                      || time < root.hostile.chaseFinished
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 15 },
        { name: "idle2", index: 1, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "idle3", index: 2, startFrame: 0, endFrame: 1500, fps: 20, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 1, actWeight: 1 },
        { name: "walk", index: 3, startFrame: 0, endFrame: 1133, fps: 30, numFrames: 35, linearMovement: Qt.vector3d(5.403499603271484, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "run", index: 4, startFrame: 0, endFrame: 200, fps: 50, numFrames: 11, linearMovement: Qt.vector3d(48.1617431640625, 0, 0), loop: true, activity: 4, actWeight: 1 },
        { name: "angry", index: 5, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 },
        { name: "flinch", index: 6, startFrame: 0, endFrame: 600, fps: 30, numFrames: 19, linearMovement: Qt.vector3d(0, 0, 0), activity: 26, actWeight: 1 },
        { name: "dieback", index: 7, startFrame: 0, endFrame: 1667, fps: 30, numFrames: 51, linearMovement: Qt.vector3d(0, 0, 0), activity: 36, actWeight: 1 },
        { name: "180_left", index: 8, startFrame: 0, endFrame: 1467, fps: 15, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 15, actWeight: 1 },
        { name: "180_right", index: 9, startFrame: 0, endFrame: 1467, fps: 15, numFrames: 23, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 16, actWeight: 1 },
        { name: "jump", index: 10, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 2, events: [{ frame: 0, event: 2, options: "" }] },
        { name: "jump_variation1", index: 11, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 0, event: 2, options: "" }] },
        { name: "jump_variation2", index: 12, startFrame: 0, endFrame: 1000, fps: 30, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 28, actWeight: 1, events: [{ frame: 0, event: 2, options: "" }] }
    ]
}
