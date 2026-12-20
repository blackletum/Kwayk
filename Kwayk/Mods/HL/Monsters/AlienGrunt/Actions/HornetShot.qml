// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Attack {
    id: root

    property bool clear: false
    property real checkFinished: 0
    property var checkedFor: null

    name: "hornets"

    measure: "feet"

    Component {
        id: hornetComponent
        Hornet {}
    }

    // the trail and the flash outlive the hornet
    Component {
        id: trailComponent
        HornetTrail {}
    }

    Component {
        id: flashComponent
        HornetFlash {}
    }

    Combat {
        id: combat
    }

    SpriteModel {
        id: flash

        property real shownTime: -1

        parent: world
        visible: shownTime === time
        source: Qt.resolvedUrl("../../../Assets/sprites/muz4.png")
        width: 0.64 * 0.6
        height: 0.64 * 0.6
        renderMode: RenderMode.Add
        alphaFactor: 128 / 255
    }

    onSequenceEvent: (event, options) => {
        if (event >= 1 && event <= 5)
            root.shoot()
    }

    function ready(enemy) {
        if (time >= checkFinished || enemy !== checkedFor) {
            checkedFor = enemy
            clear = mayShoot(enemy)
            checkFinished = time + (clear ? 2 + Math.random() * 3 : 0.2)
        }
        return clear
    }

    function mayShoot(enemy) {
        if (!sees() || !inReach(enemy))
            return false
        const start = outlet(enemy)
        const trace = combat.firstHit(start, targetPoint(enemy).minus(start), monster)
        return !trace.body || trace.body.userData === enemy
    }

    function playAnimation(params) {
        monster.animate(pickSequence(), "ONCE")
    }

    function targetPoint(ent) {
        if (ent.aimOffset)
            return ent.position.plus(ent.aimOffset)
        return ent.position.plus(ent.center.times(0.75)).plus(ent.view_ofs.times(0.25))
    }

    function outlet(ent) {
        const hand = monster.modelItem.muzzle.scenePosition
        return hand.plus(ent.position.minus(hand).normalized().times(0.32))
    }

    function shoot() {
        if (!target)
            return
        const start = outlet(target)
        const dir = sees() ? targetPoint(target).minus(start).normalized() : monster.forward
        const hornet = hornetComponent.createObject(world, {
            position: start,
            velocity: dir.times(3),
            owner: monster,
            enemy: target,
            spread: 8,
            spared: ["monster_alien_slave", "monster_alien_grunt", "monster_bullchicken"],
            damage: 5,
            trailComponent,
            flashComponent
        })
        hornet.release.connect(() => hornet.destroy())
        flash.position = start
        flash.shownTime = time
    }
}
