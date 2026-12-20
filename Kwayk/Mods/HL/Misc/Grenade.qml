// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

import "../js/contents.js" as Contents

Entity {
    id: root

    property var owner: null
    property url hull
    property bool exploded: false
    property real restitution: 0
    property real friction: 0.2
    property real thinkInterval: 0.2
    property real damage: 100
    property real radius: 2.5
    property var ownerBodyIDs: []
    readonly property alias combat: combat
    // made in the world's context: outlives the grenade
    readonly property Component explosionComponent: world.createComponent(Qt.resolvedUrl("../Env/Explosion.qml"))

    classname: "grenade"
    footing: "air"

    Component {
        id: bodyComponent
        Body {
            shape: ConvexHullShape { source: root.hull }
            objectLayer: Layers.Toss
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast
            gravityFactor: 0.5
            restitution: root.restitution
            friction: root.friction

            onBodyContact: (body, baseOffset, contactPoints, worldSpaceNormal, penetrationDepth) => {
                if (root.exploded || root.removed)
                    return
                const point = contactPoints.length ? baseOffset.plus(contactPoints[0]) : root.position
                root.hit(body, point, worldSpaceNormal.times(-1))
            }
        }
    }

    Combat {
        id: combat
    }

    Component.onCompleted: {
        rotation = heading()
        body = bodyComponent.createObject(world, { position: root.position, rotation: root.rotation })
        position = Qt.binding(() => body.position)
        rotation = Qt.binding(() => body.rotation)
        ownerBodyIDs = owner?.hitBodyIDs?.() ?? []
        if (ownerBodyIDs.length)
            contactListener.addRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.setLinearVelocity(velocity)
        body.setAngularVelocity(spin())
        start()
    }

    function heading() {
        if (velocity.length() > 0)
            return Quaternion.lookAt(position, position.plus(velocity))
        return rotation
    }

    function spin() {
        const pitch = -(100 + Math.random() * 400) * Math.PI / 180
        return root.right.times(pitch)
    }

    function saveOwnState() {
        return grenadeState()
    }

    function restoreOwnState(state, shift) {
        restoreGrenade(state, shift)
    }

    function grenadeState() {
        return {
            position: position.times(1),
            angles: eulerRotation.times(1),
            velocity: body ? body.getLinearVelocity() : Qt.vector3d(0, 0, 0),
            angularVelocity: body ? body.getAngularVelocity() : Qt.vector3d(0, 0, 0),
            owner: game.entityRef(owner),
            exploded
        }
    }

    // not in Jolt yet
    function restoreGrenade(state, shift) {
        if (state.exploded) {
            removeBody()
            subRemove()
            return
        }
        owner = game.entityOf(state.owner)
        if (!body)
            return
        body.position = state.position.plus(shift)
        body.eulerRotation = state.angles
        if (!body.bodyID)
            return
        body.setPositionAndRotation(body.position, body.eulerRotation)
        body.setLinearVelocity(state.velocity)
        body.setAngularVelocity(state.angularVelocity)
    }

    function start() {
        th.next(tick, thinkInterval)
    }

    function tick() {
        const far = Math.max(Math.abs(position.x), Math.abs(position.y), Math.abs(position.z))
        if (far > 40.96) {
            removeBody()
            subRemove()
            return
        }
        waterMove()
        think()
    }

    function waterMove() {
        if (!Contents.pointContents(position).inWater)
            return
        velocity = body.getLinearVelocity().times(0.5)
        body.setLinearVelocity(velocity)
    }

    function think() {
        th.next(tick, thinkInterval)
    }

    function hit(other, point, normal) {
    }

    function removeBody() {
        if (!body)
            return
        position = position
        rotation = rotation
        if (ownerBodyIDs.length)
            contactListener.removeRejectedBodyPairs(body.bodyID, ownerBodyIDs)
        body.destroy()
        body = null
    }

    function explode(hit) {
        if (removed || exploded)
            return
        exploded = true
        solid = false
        visible = false
        velocity = Qt.vector3d(0, 0, 0)
        removeBody()
        const explosion = explosionComponent.createObject(world, { position: root.position, magnitude: damage })
        explosion.release.connect(explosion.destroy)
        explosion.explode(hit)
        combat.t_radiusDamage(root, owner, damage, radius)
        subRemove()
    }
}
