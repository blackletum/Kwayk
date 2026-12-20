// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets
import "qrc:/Kwayk/Core/js/math.js" as M
import "../js/helpers.js" as Helpers

import "../js/contents.js" as Contents

Entity {
    id: root

    property var owner: null
    property var ownerBodyIDs: []
    property var stuckIn: null
    property vector3d stuckPosition: Qt.vector3d(0, 0, 0)
    property quaternion stuckRotation: Qt.quaternion(1, 0, 0, 0)

    classname: "bolt"

    th.think: () => {
        const pos = root.position
        const far = Math.max(Math.abs(pos.x), Math.abs(pos.y), Math.abs(pos.z))
        if (far > 40.96) {
            subRemove()
            return
        }

        particles.bubbleTrail(pos.minus(velocity.times(0.1)), pos, 1)
        th.nextthink = time + 0.1
    }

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

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                const point = contactPoints.length ? baseOffset.plus(contactPoints[0]) : root.position
                root.hit(body, point)
            }
        }
    }

    Combat {
        id: combat
    }

    Assets.Crossbow_bolt {}

    Sound {
        id: xbowHitbod1Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.4
        source: Qt.resolvedUrl("../Assets/sounds/weapons/xbow_hitbod1.wav")
    }

    Sound {
        id: xbowHitbod2Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.2
        source: Qt.resolvedUrl("../Assets/sounds/weapons/xbow_hitbod2.wav")
    }

    Sound {
        id: xbowHit1Sound
        ent: root
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/weapons/xbow_hit1.wav")
    }

    Connections {
        target: world
        function onPhysics() {
            if (root.solid) {
                root.velocity = root.body.getLinearVelocity()
                return
            }
            if (!root.stuckIn || root.stuckIn.removed)
                return
            root.position = root.stuckIn.mapPositionToScene(root.stuckPosition)
            root.rotation = root.stuckIn.sceneRotation.times(root.stuckRotation)
        }
    }

    Component.onCompleted: {
        const angles = Quaternion.lookAt(position, position.plus(velocity)).toEulerAngles()
        body = bodyComponent.createObject(world, { position: root.position, eulerRotation: angles })
        position = Qt.binding(function() { return body.position })
        rotation = Qt.binding(function() { return body.rotation })
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.setLinearVelocity(velocity)
        body.setAngularVelocity(velocity.normalized().times(10 * Math.PI / 180))

        th.nextthink = time + 0.2
    }

    Component.onDestruction: {
        if (body && ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body?.destroy()
    }

    function takesDamage(ent) {
        if (ent.classname === "func_breakable")
            return !(ent.spawnflags & ent.breakTriggerOnly)
        if (ent.classname === "func_button" || ent.classname === "func_rot_button")
            return ent.health > 0
        return ent.classname === "button_target"
    }

    function hitWallSound() {
        xbowHit1Sound.volume = M.random(0.95, 1)
        xbowHit1Sound.play()
    }

    function hide() {
        solid = false
        visible = false
        th.next(subRemove, 1)
    }

    function hit(other, point) {
        if (!solid)
            return

        const ent = other.userData ?? null
        if (ent?.takedamage) {
            combat.t_damage(ent, root, owner, combat.hitPart({ body: other, position: point }, velocity, 50))
            if (ent.bleeds)
                Helpers.randomItem([xbowHitbod1Sound, xbowHitbod2Sound]).play()
            else
                hitWallSound()
            hide()
            return
        }

        hitWallSound()
        if (ent && takesDamage(ent)) {
            hide()
            return
        }

        const dir = velocity.normalized()
        solid = false
        position = point.minus(dir.times(0.12))
        const roll = Quaternion.fromAxisAndAngle(Qt.vector3d(0, 0, 1), Math.random() * 360)
        rotation = Quaternion.lookAt(position, position.plus(dir)).times(roll)

        if (!Contents.pointContents(position).inWater)
            particles.sparkEffect(position)

        if (ent) {
            stuckIn = ent
            stuckPosition = ent.mapPositionFromScene(position)
            stuckRotation = ent.sceneRotation.inverted().times(rotation)
        }

        th.think = () => subRemove()
        th.nextthink = time + 10
    }
}
