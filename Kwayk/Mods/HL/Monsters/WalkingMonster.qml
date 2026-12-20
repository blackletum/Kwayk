// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// Adapted from Xash3D FWGS, original code Copyright (C) 2007 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Monster {
    id: root

    property real stepHeight: 0.18
    property real stepDown: 0.05
    property vector3d walkVelocity: Qt.vector3d(0, 0, 0)
    readonly property bool walksRoute: !!corner && moveTo.running && !moveTo.hasYaw
                                       && moveTo.goal.fuzzyEquals(corner.position)

    readonly property alias moveTo: moveTo

    maySleep: !corner

    MoveTo {
        id: moveTo
        agent: world.humanAgent
    }

    Component.onCompleted: followCorners(target)

    Connections {
        target: moveTo

        function onFinished() {
            if (root.corner && !moveTo.hasYaw && moveTo.goal.fuzzyEquals(root.corner.position))
                root.passCorner()
        }
    }

    // take the speed into the wall, or it presses on it
    Connections {
        target: root.body
        enabled: root.body !== null
        ignoreUnknownSignals: true

        function onCharacterContact(contactBody, contactPosition, normal) {
            if (Math.abs(normal.y) > 0.1)
                return
            const wall = Qt.vector3d(normal.x, 0, normal.z).normalized()
            const slide = Qt.vector3d(root.velocity.x - root.walkVelocity.x, 0, root.velocity.z - root.walkVelocity.z)
            const into = slide.dotProduct(wall)
            if (into < 0)
                root.velocity = root.velocity.minus(wall.times(into))
        }
    }

    function takesCorner(point) {
        return point.classname === "path_corner"
    }

    function patrol() {
        if (!corner || moveTo.running || !isBodyFree)
            return
        startAction(moveTo, { goal: corner.position, motion: "WALK" })
    }

    function toss(v, pushed = false) {
        velocity = v
        walkVelocity = Qt.vector3d(0, 0, 0)
        onGround = false
    }

    function moveStep() {
        changeYaw()

        // Barney at the desk: nothing under the capsule
        const held = script && (script.__state === "WAITING" || script.__state === "PLAYING")
        if (held || movetype !== "walk")
            return

        const startX = position.x
        const startZ = position.z
        const walking = onGround
        if (walking) {
            // Adapted from xash3d-fwgs (GPLv3): engine/server/sv_phys.c, SV_Physics_Step
            let slide = Qt.vector3d(velocity.x - walkVelocity.x, 0, velocity.z - walkVelocity.z)
            const speed = slide.length()
            if (speed) {
                const control = Math.max(speed, game.sv_stopspeed.value / 100)
                const newSpeed = Math.max(speed - frameTime * control * game.sv_friction.value * friction, 0)
                slide = slide.times(newSpeed / speed)
            }
            walkVelocity = Qt.vector3d(wishVelocity.x, 0, wishVelocity.z)
            velocity = Qt.vector3d(walkVelocity.x + slide.x, velocity.y, walkVelocity.z + slide.z)
        }
        updateSettings.walkStairsStepUp = Qt.vector3d(0, walking ? stepHeight : 0, 0)
        updateSettings.stickToFloorStepDown = Qt.vector3d(0, walking ? -stepDown : 0, 0)
        addGravity()
        updatePosition()
        const expected = Math.hypot(wishVelocity.x, wishVelocity.z) * frameTime
        const moved = Math.hypot(position.x - startX, position.z - startZ)
        blocked = walking && expected > 0 && moved < expected * 0.25
    }
}
