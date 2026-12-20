// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    readonly property int eventShot: 3

    property var seenAt: () => target.position

    property bool charging: false
    property int shotsLeft: 0
    property real nextShot: 0

    name: "burst"

    Component {
        id: ballComponent
        ControllerBall {}
    }

    Combat {
        id: combat
    }

    onSequenceEvent: (event, options) => {
        if (event !== root.eventShot || !root.charging)
            return
        root.charging = false
        root.shotsLeft = 5
        root.nextShot = time
    }

    function mayAttack(enemy) {
        return !running
    }

    function playAnimation(params) {
        charging = true
        shotsLeft = 0
        monster.animate("attack2", "ONCE")
    }

    function stop() {
        charging = false
        shotsLeft = 0
    }

    function update(dt) {
        turnToTarget()
        if (shotsLeft > 0 && time >= nextShot) {
            shoot()
            --shotsLeft
            nextShot += 0.2
        }
    }

    function hand() {
        return monster.modelItem.leftHand.mapPositionToScene(Qt.vector3d(0.08, 0.08, 0))
    }

    function shoot() {
        if (!target)
            return
        const start = hand()
        let point = center(target)
        if (sees()) {
            const flight = point.minus(start).length() / 8
            point = point.plus(target.velocity.times(flight))
        } else {
            point = seenAt().plus(point.minus(target.position))
        }
        const aim = point.minus(start).normalized()
        const right = aim.crossProduct(Qt.vector3d(0, 1, 0)).normalized()
        const up = right.crossProduct(aim)
        const dir = combat.spreadDirection(aim, right, up, Math.tan(2 * Math.PI / 180)).normalized()
        const ball = ballComponent.createObject(world, {
            position: start,
            velocity: dir.times(8),
            owner: monster,
            damage: 4
        })
        ball.release.connect(() => ball.destroy())
    }
}
