// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Monster {
    id: root

    property Shape bodyShape: null
    property real acceleration: 3
    property real gravityFactor: 1
    property int allowedDOFs: Body.All

    property vector3d plannedVelocity: Qt.vector3d(0, 0, 0)
    property real yawRate: 0

    movetype: "simulate"

    Component {
        id: bodyComponent

        Body {
            // a fresh body's is undefined, Entity would not set it
            userData: root
            objectLayer: root.objectLayer
            motionType: Body.Dynamic
            motionQuality: Body.LinearCast
            gravityFactor: root.gravityFactor
            allowedDOFs: root.allowedDOFs
            shape: root.bodyShape
        }
    }

    Component.onDestruction: {
        body?.destroy()
    }

    function createBody() {
        body = bodyComponent.createObject(world, { position, rotation })
        position = Qt.binding(() => body.position)
        rotation = Qt.binding(() => body.rotation)
    }

    function teleport(pos) {
        if (!body) {
            position = pos
            return
        }
        body.position = pos
        if (body.bodyID)
            body.setPositionAndRotation(pos, body.eulerRotation)
    }

    function restoreOwnState(state, shift) {
        restoreMonster(state, shift)
        if (removed || !body)
            return
        body.rotation = rotation
        if (body.bodyID)
            body.setPositionAndRotation(body.position, body.eulerRotation)
        rotation = Qt.binding(() => body.rotation)
    }

    function held() {
        const speed = plannedVelocity.length()
        if (speed < 0.01)
            return false
        const along = body.getLinearVelocity().dotProduct(plannedVelocity.times(1 / speed))
        return speed - along > 2
    }

    function turn(wantedYaw, dt) {
        const delta = M.angleDistance(wantedYaw, eulerRotation.y)
        const braking = Math.sqrt(2 * yawSpeed * Math.abs(delta))
        const wanted = Math.sign(delta) * Math.min(yawSpeed, braking)
        const step = yawSpeed * dt
        yawRate += M.bound(-step, wanted - yawRate, step)
    }

    function forceNeeded() {
        const lag = plannedVelocity.minus(body.getLinearVelocity())
        const push = lag.length() > 1.5 ? lag.normalized().times(5) : lag.times(1 / 0.3)
        return push.minus(physicsSystem.gravity)
    }

    function drive() {
        body.addForce(forceNeeded().times(1 / body.getInverseMass()))
        const upright = up.crossProduct(Qt.vector3d(0, 1, 0)).times(1 / 0.3)
        body.setAngularVelocity(Qt.vector3d(upright.x, yawRate * Math.PI / 180, upright.z))
    }
}
