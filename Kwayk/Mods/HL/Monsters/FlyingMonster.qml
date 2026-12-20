// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

SimulatedMonster {
    id: root

    property var flightSequences: null
    property real climbSpeed: 3
    property bool falling: false
    property real fallGravity: 1
    property real drag: 0
    property real maxLean: 0
    property real leanTime: 0.3

    readonly property real pitch: eulerRotation.x

    readonly property alias flyTo: flyTo

    yawSpeed: 60
    gravityFactor: falling ? fallGravity : 1
    footing: dead ? "floor" : "air"

    FlyTo {
        id: flyTo
    }

    Connections {
        target: flyTo

        function onFinished() {
            if (root.corner && flyTo.goal.fuzzyEquals(root.corner.position))
                root.passCorner()
            root.steer()
        }
    }

    function steer() {
    }

    function flyTowards(goal, speed, brakes, near) {
        if (!flyTo.running) {
            startAction(flyTo, { goal, speed, brakes, near })
            return
        }
        flyTo.goal = goal
        flyTo.speed = speed
        flyTo.brakes = brakes
        flyTo.near = near
    }

    function moveStep() {
        if (falling || !solid)
            return
        blocked = held()
        if (blocked)
            backOff()
        accelerate(frameTime)
        turn(noseYaw(), frameTime)
        drive()
        animateFlight()
    }

    function noseYaw() {
        const flat = Qt.vector3d(plannedVelocity.x, 0, plannedVelocity.z)
        return flat.length() > 1 ? M.vectoyaw(flat) : idealYaw
    }

    function drive() {
        const mass = 1 / body.getInverseMass()
        const force = forceNeeded()
        const airDrag = body.getLinearVelocity().times(-drag)
        const thrust = force.minus(airDrag)
        body.addForce(thrust.times(mass))
        body.addForce(airDrag.times(mass))
        const lean = up.crossProduct(leanTowards(force)).times(1 / leanTime)
        body.setAngularVelocity(Qt.vector3d(lean.x, yawRate * Math.PI / 180, lean.z))
        showThrust(thrust)
    }

    function leanTowards(force) {
        const way = force.normalized()
        const angle = Math.acos(M.bound(-1, way.y, 1)) * 180 / Math.PI
        const level = Qt.vector3d(way.x, 0, way.z)
        if (angle <= maxLean || level.length() < 0.001)
            return way
        const most = maxLean * Math.PI / 180
        return Qt.vector3d(0, Math.cos(most), 0).plus(level.normalized().times(Math.sin(most)))
    }

    function showThrust(thrust) {
    }

    function backOff() {
        const back = plannedVelocity.length() > 0.01 ? plannedVelocity.normalized() : forward
        plannedVelocity = Qt.vector3d(back.x, 0, back.z).normalized().times(-0.5)
    }

    function accelerate(dt) {
        const step = acceleration * dt
        const flat = Qt.vector3d(plannedVelocity.x, 0, plannedVelocity.z)
        const wish = Qt.vector3d(wishVelocity.x, 0, wishVelocity.z)
        const change = wish.minus(flat)
        const next = change.length() > step ? flat.plus(change.normalized().times(step)) : wish
        const climb = plannedVelocity.y + M.bound(-step, wishVelocity.y - plannedVelocity.y, step)
        plannedVelocity = next.plus(Qt.vector3d(0, climb, 0))
    }

    function animateFlight() {
        if (!flightSequences || !isBodyFree || plannedVelocity.length() < 0.3)
            return
        const name = flightSequence()
        if (idling || sequences[sequence]?.name !== name)
            animate(name, "LOOP")
    }

    function flightSequence() {
        const ahead = plannedVelocity.dotProduct(forward)
        const aside = plannedVelocity.dotProduct(right)
        const rise = plannedVelocity.y
        const most = Math.max(Math.abs(ahead), Math.abs(aside), Math.abs(rise))
        if (most === Math.abs(rise))
            return rise > 0 ? flightSequences.up : flightSequences.down
        if (most === Math.abs(ahead))
            return ahead > 0 ? flightSequences.forward : flightSequences.backward
        return aside > 0 ? flightSequences.right : flightSequences.left
    }
}
