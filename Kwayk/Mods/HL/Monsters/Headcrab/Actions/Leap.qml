// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import "../../../js/helpers.js" as Helpers
import "qrc:/Kwayk/Core/js/math.js" as M

Attack {
    id: root

    readonly property int eventJump: 2

    property real damage: 0
    property real pause: 0.5

    property bool flown: false
    property bool bitten: false

    name: "leap"

    onRunningChanged: {
        if (!running) {
            if (pause > 0)
                pauseFinished = time + M.random(0.1, pause)
            return
        }
        priority = 3
        flown = false
        bitten = false
        hcAttack1Sound.play()
    }

    onSequenceEvent: (event, options) => {
        if (event === root.eventJump)
            root.jump()
    }

    Sound {
        id: hcAttack1Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnSmall
        volume: root.monster?.soundVolume ?? 1
        length: 1
        source: Qt.resolvedUrl("../../../Assets/sounds/headcrab/hc_attack1.wav")
    }

    Sound {
        id: hcAttack2Sound
        ent: root.monster
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.monster?.soundVolume ?? 1
        length: 1
        source: Qt.resolvedUrl("../../../Assets/sounds/headcrab/hc_attack2.wav")
    }

    Sound {
        id: hcAttack3Sound
        ent: root.monster
        channel: Defs.chanVoice
        attenuationType: Defs.attnSmall
        volume: root.monster?.soundVolume ?? 1
        length: 1.1
        source: Qt.resolvedUrl("../../../Assets/sounds/headcrab/hc_attack3.wav")
    }

    Sound {
        id: hcHeadbiteSound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnSmall
        volume: root.monster?.soundVolume ?? 1
        length: 1.6
        source: Qt.resolvedUrl("../../../Assets/sounds/headcrab/hc_headbite.wav")
    }

    Combat {
        id: combat
    }

    Connections {
        target: root.monster
        enabled: root.running

        function onOnGroundChanged() {
            if (!root.monster.onGround)
                root.flown = true
        }

        function onTouched(other) {
            if (!root.flown || root.bitten || !root.canBite(other))
                return
            root.bitten = true
            if (!root.monster.onGround)
                root.bite(other)
        }
    }

    function mayAttack(enemy) {
        return monster.onGround
    }

    function canBite(other) {
        return other !== monster && other.takedamage && !ignored.includes(other.classname)
    }

    function bite(other) {
        if (other.monster)
            other.flinchActivity = other.activitySmallFlinch
        hcHeadbiteSound.play()
        combat.t_damage(other, monster, monster, damage)
    }

    function jump() {
        if (Math.random() < 2 / 3)
            Helpers.randomItem([hcAttack2Sound, hcAttack3Sound]).play()
        const pos = monster.position
        if (!target) {
            monster.toss(monster.forward.plus(Qt.vector3d(0, 1, 0)).normalized().times(3.5))
            return
        }

        const eyes = target.position.plus(target.view_ofs)
        const g = -physicsSystem.gravity.y * monster.gravity
        const vy = Math.sqrt(2 * g * Math.max(eyes.y - pos.y, 0.16))
        const t = vy / g
        let v = Qt.vector3d((eyes.x - pos.x) / t, vy, (eyes.z - pos.z) / t)
        if (v.length() > 6.5)
            v = v.times(6.5 / v.length())
        monster.toss(v)
    }
}
