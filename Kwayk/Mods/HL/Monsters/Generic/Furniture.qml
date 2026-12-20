// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Monster {
    id: root

    property real minHealth: 1

    classname: "monster_furniture"
    side: ""
    health: 1
    takedamage: damageYes
    bleeds: false
    movetype: "none"

    pain: () => {}

    Component {
        id: bodyComponent

        Body {
            // a fresh body's is undefined, Entity would not set it
            userData: root
            objectLayer: Layers.Vehicle
            motionType: Body.Static
            position: root.position
            rotation: root.rotation
        }
    }

    Component.onCompleted: animate("idle")

    function createShape() {
        return null
    }

    function createBody() {
        body = bodyComponent.createObject(world, { shape: createShape() })
        createObstacle()
    }

    function teleport(pos) {
        position = pos
    }

    function stand() {
    }

    function dieInScript(fade) {
        becomeDead()
    }

    function moveToAnimationEnd() {
        becomeDead()
    }
}
