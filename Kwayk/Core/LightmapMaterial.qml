// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

CustomMaterial {
    id: root

    property int maxNumDynamicLights: main.maxNumDynamicLights
    property bool dynamicLighting: true

    property alias lightmapColorMap: lightmapColorTexInput.texture
    property alias lightStyleColorMap: lightStyleColorTexInput.texture

    property bool useLightmap: lightmapColorTexInput.texture !== null
                               && lightStyleColorTexInput.texture !== null

    property real emissiveIntensity: 0.0

    property color fogColor: world ? world.fog.color : "black"
    property real fogDensity: world ? world.fog.density : 0
    property color emissiveColor: "#000000"

    property bool useSpotLightCookie: view.spotLightCookie !== null

    property TextureInput lightmapColorTex: TextureInput {
        id: lightmapColorTexInput
        texture: world ? world.lightmap : null
    }

    property TextureInput lightStyleColorTex: TextureInput {
        id: lightStyleColorTexInput
        texture: world ? world.lightStyleTexture : null
    }

    property TextureInput dynamicLightTex: TextureInput {
        texture: world ? world.dynamicLightTexture : null
    }

    property TextureInput spotLightCookieTex: TextureInput {
        texture: view.spotLightCookie
    }

    shadingMode: CustomMaterial.Shaded
}
