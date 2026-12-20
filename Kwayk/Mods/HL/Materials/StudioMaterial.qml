// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

LightmapMaterial {
    id: root

    property alias colorMap: colorTexInput.texture
    property bool chrome: false
    property int renderMode: RenderMode.Normal
    property real alphaFactor: 1
    readonly property bool additive: renderMode === RenderMode.Add
    property real alpha: renderMode === RenderMode.Normal ? 1 : alphaFactor
    property real brightness: 1
    property Skin skin: null

    property vector2d lightmapUV: Qt.vector2d(-1, -1)
    property vector4d lightStyle: Qt.vector4d(0, 0, 0, 0)

    property TextureInput colorTex: TextureInput {
        id: colorTexInput
    }

    property TextureInput jointOriginTex: TextureInput {
        texture: Texture {
            minFilter: Texture.Nearest
            magFilter: Texture.Nearest
            generateMipmaps: false
            textureData: JointOriginTexture {
                inverseBindPoses: root.skin ? root.skin.inverseBindPoses : []
            }
        }
    }

    sourceBlend: additive || alpha < 1 ? CustomMaterial.SrcAlpha : CustomMaterial.NoBlend
    destinationBlend: additive ? CustomMaterial.One : alpha < 1 ? CustomMaterial.OneMinusSrcAlpha : CustomMaterial.NoBlend
    depthDrawMode: additive ? Material.NeverDepthDraw : Material.OpaqueOnlyDepthDraw

    vertexShader: Qt.resolvedUrl("../shaders/studio.vert")
    fragmentShader: Qt.resolvedUrl("../shaders/studio.frag")
}
