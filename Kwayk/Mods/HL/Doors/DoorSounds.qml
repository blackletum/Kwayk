// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root

    property var door: null
    property real nextLatch: 0

    Sound {
        id: moveSound
        ent: root.door
        offset: root.door.center
        attenuationType: Defs.attnNorm
        length: 10
        preload: true
        source: root.door.movesnd >= 1 && root.door.movesnd <= 10
                ? Qt.resolvedUrl("../Assets/sounds/doors/doormove" + root.door.movesnd + ".wav") : ""
    }

    Sound {
        id: stopSound
        ent: root.door
        offset: root.door.center
        attenuationType: Defs.attnNorm
        length: 2
        source: root.door.stopsnd >= 1 && root.door.stopsnd <= 8
                ? Qt.resolvedUrl("../Assets/sounds/doors/doorstop" + root.door.stopsnd + ".wav") : ""
    }

    Sound {
        id: lockSound
        ent: root.door
        offset: root.door.center
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
        source: root.door.buttonSound(root.door.lockedSound ?? 0)
    }

    Sound {
        id: unlockSound
        ent: root.door
        offset: root.door.center
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
        source: root.door.buttonSound(root.door.unlockedSound ?? 0)
    }

    function move() {
        moveSound.play()
    }

    function stop() {
        moveSound.stop()
        stopSound.play()
    }

    function locked() {
        latch(lockSound)
    }

    function unlocked() {
        latch(unlockSound)
    }

    function latch(sound) {
        if (time < nextLatch)
            return

        nextLatch = time + 3
        sound.play()
    }
}
