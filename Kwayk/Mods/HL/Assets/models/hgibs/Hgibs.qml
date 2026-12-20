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
        id: images_Flesh1_png_texture
        objectName: "images/Flesh1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Flesh1.png"
    }
    Texture {
        id: images_G_legbone1_png_texture
        objectName: "images/G_legbone1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/G_legbone1.png"
    }
    Texture {
        id: images_Rib1_png_texture
        objectName: "images/Rib1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Rib1.png"
    }
    Texture {
        id: images_B_Gib1_png_texture
        objectName: "images/B_Gib1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/B_Gib1.png"
    }
    Texture {
        id: images_Lung1_png_texture
        objectName: "images/Lung1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Lung1.png"
    }
    Texture {
        id: images_B_Bone1_png_texture
        objectName: "images/B_Bone1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/B_Bone1.png"
    }
    Texture {
        id: images_GUTS1_Top1_png_texture
        objectName: "images/GUTS1_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GUTS1_Top1.png"
    }
    Texture {
        id: images_HMEAT1_Front1_png_texture
        objectName: "images/HMEAT1_Front1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HMEAT1_Front1.png"
    }
    Texture {
        id: images_Neck_1_png_texture
        objectName: "images/Neck_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Neck_1.png"
    }
    Texture {
        id: images_Flesh1_Top__png_texture
        objectName: "images/Flesh1(Top).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Flesh1(Top).png"
    }
    Texture {
        id: images_Skin_Side1_png_texture
        objectName: "images/Skin_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Skin_Side1.png"
    }
    Texture {
        id: images_Skull1_png_texture
        objectName: "images/Skull1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Skull1.png"
    }
    Texture {
        id: images_Flesh2_png_texture
        objectName: "images/Flesh2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Flesh2.png"
    }
    Texture {
        id: images_Side_Bone1_png_texture
        objectName: "images/Side_Bone1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Side_Bone1.png"
    }
    StudioMaterial {
        id: b_Gib1_material
        objectName: "B_Gib1"
        colorMap: images_B_Gib1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: b_Bone1_material
        objectName: "B_Bone1"
        colorMap: images_B_Bone1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: flesh2_material
        objectName: "Flesh2"
        colorMap: images_Flesh2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: flesh1_material
        objectName: "Flesh1"
        colorMap: images_Flesh1_png_texture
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
        id: flesh1_Top__material
        objectName: "Flesh1(Top)"
        colorMap: images_Flesh1_Top__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: hmeat1_Front1_material
        objectName: "HMEAT1_Front1"
        colorMap: images_HMEAT1_Front1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: skull1_material
        objectName: "Skull1"
        colorMap: images_Skull1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: side_Bone1_material
        objectName: "Side_Bone1"
        colorMap: images_Side_Bone1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: skin_Side1_material
        objectName: "Skin_Side1"
        colorMap: images_Skin_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: neck_1_material
        objectName: "Neck_1"
        colorMap: images_Neck_1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: g_legbone1_material
        objectName: "G_legbone1"
        colorMap: images_G_legbone1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: guts1_Top1_material
        objectName: "GUTS1_Top1"
        colorMap: images_GUTS1_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: lung1_material
        objectName: "Lung1"
        colorMap: images_Lung1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "hgib_Skull1_mesh", materials: [skull1_material] }, { mesh: "hgib_Skull1_mesh7", materials: [side_Bone1_material] }, { mesh: "hgib_Skull1_mesh11", materials: [skin_Side1_material] }, { mesh: "hgib_Skull1_mesh15", materials: [neck_1_material] }],
        [{ mesh: "hgib_HMeat1_mesh", materials: [hmeat1_Front1_material] }],
        [{ mesh: "hgib_Guts1_mesh", materials: [guts1_Top1_material] }],
        [{ mesh: "hgib_Lung1_mesh", materials: [lung1_material] }, { mesh: "hgib_Lung1_mesh31", materials: [rib1_material] }],
        [{ mesh: "hgib_Legbone1_mesh", materials: [g_legbone1_material] }],
        [{ mesh: "hgib_B_Gib1_mesh", materials: [b_Gib1_material] }],
        [{ mesh: "hgib_B_Bone1_mesh", materials: [b_Bone1_material] }],
        [{ mesh: "flesh1_mesh", materials: [flesh1_material] }, { mesh: "flesh1_mesh51", materials: [flesh1_Top__material] }],
        [{ mesh: "flesh2_mesh", materials: [flesh2_material] }],
        [{ mesh: "flesh3_mesh", materials: [flesh2_material] }],
        [{ mesh: "flesh4_mesh", materials: [flesh2_material] }]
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
