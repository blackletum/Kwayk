// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Sense {
    id: root

    property real range: 0
    property real fov: 0
    property real rangeNear: 0

    property var seen: []
    property var enemy: null

    name: "sight"

    Think {
        id: th
        running: !root.monster?.asleep && root.monster?.health > 0
    }

    SphereShape {
        id: area
        diameter: root.range * 2
    }

    Component.onCompleted: th.next(look)

    function infront(ent) {
        const delta = ent.position.minus(monster.position)
        const dir = Qt.vector3d(delta.x, 0, delta.z).normalized()
        return dir.dotProduct(monster.forward) >= Math.cos(fov * Math.PI / 180)
    }

    function isVisible(ent) {
        const eyes = monster.position.plus(monster.view_ofs)
        const delta = ent.position.plus(ent.view_ofs).minus(eyes)
        return physicsSystem.castRay(eyes, delta, Layers.World, [monster.body]).fraction >= 1
    }

    function sees(ent) {
        const dist = Math.hypot(ent.position.x - monster.position.x, ent.position.z - monster.position.z)
        if (dist >= rangeNear && !infront(ent))
            return false
        return isVisible(ent)
    }

    function look() {
        th.next(look)
        if (!monster || monster.health <= 0) {
            seen = []
            return
        }

        const trans = Qt.matrix4x4()
        trans.translate(monster.position.plus(monster.view_ofs))
        const found = []
        const hits = physicsSystem.collideShape(area, trans, Qt.vector3d(0, 0, 0), Layers.Agent, [monster.body], 64)
        for (const result of hits) {
            const ent = result.body2?.userData
            if (!ent || !(ent.health > 0) || found.indexOf(ent) >= 0)
                continue
            if (ent.noTarget && ent !== enemy)
                continue
            if (sees(ent))
                found.push(ent)
        }
        seen = found
    }
}
