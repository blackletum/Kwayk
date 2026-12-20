import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup
    readonly property alias lightPoint: lightPoint
    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_stock_png_texture
        objectName: "images/stock.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stock.png"
    }
    Texture {
        id: images_clip_side_png_texture
        objectName: "images/clip_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/clip_side.png"
    }
    Texture {
        id: images_bowCHROME_png_texture
        objectName: "images/bowCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bowCHROME.png"
    }
    Texture {
        id: images_receiverside_png_texture
        objectName: "images/receiverside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/receiverside.png"
    }
    Texture {
        id: images_string_png_texture
        objectName: "images/string.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/string.png"
    }
    Texture {
        id: images_world_slide_png_texture
        objectName: "images/world_slide.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/world_slide.png"
    }
    Texture {
        id: images_world_grip_png_texture
        objectName: "images/world_grip.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/world_grip.png"
    }
    Texture {
        id: images_mechanismside_png_texture
        objectName: "images/mechanismside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/mechanismside.png"
    }
    Texture {
        id: images_sightcyl_png_texture
        objectName: "images/sightcyl.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sightcyl.png"
    }
    Texture {
        id: images_world_shoulder_png_texture
        objectName: "images/world_shoulder.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/world_shoulder.png"
    }
    StudioMaterial {
        id: world_grip_material
        objectName: "world_grip"
        colorMap: images_world_grip_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mechanismside_material
        objectName: "mechanismside"
        colorMap: images_mechanismside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: world_slide_material
        objectName: "world_slide"
        colorMap: images_world_slide_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: string_material
        objectName: "string"
        colorMap: images_string_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sightcyl_material
        objectName: "sightcyl"
        colorMap: images_sightcyl_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: receiverside_material
        objectName: "receiverside"
        colorMap: images_receiverside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bowCHROME_material
        objectName: "bowCHROME"
        colorMap: images_bowCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: world_shoulder_material
        objectName: "world_shoulder"
        colorMap: images_world_shoulder_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: clip_side_material
        objectName: "clip_side"
        colorMap: images_clip_side_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: stock_material
        objectName: "stock"
        colorMap: images_stock_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            line01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 1.19209e-07, -3.27826e-07, -0.00115646, -5.96048e-08, 1, -4.17233e-07, -0.00235178, 4.17233e-07, 3.27826e-07, 1, -1.25349e-09, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_crossbow
        objectName: "w_crossbow"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: body_0
                castsShadows: modelGroup.castsShadows
                objectName: "body_0"
                source: "meshes/body_0_mesh.mesh"
                skin: skin
                materials: [
                    stock_material,
                    world_shoulder_material,
                    sightcyl_material,
                    mechanismside_material,
                    world_grip_material,
                    world_slide_material,
                    string_material,
                    receiverside_material,
                    bowCHROME_material,
                    clip_side_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: line01
                objectName: "Line01"
                position: Qt.vector3d(2.36129e-05, 0.00235178, -0.00113285)
                rotation: Qt.quaternion(0.707115, -1.26442e-07, 0.707099, 1.26439e-07)
                scale: Qt.vector3d(1, 1, 1)
            }
        }
    }

    // Animations:
    Timeline {
        id: idle_timeline
        objectName: "idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: line01
            property: "position"
            keyframeSource: "animations/line01_position_0.qad"
        }
        KeyframeGroup {
            target: line01
            property: "rotation"
            keyframeSource: "animations/line01_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "idle": idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle_timeline,
    ]
}
