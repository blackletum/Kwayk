// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property real frontLight: 0
    property real rightLight: 0
    property real backLight: 0
    property real leftLight: 0

    property color color: Game.Defs.hudAmber

    width: 640
    height: 480

    anchors.centerIn: parent

    scale: Math.min(parent.width / 640, parent.height / 480) * scaleFactor
    transformOrigin: Item.Center

    Connections {
        target: player

        function onDamaged(source, kind) {
            if (!root.visible)
                return
            if (!source) {
                root.light(1, 1, 1, 1)
                return
            }

            const line = source.minus(player.position.plus(player.center))
            if (line.length() < 0.5) {
                root.light(1, 1, 1, 1)
                return
            }

            const dir = line.normalized()
            const ahead = dir.dotProduct(player.forward)
            const aside = dir.dotProduct(player.right)
            root.light(ahead, aside, -ahead, -aside)
        }
    }

    Game.HudSprite {
        visible: root.frontLight > 0
        x: 320 - 64
        y: 240 - 144
        sprite: "640_pain.png"
        rect: Qt.rect(0, 0, 128, 48)
        color: root.color
        brightness: Math.max(0.5, root.frontLight) * 255
    }

    Game.HudSprite {
        visible: root.rightLight > 0
        x: 320 + 96
        y: 240 - 64
        sprite: "640_pain.png"
        rect: Qt.rect(128, 0, 48, 128)
        color: root.color
        brightness: Math.max(0.5, root.rightLight) * 255
    }

    Game.HudSprite {
        visible: root.backLight > 0
        x: 320 - 64
        y: 240 + 96
        sprite: "640_pain.png"
        rect: Qt.rect(256, 0, 128, 48)
        color: root.color
        brightness: Math.max(0.5, root.backLight) * 255
    }

    Game.HudSprite {
        visible: root.leftLight > 0
        x: 320 - 144
        y: 240 - 64
        sprite: "640_pain.png"
        rect: Qt.rect(384, 0, 48, 128)
        color: root.color
        brightness: Math.max(0.5, root.leftLight) * 255
    }

    function light(front, right, back, left) {
        root.frontLight = Math.max(root.frontLight, front >= 0.3 ? Math.min(1, front) : 0)
        root.rightLight = Math.max(root.rightLight, right >= 0.3 ? Math.min(1, right) : 0)
        root.backLight = Math.max(root.backLight, back >= 0.3 ? Math.min(1, back) : 0)
        root.leftLight = Math.max(root.leftLight, left >= 0.3 ? Math.min(1, left) : 0)
    }

    function dim(value) {
        const next = value - 2 * frameTime
        return next < 0.4 ? 0 : next
    }

    function update() {
        if (!visible) {
            clear()
            return
        }

        frontLight = dim(frontLight)
        rightLight = dim(rightLight)
        backLight = dim(backLight)
        leftLight = dim(leftLight)
        color = Math.ceil(player.health) <= 25 ? Game.Defs.hudHealthRed : Game.Defs.hudAmber
    }

    function clear() {
        frontLight = 0
        rightLight = 0
        backLight = 0
        leftLight = 0
    }
}
