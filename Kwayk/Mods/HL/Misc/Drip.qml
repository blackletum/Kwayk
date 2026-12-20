// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Shot {
    id: root

    property string source: ""
    property real spriteScale: 1

    restitution: 0.1
    friction: 0

    SpriteModel {
        source: root.source ? Qt.resolvedUrl("../Assets/" + root.source) : ""
        renderMode: root.rendermode
        color: Qt.colorEqual(root.rendercolor, "black") ? "white" : root.rendercolor
        alphaFactor: root.renderamt / 255
        width: 0.32 * (root.spriteScale > 0 ? root.spriteScale : 1)
        height: width
    }
}
