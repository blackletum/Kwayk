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
        id: images_cockpit_dead_png_texture
        objectName: "images/cockpit_dead.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cockpit_dead.png"
    }
    Texture {
        id: images_fuselage_side_dead_png_texture
        objectName: "images/fuselage_side_dead.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fuselage_side_dead.png"
    }
    Texture {
        id: images_dead_interior_png_texture
        objectName: "images/dead_interior.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/dead_interior.png"
    }
    StudioMaterial {
        id: fuselage_side_dead_material
        objectName: "fuselage_side_dead"
        colorMap: images_fuselage_side_dead_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: dead_interior_material
        objectName: "dead_interior"
        colorMap: images_dead_interior_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: cockpit_dead_material
        objectName: "cockpit_dead"
        colorMap: images_cockpit_dead_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "body1_mesh", materials: [cockpit_dead_material] }],
        [{ mesh: "body2_mesh", materials: [dead_interior_material] }],
        [{ mesh: "body3_mesh", materials: [cockpit_dead_material] }],
        [{ mesh: "body4_mesh", materials: [cockpit_dead_material] }],
        [{ mesh: "body5_mesh", materials: [cockpit_dead_material] }],
        [{ mesh: "body6_mesh", materials: [cockpit_dead_material] }],
        [{ mesh: "body7_mesh", materials: [cockpit_dead_material] }],
        [{ mesh: "body8_mesh", materials: [cockpit_dead_material] }],
        [{ mesh: "body9_mesh", materials: [fuselage_side_dead_material] }, { mesh: "body9_mesh27", materials: [dead_interior_material] }],
        [{ mesh: "body10_mesh", materials: [fuselage_side_dead_material] }, { mesh: "body10_mesh31", materials: [dead_interior_material] }],
        [{ mesh: "body11_mesh", materials: [fuselage_side_dead_material] }, { mesh: "body11_mesh35", materials: [dead_interior_material] }],
        [{ mesh: "body12_mesh", materials: [dead_interior_material] }, { mesh: "body12_mesh39", materials: [fuselage_side_dead_material] }],
        [{ mesh: "body13_mesh", materials: [dead_interior_material] }, { mesh: "body13_mesh43", materials: [fuselage_side_dead_material] }],
        [{ mesh: "body14_mesh", materials: [dead_interior_material] }, { mesh: "body14_mesh47", materials: [fuselage_side_dead_material] }],
        [{ mesh: "body15_mesh", materials: [fuselage_side_dead_material] }, { mesh: "body15_mesh51", materials: [dead_interior_material] }],
        [{ mesh: "body16_mesh", materials: [dead_interior_material] }],
        [{ mesh: "body17_mesh", materials: [dead_interior_material] }]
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
