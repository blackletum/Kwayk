// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

DeadMonster {
    id: root

    readonly property alias ragdoll: ragdoll

    classname: "monster_hgrunt_dead"
    componentUrl: Qt.resolvedUrl("HumanGruntDead.qml")
    modelComponent: Assets.Hgrunt {}
    poses: ["deadstomach", "deadside", "deadsitting"]

    Component.onCompleted: {
        const head = modelBody & 1
        const weapon = modelBody < 2 ? 0 : 2
        modelBody = head + weapon * 4
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: HumanGruntRagdoll {}
    }

    bodyParts: [
        { name: "body", models: ["body_0"] },
        { name: "heads", models: ["heads_0", "heads_1", "heads_2", "heads_3"] },
        { name: "weapons", models: ["weapons_0", "weapons_1", ""] }
    ]

    sequences: [
        { name: "walk1", index: 0, startFrame: 0, endFrame: 2800, fps: 30, numFrames: 85, linearMovement: Qt.vector3d(112.18592071533203, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "deadstomach", index: 44, startFrame: 0, endFrame: 5300, fps: 10, numFrames: 54, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "deadside", index: 45, startFrame: 0, endFrame: 100, fps: 10, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "deadsitting", index: 46, startFrame: 0, endFrame: 100, fps: 10, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
