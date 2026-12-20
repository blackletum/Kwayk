// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root

    property var player: null
    property bool taken: false
    property int blips: 0

    // stopped before it is decoded
    Sound {
        id: blipSound
        ent: root.player
        volume: 0.25
        length: 0.2
        preload: true
        source: Qt.resolvedUrl("Assets/sounds/fvox/blip.wav")
        onStopped: {
            root.blips += 1
            if (root.blips < 2)
                blipSound.play()
            else
                powermoveOnSound.play()
        }
    }

    Sound {
        id: powermoveOnSound
        ent: root.player
        volume: 0.25
        length: 3.6
        source: Qt.resolvedUrl("Assets/sounds/fvox/powermove_on.wav")
    }

    function powermoveOn() {
        blips = 0
        blipSound.play()
    }

    function canLongJump() {
        if (!taken)
            return false
        if (!playerController.duck || !(player.ducking || player.ducked))
            return false
        if (player.duckPressTime < 0 || time - player.duckPressTime >= 1)
            return false
        const along = Qt.vector3d(player.velocity.x, 0, player.velocity.z)
        return along.length() > 0.5
    }

    function longJumpMove() {
        const along = Qt.vector3d(player.velocity.x, 0, player.velocity.z)
        const leap = along.normalized().times(5.6)
        player.velocity = Qt.vector3d(leap.x, 2.99, leap.z)
        player.punchAxis(0, -5)
    }
}
