// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import "../../../js/helpers.js" as Helpers

Attack {
    id: root

    readonly property int eventSpit: 1

    property bool moving: false

    property real runFinished: 0

    name: "spit"
    measure: "feet"

    Sound {
        id: bcAttack2Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.5
        source: Qt.resolvedUrl("../../../Assets/sounds/bullchicken/bc_attack2.wav")
    }

    Sound {
        id: bcAttack3Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 1.4
        source: Qt.resolvedUrl("../../../Assets/sounds/bullchicken/bc_attack3.wav")
    }

    Component {
        id: spitComponent
        SquidSpit {}
    }

    onSequenceEvent: (event, options) => {
        if (event === root.eventSpit)
            root.spit()
    }

    function mayAttack(enemy) {
        if (Math.abs(enemy.position.y - monster.position.y) > 2.56)
            return false
        if (!moving)
            return true
        return distanceTo(enemy) < 5.12 && time >= runFinished
    }

    function playAnimation(params) {
        if (moving)
            runFinished = time + 5
        monster.animate(pickSequence(), "ONCE")
    }

    function update(dt) {
        if (!sees()) {
            fail("lost")
            return
        }
        turnToTarget()
    }

    function spit() {
        if (!target || monster.dead || monster.health <= 0)
            return
        const up = Qt.vector3d(0, 1, 0)
        const right = monster.right.times(0.08)
        const forward = monster.forward.times(0.37)
        const origin = monster.position.plus(right).plus(forward).plus(up.times(0.23))

        const eyes = target.position.plus(target.view_ofs)
        const aim = eyes.minus(origin).normalized()
        const across = aim.crossProduct(up)
        const aside = across.length() > 0 ? across.normalized() : monster.right
        const above = aside.crossProduct(aim)
        const offset = aside.times(Math.random() * 0.1 - 0.05).minus(above.times(Math.random() * 0.05))
        const dir = aim.plus(offset).normalized()

        spitComponent.createObject(world, {
            position: origin,
            velocity: dir.times(9),
            owner: monster,
            damage: 10
        })
        Helpers.randomItem([bcAttack2Sound, bcAttack3Sound]).play()
        particles.spitSpray(origin, dir, 15, 4.2, 0.25)
    }
}
