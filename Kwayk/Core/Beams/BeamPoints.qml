// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import "qrc:/Kwayk/Core/js/math.js" as M

Node {
    id: root

    property url sprite
    property int frameCount: 1
    property real frameRate: 0
    property int startFrame: 0

    property color beamColor: "white"
    property real brightness: 1.0

    property real beamWidth: 0.01
    property real amplitude: 0
    property real speed: 0
    property bool sineNoise: false
    property int fade: BeamPointsGeometry.FadeNone

    property vector3d startPos: Qt.vector3d(0, 0, 0)
    property vector3d endPos: Qt.vector3d(0, 0, 0)
    property Node startNode: null
    property Node endNode: null

    property real freq: 0

    readonly property int frame: frameCount > 1
        ? Math.floor(startFrame + frameRate * time) % frameCount
        : 0

    Component.onCompleted: rebuild()

    function rebuild() {
        if (startNode)
            startPos = startNode.scenePosition
        if (endNode)
            endPos = endNode.scenePosition

        const delta = endPos.minus(startPos)
        const camera = view.camera

        if (!camera || delta.length() < 0.001) {
            mesh.clearSegs()
            return
        }

        mesh.drawSegs(startPos, delta, beamWidth, amplitude, freq, speed,
                      main.frameTime, sineNoise, fade,
                      camera.position, camera.forward, camera.up, camera.right)
    }

    Image {
        id: image
        visible: false
        source: root.sprite
    }

    AnimatedSprite {
        id: sheet
        visible: false
        source: root.sprite
        frameCount: Math.max(1, root.frameCount)
        frameWidth: image.implicitWidth / frameCount
        frameHeight: image.implicitHeight
        interpolate: false
        running: false
        currentFrame: root.frame
        width: frameWidth > 0 ? frameWidth : 1
        height: frameHeight > 0 ? frameHeight : 1
    }

    Model {
        visible: mesh.vertexCount > 0
        castsShadows: false
        receivesShadows: false
        geometry: BeamPointsGeometry {
            id: mesh
        }
        materials: TranslucentMaterial {
            renderMode: RenderMode.Add
            color: Qt.rgba(M.saturate(beamColor.r * brightness),
                                            M.saturate(beamColor.g * brightness),
                                            M.saturate(beamColor.b * brightness),
                                            1)
            colorMap: Texture {
                sourceItem: sheet
                tilingModeHorizontal: Texture.ClampToEdge
                tilingModeVertical: Texture.Repeat
                magFilter: Texture.Linear
                minFilter: Texture.Linear
            }
        }
    }
}
