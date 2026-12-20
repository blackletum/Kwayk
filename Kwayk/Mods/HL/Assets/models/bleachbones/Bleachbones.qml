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
        id: images_SKL_Side1_png_texture
        objectName: "images/SKL_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SKL_Side1.png"
    }
    Texture {
        id: images_SKL_Face1_png_texture
        objectName: "images/SKL_Face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SKL_Face1.png"
    }
    Texture {
        id: images_Rib_X1_png_texture
        objectName: "images/Rib-X1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Rib-X1.png"
    }
    Texture {
        id: images_Jaw1_png_texture
        objectName: "images/Jaw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Jaw1.png"
    }
    Texture {
        id: images_Rib1_png_texture
        objectName: "images/Rib1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Rib1.png"
    }
    Texture {
        id: images_PELVIS_Side1_png_texture
        objectName: "images/PELVIS_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PELVIS_Side1.png"
    }
    StudioMaterial {
        id: skl_Side1_material
        objectName: "SKL_Side1"
        colorMap: images_SKL_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: rib_X1_material
        objectName: "Rib-X1"
        colorMap: images_Rib_X1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: rib1_material
        objectName: "Rib1"
        colorMap: images_Rib1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: pelvis_Side1_material
        objectName: "PELVIS_Side1"
        colorMap: images_PELVIS_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: jaw1_material
        objectName: "Jaw1"
        colorMap: images_Jaw1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: skl_Face1_material
        objectName: "SKL_Face1"
        colorMap: images_SKL_Face1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "parts_0_mesh", materials: [skl_Side1_material, skl_Face1_material] }],
        [{ mesh: "parts_JawBone1_2_mesh", materials: [jaw1_material] }],
        [{ mesh: "parts_PELVIS_Template1_3_mesh", materials: [pelvis_Side1_material] }],
        [{ mesh: "parts_3_mesh", materials: [rib1_material, rib_X1_material] }],
        [{ mesh: "parts_Riblet1_6_mesh", materials: [rib_X1_material] }]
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
