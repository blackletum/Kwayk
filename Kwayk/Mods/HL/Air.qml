// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import "js/helpers.js" as Helpers

Node {
    id: root

    property var player: null
    property real airFinished: 0
    property real painFinished: 0
    property real drownDamage: 2
    property real drowned: 0
    property real restoreFinished: 0
    property real bubbleFinished: 0

    Combat {
        id: combat
    }

    Sound {
        id: plSwim1Sound
        ent: root.player
        channel: Defs.chanBody
        volume: 0.8
        length: 0.7
        source: Qt.resolvedUrl("Assets/sounds/player/pl_swim1.wav")
    }

    Sound {
        id: plSwim2Sound
        ent: root.player
        channel: Defs.chanBody
        volume: 0.8
        length: 1.5
        source: Qt.resolvedUrl("Assets/sounds/player/pl_swim2.wav")
    }

    Sound {
        id: plSwim3Sound
        ent: root.player
        channel: Defs.chanBody
        volume: 0.8
        length: 0.8
        source: Qt.resolvedUrl("Assets/sounds/player/pl_swim3.wav")
    }

    Sound {
        id: plSwim4Sound
        ent: root.player
        channel: Defs.chanBody
        volume: 0.8
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_swim4.wav")
    }

    Sound {
        id: plWade1Sound
        ent: root.player
        channel: Defs.chanVoice
        length: 1.3
        source: Qt.resolvedUrl("Assets/sounds/player/pl_wade1.wav")
    }

    Sound {
        id: plWade2Sound
        ent: root.player
        channel: Defs.chanVoice
        length: 0.9
        source: Qt.resolvedUrl("Assets/sounds/player/pl_wade2.wav")
    }

    Component.onCompleted: airFinished = time + 12

    function update() {
        if (!(player.health > 0))
            return
        if (player.waterlevel === 3)
            under()
        else
            above()
    }

    function under() {
        const underTime = time - (airFinished - 12)
        if (time >= bubbleFinished) {
            bubbleFinished = time + 0.1
            if (Math.random() < underTime / 120)
                Helpers.randomItem([plSwim1Sound, plSwim2Sound, plSwim3Sound, plSwim4Sound]).play()
        }

        if (airFinished < time && painFinished < time) {
            drownDamage = Math.min(drownDamage + 1, 5)
            const before = player.health
            combat.t_damage(player, world, world, drownDamage, "drown")
            drowned += before - Math.max(player.health, 0)
            painFinished = time + 1
        }

        restoreFinished = time + 2
    }

    function above() {
        if (airFinished < time)
            plWade1Sound.play()
        else if (airFinished < time + 9)
            plWade2Sound.play()
        airFinished = time + 12
        drownDamage = 2

        if (drowned > 0 && time >= restoreFinished) {
            const given = Math.min(10, drowned, 100 - player.health)
            player.health += Math.max(given, 0)
            drowned = given > 0 ? drowned - given : 0
            restoreFinished = time + 2
        }
    }
}
