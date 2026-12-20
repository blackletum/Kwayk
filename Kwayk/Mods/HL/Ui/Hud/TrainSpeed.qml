// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property var train: null
    property int frame: 0

    anchors.fill: parent

    Item {
        id: screen

        width: 640
        height: 480

        anchors.left: parent.left
        anchors.bottom: parent.bottom

        scale: Math.min(parent.width / 640, parent.height / 480) * scaleFactor
        transformOrigin: Item.BottomLeft

        Game.HudSprite {
            x: root.width / 3 / screen.scale + 24
            y: 480 - 120
            sprite: "640_train.png"
            rect: Qt.rect(96 * root.frame, 0, 96, 96)
            color: Game.Defs.hudAmber
            brightness: 255
        }
    }

    // a plain object: not seen by a binding
    function update() {
        train = player.driving.train
        if (!train)
            return

        const part = train.currentSpeed / train.speed
        if (part < 0)
            frame = 4
        else if (part === 0)
            frame = 0
        else if (part < 1 / 3)
            frame = 1
        else if (part < 2 / 3)
            frame = 2
        else
            frame = 3
    }

    function clear() {
        train = null
        frame = 0
    }
}
