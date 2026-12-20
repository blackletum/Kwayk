// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Node {
    id: root

    property var monster: null

    signal shotFired()

    property real aimSpeed: 0
    property real maxYaw: 0
    property real maxUp: 0
    property real maxDown: 0
    property real fireAngle: 0
    property real spread: 0
    property real bulletRange: 0
    property real damage: 0
    property int flashOptions: 0

    property var aimPoint: null
    property bool triggerHeld: false
    property real sweepYaw: 0

    property real yaw: 0
    property real pitch: 0
    property bool firing: false
    property real nextShot: 0

    Combat {
        id: combat
    }

    MuzzleFlash {
        id: flash
        parent: world
    }

    Connections {
        target: world
        enabled: root.monster
        function onPhysics() {
            root.step(frameTime)
        }
    }

    function step(dt) {
        const model = monster.modelItem
        if (!model || monster.dead || monster.asleep) {
            firing = false
            return
        }
        if (aimPoint !== null)
            aim(model, dt)

        const fire = triggerHeld && aimPoint !== null && angleOff() <= fireAngle
        if (fire !== firing) {
            firing = fire
            nextShot = time
        }
        if (firing && time >= nextShot) {
            nextShot += 0.1
            shoot(model)
        }
    }

    function aim(model, dt) {
        const delta = aimPoint.minus(model.yawBone.scenePosition)
        const local = model.mapDirectionFromScene(delta)
        const across = Math.hypot(local.x, local.z)
        const goalYaw = M.bound(-maxYaw, M.vectoyaw(local), maxYaw)
        const goalPitch = M.bound(-maxUp, -Math.atan2(local.y, across) * 180 / Math.PI, maxDown)
        const step = aimSpeed * dt
        const turn = M.bound(-step, M.angleDistance(goalYaw, yaw), step)
        yaw = M.angleDistance(yaw + turn, 0)
        pitch += M.bound(-step, goalPitch - pitch, step)
    }

    function direction(sweep) {
        const local = M.makevectors(Qt.vector3d(-pitch, yaw + sweep, 0)).forward
        return monster.modelItem.mapDirectionToScene(local)
    }

    function angleOff() {
        const delta = aimPoint.minus(monster.modelItem.yawBone.scenePosition).normalized()
        const cosine = M.bound(-1, direction(0).dotProduct(delta), 1)
        return Math.acos(cosine) * 180 / Math.PI
    }

    function shoot(model) {
        const muzzle = model.muzzle.scenePosition
        combat.fireBullets(muzzle, direction(sweepYaw), spread, bulletRange, damage, monster)
        flash.show(muzzle, flashOptions)
        shotFired()
    }
}
