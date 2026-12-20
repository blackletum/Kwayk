// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL
import "qrc:/Kwayk/Core/js/math.js" as M

Action {
    id: root

    property real started: 0

    name: "launch"

    Component {
        id: rocketComponent
        HvrRocket {}
    }

    // made here: the trail outlives the rocket
    Component {
        id: trailComponent

        TrailFollow {
            sprite: Qt.resolvedUrl("../../../Assets/sprites/smoke.png")
            frameCount: 5
            frameWidth: 32
            frameHeight: 64
            frameRate: 10
            life: 1.5
        }
    }

    function start(params) {
        started = time
        launchRocket(-1)
    }

    function update(dt) {
        if (time - started < 0.1)
            return
        launchRocket(1)
        finish()
    }

    function launchRocket(side) {
        const model = monster.modelItem
        const ahead = model.mapDirectionToScene(Qt.vector3d(0, 0, -1))
        const right = model.mapDirectionToScene(Qt.vector3d(1, 0, 0))
        const up = model.mapDirectionToScene(Qt.vector3d(0, 1, 0))
        const wing = ahead.times(0.32).plus(right.times(side * 1.05)).minus(up.times(1.19))
        const spot = Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).times(0.05)
        const start = monster.position.plus(wing).plus(spot)
        const target = monster.enemySeenAt
        const aim = target.minus(start).normalized()
        const speed = Math.max(0, monster.body.getLinearVelocity().dotProduct(aim)) + 1
        const rocket = rocketComponent.createObject(world, {
            position: start,
            rotation: Quaternion.lookAt(start, target),
            velocity: aim.times(speed),
            owner: monster,
            trailComponent: trailComponent
        })
        rocket.release.connect(() => rocket.destroy())
        particles.smokeSprite(start, 2)
    }
}
