// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    readonly property real scaleTo: Math.min(width / 640, height / 480) * scaleFactor

    property bool waiting: false
    property real startTime: -1
    property real now: 0

    readonly property real elapsed: now - startTime
    readonly property real brightness: elapsed < 1 ? elapsed * 255 : elapsed < 4 ? 255 : (5.5 - elapsed) / 1.5 * 255

    anchors.fill: parent
    visible: startTime >= 0 && elapsed < 5.5

    Row {
        anchors.centerIn: parent
        scale: root.scaleTo

        // "HΛLF-"
        Game.HudSprite {
            sprite: "640hud4.png"
            rect: Qt.rect(0, 226, 256, 30)
            color: "#b4b4b4"
            brightness: root.brightness
        }

        // "LIFE"
        Game.HudSprite {
            sprite: "640hud5.png"
            rect: Qt.rect(0, 226, 220, 30)
            color: "#b4b4b4"
            brightness: root.brightness
        }
    }

    function start() {
        waiting = true
        startTime = -1
    }

    function update() {
        now = time
        if (waiting && currentState === gameState) {
            waiting = false
            startTime = time
        }
    }

    function clear() {
        waiting = false
        startTime = -1
    }
}
