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
        id: images_Image9_png_texture
        objectName: "images/Image9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Image9.png"
    }
    StudioMaterial {
        id: image9_material
        objectName: "Image9"
        colorMap: images_Image9_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "wood1_Splinter_mesh", materials: [image9_material] }],
        [{ mesh: "wood_Plank1_mesh", materials: [image9_material] }],
        [{ mesh: "wood_Plank2_mesh", materials: [image9_material] }]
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
