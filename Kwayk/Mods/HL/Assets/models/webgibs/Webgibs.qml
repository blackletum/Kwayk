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
        id: images__xeno_6_png_texture
        objectName: "images/_xeno_6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_xeno_6.png"
    }
    StudioMaterial {
        id: _xeno_6_material
        objectName: "{xeno_6"
        colorMap: images__xeno_6_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "_xeno_6gib_mesh", materials: [_xeno_6_material] }],
        [{ mesh: "_xeno_6gib2_mesh", materials: [_xeno_6_material] }],
        [{ mesh: "_xeno_6gib3_mesh", materials: [_xeno_6_material] }]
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
