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
        id: images_Flesh1_Top__png_texture
        objectName: "images/Flesh1(Top).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Flesh1(Top).png"
    }
    Texture {
        id: images_Flesh2_png_texture
        objectName: "images/Flesh2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Flesh2.png"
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
        id: flesh1_Top__material
        objectName: "Flesh1(Top)"
        colorMap: images_Flesh1_Top__png_texture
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

    readonly property var parts: [
        [{ mesh: "flesh1_mesh", materials: [flesh1_material] }, { mesh: "flesh1_mesh7", materials: [flesh1_Top__material] }],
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
