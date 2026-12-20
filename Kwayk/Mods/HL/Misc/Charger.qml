// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Core
import Kwayk.Mods.HL

Entity {
    id: root

    property string charge: ""
    property int stock: 0
    property bool charging: false
    property real nextCharge: 0

    property string startRecord: ""
    property string chargeRecord: ""
    property string refusalRecord: ""
    property real volume: 1
    property bool started: false
    property real loopFinished: 0
    property bool looping: false
    property real refusalFinished: 0

    caps: capHold
    use: chargerUse

    Sound {
        id: startSound
        ent: root
        offset: root.center
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
        volume: root.volume
        length: 1.5
        source: root.startRecord
    }

    Sound {
        id: chargeSound
        ent: root
        offset: root.center
        attenuationType: Defs.attnNorm
        volume: root.volume
        loops: -1
        source: root.chargeRecord
    }

    Sound {
        id: refusalSound
        ent: root
        offset: root.center
        channel: Defs.chanItem
        attenuationType: Defs.attnNorm
        volume: root.volume
        length: 0.6
        source: root.refusalRecord
    }

    function chargerUse(activator) {
        if (activator.classname !== "player")
            return

        charging = true
        th.think = chargerOff
        th.nextthink = time + 0.25

        if (!(activator.items & Defs.itSuit) || stock <= 0 || activator[charge] >= 100) {
            refuse()
            return
        }

        if (!started) {
            started = true
            loopFinished = time + 0.56
            startSound.play()
        }
        if (time >= loopFinished && !looping) {
            looping = true
            chargeSound.play()
        }

        if (time < nextCharge)
            return

        activator[charge] = Math.min(activator[charge] + 1, 100)
        stock -= 1
        nextCharge = time + 0.1

        if (stock === 0)
            th.frame = 1
    }

    function chargerOff() {
        charging = false
        stopCharging()
    }

    function refuse() {
        stopCharging()
        if (time < refusalFinished)
            return
        refusalFinished = time + 0.62
        refusalSound.play()
    }

    function stopCharging() {
        started = false
        looping = false
        chargeSound.stop()
    }

    function saveOwnState() {
        return { stock }
    }

    function restoreOwnState(state) {
        stock = state.stock
    }
}
