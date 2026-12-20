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
        id: images_rock_png_texture
        objectName: "images/rock.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rock.png"
    }
    StudioMaterial {
        id: rock_material
        objectName: "rock"
        colorMap: images_rock_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "rockgib_big_mesh", materials: [rock_material] }],
        [{ mesh: "rockgib_med_mesh", materials: [rock_material] }],
        [{ mesh: "rockgib_small_mesh", materials: [rock_material] }]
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
