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
        id: images_brokencinder_png_texture
        objectName: "images/brokencinder.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/brokencinder.png"
    }
    Texture {
        id: images_cinder_png_texture
        objectName: "images/cinder.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cinder.png"
    }
    StudioMaterial {
        id: cinder_material
        objectName: "cinder"
        colorMap: images_cinder_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: brokencinder_material
        objectName: "brokencinder"
        colorMap: images_brokencinder_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "nugget_Small1_mesh", materials: [brokencinder_material] }],
        [{ mesh: "nugget_Big1_mesh", materials: [brokencinder_material] }],
        [{ mesh: "nugget_Small1_mesh9", materials: [brokencinder_material] }],
        [{ mesh: "nugget_Big1_mesh11", materials: [brokencinder_material] }],
        [{ mesh: "half_Block1_mesh", materials: [brokencinder_material] }, { mesh: "half_Block1_mesh15", materials: [cinder_material] }],
        [{ mesh: "whole_Block1_mesh", materials: [brokencinder_material] }, { mesh: "whole_Block1_mesh21", materials: [cinder_material] }],
        [{ mesh: "threequarterblock_mesh", materials: [brokencinder_material] }, { mesh: "threequarterblock_mesh25", materials: [cinder_material] }],
        [{ mesh: "whole_block2_mesh", materials: [brokencinder_material] }, { mesh: "whole_block2_mesh29", materials: [cinder_material] }],
        [{ mesh: "half_Block1_mesh31", materials: [brokencinder_material] }, { mesh: "half_Block1_mesh33", materials: [cinder_material] }]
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
