// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Monster {
    id: root

    readonly property vector3d bulbOffset: Qt.vector3d(0.035, 0.035, -0.02)

    property color glowColor: "white"
    property real glowAmount: 200
    property var bulbBone: null
    property var glow: null

    property real touchedAt: -Infinity
    property bool swayed: false

    classname: "xen_plantlight"
    side: ""
    modelComponent: Assets.Light {}
    takedamage: damageNo
    bleeds: false
    pain: null
    movetype: "none"
    idleActivity: 1
    maySleep: false

    Retract {
        id: retract
    }

    Deploy {
        id: deploy
    }

    Component {
        id: glowComponent

        Glow {
            source: "sprites/flare3.png"
        }
    }

    Component.onCompleted: {
        glow = glowComponent.createObject(world, { rendercolor: glowColor, renderamt: glowAmount, position })
    }

    Component.onDestruction: glow?.destroy()

    Connections {
        target: world

        function onPhysics() {
            root.moveGlow()
        }
    }

    function createBody() {
    }

    function teleport(pos) {
        position = pos
    }

    function decide() {
        if (retract.stirred()) {
            touchedAt = time
            if (!retract.running)
                startAction(retract)
            return
        }
        if (retract.hidden && time >= touchedAt + 5)
            startAction(deploy)
    }

    function playIdle() {
        animate("idle1")
        if (swayed)
            return
        swayed = true
        const seq = sequences[sequence]
        animTime -= Math.random() * (seq.numFrames - 1) / seq.fps
    }

    function shine(on) {
        glow.on = on
        useTargets(on ? useOn : useOff)
    }

    function moveGlow() {
        if (!modelItem || !glow)
            return
        if (!bulbBone)
            bulbBone = findNode("Bone06")
        glow.position = bulbBone.mapPositionToScene(bulbOffset)
    }

    sequences: [
        { name: "idle1", index: 0, startFrame: 0, endFrame: 3333, fps: 30, numFrames: 101, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 1, actWeight: 1 },
        { name: "retract", index: 1, startFrame: 0, endFrame: 317, fps: 60, numFrames: 20, linearMovement: Qt.vector3d(0, 0, 0), activity: 17, actWeight: 1 },
        { name: "delpoy", index: 2, startFrame: 0, endFrame: 1850, fps: 40, numFrames: 75, linearMovement: Qt.vector3d(0, 0, 0), activity: 19, actWeight: 1 },
        { name: "hide", index: 3, startFrame: 0, endFrame: 67, fps: 30, numFrames: 3, linearMovement: Qt.vector3d(0, 0, 0), loop: true, activity: 18, actWeight: 1 }
    ]
}
