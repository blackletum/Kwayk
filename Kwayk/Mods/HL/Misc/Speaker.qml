// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import "../js/helpers.js" as Helpers

Entity {
    id: root

    property var phrases: []

    classname: "speaker"
    solid: false

    Component.onCompleted: th.next(speak, 5 + Math.random() * 10)

    Sound {
        id: sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnBlast
    }

    function speak() {
        if (time < world.talkFinished) {
            th.next(speak, 5 + Math.random() * 5)
            return
        }

        const phrase = Helpers.randomItem(phrases)
        sound.length = phrase.length
        sound.volume = Math.min(health / 10, 1) * (phrase.volume ?? 1)
        sound.source = Qt.resolvedUrl("../Assets/sounds/" + phrase.record)
        sound.play()
        world.talkFinished = time + 5

        th.next(speak, 15 + Math.random() * 120)
    }
}
