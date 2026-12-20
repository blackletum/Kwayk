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
        id: images_rocket_png_texture
        objectName: "images/rocket.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocket.png"
    }
    Texture {
        id: images_rocketmotor_png_texture
        objectName: "images/rocketmotor.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketmotor.png"
    }
    StudioMaterial {
        id: rocket_material
        objectName: "rocket"
        colorMap: images_rocket_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: rocketmotor_material
        objectName: "rocketmotor"
        colorMap: images_rocketmotor_png_texture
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
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0, -5.96048e-08, 1, 4.17233e-07, 0, 4.17233e-07, 3.27826e-07, -1, 0, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: rpgrocket
        objectName: "rpgrocket"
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
                    rocket_material,
                    rocketmotor_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: line01
                objectName: "Line01"
                rotation: Qt.quaternion(0.707107, -1.26441e-07, -0.707107, -1.26441e-07)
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
