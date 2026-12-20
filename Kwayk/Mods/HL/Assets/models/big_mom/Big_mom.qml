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
        id: images_sid1_png_texture
        objectName: "images/sid1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sid1.png"
    }
    Texture {
        id: images_leg1_png_texture
        objectName: "images/leg1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/leg1.png"
    }
    Texture {
        id: images_top1_png_texture
        objectName: "images/top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/top1.png"
    }
    Texture {
        id: images_crown_png_texture
        objectName: "images/crown.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crown.png"
    }
    Texture {
        id: images_crown2_png_texture
        objectName: "images/crown2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crown2.png"
    }
    Texture {
        id: images_bottom_png_texture
        objectName: "images/bottom.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bottom.png"
    }
    StudioMaterial {
        id: sid1_material
        objectName: "sid1"
        colorMap: images_sid1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: leg1_material
        objectName: "leg1"
        colorMap: images_leg1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: top1_material
        objectName: "top1"
        colorMap: images_top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: crown_material
        objectName: "crown"
        colorMap: images_crown_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: crown2_material
        objectName: "crown2"
        colorMap: images_crown2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bottom_material
        objectName: "bottom"
        colorMap: images_bottom_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_L_Leg,
            bip01_R_Leg,
            bip01_Spine,
            bip01_L_Arm1,
            bip01_R_Arm1,
            bone01,
            bone02,
            bone03,
            bone04,
            bone23,
            bone29,
            bone20,
            bone26,
            bone32,
            bone08,
            bone35,
            bone11,
            bip01_L_Leg1,
            bip01_R_Leg1,
            bip01_L_Arm2,
            bip01_R_Arm2,
            bone05
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-0.351648, -0.884209, -0.307439, 0.926792, -0.732825, 0.464364, -0.497327, -1.32653, 0.582505, 0.0504142, -0.811263, -0.214055, 0, 0, 0, 1),
            Qt.matrix4x4(-0.351648, -0.884208, 0.307441, 0.928411, -0.732823, 0.464365, 0.497328, -1.32391, -0.582507, -0.0504158, -0.811261, 0.209782, 0, 0, 0, 1),
            Qt.matrix4x4(1, 5.96087e-08, -1.47359e-06, 0.726764, 2.98081e-08, -1, 4e-06, 1.50444, -1.44379e-06, -4e-06, -1, -0.00262939, 0, 0, 0, 1),
            Qt.matrix4x4(0.415813, -0.840409, -0.347581, 0.831716, 0.631183, 0.541833, -0.555, -1.35201, 0.654758, 0.011389, 0.755752, 0.0561576, 0, 0, 0, 1),
            Qt.matrix4x4(0.415813, -0.840408, 0.347582, 0.794349, 0.631185, 0.541834, 0.554997, -1.40308, -0.654756, -0.0113868, 0.755755, -0.126562, 0, 0, 0, 1),
            Qt.matrix4x4(-1.08616e-06, -4e-06, -1, -0.00500224, -4.19223e-07, 1, -4e-06, -1.51518, 1, 4.49025e-07, -1.11597e-06, -6.26339e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1.08616e-06, -4e-06, -1, 0.00345579, -4.19223e-07, 1, -4e-06, -1.19073, 1, 4.49025e-07, -1.11597e-06, -7.06338e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1.08616e-06, -4e-06, -1, 0.00345579, -4.19223e-07, 1, -4e-06, -0.871453, 1, 4.49025e-07, -1.11597e-06, -7.46339e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1.08616e-06, -4e-06, -1, 0.00345579, -4.19223e-07, 1, -4e-06, -0.57842, 1, 4.49025e-07, -1.11597e-06, -7.76339e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1.08616e-06, -4e-06, -1, -0.0734779, -4.19223e-07, 1, -4e-06, -0.601976, 1, 4.49025e-07, -1.11597e-06, -5.46339e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -4.49026e-07, 7.58339e-07, 0.0811113, -4.19223e-07, 1, -4e-06, -0.608654, -7.28535e-07, -4e-06, -1, 6.0013e-06, 0, 0, 0, 1),
            Qt.matrix4x4(-1.08616e-06, -4e-06, -1, 0.0608936, -4.19223e-07, 1, -4e-06, -0.59449, 1, 4.49025e-07, -1.11597e-06, -9.46339e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -4.49026e-07, 7.58339e-07, -0.080915, -4.19223e-07, 1, -4e-06, -0.600521, -7.28535e-07, -4e-06, -1, 5.58879e-06, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -4.49026e-07, 7.58339e-07, 0.099784, -4.19223e-07, 1, -4e-06, -0.852658, -7.28535e-07, -4e-06, -1, 6.05471e-06, 0, 0, 0, 1),
            Qt.matrix4x4(-1.08616e-06, -4e-06, -1, 0.0725529, -4.19223e-07, 1, -4e-06, -0.868768, 1, 4.49025e-07, -1.11597e-06, -9.46339e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -4.49026e-07, 7.58339e-07, -0.0664226, -4.19223e-07, 1, -4e-06, -0.85537, -7.28535e-07, -4e-06, -1, 5.62386e-06, 0, 0, 0, 1),
            Qt.matrix4x4(-1.08616e-06, -4e-06, -1, -0.0635602, -4.19223e-07, 1, -4e-06, -0.868768, 1, 4.49025e-07, -1.11597e-06, -5.46339e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-0.199049, -0.958838, -0.202507, 0.788705, -0.788079, 0.279442, -0.548493, -1.19363, 0.582505, 0.0504142, -0.811263, -0.214055, 0, 0, 0, 1),
            Qt.matrix4x4(-0.199049, -0.958838, 0.202509, 0.789771, -0.788077, 0.279443, 0.548494, -1.19074, -0.582507, -0.0504158, -0.811261, 0.209782, 0, 0, 0, 1),
            Qt.matrix4x4(0.232552, -0.954419, -0.187092, 0.68945, 0.719174, 0.298251, -0.627562, -1.2121, 0.654758, 0.0113891, 0.755752, 0.0561575, 0, 0, 0, 1),
            Qt.matrix4x4(0.232552, -0.954419, 0.187094, 0.667047, 0.719176, 0.298253, 0.62756, -1.27128, -0.654756, -0.0113868, 0.755755, -0.126562, 0, 0, 0, 1),
            Qt.matrix4x4(-1.08616e-06, -4e-06, -1, 0.00345579, -4.19223e-07, 1, -4e-06, -0.368486, 1, 4.49025e-07, -1.11597e-06, -7.96339e-07, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: big_mom
        objectName: "big_mom"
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
                    sid1_material,
                    leg1_material,
                    top1_material,
                    crown_material,
                    crown2_material,
                    bottom_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.00263878, 1.44626, 0.521467)
                rotation: Qt.quaternion(0.500018, -0.500018, 0.499982, 0.499982)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-7.15256e-07, 8.34465e-07, 0.545809)
                        rotation: Qt.quaternion(-0.220357, 0.0966355, 0.291601, 0.925783)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.390947, -1.19209e-07, -2.98023e-08)
                            rotation: Qt.quaternion(0.995004, -7.48799e-09, -3.74399e-09, -0.0998334)
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(7.15256e-07, -7.15256e-07, -0.545809)
                        rotation: Qt.quaternion(-0.220357, -0.0966362, -0.2916, 0.925783)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.390947, 0, 0)
                            rotation: Qt.quaternion(0.995004, 0, 5.61599e-09, -0.0998334)
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0581772, -0.205242, 6.19795e-07)
                        rotation: Qt.quaternion(0.707107, -1.76777e-06, -1.06066e-06, 0.707107)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Neck
                            objectName: "Bip01 Neck"
                            position: Qt.vector3d(1.23284, -6.49691e-05, 0)
                            rotation: Qt.quaternion(0.999888, 1.07399e-13, 1.81919e-12, 0.0149994)
                            Node {
                                id: bip01_L_Arm
                                objectName: "Bip01 L Arm"
                                position: Qt.vector3d(-0.207736, 0.00629818, 0.331547)
                                rotation: Qt.quaternion(0.192654, 0.899051, 0.0673039, 0.387378)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Arm1
                                    objectName: "Bip01 L Arm1"
                                    position: Qt.vector3d(0.252804, 1.19209e-07, 8.9407e-08)
                                    rotation: Qt.quaternion(0.926489, 0.149227, 0.0213629, -0.344808)
                                    Node {
                                        id: bip01_L_Arm2
                                        objectName: "Bip01 L Arm2"
                                        position: Qt.vector3d(0.490248, 1.19209e-07, 2.23517e-08)
                                        rotation: Qt.quaternion(0.990916, 2.801e-17, -3.75944e-09, -0.13448)
                                        scale: Qt.vector3d(1, 1, 1)
                                    }
                                }
                            }
                            Node {
                                id: bip01_R_Arm
                                objectName: "Bip01 R Arm"
                                position: Qt.vector3d(-0.196128, 0.00698078, -0.423315)
                                rotation: Qt.quaternion(-0.19083, 0.888608, 0.0723228, -0.410768)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_R_Arm1
                                    objectName: "Bip01 R Arm1"
                                    position: Qt.vector3d(0.252805, -1.19209e-07, -2.98023e-08)
                                    rotation: Qt.quaternion(0.926731, -0.158197, 0.00288491, -0.340786)
                                    Node {
                                        id: bip01_R_Arm2
                                        objectName: "Bip01 R Arm2"
                                        position: Qt.vector3d(0.490248, -1.19209e-07, -2.98023e-08)
                                        rotation: Qt.quaternion(0.990916, 1.50378e-08, -3.75944e-09, -0.13448)
                                    }
                                }
                            }
                        }
                        Node {
                            id: bone01
                            objectName: "Bone01"
                            position: Qt.vector3d(0.726764, -0.0107427, 0.00237285)
                            rotation: Qt.quaternion(1.37679e-07, 0.707107, -1.37679e-07, 0.707107)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bone02
                                objectName: "Bone02"
                                position: Qt.vector3d(-0.00845803, -0.324455, 8.00028e-08)
                                rotation: Qt.quaternion(1, 7.10543e-15, -1.81899e-12, -3.95387e-14)
                                Node {
                                    id: bone03
                                    objectName: "Bone03"
                                    position: Qt.vector3d(4.65661e-10, -0.319275, 3.99959e-08)
                                    rotation: Qt.quaternion(1, 7.10543e-15, -1.81899e-12, -3.95387e-14)
                                    Node {
                                        id: bone04
                                        objectName: "Bone04"
                                        position: Qt.vector3d(4.65661e-10, -0.293033, 2.99988e-08)
                                        rotation: Qt.quaternion(1, 7.10543e-15, -1.81899e-12, -3.95387e-14)
                                        Node {
                                            id: bone05
                                            objectName: "Bone05"
                                            position: Qt.vector3d(2.32831e-10, -0.209934, 2.00016e-08)
                                            rotation: Qt.quaternion(1, 7.10543e-15, -1.81899e-12, -3.95387e-14)
                                        }
                                        Node {
                                            id: bone23
                                            objectName: "Bone23"
                                            position: Qt.vector3d(0.0769337, 0.0235562, -2.3e-07)
                                            rotation: Qt.quaternion(1, 7.10543e-15, -1.81899e-12, -3.95387e-14)
                                        }
                                        Node {
                                            id: bone28
                                            objectName: "Bone28"
                                            position: Qt.vector3d(0.00344976, 0.0302343, 0.0811105)
                                            rotation: Qt.quaternion(0.707107, -1.11881e-13, 0.707107, -3.98926e-14)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone29
                                                objectName: "Bone29"
                                            }
                                        }
                                        Node {
                                            id: bone20
                                            objectName: "Bone20"
                                            position: Qt.vector3d(-0.0574378, 0.0160704, 1.69999e-07)
                                            rotation: Qt.quaternion(1, 7.10543e-15, -1.81899e-12, -3.95387e-14)
                                        }
                                        Node {
                                            id: bone26
                                            objectName: "Bone26"
                                            position: Qt.vector3d(0.00345023, 0.0221009, -0.0809158)
                                            rotation: Qt.quaternion(0.707107, -1.11881e-13, 0.707107, -3.98926e-14)
                                            scale: Qt.vector3d(1, 1, 1)
                                        }
                                    }
                                    Node {
                                        id: bone32
                                        objectName: "Bone32"
                                        position: Qt.vector3d(0.0034497, -0.0187947, 0.0997832)
                                        rotation: Qt.quaternion(0.707107, -1.11881e-13, 0.707107, -3.98926e-14)
                                        scale: Qt.vector3d(1, 1, 1)
                                    }
                                    Node {
                                        id: bone07
                                        objectName: "Bone07"
                                        position: Qt.vector3d(-0.0690971, -0.00268555, 1.99998e-07)
                                        rotation: Qt.quaternion(1, 7.10543e-15, -1.81899e-12, -3.95387e-14)
                                        Node {
                                            id: bone08
                                            objectName: "Bone08"
                                        }
                                    }
                                    Node {
                                        id: bone34
                                        objectName: "Bone34"
                                        position: Qt.vector3d(0.00345019, -0.0160836, -0.0664233)
                                        rotation: Qt.quaternion(0.707107, -1.11881e-13, 0.707107, -3.98926e-14)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone35
                                            objectName: "Bone35"
                                        }
                                    }
                                    Node {
                                        id: bone11
                                        objectName: "Bone11"
                                        position: Qt.vector3d(0.067016, -0.00268561, -2.00002e-07)
                                        rotation: Qt.quaternion(1, 7.10543e-15, -1.81899e-12, -3.95387e-14)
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
        id: idle1_timeline
        objectName: "idle1"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2000
        currentFrame: 0
        KeyframeGroup {
            target: bone11
            property: "position"
            keyframeSource: "animations/bone11_position_0.qad"
        }
        KeyframeGroup {
            target: bone11
            property: "rotation"
            keyframeSource: "animations/bone11_rotation_0.qad"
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
            target: bip01_R_Arm
            property: "position"
            keyframeSource: "animations/bip01_R_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm_rotation_0.qad"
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
            target: bone01
            property: "position"
            keyframeSource: "animations/bone01_position_0.qad"
        }
        KeyframeGroup {
            target: bone01
            property: "rotation"
            keyframeSource: "animations/bone01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone02
            property: "position"
            keyframeSource: "animations/bone02_position_0.qad"
        }
        KeyframeGroup {
            target: bone02
            property: "rotation"
            keyframeSource: "animations/bone02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone03
            property: "position"
            keyframeSource: "animations/bone03_position_0.qad"
        }
        KeyframeGroup {
            target: bone03
            property: "rotation"
            keyframeSource: "animations/bone03_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone04
            property: "position"
            keyframeSource: "animations/bone04_position_0.qad"
        }
        KeyframeGroup {
            target: bone04
            property: "rotation"
            keyframeSource: "animations/bone04_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone05
            property: "position"
            keyframeSource: "animations/bone05_position_0.qad"
        }
        KeyframeGroup {
            target: bone05
            property: "rotation"
            keyframeSource: "animations/bone05_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone23
            property: "position"
            keyframeSource: "animations/bone23_position_0.qad"
        }
        KeyframeGroup {
            target: bone23
            property: "rotation"
            keyframeSource: "animations/bone23_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone28
            property: "position"
            keyframeSource: "animations/bone28_position_0.qad"
        }
        KeyframeGroup {
            target: bone28
            property: "rotation"
            keyframeSource: "animations/bone28_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone29
            property: "position"
            keyframeSource: "animations/bone29_position_0.qad"
        }
        KeyframeGroup {
            target: bone29
            property: "rotation"
            keyframeSource: "animations/bone29_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone20
            property: "position"
            keyframeSource: "animations/bone20_position_0.qad"
        }
        KeyframeGroup {
            target: bone20
            property: "rotation"
            keyframeSource: "animations/bone20_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone26
            property: "position"
            keyframeSource: "animations/bone26_position_0.qad"
        }
        KeyframeGroup {
            target: bone26
            property: "rotation"
            keyframeSource: "animations/bone26_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone32
            property: "position"
            keyframeSource: "animations/bone32_position_0.qad"
        }
        KeyframeGroup {
            target: bone32
            property: "rotation"
            keyframeSource: "animations/bone32_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone07
            property: "position"
            keyframeSource: "animations/bone07_position_0.qad"
        }
        KeyframeGroup {
            target: bone07
            property: "rotation"
            keyframeSource: "animations/bone07_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone08
            property: "position"
            keyframeSource: "animations/bone08_position_0.qad"
        }
        KeyframeGroup {
            target: bone08
            property: "rotation"
            keyframeSource: "animations/bone08_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone34
            property: "position"
            keyframeSource: "animations/bone34_position_0.qad"
        }
        KeyframeGroup {
            target: bone34
            property: "rotation"
            keyframeSource: "animations/bone34_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone35
            property: "position"
            keyframeSource: "animations/bone35_position_0.qad"
        }
        KeyframeGroup {
            target: bone35
            property: "rotation"
            keyframeSource: "animations/bone35_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "idle1": idle1_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle1_timeline,
    ]
}
