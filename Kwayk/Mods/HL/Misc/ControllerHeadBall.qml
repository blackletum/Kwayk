// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property var owner: null
    property var enemy: null
    property real speed: 5
    property real damage: 25
    property real born: 0
    property var ownerBodyIDs: []
    property var beam: null

    classname: "controller_head_ball"
    mins: Qt.vector3d(-0.04, -0.04, -0.04)
    maxs: Qt.vector3d(0.04, 0.04, 0.04)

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

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const point = contactPoints.length ? baseOffset.plus(contactPoints[0]) : root.position
                root.bounce(point, worldSpaceNormal.times(-1))
            }
        }
    }

    Component {
        id: beamComponent
        BeamPoints {
            sprite: Qt.resolvedUrl("../Assets/sprites/lgtning.png")
            frameCount: 3
            beamColor: "white"
            beamWidth: 0.05
            amplitude: 0.2
        }
    }

    SpriteModel {
        source: Qt.resolvedUrl("../Assets/sprites/xspark4.png")
        frameCount: 11
        frameRate: 10
        running: true
        renderMode: RenderMode.Add
        width: 0.64
        height: 0.64
    }

    Dlight {
        color: "white"
        radius: Math.max(0, 1.5 * (1 - (time - root.born) / 4))
    }

    Combat {
        id: combat
    }

    Component {
        id: crackleComponent

        Sound {
            id: electro4Sound
            ent: world
            attenuationType: Defs.attnNorm
            volume: 0.5
            length: 0.9
            autoPlay: true
            source: Qt.resolvedUrl("../Assets/sounds/weapons/electro4.wav")

            Think {
                Component.onCompleted: next(() => electro4Sound.destroy(), electro4Sound.length + 0.1)
            }
        }
    }

    Connections {
        target: world
        enabled: root.beam !== null

        function onPhysics() {
            root.beam.rebuild()
        }
    }

    Component.onCompleted: {
        born = time
        body = bodyComponent.createObject(world, { position })
        position = Qt.binding(() => body.position)
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        velocity = Qt.vector3d(0, 0.3, 0)
        body.setLinearVelocity(velocity)
        th.next(guide, 0.2)
    }

    Component.onDestruction: {
        beam?.destroy()
        if (body && ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body?.destroy()
    }

    function guide() {
        if (time > born + 4 || !enemy || !(enemy.health > 0)) {
            subRemove()
            return
        }
        const middle = enemy.position.plus(enemy.center)
        const toward = middle.minus(position)
        if (toward.length() < 0.65) {
            zap(middle)
            return
        }
        const current = velocity.normalized()
        const dir = sees(middle) ? current.plus(toward.normalized()).normalized() : current
        velocity = dir.times(speed)
        body.setLinearVelocity(velocity)
        th.next(guide, 0.1)
    }

    function sees(point) {
        return physicsSystem.castRay(position, point.minus(position), Layers.World, []).fraction >= 1
    }

    function zap(middle) {
        velocity = Qt.vector3d(0, 0, 0)
        body.setLinearVelocity(velocity)
        const delta = middle.minus(position)
        const end = combat.fireLightning(position, delta.normalized(), delta.length() + 0.3, damage, owner, [])
        beam = beamComponent.createObject(world, { startPos: position, endPos: end })
        crackleComponent.createObject(world, { offset: end.minus(world.position) })
        th.next(subRemove, 0.3)
    }

    function bounce(point, normal) {
        if (removed || beam)
            return
        const dir = velocity.normalized()
        const into = dir.dotProduct(normal)
        if (into >= 0)
            return
        body.position = point.plus(normal.times(0.04))
        velocity = dir.minus(normal.times(2 * into)).times(velocity.length())
        body.setLinearVelocity(velocity)
    }
}
