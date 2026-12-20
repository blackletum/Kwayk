// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Core

LightmapMaterial {
    id: root

    property alias colorMap: colorTexInput.texture

    property color waterColor: "#202c28"
    property real alpha: 0.5
    property real underwaterAlpha: 0.1
    property real fogDistance: 2.5
    property real rippleScale: 1.0
    property real rippleStrength: 0.09
    property real refractFade: 0.2
    property real rippleTilt: 0.7
    property real rippleSpeed: 0.15
    property bool reflections: true
    property bool ripples: true
    property real rayMaxDistance: 20
    property int marchSteps: 32
    property int refinementSteps: 6
    property real depthBias: 0.1
    property real reflectivity: 1.0
    property real time: main.time

    property TextureInput colorTex: TextureInput {
        id: colorTexInput
    }

    property TextureInput normalMap: TextureInput {
        texture: Texture {
            source: Qt.resolvedUrl("../Assets/gfx/water_normal.png")
            tilingModeHorizontal: Texture.Repeat
            tilingModeVertical: Texture.Repeat
            generateMipmaps: true
            mipFilter: Texture.Linear
        }
    }

    readonly property var variables: ({
        r_waterreflections: "reflections",
        r_waterripples: "ripples",
        r_watermarchsteps: "marchSteps",
        r_waterrefinementsteps: "refinementSteps",
        r_waterreflectiondistance: "rayMaxDistance"
    })

    Connections {
        target: vars
        function onValueChanged(name, value) {
            const property = root.variables[name]
            if (property)
                root[property] = Number(value)
        }
    }

    Component.onCompleted: {
        for (const name in variables) {
            const variable = vars.vars[name]
            if (variable)
                root[variables[name]] = Number(variable.value)
        }
    }

    vertexShader: Qt.resolvedUrl("../shaders/water.vert")
    fragmentShader: Qt.resolvedUrl("../shaders/water.frag")
}
