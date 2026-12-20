// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property var owner: null
    property real damage: 0
    property var ownerBodyIDs: []

    classname: "controller_energy_ball"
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

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const point = contactPoints.length ? baseOffset.plus(contactPoints[0]) : root.position
                root.touchBody(body, point)
            }
        }
    }

    SpriteModel {
        source: Qt.resolvedUrl("../Assets/sprites/xspark4.png")
        frameCount: 11
        frameRate: 10
        running: true
        renderMode: RenderMode.Add
        width: 0.16
        height: 0.16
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
            volume: 0.3
            length: 0.9
            autoPlay: true
            source: Qt.resolvedUrl("../Assets/sounds/weapons/electro4.wav")

            Think {
                Component.onCompleted: next(() => electro4Sound.destroy(), electro4Sound.length + 0.1)
            }
        }
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position })
        position = Qt.binding(() => body.position)
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.setLinearVelocity(velocity)
        th.next(subRemove, 5)
    }

    Component.onDestruction: {
        if (body && ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body?.destroy()
    }

    function touchBody(other, point) {
        if (removed)
            return
        const target = other.userData
        if (target?.takedamage && target !== owner) {
            const taken = combat.hitPart({ body: other, position: point }, velocity.normalized(), damage)
            combat.t_damage(target, root, owner, taken)
            crackleComponent.createObject(world, { offset: point.minus(world.position) })
        }
        subRemove()
    }
}
