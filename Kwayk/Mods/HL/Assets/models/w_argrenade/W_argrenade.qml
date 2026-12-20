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
        id: images_Side1_png_texture
        objectName: "images/Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Side1.png"
    }
    Texture {
        id: images_Tip1_png_texture
        objectName: "images/Tip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tip1.png"
    }
    StudioMaterial {
        id: side1_material
        objectName: "Side1"
        colorMap: images_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tip1_material
        objectName: "Tip1"
        colorMap: images_Tip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            ngon02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(8.92628e-09, 1, -3.81552e-07, -0.0213364, -0.642787, 2.85374e-07, 0.766045, 0.0369066, 0.766045, 2.39457e-07, 0.642787, -0.0048178, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_argrenade
        objectName: "w_argrenade"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_0_mesh.mesh"
                skin: skin
                materials: [
                    side1_material,
                    tip1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: ngon02
                objectName: "NGON02"
                position: Qt.vector3d(-0.025166, 0.0213364, -0.027402)
                rotation: Qt.quaternion(0.241845, 0.664463, 0.664463, 0.241845)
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
            target: ngon02
            property: "position"
            keyframeSource: "animations/ngon02_position_0.qad"
        }
        KeyframeGroup {
            target: ngon02
            property: "rotation"
            keyframeSource: "animations/ngon02_rotation_0.qad"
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
