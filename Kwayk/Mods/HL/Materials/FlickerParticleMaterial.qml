// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL

ParticleMaterial {
    property int group: 0

    vertexShader: Qt.resolvedUrl("../shaders/flickerparticle.vert")

    FrameAnimation {
        running: true
        onTriggered: group = Math.floor(Math.random() * 4)
    }
}
