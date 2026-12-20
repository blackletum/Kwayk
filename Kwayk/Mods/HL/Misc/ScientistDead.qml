// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

DeadMonster {
    id: root

    readonly property alias ragdoll: ragdoll

    classname: "monster_scientist_dead"
    componentUrl: Qt.resolvedUrl("ScientistDead.qml")
    modelComponent: Assets.Scientist {}
    poses: ["lying_on_back", "lying_on_stomach", "dead_sitting", "dead_hang", "dead_table1", "dead_table2",
        "dead_table3"]

    Component.onCompleted: {
        if (modelBody < 0)
            modelBody = Math.floor(Math.random() * 4)
        modelSkin = modelBody === 2 ? 1 : 0
    }

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: ScientistRagdoll {}
    }

    bodyParts: [
        { name: "studio", models: ["studio_0"] },
        { name: "heads", models: ["heads_0", "heads_1", "heads_2", "heads_3"] },
        { name: "needle", models: ["", "needle_1"] }
    ]

    skins: [
        [{ from: "Sci2_Hand1.png", to: "Sci2_Hand(Black)1.png" }, { from: "Sci2_Knuckles.png", to: "Sci2_Knuckles(Blk).png" }]
    ]

    sequences: [
        { name: "walk", index: 0, startFrame: 0, endFrame: 800, fps: 20, numFrames: 17, linearMovement: Qt.vector3d(46.99994659423828, 0, 0), loop: true, activity: 3, actWeight: 1 },
        { name: "lying_on_back", index: 37, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lying_on_stomach", index: 38, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dead_sitting", index: 39, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dead_table1", index: 40, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dead_table2", index: 41, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "dead_table3", index: 42, startFrame: 0, endFrame: 33, fps: 30, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
