// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Trigger {
    id: root

    classname: "trigger_cdaudio"

    touch: musicTouch
    use: play

    function musicTouch(other) {
        if (other.classname !== "player")
            return
        play()
    }

    function play() {
        Music.play(health, false)
        subRemove()
    }
}
