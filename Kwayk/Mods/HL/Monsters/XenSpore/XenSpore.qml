// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Monster {
    id: root

    property url mesh
    property real minHealth: 1

    side: ""
    health: 1
    takedamage: damageYes
    yellowBlood: true
    pain: null
    movetype: "none"

    Component {
        id: bodyComponent

        Body {
            // a fresh body's is undefined, Entity would not set it
            userData: root
            objectLayer: Layers.Vehicle
            motionType: Body.Static
            position: root.position
            rotation: root.rotation
            shape: MeshShape {
                source: root.mesh
            }
        }
    }

    function createBody() {
        body = bodyComponent.createObject(world)
        createObstacle()
    }

    function teleport(pos) {
        position = pos
    }

    function playIdle() {
        animationSpeed = M.random(0.7, 1.4)
        animate("idle1")
        const seq = sequences[sequence]
        animTime -= Math.random() * (seq.numFrames - 1) / seq.fps / animationSpeed
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 0, actWeight: 0 }
    ]
}
