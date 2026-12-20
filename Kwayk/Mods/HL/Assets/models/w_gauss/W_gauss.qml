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
        id: images_body_side_png_texture
        objectName: "images/body_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/body_side.png"
    }
    Texture {
        id: images_body_rear_png_texture
        objectName: "images/body_rear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/body_rear.png"
    }
    Texture {
        id: images_stock_png_texture
        objectName: "images/stock.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stock.png"
    }
    Texture {
        id: images_rubbertube_png_texture
        objectName: "images/rubbertube.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rubbertube.png"
    }
    Texture {
        id: images_barrelCHROME_png_texture
        objectName: "images/barrelCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrelCHROME.png"
    }
    Texture {
        id: images_bottle_png_texture
        objectName: "images/bottle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bottle.png"
    }
    StudioMaterial {
        id: body_side_material
        objectName: "body_side"
        colorMap: images_body_side_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: body_rear_material
        objectName: "body_rear"
        colorMap: images_body_rear_png_texture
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
    StudioMaterial {
        id: rubbertube_material
        objectName: "rubbertube"
        colorMap: images_rubbertube_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: barrelCHROME_material
        objectName: "barrelCHROME"
        colorMap: images_barrelCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: bottle_material
        objectName: "bottle"
        colorMap: images_bottle_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            box02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 1.19209e-07, -3.27826e-07, 0.0795711, -5.96048e-08, 1, -4.17233e-07, -0.0533972, 4.17233e-07, 3.27826e-07, 1, 0.0076483, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_gauss
        objectName: "w_gauss"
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
                    body_side_material,
                    body_rear_material,
                    stock_material,
                    rubbertube_material,
                    barrelCHROME_material,
                    bottle_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box02
                objectName: "Box02"
                position: Qt.vector3d(-0.00765481, 0.0533972, 0.0795419)
                rotation: Qt.quaternion(0.707107, -1.26441e-07, 0.707107, 1.26441e-07)
                scale: Qt.vector3d(1, 1, 1)
            }
        }
    }

    // Animations:
    Timeline {
        id: stayput_timeline
        objectName: "stayput"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: box02
            property: "position"
            keyframeSource: "animations/box02_position_0.qad"
        }
        KeyframeGroup {
            target: box02
            property: "rotation"
            keyframeSource: "animations/box02_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "stayput": stayput_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        stayput_timeline,
    ]
}
