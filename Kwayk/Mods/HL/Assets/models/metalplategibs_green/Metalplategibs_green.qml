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
        id: images_metal2_png_texture
        objectName: "images/metal2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/metal2.png"
    }
    Texture {
        id: images_metal1_png_texture
        objectName: "images/metal1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/metal1.png"
    }
    StudioMaterial {
        id: metal1_material
        objectName: "metal1"
        colorMap: images_metal1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: metal2_material
        objectName: "metal2"
        colorMap: images_metal2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "mp1_mesh", materials: [metal2_material] }, { mesh: "mp1_mesh7", materials: [metal1_material] }],
        [{ mesh: "mp2_mesh", materials: [metal2_material] }, { mesh: "mp2_mesh13", materials: [metal1_material] }],
        [{ mesh: "mp3_mesh", materials: [metal2_material] }, { mesh: "mp3_mesh17", materials: [metal1_material] }],
        [{ mesh: "mp4_mesh", materials: [metal2_material] }, { mesh: "mp4_mesh21", materials: [metal1_material] }],
        [{ mesh: "mp3_mesh23", materials: [metal2_material] }, { mesh: "mp3_mesh25", materials: [metal1_material] }],
        [{ mesh: "mp4_mesh27", materials: [metal2_material] }, { mesh: "mp4_mesh29", materials: [metal1_material] }],
        [{ mesh: "mp5_mesh", materials: [metal2_material] }, { mesh: "mp5_mesh33", materials: [metal1_material] }],
        [{ mesh: "mp6_mesh", materials: [metal2_material] }, { mesh: "mp6_mesh37", materials: [metal1_material] }],
        [{ mesh: "mp7_mesh", materials: [metal2_material] }, { mesh: "mp7_mesh41", materials: [metal1_material] }],
        [{ mesh: "mp8_mesh", materials: [metal2_material] }, { mesh: "mp8_mesh45", materials: [metal1_material] }],
        [{ mesh: "mp9_mesh", materials: [metal2_material] }, { mesh: "mp9_mesh49", materials: [metal1_material] }],
        [{ mesh: "mp10_mesh", materials: [metal2_material] }, { mesh: "mp10_mesh53", materials: [metal1_material] }],
        [{ mesh: "mp11_mesh", materials: [metal2_material] }, { mesh: "mp11_mesh57", materials: [metal1_material] }]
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
