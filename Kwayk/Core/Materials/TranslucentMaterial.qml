// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

CustomMaterial {
    id: root

    property int renderMode: RenderMode.Normal

    property alias colorMap: colorTexInput.texture
    property bool flipU: false
    property bool flipV: false
    property color color: "white"
    property real alphaFactor: 1.0

    readonly property bool additive: renderMode === RenderMode.Add
    readonly property bool useTexture: colorTexInput.texture !== null
    readonly property vector4d renderColor: Qt.vector4d(color.r, color.g, color.b, alphaFactor)
    property bool alphaTest: true
    property real alphaRef: 0.0

    property TextureInput colorTex: TextureInput {
        id: colorTexInput
    }

    shadingMode: CustomMaterial.Unshaded
    sourceBlend: renderMode === RenderMode.Normal ? CustomMaterial.NoBlend : CustomMaterial.SrcAlpha
    destinationBlend: renderMode === RenderMode.Normal ? CustomMaterial.NoBlend
                      : additive ? CustomMaterial.One : CustomMaterial.OneMinusSrcAlpha
    depthDrawMode: additive || renderMode === RenderMode.Alpha ? Material.NeverDepthDraw : Material.AlwaysDepthDraw
    cullMode: Material.NoCulling

    vertexShader: "qrc:/Kwayk/Core/shaders/translucent.vert"
    fragmentShader: "qrc:/Kwayk/Core/shaders/translucent.frag"
}
