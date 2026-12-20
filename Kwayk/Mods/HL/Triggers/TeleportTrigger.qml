// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    classname: "trigger_teleport"

    touch: teleportTouch

    function teleportTouch(other) {
        if (!target || !allows(other) || !masterOpen(other))
            return

        const targets = world.find("targetname", target)
        if (targets.length === 0)
            return

        const dest = targets[0]

        if (other.classname === "player") {
            other.teleport(Qt.vector3d(dest.position.x, dest.position.y - other.mins.y + 0.01, dest.position.z))
            playerController.playerRotation = dest.eulerRotation
        } else if (other.classname === "func_pushable") {
            other.position = dest.position.plus(Qt.vector3d(0, 0.01, 0))
            other.body?.teleport(other.position, other.objectLayer, [])
            other.eulerRotation = dest.eulerRotation
        } else {
            other.teleport(dest.position.plus(Qt.vector3d(0, 0.01, 0)))
            other.eulerRotation = dest.eulerRotation
        }

        other.velocity = Qt.vector3d(0, 0, 0)
        other.baseVelocity = Qt.vector3d(0, 0, 0)
        other.groundEntity = null
        other.onGround = false
    }
}
