// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.Helpers

import Kwayk.Core
import Kwayk.Mods.LQ

Node {
    id: root

    readonly property alias mdl: mdl
    readonly property alias skin: skin
    readonly property alias model: model

    property alias active: geometry.active
    property alias interpolate: geometry.interpolate
    property alias castsShadows: model.castsShadows
    property alias receivesShadows: model.receivesShadows
    property alias frame: geometry.frameIndex
    property alias alpha: material.alpha
    property alias emissiveIntensity: material.emissiveIntensity
    property alias emissiveColor: material.emissiveColor
    property alias lightmapColorMap: material.lightmapColorMap
    property alias lightStyleColorMap: material.lightStyleColorMap
    property alias lightmapUV: material.lightmapUV
    property alias minLight: material.minLight
    property alias lightPoint: lightPoint

    ResourceLoader {
        geometries: [
            geometry
        ]
        textures:  [
            skin
        ]
    }

    Model {
        id: model
        geometry: MdlGeometry {
            id: geometry
            time: main.time * 1000
        }
        materials: AliasMaterial {
            id: material
            colorMap: Texture {
                id: skin
            }
            blend: geometry.blend
            lightmapUV: lightPoint.uv
            lightStyle: lightPoint.style
        }
    }

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    Mdl {
        id: mdl
        onLoaded: {
            geometry.mdl = mdl;
        }
        onError: (err) => {
            console.log("Error:", err);
            // TODO: print to console
        }
    }
}
