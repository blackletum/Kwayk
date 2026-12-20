// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Node {
    id: root

    property var owner: null
    property vector3d start
    property vector3d end
    property real born: -1
    property real along: 0
    property real nextFlames: 0
    property var met: []

    readonly property real length: end.minus(start).length()
    readonly property vector3d dir: end.minus(start).normalized()

    position: start.plus(dir.times(along))

    Component.onCompleted: born = time

    Combat {
        id: combat
    }

    BoxShape {
        id: band
    }

    Sound {
        id: mineChargeSound
        ent: root
        channel: Defs.chanBody
        attenuationType: Defs.attnNorm
        length: 4.1
        autoPlay: true
        source: Qt.resolvedUrl("../Assets/sounds/weapons/mine_charge.wav")
    }

    Connections {
        target: world
        enabled: root.born >= 0

        function onPhysics() {
            root.advance()
        }
    }

    function advance() {
        const age = time - born
        const next = Math.min(2.5 * age * age * age, length)

        const middle = start.plus(dir.times((along + next) / 2))
        band.extents = Qt.vector3d(0.32, 0.72, next - along + 0.32)
        const trans = Qt.matrix4x4()
        trans.translate(floorUnder(middle).plus(Qt.vector3d(0, 0.36, 0)))
        trans.rotate(M.vectoyaw(dir), Qt.vector3d(0, 1, 0))
        const hits = physicsSystem.collideShape(band, trans, Qt.vector3d(0, 0, 0), Layers.Normal, [], 32)
        for (const hit of hits) {
            const target = hit.body2.userData
            if (!target || target.removed || met.includes(target))
                continue
            if (target === owner || target.dead || !target.takedamage)
                continue
            met.push(target)

            combat.t_damage(target, root, owner, 100, "fire")
        }
        along = next

        if (time >= nextFlames) {
            nextFlames = time + 0.025
            particles.stompFlames(floorUnder(start.plus(dir.times(along))))
        }

        if (along >= length)
            destroy()
    }

    function floorUnder(point) {
        const floor = physicsSystem.castRay(point, Qt.vector3d(0, -10.24, 0), Layers.World, [])
        if (floor.fraction < 1)
            return floor.position
        return point
    }
}
