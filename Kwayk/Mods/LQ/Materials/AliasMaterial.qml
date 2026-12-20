// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

LightmapMaterial {
    id: root

    property alias colorMap: colorTexInput.texture

    property vector2d lightmapUV: Qt.vector2d(-1, -1)
    property vector4d lightStyle: Qt.vector4d(0, 0, 0, 0)
    property real minLight: 0

    property real alpha: 1.0
    property real blend: 1.0

    property TextureInput colorTex: TextureInput {
        id: colorTexInput
    }

    sourceBlend: root.alpha < 1.0 ? CustomMaterial.SrcAlpha : CustomMaterial.NoBlend
    destinationBlend: root.alpha < 1.0 ? CustomMaterial.OneMinusSrcAlpha : CustomMaterial.NoBlend

    vertexShader: Qt.resolvedUrl("../shaders/alias.vert")
    fragmentShader: Qt.resolvedUrl("../shaders/alias.frag")
}
