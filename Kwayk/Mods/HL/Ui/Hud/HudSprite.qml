// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

ShaderEffect {
    id: root

    property string sprite: ""
    property rect rect: Qt.rect(0, 0, 0, 0)
    property color color: Game.Defs.hudAmber
    property real brightness: 255

    property Image source: Image {
        source: root.sprite ? Qt.resolvedUrl("../../Assets/sprites/" + root.sprite) : ""
        sourceClipRect: root.rect
    }

    width: rect.width
    height: rect.height
    fragmentShader: Qt.resolvedUrl("shaders/hudsprite.frag.qsb")
}
