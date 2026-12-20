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
        id: images_circboard1_png_texture
        objectName: "images/circboard1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/circboard1.png"
    }
    Texture {
        id: images_powersup_png_texture
        objectName: "images/powersup.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/powersup.png"
    }
    Texture {
        id: images_grey1_png_texture
        objectName: "images/grey1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grey1.png"
    }
    Texture {
        id: images_circboard2_png_texture
        objectName: "images/circboard2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/circboard2.png"
    }
    Texture {
        id: images_hdd_png_texture
        objectName: "images/hdd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/hdd.png"
    }
    Texture {
        id: images_blue_png_texture
        objectName: "images/blue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/blue.png"
    }
    Texture {
        id: images_case_png_texture
        objectName: "images/case.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/case.png"
    }
    Texture {
        id: images_grey2_png_texture
        objectName: "images/grey2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grey2.png"
    }
    Texture {
        id: images_keybd_png_texture
        objectName: "images/keybd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/keybd.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    StudioMaterial {
        id: hdd_material
        objectName: "hdd"
        colorMap: images_hdd_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: keybd_material
        objectName: "keybd"
        colorMap: images_keybd_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: case_material
        objectName: "case"
        colorMap: images_case_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: powersup_material
        objectName: "powersup"
        colorMap: images_powersup_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: grey1_material
        objectName: "grey1"
        colorMap: images_grey1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: blue_material
        objectName: "blue"
        colorMap: images_blue_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: red_material
        objectName: "red"
        colorMap: images_red_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: grey2_material
        objectName: "grey2"
        colorMap: images_grey2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: circboard2_material
        objectName: "circboard2"
        colorMap: images_circboard2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }
    StudioMaterial {
        id: circboard1_material
        objectName: "circboard1"
        colorMap: images_circboard1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        alpha: root.alpha
    }

    readonly property var parts: [
        [{ mesh: "comp1_mesh", materials: [circboard1_material] }],
        [{ mesh: "comp2_mesh", materials: [circboard2_material] }],
        [{ mesh: "comp3_mesh", materials: [circboard1_material] }],
        [{ mesh: "comp4_mesh", materials: [circboard2_material] }],
        [{ mesh: "comp3_mesh15", materials: [circboard1_material] }],
        [{ mesh: "comp4_mesh17", materials: [circboard2_material] }],
        [{ mesh: "comp5_mesh", materials: [grey2_material] }],
        [{ mesh: "comp6_mesh", materials: [red_material] }, { mesh: "comp6_mesh27", materials: [blue_material] }, { mesh: "comp6_mesh31", materials: [grey1_material] }],
        [{ mesh: "comp7_mesh", materials: [hdd_material] }, { mesh: "comp7_mesh39", materials: [grey1_material] }],
        [{ mesh: "comp8_mesh", materials: [grey2_material] }],
        [{ mesh: "comp9_mesh", materials: [keybd_material] }],
        [{ mesh: "comp10_mesh", materials: [case_material] }],
        [{ mesh: "comp11_mesh", materials: [case_material] }],
        [{ mesh: "comp12_mesh", materials: [grey1_material] }, { mesh: "comp12_mesh55", materials: [powersup_material] }],
        [{ mesh: "comp13_mesh", materials: [red_material] }]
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
