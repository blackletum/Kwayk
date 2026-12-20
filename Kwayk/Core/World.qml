// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

WorldNode {
    id: root

    property string name: ""
    property string displayName: ""

    readonly property var world: root
    readonly property alias lightmap: lightmap
    readonly property alias lightmapColorMap: lightmap
    readonly property alias lightmapTexture: lightmap.textureData
    readonly property alias lightStyleTexture: lightStyle
    readonly property alias lightStyleTextureData: lightStyle.textureData
    readonly property alias dynamicLights: dynamicLights
    readonly property alias dynamicLightTexture: dynamicLights
    readonly property alias dynamicLightTextureData: dynamicLights.textureData
    readonly property alias fog: fog
    property vector3d sunDirection: Qt.vector3d(0, 0, 0)
    property var inWater: point => false

    signal physics()

    property var laterCalls: []

    onPhysics: {
        const calls = laterCalls;
        laterCalls = [];
        for (const call of calls)
            call();
    }

    function callLater(fn) {
        laterCalls = laterCalls.concat([fn]);
    }

    function createComponent(url) {
        return Qt.createComponent(url);
    }

    Lightmap {
        id: lightmap
    }

    // our own fog, drawn by the lightmap materials
    QtObject {
        id: fog
        property color color: "black"
        property real density: 0
    }

    Texture {
        id: lightStyle

        textureData: LightStyleTexture {
        }
    }

    Texture {
        id: dynamicLights

        minFilter: Texture.Nearest
        magFilter: Texture.Nearest
        generateMipmaps: false
        textureData: DynamicLightTexture {
            maxNumDynamicLights: main.maxNumDynamicLights
        }
    }

    function lightstyle(style, val) {
        lightStyle.textureData.styles[style] = val;
    }

    Component.onCompleted: {
        // default cl_lightstyle strings
        lightstyle(0, "m");
        lightstyle(1, "mmnmmommommnonmmonqnmmo");
        lightstyle(2, "abcdefghijklmnopqrstuvwxyzyxwvutsrqponmlkjihgfedcba");
        lightstyle(3, "mmmmmaaaaammmmmaaaaaabcdefgabcdefg");
        lightstyle(4, "mamamamamama");
        lightstyle(5, "jklmnopqrstuvwxyzyxwvutsrqponmlkj");
        lightstyle(6, "nmonqnmomnmomomno");
        lightstyle(7, "mmmaaaabcdefgmmmmaaaammmaamm");
        lightstyle(8, "mmmaaammmaaammmabcdefaaaammmmabcdefmmmaaaa");
        lightstyle(9, "aaaaaaaazzzzzzzz");
        lightstyle(10, "mmamammmmammamamaaamammma");
        lightstyle(11, "abcdefghijklmnopqrrqponmlkjihgfedcba");
        lightstyle(63, "a");
    }
}
