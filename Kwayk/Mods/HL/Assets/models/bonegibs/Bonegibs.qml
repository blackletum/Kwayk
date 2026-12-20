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
        id: images_bone_png_texture
        objectName: "images/bone.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bone.png"
    }
    Texture {
        id: images_SK_Skl_side1_png_texture
        objectName: "images/SK_Skl-side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SK_Skl-side1.png"
    }
    Texture {
        id: images_SK_Face1_png_texture
        objectName: "images/SK_Face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SK_Face1.png"
    }
    Texture {
        id: images_SK_Spine1_png_texture
        objectName: "images/SK_Spine1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SK_Spine1.png"
    }
    StudioMaterial {
        id: bone_material
        objectName: "bone"
        colorMap: images_bone_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: sk_Skl_side1_material
        objectName: "SK_Skl-side1"
        colorMap: images_SK_Skl_side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: sk_Face1_material
        objectName: "SK_Face1"
        colorMap: images_SK_Face1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: sk_Spine1_material
        objectName: "SK_Spine1"
        colorMap: images_SK_Spine1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "bone1_mesh", materials: [bone_material] }],
        [{ mesh: "bone2_mesh", materials: [bone_material] }],
        [{ mesh: "bone3_mesh", materials: [bone_material] }],
        [{ mesh: "bone4_mesh", materials: [bone_material] }],
        [{ mesh: "bone5_mesh", materials: [sk_Skl_side1_material] }, { mesh: "bone5_mesh17", materials: [sk_Face1_material] }, { mesh: "bone5_mesh21", materials: [sk_Spine1_material] }]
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
