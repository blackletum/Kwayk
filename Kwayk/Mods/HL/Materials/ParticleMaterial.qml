// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

CustomMaterial {
    shadingMode: CustomMaterial.Unshaded
    sourceBlend: CustomMaterial.SrcAlpha
    destinationBlend: CustomMaterial.OneMinusSrcAlpha
    depthDrawMode: Material.NeverDepthDraw
    cullMode: Material.NoCulling

    vertexShader: Qt.resolvedUrl("../shaders/particle.vert")
    fragmentShader: Qt.resolvedUrl("../shaders/particle.frag")
}
