// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    property var train: null

    classname: "func_traincontrols"

    touch: trainControlsTouch
    untouch: trainControlsUntouch

    Component.onCompleted: Qt.callLater(findTrain)

    function trainControlsTouch(other) {
        if (other.classname === "player")
            other.controlTrain = train
    }

    function trainControlsUntouch(other) {
        if (other.classname === "player" && other.controlTrain === train)
            other.controlTrain = null
    }

    function findTrain() {
        const found = world.find("targetname", target).find(ent => ent.classname === "func_tracktrain")
        if (!found) {
            console.log("No train", target)
            return
        }

        train = found
        train.controls = root

        const offset = root.position.minus(train.oldorigin)
        root.position = Qt.binding(function() { return train.position.plus(train.rotation.times(offset)) })
        root.rotation = Qt.binding(function() { return train.rotation })
        body.position = Qt.binding(function() { return root.position })
        body.rotation = Qt.binding(function() { return root.rotation })
    }
}
