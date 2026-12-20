// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

DeadMonster {
    id: root

    readonly property alias ragdoll: ragdoll

    classname: "monster_hevsuit_dead"
    componentUrl: Qt.resolvedUrl("HevDead.qml")
    modelComponent: Assets.Player {}
    modelBody: 1
    poses: ["deadback", "deadsitting", "deadstomach", "deadtable"]

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: PlayerRagdoll {}
    }

    bodyParts: [
        { name: "body", models: ["body_0"] },
        { name: "head", models: ["head_0", "head_1"] }
    ]

    sequences: [
        { name: "look_idle", index: 0, startFrame: 0, endFrame: 2143, fps: 14, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 2 },
        { name: "deadback", index: 73, startFrame: 0, endFrame: 100, fps: 10, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "deadsitting", index: 74, startFrame: 0, endFrame: 100, fps: 10, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "deadstomach", index: 75, startFrame: 0, endFrame: 100, fps: 10, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "deadtable", index: 76, startFrame: 0, endFrame: 3000, fps: 10, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
