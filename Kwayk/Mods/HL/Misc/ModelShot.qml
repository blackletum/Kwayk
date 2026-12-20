// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Shot {
    id: root

    property url hull

    restitution: 0.2
    friction: 0.8
    gravityFactor: 0.5
    fadeAtOnce: true

    Component.onCompleted: {
        fadeSpeed = renderamt / 2
        for (const node of children) {
            for (const obj of node.data) {
                if (!(obj instanceof StudioMaterial))
                    continue
                obj.renderMode = Qt.binding(function() { return root.rendermode })
                obj.alphaFactor = Qt.binding(function() {
                    return root.rendermode === RenderMode.Normal ? 1 : root.renderamt / 255
                })
            }
        }
    }

    Component {
        id: hullComponent
        ConvexHullShape {}
    }

    function createShape() {
        return hullComponent.createObject(root, { source: root.hull })
    }
}
