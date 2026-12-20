// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    property string sequenceName: "attack1"
    property int eventShot: 2
    property int shots: 5

    property int shotsLeft: 0
    property real nextShot: 0

    name: "volley"
    range: Infinity
    angle: 90
    turns: false

    Component {
        id: ballComponent
        NihilanthBall {}
    }

    onSequenceEvent: (event, options) => {
        if (event !== root.eventShot)
            return
        root.shotsLeft = root.shots
        root.nextShot = time
    }

    function playAnimation(params) {
        shotsLeft = 0
        monster.animate(sequenceName, "ONCE")
    }

    function stop() {
        shotsLeft = 0
    }

    function update(dt) {
        if (shotsLeft > 0 && time >= nextShot) {
            shoot()
            --shotsLeft
            nextShot += 0.2
        }
    }

    function shoot() {
        throwBall(monster.modelItem.leftHand)
        throwBall(monster.modelItem.rightHand)
    }

    function throwBall(hand) {
        if (!target)
            return
        const start = hand.mapPositionToScene(Qt.vector3d(0.5, 0, 0))
        const aim = center(target).minus(start).normalized()
        const ball = ballComponent.createObject(world, { position: start, owner: monster, target, aim })
        ball.release.connect(() => ball.destroy())
    }
}
