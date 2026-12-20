// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick3D

CustomMaterial {
    id: root

    property real time1: (main.time / 8) % 1.0
    property real time2: (main.time / 16) % 1.0

    property alias alphaColorMap: alphaColorTexInput.texture
    property alias solidColorMap: solidColorTexInput.texture

    property TextureInput alphaColorTex: TextureInput {
        id: alphaColorTexInput
    }

    property TextureInput solidColorTex: TextureInput {
        id: solidColorTexInput
    }

    shadingMode: CustomMaterial.Unshaded

    vertexShader: Qt.resolvedUrl("../shaders/skylayer.vert")
    fragmentShader: Qt.resolvedUrl("../shaders/skylayer.frag")
}
