// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../../js/helpers.js" as Helpers

Monster {
    id: root

    property real minHealth: 1
    property bool swayed: false

    classname: "xen_tree"
    side: ""
    modelComponent: Assets.Tree {}
    health: 1
    takedamage: damageYes
    bleeds: false
    movetype: "none"
    mins: Qt.vector3d(-0.24, 0, -0.24)
    maxs: Qt.vector3d(0.24, 1.9, 0.24)
    idleActivity: 1
    maySleep: false

    pain: () => root.swing()

    Lash {
        id: lash

        onRunningChanged: {
            if (running)
                Helpers.randomItem([clawMiss1Sound, clawMiss2Sound]).play()
        }
        onStruck: hit => {
            if (hit)
                Helpers.randomItem([clawStrike1Sound, clawStrike2Sound, clawStrike3Sound]).play()
        }
    }

    Sound {
        id: clawMiss1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_miss1.wav")
    }

    Sound {
        id: clawMiss2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.4
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_miss2.wav")
    }

    Sound {
        id: clawStrike1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.9
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_strike1.wav")
    }

    Sound {
        id: clawStrike2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_strike2.wav")
    }

    Sound {
        id: clawStrike3Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../../Assets/sounds/zombie/claw_strike3.wav")
    }

    Component {
        id: bodyComponent

        Body {
            // a fresh body's is undefined, Entity would not set it
            userData: root
            objectLayer: Layers.Vehicle
            motionType: Body.Static
            position: root.position
            rotation: root.rotation
            shape: XenTreeShape {
                monster: root
            }
        }
    }

    Connections {
        target: root.body

        function onCharacterContact(other, position, normal) {
            if (root.wakes(other.userData))
                root.swing()
        }
    }

    function createBody() {
        body = bodyComponent.createObject(world)
        createObstacle()
    }

    function teleport(pos) {
        position = pos
    }

    function decide() {
        if (isBodyFree && lash.targets().some(ent => wakes(ent)))
            swing()
    }

    function playIdle() {
        if (swayed) {
            animationSpeed = M.random(0.6, 1.4)
            animate("idle1")
            return
        }
        swayed = true
        animationSpeed = M.random(0.7, 1.4)
        animate("idle1")
        const seq = sequences[sequence]
        animTime -= Math.random() * (seq.numFrames - 1) / seq.fps / animationSpeed
    }

    function swing() {
        if (!isBodyFree)
            return
        startAction(lash)
    }

    function wakes(ent) {
        return isAlive(ent) && ent.classname !== "monster_bigmomma"
    }

    function isAlive(ent) {
        return ent && ent !== root && !ent.removed && ent.health > 0 && (ent === player || ent instanceof Monster)
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 5000, fps: 20, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "attack", index: 1, startFrame: 0, endFrame: 1154, fps: 26, numFrames: 31, linearMovement: Qt.vector3d(0, 0, 0), activity: 30, actWeight: 1, events: [{ frame: 10, event: 1, options: "" }] }
    ]
}
