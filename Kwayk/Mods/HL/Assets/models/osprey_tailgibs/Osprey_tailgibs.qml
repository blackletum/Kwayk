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
        id: images_tail_side_dead_png_texture
        objectName: "images/tail_side_dead.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tail_side_dead.png"
    }
    Texture {
        id: images_fuselage_top_dead_png_texture
        objectName: "images/fuselage_top_dead.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fuselage_top_dead.png"
    }
    StudioMaterial {
        id: tail_side_dead_material
        objectName: "tail_side_dead"
        colorMap: images_tail_side_dead_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: fuselage_top_dead_material
        objectName: "fuselage_top_dead"
        colorMap: images_fuselage_top_dead_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "tail1_mesh", materials: [tail_side_dead_material] }],
        [{ mesh: "tail3_mesh", materials: [tail_side_dead_material] }],
        [{ mesh: "tail4_mesh", materials: [fuselage_top_dead_material] }],
        [{ mesh: "tail5_mesh", materials: [tail_side_dead_material] }],
        [{ mesh: "tail6_mesh", materials: [tail_side_dead_material] }],
        [{ mesh: "tail7_mesh", materials: [tail_side_dead_material] }],
        [{ mesh: "tail8_mesh", materials: [tail_side_dead_material] }],
        [{ mesh: "tail9_mesh", materials: [tail_side_dead_material] }]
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
