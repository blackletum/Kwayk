// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core
import "qrc:/Kwayk/Core/js/math.js" as M

Node {
    id: root

    property url sprite
    property int frameCount: 1
    property int frameWidth: 0
    property int frameHeight: 0
    property real frameRate: 1
    property real beamWidth: 0.05
    property color color: "#e0e0ff"
    property real brightness: 1.0

    function clear() {
        mesh.clearQuads()
    }

    function rebuild(points, fades) {
        if (!points || points.length < 2 || !view.camera) {
            mesh.clearQuads()
            return
        }

        const axes = M.makevectors(view.camera.eulerRotation)
        const screen = []
        for (let i = 0; i < points.length; ++i)
            screen.push(view.mapFrom3DScene(points[i]).toVector2d())
        mesh.build(points, screen, fades, beamWidth, brightness, axes.up, axes.right)
    }

    AnimatedSprite {
        id: sheet
        visible: false
        source: root.sprite
        frameCount: root.frameCount
        frameWidth: root.frameWidth
        frameHeight: root.frameHeight
        frameRate: root.frameRate
        interpolate: true
        loops: AnimatedSprite.Infinite
        running: root.frameRate > 0 && root.frameCount > 1
        smooth: true
        width: Math.max(1, root.frameWidth)
        height: Math.max(1, root.frameHeight)
    }

    Model {
        visible: mesh.vertexCount > 0
        castsShadows: false
        receivesShadows: false
        geometry: BeamFollowGeometry {
            id: mesh
        }
        materials: TranslucentMaterial {
            renderMode: RenderMode.Add
            color: root.color
            colorMap: Texture {
                sourceItem: sheet
                magFilter: Texture.Linear
                minFilter: Texture.Linear
            }
        }
    }
}
