// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M

Shot {
    id: root

    property int skin: 0
    property bool grabbed: false
    property var thrower: null

    classname: "loose_can"
    componentUrl: Qt.resolvedUrl("LooseCan.qml")
    fades: false
    friction: 0.4
    objectLayer: Layers.Gib
    mins: Qt.vector3d(-0.037, -0.036, -0.0675)
    maxs: Qt.vector3d(0.037, 0.036, 0.0675)
    avelocity: Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).times(256)

    onGrabbedChanged: {
        if (!grabbed && thrower)
            body.objectLayer = Layers.Toss
    }

    Connections {
        target: root.thrower && !root.grabbed ? root.body : null
        function onBodyContact(other) {
            root.thrower = null
            root.body.objectLayer = Layers.Gib
        }
    }

    Assets.Can {
        id: model

        textureSkin: root.skin
        position: Qt.vector3d(0.00465, -0.034, -0.00363)
    }

    RotatedTranslatedShape {
        id: hull

        position: model.position
        shape: ConvexHullShape {
            source: Qt.resolvedUrl("../Assets/models/can/meshes/can_0_mesh.mesh")
        }
    }

    function createShape() {
        return hull
    }

    function hitSpeed() {
        return Math.max(lastVelocity.dotProduct(Qt.vector3d(0, -1, 0)), 0)
    }

    // Shot's body does not declare userData
    onBodyChanged: body.userData = root

    function saveOwnState() {
        return {
            position: position.times(1),
            angles: eulerRotation.times(1),
            velocity: body.bodyID ? body.getLinearVelocity() : velocity.times(1),
            angularVelocity: body.bodyID ? body.getAngularVelocity() : avelocity.times(Math.PI / 180),
            skin
        }
    }

    function restoreOwnState(state, shift) {
        skin = state.skin
        velocity = state.velocity
        avelocity = state.angularVelocity.times(180 / Math.PI)

        body.position = state.position.plus(shift)
        body.eulerRotation = state.angles
        if (!body.bodyID)
            return

        body.setPositionAndRotation(body.position, body.eulerRotation)
        body.setLinearVelocity(velocity)
        body.setAngularVelocity(state.angularVelocity)
    }
}
