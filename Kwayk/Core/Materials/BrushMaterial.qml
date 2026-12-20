// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

LightmapMaterial {
    id: root

    property int renderMode: RenderMode.Normal
    property color color: "white"
    property real alphaFactor: 1.0
    property real brightness: 1

    property bool scroll: false
    property real scrollSpeed: 0
    property real textureWidth: 1
    property vector2d uvOffset: {
        if (!scrollSpeed)
            return Qt.vector2d(0, 0)
        const u = -100 * scrollSpeed * main.time / textureWidth
        return Qt.vector2d(u - Math.floor(u), 0)
    }

    readonly property bool additive: renderMode === RenderMode.Add
    readonly property bool useTexture: renderMode !== RenderMode.Color
    readonly property vector4d renderColor: {
        switch (renderMode) {
        case RenderMode.Normal:
        case RenderMode.Alpha:
            return Qt.vector4d(brightness, brightness, brightness, 1)
        case RenderMode.Color:
            return Qt.vector4d(color.r, color.g, color.b, alphaFactor)
        case RenderMode.Add:
            return Qt.vector4d(alphaFactor, alphaFactor, alphaFactor, 1)
        default:
            return Qt.vector4d(1, 1, 1, alphaFactor)
        }
    }
    readonly property bool alphaTest: renderMode === RenderMode.Alpha
    readonly property real alphaRef: 0.25
    readonly property bool hasLightmap: renderMode === RenderMode.Normal || renderMode === RenderMode.Alpha

    property var frameMaps: []
    property var alternateFrameMaps: []
    property int frame: 0
    property int frameDuration: 200
    property bool interpolateFrames: true
    readonly property bool alternate: frame !== 0 && alternateFrameMaps.length > 0
    property var currentFrameMaps: alternate ? alternateFrameMaps : frameMaps

    property int currentFrame1: (Math.floor(time)) % currentFrameMaps.length
    property int currentFrame2: (Math.floor(time) + 1) % currentFrameMaps.length

    property int frameCount: 1
    property int alternateFrameCount: 1
    readonly property int currentFrameCount: alternate ? alternateFrameCount : frameCount
    readonly property int stripFrame1: Math.floor(time) % currentFrameCount
    readonly property int stripFrame2: (Math.floor(time) + 1) % currentFrameCount
    readonly property bool animated: currentFrameMaps.length * currentFrameCount > 1
    property real time: {
        if (!animated)
            return 0
        const elapsed = main.time * 1000 / frameDuration
        return interpolateFrames ? elapsed : Math.floor(elapsed)
    }

    property bool useFullbright1: fullbrightColorTex1Input.texture !== null
    property bool useFullbright2: fullbrightColorTex2Input.texture !== null

    property bool alphaBlend: false
    readonly property bool opaque: alphaTest || (renderMode === RenderMode.Normal && !alphaBlend)
    sourceBlend: opaque ? CustomMaterial.NoBlend : additive ? CustomMaterial.One : CustomMaterial.SrcAlpha
    destinationBlend: opaque ? CustomMaterial.NoBlend : additive ? CustomMaterial.One : CustomMaterial.OneMinusSrcAlpha
    depthDrawMode: additive || renderMode === RenderMode.Texture ? Material.NeverDepthDraw
                   : renderMode === RenderMode.Color ? Material.AlwaysDepthDraw
                   : Material.OpaqueOnlyDepthDraw

    property TextureInput colorTex1: TextureInput {
        texture: currentFrameMaps[currentFrame1]?.colorMap ?? null
    }

    property TextureInput colorTex2: TextureInput {
        texture: currentFrameMaps[currentFrame2]?.colorMap ?? null
    }

    property TextureInput fullbrightColorTex1: TextureInput {
        id: fullbrightColorTex1Input
        texture: currentFrameMaps[currentFrame1]?.fullbrightColorMap ?? null
    }

    property TextureInput fullbrightColorTex2: TextureInput {
        id: fullbrightColorTex2Input
        texture: currentFrameMaps[currentFrame2]?.fullbrightColorMap ?? null
    }

    vertexShader: "qrc:/Kwayk/Core/shaders/brush.vert"
    fragmentShader: "qrc:/Kwayk/Core/shaders/brush.frag"
}
