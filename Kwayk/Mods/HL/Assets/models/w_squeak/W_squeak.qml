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
        id: images_SQK_Side1_png_texture
        objectName: "images/SQK_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SQK_Side1.png"
    }
    Texture {
        id: images_SQK_Eye1_png_texture
        objectName: "images/SQK_Eye1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SQK_Eye1.png"
    }
    StudioMaterial {
        id: sqk_Side1_material
        objectName: "SQK_Side1"
        colorMap: images_SQK_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sqk_Eye1_material
        objectName: "SQK_Eye1"
        colorMap: images_SQK_Eye1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_Spine,
            bip01_Neck,
            bip01_Head,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-0.51941, -0.291684, -0.803202, -0.016762, 0.0054944, 0.93878, -0.344473, -0.0450883, 0.854508, -0.183336, -0.486009, 0.0135265, 0, 0, 0, 1),
            Qt.matrix4x4(-0.448283, -0.73295, -0.51169, -0.00965258, -0.26241, 0.655112, -0.708498, -0.0583618, 0.854508, -0.183336, -0.486009, 0.0135265, 0, 0, 0, 1),
            Qt.matrix4x4(-0.519404, -0.291685, 0.803206, -0.0180216, 0.00549699, 0.93878, 0.344473, -0.0456285, -0.854511, 0.183336, -0.486003, -0.0127644, 0, 0, 0, 1),
            Qt.matrix4x4(-0.44828, -0.73295, 0.511692, -0.010455, -0.262404, 0.655112, 0.7085, -0.0594729, -0.854511, 0.183336, -0.486003, -0.0127644, 0, 0, 0, 1),
            Qt.matrix4x4(0.999848, 0.0174431, -3.22685e-06, 0.033284, 0.0174431, -0.999848, 3.59078e-06, 0.0638339, -3.19218e-06, -3.65669e-06, -1, 0.000784264, 0, 0, 0, 1),
            Qt.matrix4x4(0.999848, 0.0174431, -3.22685e-06, -0.0382576, 0.0174431, -0.999848, 3.59078e-06, 0.0638376, -3.19218e-06, -3.65669e-06, -1, 0.000784264, 0, 0, 0, 1),
            Qt.matrix4x4(0.999419, -0.0340854, -3.0376e-06, -0.0394982, -0.0340854, -0.999419, 3.75224e-06, 0.0659598, -3.19218e-06, -3.65669e-06, -1, 0.000784264, 0, 0, 0, 1),
            Qt.matrix4x4(0.362911, -0.182082, -0.913861, -0.0141428, -0.207416, 0.940333, -0.269725, -0.03664, 0.908446, 0.287435, 0.30349, -0.0191909, 0, 0, 0, 1),
            Qt.matrix4x4(0.406121, -0.778806, -0.478046, -9.49567e-05, 0.0989527, 0.557533, -0.824236, -0.0505541, 0.908446, 0.287435, 0.30349, -0.0191909, 0, 0, 0, 1),
            Qt.matrix4x4(0.351655, -0.255099, 0.900702, -0.0167827, -0.205294, 0.917718, 0.34007, -0.0389288, -0.913342, -0.304495, 0.27035, 0.0197035, 0, 0, 0, 1),
            Qt.matrix4x4(0.400155, -0.794091, 0.457487, -0.00279303, 0.0753795, 0.526024, 0.847122, -0.0539607, -0.913342, -0.304495, 0.27035, 0.0197035, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_squeak
        objectName: "w_squeak"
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
                    sqk_Side1_material,
                    sqk_Eye1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.000764835, 0.0543219, 0.0183961)
                rotation: Qt.quaternion(-0.0643715, -0.704168, 0.704171, -0.0644021)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(0.0185332, 0, 0.00063209)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-3.1665e-08, 2.6077e-08, 0.0232051)
                        rotation: Qt.quaternion(0.220159, 0.171503, 0.0471213, 0.959112)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.0215305, -3.72529e-09, -9.31323e-10)
                            rotation: Qt.quaternion(0.968737, -3.84551e-09, -3.84551e-09, -0.248089)
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(2.98023e-08, -2.6077e-08, -0.0232051)
                        rotation: Qt.quaternion(-0.0985102, 0.807502, -0.0260728, -0.580997)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.0215305, -3.72529e-09, -1.86265e-09)
                            rotation: Qt.quaternion(0.931637, 7.9973e-09, -1.59946e-08, -0.363391)
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(-0.0151621, -0.0228214, 7.00238e-08)
                        rotation: Qt.quaternion(0.999668, -2.51205e-06, -4.35421e-07, -0.0257656)
                        Node {
                            id: bip01_Neck
                            objectName: "Bip01 Neck"
                            position: Qt.vector3d(0.0715416, -3.65824e-06, -5.82077e-11)
                            rotation: Qt.quaternion(0.981646, 4.6325e-13, 9.26499e-13, 0.19071)
                            Node {
                                id: bip01_Head
                                objectName: "Bip01 Head"
                                position: Qt.vector3d(0.004586, 7.45058e-09, 5.82077e-11)
                                rotation: Qt.quaternion(0.990224, -6.88855e-13, 9.18474e-13, -0.139488)
                            }
                            Node {
                                id: bip01_L_Arm
                                objectName: "Bip01 L Arm"
                                position: Qt.vector3d(-0.00882624, 0.0323328, 0.00608123)
                                rotation: Qt.quaternion(0.147946, 0.621315, -0.120967, 0.759899)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Arm1
                                    objectName: "Bip01 L Arm1"
                                    position: Qt.vector3d(0.0119236, -1.86265e-09, 0)
                                    rotation: Qt.quaternion(0.792559, -0.108351, -0.578821, -0.158357)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_L_Arm2
                                        objectName: "Bip01 L Arm2"
                                        position: Qt.vector3d(0.0206887, -3.72529e-09, -1.5134e-09)
                                        rotation: Qt.quaternion(0.980901, 3.3231e-09, -1.51913e-08, -0.194507)
                                    }
                                }
                            }
                            Node {
                                id: bip01_R_Arm
                                objectName: "Bip01 R Arm"
                                position: Qt.vector3d(-0.00796459, 0.0319485, -0.0105579)
                                rotation: Qt.quaternion(0.147947, -0.621316, 0.120964, 0.759899)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_R_Arm1
                                    objectName: "Bip01 R Arm1"
                                    position: Qt.vector3d(0.0119236, 0, 1.86265e-09)
                                    rotation: Qt.quaternion(0.994348, -0.0622296, 0.0127049, 0.0850721)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Arm2
                                        objectName: "Bip01 R Arm2"
                                        position: Qt.vector3d(0.0206887, 1.86265e-09, -9.31323e-10)
                                        rotation: Qt.quaternion(0.818385, -5.69e-09, -1.3656e-08, -0.57467)
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: idle_timeline
        objectName: "idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 938
        currentFrame: 0
        KeyframeGroup {
            target: bip01_R_Arm2
            property: "position"
            keyframeSource: "animations/bip01_R_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm2
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm1
            property: "position"
            keyframeSource: "animations/bip01_R_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01
            property: "position"
            keyframeSource: "animations/bip01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01
            property: "rotation"
            keyframeSource: "animations/bip01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Leg
            property: "position"
            keyframeSource: "animations/bip01_L_Leg_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Leg
            property: "rotation"
            keyframeSource: "animations/bip01_L_Leg_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Pelvis
            property: "position"
            keyframeSource: "animations/bip01_Pelvis_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Pelvis
            property: "rotation"
            keyframeSource: "animations/bip01_Pelvis_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Leg1
            property: "position"
            keyframeSource: "animations/bip01_L_Leg1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Leg1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Leg1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Leg
            property: "position"
            keyframeSource: "animations/bip01_R_Leg_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Leg
            property: "rotation"
            keyframeSource: "animations/bip01_R_Leg_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Leg1
            property: "position"
            keyframeSource: "animations/bip01_R_Leg1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Leg1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Leg1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine
            property: "position"
            keyframeSource: "animations/bip01_Spine_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine
            property: "rotation"
            keyframeSource: "animations/bip01_Spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Neck
            property: "position"
            keyframeSource: "animations/bip01_Neck_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Neck
            property: "rotation"
            keyframeSource: "animations/bip01_Neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Head
            property: "position"
            keyframeSource: "animations/bip01_Head_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Head
            property: "rotation"
            keyframeSource: "animations/bip01_Head_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm
            property: "position"
            keyframeSource: "animations/bip01_L_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm
            property: "rotation"
            keyframeSource: "animations/bip01_L_Arm_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm1
            property: "position"
            keyframeSource: "animations/bip01_L_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Arm1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm2
            property: "position"
            keyframeSource: "animations/bip01_L_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm2
            property: "rotation"
            keyframeSource: "animations/bip01_L_Arm2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm
            property: "position"
            keyframeSource: "animations/bip01_R_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm_rotation_0.qad"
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
