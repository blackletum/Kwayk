import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_lowerside_png_texture
        objectName: "images/lowerside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lowerside.png"
    }
    Texture {
        id: images_bottom_png_texture
        objectName: "images/bottom.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bottom.png"
    }
    Texture {
        id: images_front_png_texture
        objectName: "images/front.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/front.png"
    }
    Texture {
        id: images_butt_png_texture
        objectName: "images/butt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/butt.png"
    }
    Texture {
        id: images_transparent_section_png_texture
        objectName: "images/transparent section.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/transparent section.png"
    }
    StudioMaterial {
        id: lowerside_material
        objectName: "lowerside"
        colorMap: images_lowerside_png_texture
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
    StudioMaterial {
        id: front_material
        objectName: "front"
        colorMap: images_front_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: butt_material
        objectName: "butt"
        colorMap: images_butt_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: transparent_section_material
        objectName: "transparent section"
        colorMap: images_transparent_section_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01,
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_L_Toe02,
            bip01_L_Toe12,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_R_Toe02,
            bip01_R_Toe12,
            bip01_Spine,
            bone04,
            bone05,
            bone06,
            bone02,
            bone03,
            bone08
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, -1.19209e-06, 0.0837092, -1.19209e-06, 0, -1, -0.00090688, 0, 1, 0, -0.117735, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.117735, 1, -2.98023e-07, -2.47359e-06, 0.0837092, -2.44379e-06, 3.73035e-13, -1, -0.000906984, 0, 0, 0, 1),
            Qt.matrix4x4(0.0897672, -0.980724, -0.17356, 0.112922, 0.995837, 0.0911508, -1.47708e-06, 0.072629, 0.0158215, -0.172837, 0.984824, 0.0787439, 0, 0, 0, 1),
            Qt.matrix4x4(-0.305698, -0.93862, -0.159817, 0.0220607, 0.951997, -0.29853, -0.0676863, 0.0882171, 0.0158215, -0.172837, 0.984824, 0.0787439, 0, 0, 0, 1),
            Qt.matrix4x4(1, -2.05591e-07, -9.56468e-07, 0.0766718, 2.23749e-07, 1, -1.81794e-06, -0.000403017, 9.27597e-07, 1.80304e-06, 1, 0.0828131, 0, 0, 0, 1),
            Qt.matrix4x4(1, -2.05591e-07, -9.56468e-07, 0.0764457, 2.23749e-07, 1, -1.81794e-06, -0.000403017, 9.27597e-07, 1.80304e-06, 1, 0.0720761, 0, 0, 0, 1),
            Qt.matrix4x4(0.089768, -0.980724, 0.173562, 0.113237, 0.995837, 0.0911512, -1.48267e-06, 0.072629, -0.015819, 0.17284, 0.984823, -0.0769579, 0, 0, 0, 1),
            Qt.matrix4x4(-0.305697, -0.93862, 0.15982, 0.0223506, 0.951997, -0.298529, 0.0676845, 0.0883398, -0.0158189, 0.17284, 0.984823, -0.0769579, 0, 0, 0, 1),
            Qt.matrix4x4(1, 1.4575e-07, -1.77138e-06, 0.0766717, -1.22238e-07, 1, -8.9407e-07, -0.000403081, 1.73878e-06, 8.64269e-07, 1, -0.0809996, 0, 0, 0, 1),
            Qt.matrix4x4(1, 1.4575e-07, -1.77138e-06, 0.0764457, -1.22238e-07, 1, -8.9407e-07, -0.000403082, 1.73878e-06, 8.64269e-07, 1, -0.0702627, 0, 0, 0, 1),
            Qt.matrix4x4(0.798832, -0.601554, 2.40145e-08, 0.140073, -0.601554, -0.798832, 5.488e-06, 0.046959, -3.25234e-06, -4.39844e-06, -1, -0.000906527, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, 0.045652, -1, 5.96059e-07, 2.98455e-06, 0.00577424, 5.36427e-07, 1, -4.62253e-06, -0.0519576, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, 0.0553998, -1, 5.96059e-07, 2.98455e-06, 0.0264722, 5.36427e-07, 1, -4.62253e-06, -0.0519576, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, 0.0598654, -1, 5.96059e-07, 2.98455e-06, 0.0971036, 5.36427e-07, 1, -4.62253e-06, -0.0519576, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, -0.0433234, -1, 5.96059e-07, 2.98455e-06, 0.00448417, 5.36427e-07, 1, -4.62253e-06, -0.052653, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, -0.0528626, -1, 5.96059e-07, 2.98455e-06, 0.0253794, 5.36427e-07, 1, -4.62253e-06, -0.052653, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, -0.0614932, -1, 5.96059e-07, 2.98455e-06, 0.0989667, 5.36427e-07, 1, -4.62253e-06, -0.052653, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: headcrab
        objectName: "headcrab"
        Model {
            id: studio_0
            objectName: "studio_0"
            source: "meshes/studio_0_mesh.mesh"
            skin: skin
            materials: [
                lowerside_material,
                bottom_material,
                front_material,
                butt_material,
                transparent_section_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.000355845, 0.117735, 0.0837052)
                rotation: Qt.quaternion(0.500012, -0.500012, 0.499988, 0.499988)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-8.19564e-08, 9.68575e-08, 0.0570431)
                        rotation: Qt.quaternion(-0.0870201, 0.0454497, 0.995161, 0.00397377)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.0582053, -7.45058e-09, -7.45058e-09)
                            rotation: Qt.quaternion(0.980006, 1.66307e-09, -2.34611e-09, -0.198969)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.0587704, 0, -7.45058e-09)
                                rotation: Qt.quaternion(0.984307, 0.0212095, -0.0844904, 0.153465)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.0050859, 0.0163879, -0.00536845)
                                    rotation: Qt.quaternion(0.707107, 6.1058e-15, -1.23942e-12, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_L_Toe01
                                        objectName: "Bip01 L Toe01"
                                        Node {
                                            id: bip01_L_Toe02
                                            objectName: "Bip01 L Toe02"
                                        }
                                    }
                                }
                                Node {
                                    id: bip01_L_Toe1
                                    objectName: "Bip01 L Toe1"
                                    position: Qt.vector3d(0.0050859, 0.0163879, 0.00536846)
                                    rotation: Qt.quaternion(0.707107, 6.1058e-15, -1.23942e-12, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_L_Toe11
                                        objectName: "Bip01 L Toe11"
                                        Node {
                                            id: bip01_L_Toe12
                                            objectName: "Bip01 L Toe12"
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(8.19564e-08, -5.96046e-08, -0.0570431)
                        rotation: Qt.quaternion(0.0870215, 0.0454498, 0.995161, -0.00397483)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.0582053, 0, 0)
                            rotation: Qt.quaternion(0.980006, 4.75162e-10, -2.5243e-09, -0.198969)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.0587704, 0, 0)
                                rotation: Qt.quaternion(0.984307, -0.0212095, 0.0844903, 0.153465)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_R_Toe0
                                    objectName: "Bip01 R Toe0"
                                    position: Qt.vector3d(0.0050859, 0.0163879, 0.00536844)
                                    rotation: Qt.quaternion(0.707107, 1.3005e-12, 8.25149e-15, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Toe01
                                        objectName: "Bip01 R Toe01"
                                        Node {
                                            id: bip01_R_Toe02
                                            objectName: "Bip01 R Toe02"
                                        }
                                    }
                                }
                                Node {
                                    id: bip01_R_Toe1
                                    objectName: "Bip01 R Toe1"
                                    position: Qt.vector3d(0.0050859, 0.0163879, -0.00536846)
                                    rotation: Qt.quaternion(0.707107, 1.3005e-12, 8.25149e-15, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Toe11
                                        objectName: "Bip01 R Toe11"
                                        Node {
                                            id: bip01_R_Toe12
                                            objectName: "Bip01 R Toe12"
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.00403871, 6.24731e-05, 1.00117e-08)
                        rotation: Qt.quaternion(0.446344, -1.78755e-06, -1.34338e-06, 0.894861)
                        Node {
                            id: bip01_Neck
                            objectName: "Bip01 Neck"
                            position: Qt.vector3d(0.13047, -4.49643e-06, -2.91038e-11)
                            rotation: Qt.quaternion(1, 0, -9.09495e-13, 0)
                            Node {
                                id: bone04
                                objectName: "Bone04"
                                position: Qt.vector3d(-0.0170397, 0.00198453, -0.0465585)
                                rotation: Qt.quaternion(0.632763, 0.315613, -0.632762, 0.315613)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bone05
                                    objectName: "Bone05"
                                    position: Qt.vector3d(-0.00974781, -0.020698, 0)
                                    rotation: Qt.quaternion(1, 1.42109e-14, 2.12518e-13, 0)
                                    Node {
                                        id: bone06
                                        objectName: "Bone06"
                                        position: Qt.vector3d(-0.00446564, -0.0706314, -3.72529e-09)
                                        rotation: Qt.quaternion(1, 1.42109e-14, 2.12518e-13, 0)
                                    }
                                }
                            }
                            Node {
                                id: bone01
                                objectName: "Bone01"
                                position: Qt.vector3d(-0.0184885, 0.00220504, 0.0424169)
                                rotation: Qt.quaternion(0.632763, 0.315613, -0.632762, 0.315613)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bone02
                                    objectName: "Bone02"
                                    Node {
                                        id: bone03
                                        objectName: "Bone03"
                                        position: Qt.vector3d(0.0095391, -0.0208952, 0)
                                        rotation: Qt.quaternion(1, 1.42109e-14, 2.12518e-13, 0)
                                        Node {
                                            id: bone08
                                            objectName: "Bone08"
                                            position: Qt.vector3d(0.00863061, -0.0735873, 0)
                                            rotation: Qt.quaternion(1, 1.42109e-14, 2.12518e-13, 0)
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
        id: idle1_timeline
        objectName: "idle1"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1500
        currentFrame: 0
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
            target: bone06
            property: "position"
            keyframeSource: "animations/bone06_position_0.qad"
        }
        KeyframeGroup {
            target: bone06
            property: "rotation"
            keyframeSource: "animations/bone06_rotation_0.qad"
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
            target: bip01_R_Toe12
            property: "position"
            keyframeSource: "animations/bip01_R_Toe12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe12
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe12_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe11
            property: "position"
            keyframeSource: "animations/bip01_R_Toe11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe11
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe11_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe1
            property: "position"
            keyframeSource: "animations/bip01_R_Toe1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe02
            property: "position"
            keyframeSource: "animations/bip01_R_Toe02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe02
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe01
            property: "position"
            keyframeSource: "animations/bip01_R_Toe01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe01
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe0
            property: "position"
            keyframeSource: "animations/bip01_R_Toe0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe0
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe0_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Foot
            property: "position"
            keyframeSource: "animations/bip01_R_Foot_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Foot
            property: "rotation"
            keyframeSource: "animations/bip01_R_Foot_rotation_0.qad"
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
            target: bip01_L_Toe0
            property: "position"
            keyframeSource: "animations/bip01_L_Toe0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe0
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe0_rotation_0.qad"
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
            target: bip01_L_Toe01
            property: "position"
            keyframeSource: "animations/bip01_L_Toe01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe01
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe01_rotation_0.qad"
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
            target: bip01_L_Foot
            property: "position"
            keyframeSource: "animations/bip01_L_Foot_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Foot
            property: "rotation"
            keyframeSource: "animations/bip01_L_Foot_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe02
            property: "position"
            keyframeSource: "animations/bip01_L_Toe02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe02
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe1
            property: "position"
            keyframeSource: "animations/bip01_L_Toe1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe11
            property: "position"
            keyframeSource: "animations/bip01_L_Toe11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe11
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe11_rotation_0.qad"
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
            target: bip01_L_Toe12
            property: "position"
            keyframeSource: "animations/bip01_L_Toe12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe12
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe12_rotation_0.qad"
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
