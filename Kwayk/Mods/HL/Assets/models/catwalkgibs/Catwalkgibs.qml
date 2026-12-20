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
        id: images_Catwalk2_png_texture
        objectName: "images/Catwalk2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Catwalk2.png"
    }
    Texture {
        id: images_Catwalk3_png_texture
        objectName: "images/Catwalk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Catwalk3.png"
    }
    StudioMaterial {
        id: catwalk2_material
        objectName: "Catwalk2"
        colorMap: images_Catwalk2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: catwalk3_material
        objectName: "Catwalk3"
        colorMap: images_Catwalk3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "cw_Tiny1_mesh", materials: [catwalk2_material] }, { mesh: "cw_Tiny1_mesh7", materials: [catwalk3_material] }],
        [{ mesh: "cw_Small1_mesh", materials: [catwalk2_material] }, { mesh: "cw_Small1_mesh13", materials: [catwalk3_material] }],
        [{ mesh: "cw_Medium1_mesh", materials: [catwalk2_material] }, { mesh: "cw_Medium1_mesh17", materials: [catwalk3_material] }],
        [{ mesh: "cw_Large1_mesh", materials: [catwalk2_material] }, { mesh: "cw_Large1_mesh21", materials: [catwalk3_material] }]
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
