// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Shot {
    id: root

    property Component model: null
    property int part: 0
    property vector3d spin: Qt.vector3d(0, 0, 0)

    avelocity: spin

    restitution: 0.2
    friction: 0.8
    gravityFactor: 0.5
    fadeAtOnce: true
    hitSoundChance: 1 / 6

    Component.onCompleted: fadeSpeed = renderamt / 2

    PartHull {
        id: partHull
    }

    Loader3D {
        id: modelLoader
        sourceComponent: root.model
        onLoaded: {
            item.body = root.part
            item.alpha = Qt.binding(() => root.rendermode === RenderMode.Normal ? 1 : root.renderamt / 255)
        }
    }

    // the model is loaded by now
    function createShape() {
        return partHull.create(root, modelLoader.item.hulls(root.part))
    }
}
