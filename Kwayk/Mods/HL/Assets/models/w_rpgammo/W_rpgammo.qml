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
        id: images_ammocan_png_texture
        objectName: "images/ammocan.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammocan.png"
    }
    Texture {
        id: images_ammocantop_png_texture
        objectName: "images/ammocantop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammocantop.png"
    }
    Texture {
        id: images_rocket_png_texture
        objectName: "images/rocket.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocket.png"
    }
    StudioMaterial {
        id: ammocan_material
        objectName: "ammocan"
        colorMap: images_ammocan_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: ammocantop_material
        objectName: "ammocantop"
        colorMap: images_ammocantop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: rocket_material
        objectName: "rocket"
        colorMap: images_rocket_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            cylinder01,
            cylinder03
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(-0.207807, -7.45058e-09, -0.97817, -0.0141255, -0.635596, 0.760121, 0.135029, 0.0200237, 0.743528, 0.649781, -0.157959, -0.0890207, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_rpgammo
        objectName: "w_rpgammo"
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
                    ammocan_material,
                    ammocantop_material,
                    rocket_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: cylinder01
                objectName: "Cylinder01"
                rotation: Qt.quaternion(2.10734e-08, -2.10734e-08, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
            }
            Node {
                id: cylinder03
                objectName: "Cylinder03"
                position: Qt.vector3d(-0.0305457, 0.0426235, -0.0759745)
                rotation: Qt.quaternion(-0.0980102, 0.0361823, 0.932982, 0.344427)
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
            target: cylinder03
            property: "position"
            keyframeSource: "animations/cylinder03_position_0.qad"
        }
        KeyframeGroup {
            target: cylinder03
            property: "rotation"
            keyframeSource: "animations/cylinder03_rotation_0.qad"
        }
        KeyframeGroup {
            target: cylinder01
            property: "position"
            keyframeSource: "animations/cylinder01_position_0.qad"
        }
        KeyframeGroup {
            target: cylinder01
            property: "rotation"
            keyframeSource: "animations/cylinder01_rotation_0.qad"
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
