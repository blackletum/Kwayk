// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Sense {
    id: root

    property var tip: null
    property bool busy: false

    name: "tongueTouch"

    Think {
        id: th
        running: !root.monster?.asleep && root.monster?.health > 0
    }

    BoxShape {
        id: column
    }

    Component.onCompleted: th.next(feel)

    function feel() {
        th.next(feel)
        if (busy)
            return
        const hit = touched()
        if (hit)
            sensed({ ent: hit.body2.userData, part: hit.body2 })
    }

    function touched() {
        const top = monster.position
        const height = top.y - tip().y
        if (height <= 0)
            return null

        column.extents = Qt.vector3d(0.16, height, 0.16)
        const trans = Qt.matrix4x4()
        trans.translate(Qt.vector3d(top.x, top.y - height / 2, top.z))
        for (const hit of physicsSystem.collideShape(column, trans, Qt.vector3d(0, 0, 0), Layers.BP_Moving, Layers.Hitbox, [], 32)) {
            const ent = hit.body2?.userData
            if (ent === player && player.health > 0)
                return hit
            if (!ent?.monster || !ent.ragdoll?.mapped)
                continue
            if (Relations.of(monster, ent) === "attack")
                return hit
        }
        return null
    }
}
