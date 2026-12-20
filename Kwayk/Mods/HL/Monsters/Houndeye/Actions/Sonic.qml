// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import "../../../js/helpers.js" as Helpers

Attack {
    id: root

    readonly property int eventCharge: 2
    readonly property int eventWave: 3

    property bool angry: false

    name: "sonic"

    measure: "feet"

    Component {
        id: shockwaveComponent
        Shockwave {}
    }

    Combat {
        id: combat
    }

    Sound {
        id: heAttack1Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        volume: 0.7
        length: 2.7
        source: Qt.resolvedUrl("../../../Assets/sounds/houndeye/he_attack1.wav")
    }

    Sound {
        id: heAttack3Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        volume: 0.7
        length: 3.1
        source: Qt.resolvedUrl("../../../Assets/sounds/houndeye/he_attack3.wav")
    }

    Sound {
        id: heBlast1Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.9
        source: Qt.resolvedUrl("../../../Assets/sounds/houndeye/he_blast1.wav")
    }

    Sound {
        id: heBlast2Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.8
        source: Qt.resolvedUrl("../../../Assets/sounds/houndeye/he_blast2.wav")
    }

    Sound {
        id: heBlast3Sound
        ent: root.monster
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.9
        source: Qt.resolvedUrl("../../../Assets/sounds/houndeye/he_blast3.wav")
    }

    Connections {
        target: root.monster
        enabled: root.running

        function onSequenceFinished(name) {
            if (root.angry) {
                root.finish()
                return
            }
            root.angry = true
            root.monster.animate(root.pickSequence(root.monster.activityCombatIdle), "ONCE")
        }
    }

    Connections {
        target: root

        function onRunningChanged() {
            if (root.running)
                return
            heAttack1Sound.stop()
            heAttack3Sound.stop()
        }
    }

    onSequenceEvent: (event, options) => {
        if (root.angry || root.monster.dead || root.monster.health <= 0)
            return
        if (event === root.eventCharge)
            Helpers.randomItem([heAttack1Sound, heAttack3Sound]).play()
        else if (event === root.eventWave)
            root.wave()
    }

    // the play does not end with the first
    function playAnimation(params) {
        mode = ""
        angry = false
        monster.animate(pickSequence(), "ONCE")
    }

    function wave() {
        heAttack1Sound.stop()
        heAttack3Sound.stop()
        Helpers.randomItem([heBlast1Sound, heBlast2Sound, heBlast3Sound]).play()
        const pack = monster.packSize
        const damage = 15 + 15 * 1.1 * (pack - 1)
        combat.t_waveDamage(monster, damage, 3.84, ["monster_houndeye"])
        const color = [
            Qt.rgba(188 / 255, 220 / 255, 255 / 255, 1),
            Qt.rgba(101 / 255, 133 / 255, 221 / 255, 1),
            Qt.rgba(67 / 255, 85 / 255, 255 / 255, 1),
            Qt.rgba(62 / 255, 33 / 255, 211 / 255, 1)
        ][pack - 1]
        shockwaveComponent.createObject(world, { position: monster.position, color, endRadius: 3.84, life: 0.2 })
        shockwaveComponent.createObject(world, { position: monster.position, color, endRadius: 1.92, life: 0.2 })
    }
}
