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
        id: images_NSQK_Top1_png_texture
        objectName: "images/NSQK_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/NSQK_Top1.png"
    }
    StudioMaterial {
        id: nsqk_Top1_material
        objectName: "NSQK_Top1"
        colorMap: images_NSQK_Top1_png_texture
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
            bip01_Spine1,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-0.607585, -0.394508, -0.68935, -0.0493431, -0.222902, 0.917736, -0.328748, -0.153136, 0.762336, -0.0460846, -0.645539, 0.0221615, 0, 0, 0, 1),
            Qt.matrix4x4(-0.419482, -0.79475, -0.438642, -0.0324383, -0.492827, 0.605185, -0.625198, -0.194175, 0.762335, -0.0460846, -0.645539, 0.0221615, 0, 0, 0, 1),
            Qt.matrix4x4(-0.661041, -0.423081, 0.619699, -0.0581346, -0.27498, 0.905016, 0.324549, -0.162226, -0.698148, 0.0441356, -0.714592, 0.0029071, 0, 0, 0, 1),
            Qt.matrix4x4(-0.464617, -0.787315, 0.405298, -0.0445895, -0.54472, 0.614969, 0.570168, -0.204664, -0.698148, 0.0441357, -0.714592, 0.0029071, 0, 0, 0, 1),
            Qt.matrix4x4(0.999391, -0.0348819, -1.47293e-06, 0.0852184, -0.0348819, -0.999392, 5.03972e-06, 0.129106, -1.61882e-06, -4.98941e-06, -1, 0.0103516, 0, 0, 0, 1),
            Qt.matrix4x4(0.999391, -0.0348819, -1.47293e-06, -0.00691603, -0.0348819, -0.999392, 5.03972e-06, 0.12918, -1.61882e-06, -4.98941e-06, -1, 0.0103516, 0, 0, 0, 1),
            Qt.matrix4x4(0.639142, -0.408886, -0.651391, -0.052311, 0.289886, 0.912575, -0.288399, -0.160677, 0.712365, -0.0045011, 0.701795, -0.00568945, 0, 0, 0, 1),
            Qt.matrix4x4(0.457192, -0.755702, -0.468924, -0.046349, 0.532459, 0.6549, -0.536278, -0.198785, 0.712365, -0.00450109, 0.701795, -0.00568943, 0, 0, 0, 1),
            Qt.matrix4x4(0.641648, -0.400908, 0.653881, -0.0643443, 0.284302, 0.916107, 0.282701, -0.164575, -0.712362, 0.00450498, 0.701797, -0.0108427, 0, 0, 0, 1),
            Qt.matrix4x4(0.428714, -0.788923, 0.440232, -0.0428564, 0.555648, 0.614475, 0.560068, -0.210402, -0.712362, 0.00450499, 0.701797, -0.0108427, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_sqknest
        objectName: "w_sqknest"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_SQKNEST_Template_Biped1_0_mesh.mesh"
                skin: skin
                materials: [
                    nsqk_Top1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.000478029, 0.116703, 0.0721108)
                rotation: Qt.quaternion(0.491202, -0.508645, 0.508646, 0.491202)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-1.19209e-07, 1.19209e-07, 0.0804027)
                        rotation: Qt.quaternion(0.517633, -0.0558353, -0.28793, -0.803763)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.0743726, -1.49012e-08, -7.21775e-09)
                            rotation: Qt.quaternion(0.972547, 7.66089e-09, 2.29827e-08, -0.232705)
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(1.04308e-07, -1.11759e-07, -0.0804027)
                        rotation: Qt.quaternion(-0.458665, -0.407527, -0.343005, 0.711263)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.0743725, 1.49012e-08, 1.85391e-08)
                            rotation: Qt.quaternion(0.67237, 6.60483e-16, 1.10811e-08, -0.740215)
                            scale: Qt.vector3d(1, 1, 1)
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.00991284, -2.98023e-08, 1.49885e-08)
                        rotation: Qt.quaternion(0.707107, -2.12132e-06, -1.41421e-06, 0.707107)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0921344, -7.37384e-05, -2.91038e-11)
                            rotation: Qt.quaternion(0.999391, -0.0348801, 2.39546e-05, 8.36837e-07)
                            Node {
                                id: bip01_Neck
                                objectName: "Bip01 Neck"
                                position: Qt.vector3d(0.0926018, -6.33299e-07, 9.31323e-10)
                                rotation: Qt.quaternion(1, -2.56478e-10, -5.82077e-11, 1.86265e-09)
                                Node {
                                    id: bip01_L_Arm
                                    objectName: "Bip01 L Arm"
                                    position: Qt.vector3d(-0.0126107, 0.00110322, 0.0509539)
                                    rotation: Qt.quaternion(0.000307375, 0.632982, -0.000253117, 0.774167)
                                    Node {
                                        id: bip01_L_Arm1
                                        objectName: "Bip01 L Arm1"
                                        position: Qt.vector3d(0.0365467, -1.49012e-08, -2.23517e-08)
                                        rotation: Qt.quaternion(0.809381, 0.130011, -0.557414, -0.131487)
                                        Node {
                                            id: bip01_L_Arm2
                                            objectName: "Bip01 L Arm2"
                                            position: Qt.vector3d(0.0735719, -1.49012e-08, -1.11759e-08)
                                            rotation: Qt.quaternion(0.990499, -1.50441e-08, 7.52205e-09, -0.137523)
                                        }
                                    }
                                }
                                Node {
                                    id: bip01_R_Arm
                                    objectName: "Bip01 R Arm"
                                    position: Qt.vector3d(-0.0163157, 0.00142748, -0.0500394)
                                    rotation: Qt.quaternion(0.000308943, -0.632982, 0.000250806, 0.774167)
                                    Node {
                                        id: bip01_R_Arm1
                                        objectName: "Bip01 R Arm1"
                                        position: Qt.vector3d(0.0365467, -1.49012e-08, -7.45058e-09)
                                        rotation: Qt.quaternion(0.982161, -0.0516909, 0.148408, -0.103266)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bip01_R_Arm2
                                            objectName: "Bip01 R Arm2"
                                            position: Qt.vector3d(0.0735718, 1.49012e-08, 7.45058e-09)
                                            rotation: Qt.quaternion(0.780757, -2.38569e-09, -9.54277e-09, -0.624835)
                                        }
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
        id: walk_timeline
        objectName: "Walk"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1572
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
            target: bip01_Spine1
            property: "position"
            keyframeSource: "animations/bip01_Spine1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine1
            property: "rotation"
            keyframeSource: "animations/bip01_Spine1_rotation_0.qad"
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
        "Walk": walk_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        walk_timeline,
    ]
}
