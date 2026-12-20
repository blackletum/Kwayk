// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

Body {
    id: root

    property var brush: null

    userData: world
    objectLayer: Layers.Pushable
    motionType: Body.Dynamic
    overrideMassProperties: Body.CalculateInertia
    activation: Body.Activate
    friction: brush.friction
    restitution: brush.restitution

    shape: RotatedTranslatedShape {
        position: root.brush.hullOffset
        shape: ConvexHullShape { source: root.brush.hull }
    }

    Lightmap {
        id: lightmap
    }

    Model {
        id: model
        position: root.brush.meshOffset
        castsShadows: false
        source: root.brush.mesh
    }

    Component {
        id: textureComponent
        Texture {
            generateMipmaps: true
            mipFilter: Texture.Linear
        }
    }

    Component {
        id: materialComponent
        BrushMaterial {}
    }

    Component.onCompleted: {
        lightmap.textureData.source = brush.lightmap
        model.materials = brush.materials.map(material => materialComponent.createObject(root, {
            lightmapColorMap: lightmap,
            frameMaps: frames(material.frameMaps),
            alternateFrameMaps: frames(material.alternateFrameMaps),
            frameDuration: material.frameDuration,
            frameCount: material.frameCount,
            alternateFrameCount: material.alternateFrameCount
        }))
    }

    function frames(maps) {
        return maps.map(map => {
            const frame = { colorMap: textureComponent.createObject(root, { source: map.colorMap }) }
            if (map.fullbrightColorMap)
                frame.fullbrightColorMap = textureComponent.createObject(root, { source: map.fullbrightColorMap })
            return frame
        })
    }
}
