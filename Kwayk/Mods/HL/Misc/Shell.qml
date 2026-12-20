// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "../js/helpers.js" as Helpers

Entity {
    id: root

    property vector3d angularVelocity: Qt.vector3d(0, 0, 0)
    property url hull
    property real life: 2.5
    property real loudness: 0.8

    Component {
        id: bodyComponent

        Body {
            shape: ConvexHullShape {
                source: root.hull
            }

            objectLayer: Layers.Item
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast

            restitution: 0.5
            friction: 0.5
            // Jolt has no rolling resistance
            angularDamping: 2

            onBodyContact: root.bounce()
        }
    }

    Sound {
        id: plShell1Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.3
        source: Qt.resolvedUrl("../Assets/sounds/player/pl_shell1.wav")
    }

    Sound {
        id: plShell2Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/player/pl_shell2.wav")
    }

    Sound {
        id: plShell3Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.4
        source: Qt.resolvedUrl("../Assets/sounds/player/pl_shell3.wav")
    }

    // 255 to 0 in 1 s
    Connections {
        target: world
        enabled: root.rendermode !== RenderMode.Normal
        function onPhysics() {
            root.renderamt -= 255 * frameTime
            if (root.renderamt <= 0)
                root.subRemove()
        }
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position: root.position, rotation: root.rotation })
        position = Qt.binding(function() { return body.position })
        rotation = Qt.binding(function() { return body.rotation })
        body.setLinearVelocity(velocity)
        body.setAngularVelocity(angularVelocity)

        for (const node of children) {
            for (const obj of node.data) {
                if (!(obj instanceof StudioMaterial))
                    continue
                obj.renderMode = Qt.binding(function() { return root.rendermode })
                obj.alphaFactor = Qt.binding(function() { return root.renderamt / 255 })
            }
        }

        th.think = () => {
            rendermode = RenderMode.Texture
            renderamt = 255
        }
        th.nextthink = time + life
    }

    Component.onDestruction: {
        body?.destroy()
    }

    function bounceSounds() {
        return [plShell1Sound, plShell2Sound, plShell3Sound]
    }

    function bounce() {
        const fall = -body.getLinearVelocity().y
        if (fall <= 0)
            return
        if (fall < 2 && Math.random() >= 0.25)
            return
        const sound = Helpers.randomItem(bounceSounds())
        sound.volume = loudness * Math.min(fall / 3.5, 1)
        sound.play()
    }
}
