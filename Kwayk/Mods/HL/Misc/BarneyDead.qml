// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

DeadMonster {
    id: root

    readonly property alias ragdoll: ragdoll

    classname: "monster_barney_dead"
    componentUrl: Qt.resolvedUrl("BarneyDead.qml")
    modelComponent: Assets.Barney {}
    poses: ["lying_on_back", "lying_on_side", "lying_on_stomach"]

    Ragdoll {
        id: ragdoll
        monster: root
        bodyComponent: BarneyRagdoll {}
    }

    bodyParts: [
        { name: "studio", models: ["studio_0"] },
        { name: "gun", models: ["gun_0", "gun_1", ""] }
    ]

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 2000, fps: 15, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 50 },
        { name: "lying_on_back", index: 35, startFrame: 0, endFrame: 1000, fps: 1, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lying_on_side", index: 36, startFrame: 0, endFrame: 1000, fps: 1, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 },
        { name: "lying_on_stomach", index: 37, startFrame: 0, endFrame: 1000, fps: 1, numFrames: 2, linearMovement: Qt.vector3d(0, 0, 0), activity: 0, actWeight: 0 }
    ]
}
