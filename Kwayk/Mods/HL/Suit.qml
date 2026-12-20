// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root

    property var player: null

    Sound {
        id: bellSound
        ent: root.player
        volume: 0.25
        length: 0.7
        source: Qt.resolvedUrl("Assets/sounds/fvox/bell.wav")
        preload: true
        onStopped: {
            if (root.player.health > 0)
                hevLogonSound.play()
        }
    }

    Sound {
        id: hevLogonSound
        ent: root.player
        volume: 0.25
        length: 10.2
        source: Qt.resolvedUrl("Assets/sounds/fvox/hev_logon.wav")
        preload: true
    }

    function hevLogon() {
        bellSound.play()
    }

    function stop() {
        bellSound.stop()
        hevLogonSound.stop()
    }
}
