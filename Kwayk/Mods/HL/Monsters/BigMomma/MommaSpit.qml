// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property var owner: null
    property real damage: 120
    property real radius: 2.5
    property var ownerBodyIDs: []

    classname: "mortar_spit"

    Component {
        id: bodyComponent
        Body {
            shape: SphereShape { diameter: 0.02 }
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast
            objectLayer: Layers.Toss
            allowedDOFs: Body.TranslationX | Body.TranslationY | Body.TranslationZ
            gravityFactor: 1
            linearDamping: 0

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const point = contactPoints.length ? baseOffset.plus(contactPoints[0]) : root.position
                root.touchBody(body, point, worldSpaceNormal.times(-1))
            }
        }
    }

    // 32 across at scale 2.5
    SpriteModel {
        source: Qt.resolvedUrl("../../Assets/sprites/mommaspit.png")
        frameCount: 4
        frameRate: 10
        running: true
        width: 0.8
        height: 0.8
    }

    Combat {
        id: combat
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position })
        position = Qt.binding(() => body.position)
        ownerBodyIDs = owner ? owner.hitBodyIDs().concat(owner.body ? [owner.body.bodyID] : []) : []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.setLinearVelocity(velocity)
        th.next(trail, 0.2)
    }

    Component.onDestruction: {
        if (body && ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body?.destroy()
    }

    function trail() {
        particles.mommaSpray(position, Qt.vector3d(0, 1, 0), 2, 0.5, 0.5)
        th.next(trail, 0.2)
    }

    function touchBody(other, point, normal) {
        if (removed)
            return
        if (!other.userData?.takedamage)
            decals.spawnMommaBlob(point, normal)
        particles.mommaSpray(point, normal, 10, 1.5, 0.8)
        world.createComponent(Qt.resolvedUrl("../../Misc/SquidSpitImpact.qml")).createObject(world, { position: point })
        combat.t_radiusDamage(root, owner, damage, radius, [], "acid",
                              ["monster_bigmomma", "monster_headcrab", "monster_babycrab"])
        subRemove()
    }
}
