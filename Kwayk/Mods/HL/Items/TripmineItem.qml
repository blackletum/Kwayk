// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_tripmine"
    componentUrl: Qt.resolvedUrl("TripmineItem.qml")
    weapon: Defs.itTripmine
    ammo: 1
    touch: weaponTouch

    model: Assets.V_tripmine {
        id: tripmineModel
    }

    StudioAnimator {
        model: tripmineModel
        sequences: [{ name: "ground", index: 8, startFrame: 0, endFrame: 2500, fps: 30, numFrames: 76 }]
        bodyParts: [
            { name: "hands", models: ["hands_0", ""] },
            { name: "mine", models: ["mine_0", "mine_1"] }
        ]
        body: 3
        frameRate: 0
        Component.onCompleted: Qt.callLater(setupBones)
    }
}
