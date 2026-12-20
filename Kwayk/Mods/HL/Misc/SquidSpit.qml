// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property var owner: null
    property real damage: 10
    property var ownerBodyIDs: []

    classname: "squid_spit"

    Component {
        id: bodyComponent
        Body {
            shape: SphereShape { diameter: 0.02 }
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast
            objectLayer: Layers.Toss
            allowedDOFs: Body.TranslationX | Body.TranslationY | Body.TranslationZ
            gravityFactor: 0
            linearDamping: 0

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const point = contactPoints.length ? baseOffset.plus(contactPoints[0]) : root.position
                root.touchBody(body, point, worldSpaceNormal.times(-1))
            }
        }
    }

    SpriteModel {
        source: Qt.resolvedUrl("../Assets/sprites/bigspit.png")
        frameCount: 4
        frameRate: 10
        running: true
        width: 0.16
        height: 0.16
    }

    Combat {
        id: combat
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position })
        position = Qt.binding(() => body.position)
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.setLinearVelocity(velocity)
    }

    Component.onDestruction: {
        if (body && ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body?.destroy()
    }

    function touchBody(other, point, normal) {
        if (removed)
            return
        world.createComponent(Qt.resolvedUrl("SquidSpitImpact.qml")).createObject(world, { position: point })
        const target = other.userData
        if (target?.takedamage) {
            if (target.monster)
                target.flinchActivity = target.activitySmallFlinch
            combat.t_damage(target, root, owner, damage)
        } else {
            decals.spawnSpit(point, normal)
            particles.spitSpray(point, normal, 5, 0.6, 0.8)
        }
        subRemove()
    }
}
