// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

ShaderEffect {
    id: root

    property color color: Game.Defs.hudAmber
    property real brightness: 255

    fragmentShader: Qt.resolvedUrl("shaders/hudfill.frag.qsb")
}
