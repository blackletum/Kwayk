// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Play {
    id: root

    property vector3d zoneSize: Qt.vector3d(0.48, 1.28, 0.48)
    property real zoneAhead: 0.64
    property real damage: 25
    property real push: 1
    property real viewPunch: 15

    property var inside: []
    property var zone: null

    signal struck(bool hit)

    name: "lash"

    Component {
        id: zoneComponent

        Body {
            shape: BoxShape {
                extents: root.zoneSize
            }
            isSensor: true
            objectLayer: Layers.Sensor
            motionType: Body.Static
            activation: Body.DontActivate

            onBodyEntered: other => {
                if (!root.inside.includes(other))
                    root.inside = root.inside.concat([other])
            }
            onBodyExited: other => root.inside = root.inside.filter(body => body !== other)
        }
    }

    onMonsterChanged: {
        zone?.destroy()
        zone = monster ? zoneComponent.createObject(world, {
            position: zoneMiddle(),
            eulerRotation: Qt.vector3d(0, monster.eulerRotation.y, 0)
        }) : null
    }

    Component.onDestruction: zone?.destroy()

    Combat {
        id: combat
    }

    onSequenceEvent: (event, options) => root.blow()

    function start(params) {
        mode = "ONCE"
        monster.animationSpeed = M.random(1, 1.4)
        monster.animate("attack", mode)
    }

    function zoneMiddle() {
        return monster.position.plus(monster.forward.times(zoneAhead)).plus(Qt.vector3d(0, zoneSize.y / 2, 0))
    }

    function targets() {
        const found = []
        for (const body of inside) {
            const ent = body?.userData
            if (monster.isAlive(ent) && !found.includes(ent))
                found.push(ent)
        }
        return found
    }

    function blow() {
        const middle = zoneMiddle()
        const away = monster.forward.times(push)
        const hit = targets()
        for (const ent of hit) {
            if (ent.bleeds)
                combat.spawnBlood(nearestPoint(ent, middle), damage, ent.yellowBlood, ent.bloodScale ?? 1)
            if (ent === player) {
                player.velocity = player.velocity.plus(away)
                player.punchangle = Qt.vector3d(-viewPunch, player.punchangle.y, player.punchangle.z)
            } else {
                ent.toss?.(ent.velocity.plus(away))
            }
            combat.t_damage(ent, monster, monster, damage)
        }
        struck(hit.length > 0)
    }

    function nearestPoint(ent, point) {
        const low = ent.absmin
        const high = ent.absmax
        return Qt.vector3d(M.bound(low.x, point.x, high.x), M.bound(low.y, point.y, high.y),
                           M.bound(low.z, point.z, high.z))
    }
}
