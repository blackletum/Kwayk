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
        id: images_crowbar_png_texture
        objectName: "images/crowbar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crowbar.png"
    }
    StudioMaterial {
        id: crowbar_material
        objectName: "crowbar"
        colorMap: images_crowbar_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            box01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.00792592, 1.91352e-10, -0.999969, -0.00525495, -3.28355e-07, -1, -2.6026e-09, 0.0151251, -0.999969, 3.28369e-07, -0.00792592, 0.143832, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_crowbar
        objectName: "w_crowbar"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_crowbar_0_mesh.mesh"
                skin: skin
                materials: [
                    crowbar_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box01
                objectName: "Box01"
                position: Qt.vector3d(-0.00410458, 0.0151251, -0.143846)
                rotation: Qt.quaternion(2.23519e-08, -0.00396297, 2.08618e-07, 0.999992)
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
            target: box01
            property: "position"
            keyframeSource: "animations/box01_position_0.qad"
        }
        KeyframeGroup {
            target: box01
            property: "rotation"
            keyframeSource: "animations/box01_rotation_0.qad"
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
