// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property var owner: null
    property var target: null
    property vector3d aim
    property real speed: 2
    property var ownerBodyIDs: []
    property var bolt: null

    classname: "nihilanth_energy_ball"
    mins: Qt.vector3d(-0.02, -0.02, -0.02)
    maxs: Qt.vector3d(0.02, 0.02, 0.02)

    Component {
        id: bodyComponent
        Body {
            shape: BoxShape { extents: root.size }
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast
            objectLayer: Layers.Toss
            allowedDOFs: Body.TranslationX | Body.TranslationY | Body.TranslationZ
            gravityFactor: 0
            linearDamping: 0

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => root.burst()
        }
    }

    SpriteModel {
        visible: !root.bolt
        source: Qt.resolvedUrl("../../Assets/sprites/nhth1.png")
        frameCount: 11
        frameRate: 10
        running: true
        renderMode: RenderMode.Add
        width: 1.28
        height: 1.28
    }

    Component {
        id: boltComponent
        BeamPoints {
            sprite: Qt.resolvedUrl("../../Assets/sprites/lgtning.png")
            frameCount: 3
            beamColor: Qt.rgba(128 / 255, 192 / 255, 1, 1)
            beamWidth: 0.1
            amplitude: 0.3
        }
    }

    Combat {
        id: combat
    }

    Component {
        id: pointSoundComponent

        Sound {
            id: pointSound
            ent: world
            attenuationType: Defs.attnNorm
            autoPlay: true

            Think {
                Component.onCompleted: next(() => pointSound.destroy(), pointSound.length + 0.1)
            }
        }
    }

    Connections {
        target: world
        enabled: !root.removed

        function onPhysics() {
            if (root.bolt)
                root.bolt.rebuild()
            else
                root.fly(frameTime)
        }
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position })
        position = Qt.binding(() => body.position)
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        th.next(subRemove, 10)
        soundAt(position, "debris/zap4", 1, 2.7)
    }

    Component.onDestruction: {
        dropBody()
        bolt?.destroy()
    }

    function fly(dt) {
        if (!target || target.removed) {
            subRemove()
            return
        }
        speed = Math.min(speed * Math.pow(2, dt / 0.2), 20)
        body.setLinearVelocity(aim.times(speed))
        const middle = target.position.plus(target.center)
        if (middle.minus(position).length() < 2.5)
            strike(middle)
    }

    function strike(middle) {
        const line = middle.minus(position)
        const end = combat.fireLightning(position, line.normalized(), line.length(), 30, owner, [owner.classname])
        dropBody()
        bolt = boltComponent.createObject(world, { startPos: position, endPos: end })
        soundAt(end, "weapons/electro4", 0.5, 0.9)
        th.next(subRemove, 0.3)
    }

    function burst() {
        if (removed || bolt)
            return
        combat.t_radiusDamage(root, owner, 50, 1.25, [], "", [owner.classname])
        soundAt(position, "weapons/electro4", 1, 0.9)
        subRemove()
    }

    function soundAt(point, record, volume, length) {
        pointSoundComponent.createObject(world, {
            offset: point.minus(world.position),
            source: Qt.resolvedUrl("../../Assets/sounds/" + record + ".wav"),
            volume,
            length
        })
    }

    function dropBody() {
        if (!body)
            return
        position = body.position
        if (ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.destroy()
        body = null
    }
}
