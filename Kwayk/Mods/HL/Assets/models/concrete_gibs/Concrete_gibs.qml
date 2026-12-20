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
        id: images_c3_png_texture
        objectName: "images/c3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3.png"
    }
    Texture {
        id: images_c1_png_texture
        objectName: "images/c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1.png"
    }
    Texture {
        id: images_c2_png_texture
        objectName: "images/c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2.png"
    }
    Texture {
        id: images_c4_png_texture
        objectName: "images/c4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4.png"
    }
    StudioMaterial {
        id: c2_material
        objectName: "c2"
        colorMap: images_c2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: c4_material
        objectName: "c4"
        colorMap: images_c4_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: c1_material
        objectName: "c1"
        colorMap: images_c1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: c3_material
        objectName: "c3"
        colorMap: images_c3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "concgibs2_mesh", materials: [c3_material] }, { mesh: "concgibs2_mesh7", materials: [c1_material] }],
        [{ mesh: "concgibs3_mesh", materials: [c3_material] }, { mesh: "concgibs3_mesh13", materials: [c1_material] }],
        [{ mesh: "concgibs4_mesh", materials: [c4_material] }, { mesh: "concgibs4_mesh19", materials: [c1_material] }],
        [{ mesh: "concgibs5_mesh", materials: [c1_material] }],
        [{ mesh: "concgibs6_mesh", materials: [c2_material] }],
        [{ mesh: "concgibs7_mesh", materials: [c3_material] }],
        [{ mesh: "concgibs8_mesh", materials: [c3_material] }, { mesh: "concgibs8_mesh31", materials: [c2_material] }],
        [{ mesh: "concgibs9_mesh", materials: [c3_material] }, { mesh: "concgibs9_mesh35", materials: [c2_material] }],
        [{ mesh: "concgibs10_mesh", materials: [c3_material] }, { mesh: "concgibs10_mesh39", materials: [c2_material] }],
        [{ mesh: "concgibs11_mesh", materials: [c3_material] }, { mesh: "concgibs11_mesh43", materials: [c1_material] }],
        [{ mesh: "concgibs12_mesh", materials: [c3_material] }, { mesh: "concgibs12_mesh47", materials: [c1_material] }],
        [{ mesh: "concgibs13_mesh", materials: [c1_material] }],
        [{ mesh: "concgibs14_mesh", materials: [c2_material] }],
        [{ mesh: "concgibs15_mesh", materials: [c3_material] }],
        [{ mesh: "concgibs16_mesh", materials: [c3_material] }],
        [{ mesh: "concgibs17_mesh", materials: [c2_material] }, { mesh: "concgibs17_mesh59", materials: [c1_material] }, { mesh: "concgibs17_mesh61", materials: [c3_material] }],
        [{ mesh: "concgibs18_mesh", materials: [c2_material] }, { mesh: "concgibs18_mesh65", materials: [c1_material] }, { mesh: "concgibs18_mesh67", materials: [c3_material] }]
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
