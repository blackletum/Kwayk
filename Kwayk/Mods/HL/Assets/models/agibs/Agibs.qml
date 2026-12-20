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
        id: images_aliengeneric1_png_texture
        objectName: "images/aliengeneric1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aliengeneric1.png"
    }
    Texture {
        id: images_aliengeneric2_png_texture
        objectName: "images/aliengeneric2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aliengeneric2.png"
    }
    Texture {
        id: images_aliengeneric3_png_texture
        objectName: "images/aliengeneric3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aliengeneric3.png"
    }
    Texture {
        id: images_aliengeneric4_png_texture
        objectName: "images/aliengeneric4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aliengeneric4.png"
    }
    StudioMaterial {
        id: aliengeneric1_material
        objectName: "aliengeneric1"
        colorMap: images_aliengeneric1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: aliengeneric2_material
        objectName: "aliengeneric2"
        colorMap: images_aliengeneric2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: aliengeneric3_material
        objectName: "aliengeneric3"
        colorMap: images_aliengeneric3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: aliengeneric4_material
        objectName: "aliengeneric4"
        colorMap: images_aliengeneric4_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "aliengeneric1_mesh", materials: [aliengeneric1_material] }],
        [{ mesh: "aliengeneric2_mesh", materials: [aliengeneric2_material] }],
        [{ mesh: "aliengeneric3_mesh", materials: [aliengeneric3_material] }],
        [{ mesh: "aliengeneric4_mesh", materials: [aliengeneric4_material] }]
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
