// Adapted from Xash3D FWGS, original code Copyright (C) 2009 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Helpers

import Kwayk.Core
import "qrc:/Kwayk/Core/js/math.js" as M

// Adapted from xash3d-fwgs (GPLv3): ref/gl/gl_beams.c, R_DrawCylinder
Node {
    id: root

    property url sprite
    property color beamColor: "white"
    property real brightness: 1.0
    property real height: 0.32
    property real radius: 0
    property real endRadius: 1

    readonly property int segments: 32

    Model {
        visible: root.radius > 0
        scale: Qt.vector3d(root.radius, 1, root.radius)
        castsShadows: false
        receivesShadows: false
        geometry: ProceduralMesh {
            id: mesh
            primitiveMode: ProceduralMesh.TriangleStrip
        }
        materials: TranslucentMaterial {
            renderMode: RenderMode.Add
            color: Qt.rgba(M.saturate(root.beamColor.r * root.brightness),
                           M.saturate(root.beamColor.g * root.brightness),
                           M.saturate(root.beamColor.b * root.brightness),
                           1)
            colorMap: Texture {
                source: root.sprite
                tilingModeHorizontal: Texture.ClampToEdge
                tilingModeVertical: Texture.Repeat
                magFilter: Texture.Linear
                minFilter: Texture.Linear
            }
        }
    }

    Component.onCompleted: build()

    function build() {
        const length = Math.max(endRadius, 0.5)
        const positions = []
        const uvs = []
        const colors = []
        for (let i = 0; i < segments; ++i) {
            const fraction = i / (segments - 1)
            const angle = fraction * 2 * Math.PI
            const x = Math.sin(angle)
            const z = Math.cos(angle)
            const v = length * fraction

            positions.push(Qt.vector3d(x, 0, z), Qt.vector3d(x, height, z))
            uvs.push(Qt.vector2d(0, v), Qt.vector2d(1, v))
            colors.push(Qt.vector4d(1, 1, 1, 1), Qt.vector4d(0, 0, 0, 1))
        }
        mesh.positions = positions
        mesh.uv0s = uvs
        mesh.colors = colors
    }
}
