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
    readonly property alias leftEngine: elbowL
    readonly property alias rightEngine: elbow

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_osprey_overall1_png_texture
        objectName: "images/osprey_overall1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/osprey_overall1.png"
    }
    Texture {
        id: images_osprey_overall2_png_texture
        objectName: "images/osprey_overall2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/osprey_overall2.png"
    }
    StudioMaterial {
        id: osprey_overall1_material
        objectName: "osprey_overall1"
        colorMap: images_osprey_overall1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: osprey_overall2_material
        objectName: "osprey_overall2"
        colorMap: images_osprey_overall2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            osprey,
            engineR,
            engineL,
            propR,
            propL
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-3.89414e-07, 0, 1, -0.0150196, 1, 0, 3.89414e-07, 1.03281, 0, 1, 0, 0.0520637, 0, 0, 0, 1),
            Qt.matrix4x4(-3.00007e-07, -2.08616e-07, 1, 3.45062, 1, 2.08616e-07, 4.78821e-07, -0.23766, -3.57628e-07, 1, 3.57628e-07, -0.248832, 0, 0, 0, 1),
            Qt.matrix4x4(-3.00007e-07, -2.08616e-07, 1, -3.45062, 1, 2.08616e-07, 4.78821e-07, -0.237661, -3.57628e-07, 1, 3.57628e-07, -0.248835, 0, 0, 0, 1),
            Qt.matrix4x4(-3.00007e-07, -2.68221e-07, 1, 3.43508, 1, -7.74861e-07, 4.78821e-07, 0.516543, 6.55651e-07, 1, 4.17233e-07, -1.3815, 0, 0, 0, 1),
            Qt.matrix4x4(-3.00007e-07, -2.68221e-07, 1, -3.41626, 1, -7.74861e-07, 4.78821e-07, 0.514856, 6.55651e-07, 1, 4.17233e-07, -1.3815, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: osprey_model
        objectName: "osprey_model"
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
                    osprey_overall1_material,
                    osprey_overall2_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: osprey
                objectName: "Osprey"
                position: Qt.vector3d(0.0149909, -0.0520637, 1.03278)
                rotation: Qt.quaternion(0.707107, -0.707107, -1.68587e-07, -1.68587e-07)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: elbow
                    objectName: "Elbow"
                    position: Qt.vector3d(-3.44086, 1.25896, 0.272064)
                    rotation: Qt.quaternion(0.5, 0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: spinner
                        objectName: "spinner"
                        position: Qt.vector3d(0.10256, 0.98, 2.38419e-07)
                        rotation: Qt.quaternion(1, 6.66134e-15, 3.55271e-15, -8.88178e-16)
                        Node {
                            id: propR
                            objectName: "PropR"
                            position: Qt.vector3d(0.637866, 0.181502, -0.0136545)
                            rotation: Qt.quaternion(-0.5, 0.5, -0.5, -0.5)
                        }
                    }
                    Node {
                        id: engineR
                        objectName: "EngineR"
                        position: Qt.vector3d(-0.0115106, 0.0288334, 0.0247777)
                        rotation: Qt.quaternion(0.5, -0.5, 0.5, 0.5)
                        scale: Qt.vector3d(1, 1, 1)
                    }
                }
                Node {
                    id: elbowL
                    objectName: "ElbowL"
                    position: Qt.vector3d(3.41082, 1.25897, 0.272064)
                    rotation: Qt.quaternion(0.5, 0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: spinnerL
                        objectName: "SpinnerL"
                        position: Qt.vector3d(0.102565, 0.98, -3.09944e-06)
                        rotation: Qt.quaternion(1, 6.66134e-15, 3.55271e-15, -8.88178e-16)
                        Node {
                            id: propL
                            objectName: "PropL"
                            position: Qt.vector3d(0.637899, 0.181502, 0.00997329)
                            rotation: Qt.quaternion(-0.5, 0.5, -0.5, -0.5)
                        }
                    }
                    Node {
                        id: engineL
                        objectName: "EngineL"
                        position: Qt.vector3d(-0.0117793, 0.0288333, -0.0547843)
                        rotation: Qt.quaternion(0.5, -0.5, 0.5, 0.5)
                        scale: Qt.vector3d(1, 1, 1)
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: rotor_timeline
        objectName: "rotor"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 589
        currentFrame: 0
        KeyframeGroup {
            target: engineL
            property: "position"
            keyframeSource: "animations/engineL_position_0.qad"
        }
        KeyframeGroup {
            target: engineL
            property: "rotation"
            keyframeSource: "animations/engineL_rotation_0.qad"
        }
        KeyframeGroup {
            target: propL
            property: "position"
            keyframeSource: "animations/propL_position_0.qad"
        }
        KeyframeGroup {
            target: propL
            property: "rotation"
            keyframeSource: "animations/propL_rotation_0.qad"
        }
        KeyframeGroup {
            target: spinnerL
            property: "position"
            keyframeSource: "animations/spinnerL_position_0.qad"
        }
        KeyframeGroup {
            target: spinnerL
            property: "rotation"
            keyframeSource: "animations/spinnerL_rotation_0.qad"
        }
        KeyframeGroup {
            target: elbowL
            property: "position"
            keyframeSource: "animations/elbowL_position_0.qad"
        }
        KeyframeGroup {
            target: elbowL
            property: "rotation"
            keyframeSource: "animations/elbowL_rotation_0.qad"
        }
        KeyframeGroup {
            target: engineR
            property: "position"
            keyframeSource: "animations/engineR_position_0.qad"
        }
        KeyframeGroup {
            target: engineR
            property: "rotation"
            keyframeSource: "animations/engineR_rotation_0.qad"
        }
        KeyframeGroup {
            target: propR
            property: "position"
            keyframeSource: "animations/propR_position_0.qad"
        }
        KeyframeGroup {
            target: propR
            property: "rotation"
            keyframeSource: "animations/propR_rotation_0.qad"
        }
        KeyframeGroup {
            target: spinner
            property: "position"
            keyframeSource: "animations/spinner_position_0.qad"
        }
        KeyframeGroup {
            target: spinner
            property: "rotation"
            keyframeSource: "animations/spinner_rotation_0.qad"
        }
        KeyframeGroup {
            target: elbow
            property: "position"
            keyframeSource: "animations/elbow_position_0.qad"
        }
        KeyframeGroup {
            target: elbow
            property: "rotation"
            keyframeSource: "animations/elbow_rotation_0.qad"
        }
        KeyframeGroup {
            target: osprey
            property: "position"
            keyframeSource: "animations/osprey_position_0.qad"
        }
        KeyframeGroup {
            target: osprey
            property: "rotation"
            keyframeSource: "animations/osprey_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "rotor": rotor_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        rotor_timeline,
    ]
}
