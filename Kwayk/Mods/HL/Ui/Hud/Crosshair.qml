// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property rect rect: Qt.rect(0, 0, 0, 0)

    width: 640
    height: 480

    anchors.centerIn: parent

    scale: Math.min(parent.width / 640, parent.height / 480) * scaleFactor
    transformOrigin: Item.Center

    Game.HudSprite {
        id: sprite
        visible: root.rect.width > 0
        x: 320 - Math.floor(root.rect.width / 2)
        y: 240 - Math.floor(root.rect.height / 2)
        sprite: "crosshairs.png"
        rect: root.rect
        color: "white"
        brightness: 255
    }

    function update() {
        if (!visible)
            return

        const weapon = player.viewModel.current
        const zoomed = player.fov && weapon.zoomCrosshair.width > 0
        rect = zoomed ? weapon.zoomCrosshair : weapon.crosshair
    }
}
