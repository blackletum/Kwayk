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
        id: images_tnnl_flr5c_png_texture
        objectName: "images/tnnl_flr5c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr5c.png"
    }
    Texture {
        id: images_Ceiling1_png_texture
        objectName: "images/Ceiling1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Ceiling1.png"
    }
    StudioMaterial {
        id: tnnl_flr5c_material
        objectName: "tnnl_flr5c"
        colorMap: images_tnnl_flr5c_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: ceiling1_material
        objectName: "Ceiling1"
        colorMap: images_Ceiling1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "ceiling_Tiny1_mesh", materials: [tnnl_flr5c_material] }, { mesh: "ceiling_Tiny1_mesh7", materials: [ceiling1_material] }],
        [{ mesh: "ceiling_Small1_mesh", materials: [ceiling1_material] }, { mesh: "ceiling_Small1_mesh13", materials: [tnnl_flr5c_material] }],
        [{ mesh: "ceiling_Medium1_mesh", materials: [ceiling1_material] }, { mesh: "ceiling_Medium1_mesh17", materials: [tnnl_flr5c_material] }],
        [{ mesh: "ceiling_Large1_mesh", materials: [ceiling1_material] }, { mesh: "ceiling_Large1_mesh21", materials: [tnnl_flr5c_material] }]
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
