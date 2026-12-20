// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL
import "../js/helpers.js" as Helpers

Entity {
    id: root

    solid: false

    Sound {
        id: bcAcid1Sound
        ent: root
        channel: Defs.chanVoice
        attenuationType: Defs.attnNorm
        length: 1.3
        source: Qt.resolvedUrl("../Assets/sounds/bullchicken/bc_acid1.wav")
    }

    Sound {
        id: bcSpithit1Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.7
        source: Qt.resolvedUrl("../Assets/sounds/bullchicken/bc_spithit1.wav")
    }

    Sound {
        id: bcSpithit2Sound
        ent: root
        channel: Defs.chanWeapon
        attenuationType: Defs.attnNorm
        length: 0.5
        source: Qt.resolvedUrl("../Assets/sounds/bullchicken/bc_spithit2.wav")
    }

    Component.onCompleted: {
        bcAcid1Sound.play()
        Helpers.randomItem([bcSpithit1Sound, bcSpithit2Sound]).play()
        // expires even without an audio slot
        th.next(() => root.destroy(), bcAcid1Sound.length + 0.1)
    }
}
