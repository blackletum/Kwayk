// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int sparkToggle: 32
    readonly property int sparkStartOn: 64

    readonly property real firstDelay: 1.5

    property real maxDelay: 1.5

    property bool on: false

    classname: "env_spark"
    use: sparkUse

    Sound {
        id: sparkSound
        ent: root
        offset: root.center
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
    }

    Component.onCompleted: {
        if ((spawnflags & sparkToggle) && !(spawnflags & sparkStartOn))
            return

        on = true
        th.think = spark
        th.nextthink = time + 0.1 + Math.random() * firstDelay
    }

    function saveOwnState() {
        return { on }
    }

    function restoreOwnState(state) {
        on = state.on
        if (!on) {
            th.nextthink = 0
            return
        }
        th.think = spark
        th.nextthink = time + 0.1 + Math.random() * maxDelay
    }

    function sparkUse(activator, caller, useType, value) {
        if (!(spawnflags & sparkToggle))
            return

        if (on) {
            on = false
            th.nextthink = 0
            return
        }

        on = true
        th.think = spark
        th.nextthink = time + 0.1 + Math.random() * maxDelay
    }

    function spark() {
        particles.sparkEffect(scenePosition.plus(center))
        const record = Math.floor(Math.random() * 6) + 1
        sparkSound.source = Qt.resolvedUrl("../Assets/sounds/buttons/spark" + record + ".wav")
        sparkSound.volume = 0.1 + Math.random() * 0.2
        sparkSound.play()
        th.nextthink = time + 0.1 + Math.random() * maxDelay
    }
}
