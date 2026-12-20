import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

Node {
    id: root
    objectName: "Root"

    property int body: 0
    property real alpha: 1
    readonly property alias lightPoint: lightPoint

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_chome_glass_png_texture
        objectName: "images/chome_glass.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chome_glass.png"
    }
    StudioMaterial {
        id: chome_glass_material
        objectName: "chome_glass"
        colorMap: images_chome_glass_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "shard1_mesh", materials: [chome_glass_material] }],
        [{ mesh: "shard2_mesh", materials: [chome_glass_material] }],
        [{ mesh: "shard3_mesh", materials: [chome_glass_material] }],
        [{ mesh: "shard4_mesh", materials: [chome_glass_material] }],
        [{ mesh: "shard5_mesh", materials: [chome_glass_material] }],
        [{ mesh: "shard6_mesh", materials: [chome_glass_material] }],
        [{ mesh: "shard7_mesh", materials: [chome_glass_material] }]
    ]

    function hulls(part) {
        return root.parts[part].map(p => Qt.resolvedUrl("meshes/" + p.mesh + ".mesh"))
    }

    Repeater3D {
        model: root.parts[root.body]

        delegate: Model {
            required property var modelData

            source: "meshes/" + modelData.mesh + ".mesh"
            materials: modelData.materials
            castsShadows: false
            receivesShadows: false
        }
    }
}
