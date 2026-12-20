// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

import "../js/contents.js" as Contents

Entity {
    id: root

    property var owner: null
    property var ownerBodyIDs: []
    // the trail outlives the rocket
    property Component trailComponent: null
    property var trail: null
    // made in the world's context: outlives the rocket
    readonly property Component explosionComponent: world.createComponent(Qt.resolvedUrl("../Env/Explosion.qml"))

    classname: "hvr_rocket"

    Component {
        id: bodyComponent

        Body {
            shape: SphereShape {
                diameter: 0.01
            }

            objectLayer: Layers.Toss
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast

            gravityFactor: 0

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => root.touched()
        }
    }

    Assets.Hvr {}

    Dlight {
        color: Qt.rgba(100 / 255, 100 / 255, 100 / 255, 1)
        radius: 2
    }

    Sound {
        id: rocket1Sound
        ent: root
        attenuationType: Defs.attnFar
        loops: -1
        source: Qt.resolvedUrl("../Assets/sounds/weapons/rocket1.wav")
    }

    Think {
        Component.onCompleted: next(() => rocket1Sound.play(), 0.1)
    }

    // the contact may change the body's velocity
    Connections {
        target: world
        enabled: root.solid
        function onPhysics() {
            let next = root.body.getLinearVelocity().plus(root.forward.times(20 * frameTime))
            if (next.length() > 18)
                next = next.normalized().times(18)
            root.body.setLinearVelocity(next)
            root.velocity = next
        }
    }

    Component.onCompleted: {
        body = bodyComponent.createObject(world, { position: root.position })
        position = Qt.binding(function() { return body.position })
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.setLinearVelocity(velocity)
        trail = trailComponent.createObject(world, { startEntity: root })
        th.next(check)
    }

    Component.onDestruction: {
        if (body && ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body?.destroy()
    }

    function check() {
        const pos = position
        const far = Math.max(Math.abs(pos.x), Math.abs(pos.y), Math.abs(pos.z))
        if (far > 40.96 || Contents.pointContents(pos).contents === Defs.contentsSky) {
            explode(null)
            return
        }
        th.next(check)
    }

    function touched() {
        if (!solid)
            return

        const dir = velocity.normalized()
        const start = position.minus(dir.times(0.32))
        explode(physicsSystem.castRay(start, dir.times(0.64), Layers.World, []))
    }

    function explode(hit) {
        rocket1Sound.stop()
        trail?.detach()
        subRemove()

        if (!hit)
            return
        const explosion = explosionComponent.createObject(world, { position: root.position, magnitude: 150 })
        explosion.release.connect(explosion.destroy)
        explosion.explode(hit)
        combat.t_radiusDamage(root, owner, 150, 3.75, [owner.body])
    }

    Combat {
        id: combat
    }
}
