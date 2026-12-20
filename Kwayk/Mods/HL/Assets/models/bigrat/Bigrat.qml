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
        id: images_R_Side1_png_texture
        objectName: "images/R_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/R_Side1.png"
    }
    StudioMaterial {
        id: r_Side1_material
        objectName: "R_Side1"
        colorMap: images_R_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_L_Leg2,
            bip01_L_Foot,
            bip01_L_Toe0,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_R_Leg2,
            bip01_R_Foot,
            bip01_R_Toe0,
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_Spine3,
            bip01_Neck,
            bip01_Head,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_L_Hand,
            bip01_L_Finger0,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_R_Hand,
            bip01_R_Finger0,
            bip01_Tail,
            bip01_Tail1,
            bip01_Tail2
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.0487345, 1, -2.98023e-07, -2.47359e-06, -0.000582778, -2.44379e-06, 3.73035e-13, -1, -0.000196643, 0, 0, 0, 1),
            Qt.matrix4x4(0.441899, -0.89643, -0.0337463, 0.0427648, 0.897052, 0.44138, 0.0219345, -0.0216012, -0.00476782, -0.0399651, 0.99919, 0.021631, 0, 0, 0, 1),
            Qt.matrix4x4(-0.816139, -0.577225, -0.0269819, 0.0243133, 0.577836, -0.815606, -0.0298649, 0.0152686, -0.00476781, -0.039965, 0.999189, 0.021631, 0, 0, 0, 1),
            Qt.matrix4x4(0.0170344, -0.999059, -0.0398786, 0.0156447, 0.999844, 0.0168306, 0.00544409, 0.00416418, -0.00476782, -0.039965, 0.99919, 0.021631, 0, 0, 0, 1),
            Qt.matrix4x4(-1.24863e-06, -1, 1.28523e-06, 0.00868721, 1, -1.1572e-06, -1.43098e-06, 0.00419495, 1.40211e-06, 1.29267e-06, 1, 0.0213211, 0, 0, 0, 1),
            Qt.matrix4x4(1, -1.51483e-06, -1.43098e-06, -0.0110233, 1.60625e-06, 1, -1.28523e-06, -4.64483e-05, 1.40211e-06, 1.29267e-06, 1, 0.0213211, 0, 0, 0, 1),
            Qt.matrix4x4(0.441479, -0.896296, 0.0418243, 0.0426159, 0.897252, 0.440683, -0.0271571, -0.0214752, 0.0059095, 0.0495162, 0.998756, -0.0216958, 0, 0, 0, 1),
            Qt.matrix4x4(-0.815656, -0.577569, 0.0334608, 0.0241849, 0.578507, -0.814839, 0.0369751, 0.0151102, 0.00590951, 0.0495162, 0.998756, -0.0216958, 0, 0, 0, 1),
            Qt.matrix4x4(0.0171432, -0.998631, 0.0494086, 0.0154385, 0.999836, 0.0168299, -0.00675031, 0.00419196, 0.00590951, 0.0495162, 0.998756, -0.0216958, 0, 0, 0, 1),
            Qt.matrix4x4(-1.61107e-06, -1, 1.50129e-06, 0.0086872, 1, -1.6116e-06, -7.44124e-07, 0.00419499, 7.19915e-07, 1.50129e-06, 1, -0.021317, 0, 0, 0, 1),
            Qt.matrix4x4(1, -1.96922e-06, -7.44124e-07, -0.0110233, 1.9687e-06, 1, -1.50129e-06, -4.64394e-05, 7.19915e-07, 1.50129e-06, 1, -0.021317, 0, 0, 0, 1),
            Qt.matrix4x4(0.999049, -0.043597, -1.47124e-06, -0.00411216, -0.0435971, -0.999049, 5.10784e-06, 0.0455665, -1.66273e-06, -5.03884e-06, -1, -0.000196383, 0, 0, 0, 1),
            Qt.matrix4x4(0.999049, -0.043597, -1.47124e-06, -0.0252758, -0.0435971, -0.999049, 5.10784e-06, 0.0455834, -1.66273e-06, -5.03884e-06, -1, -0.000196383, 0, 0, 0, 1),
            Qt.matrix4x4(0.999049, -0.043597, -1.47124e-06, -0.0464394, -0.0435971, -0.999049, 5.10784e-06, 0.0456002, -1.66273e-06, -5.03884e-06, -1, -0.000196383, 0, 0, 0, 1),
            Qt.matrix4x4(0.9863, -0.164964, -8.38111e-07, -0.0615451, -0.164964, -0.9863, 5.24902e-06, 0.0535099, -1.66273e-06, -5.03884e-06, -1, -0.000196383, 0, 0, 0, 1),
            Qt.matrix4x4(0.9863, -0.164964, -8.38111e-07, -0.0799483, -0.164964, -0.9863, 5.24902e-06, 0.0535189, -1.66273e-06, -5.03884e-06, -1, -0.000196383, 0, 0, 0, 1),
            Qt.matrix4x4(0.987825, -0.155567, -8.88043e-07, -0.0918136, -0.155567, -0.987825, 5.2408e-06, 0.0526473, -1.66273e-06, -5.03884e-06, -1, -0.000196383, 0, 0, 0, 1),
            Qt.matrix4x4(0.0509935, -0.992088, -0.114723, 0.0212938, -0.998696, -0.0509237, -0.00354096, 0.0843924, -0.0023292, 0.114754, -0.993391, -0.0158323, 0, 0, 0, 1),
            Qt.matrix4x4(0.296017, -0.948793, -0.110296, -0.0139627, -0.95518, -0.294318, -0.0317592, 0.0835313, -0.0023292, 0.114754, -0.993391, -0.0158323, 0, 0, 0, 1),
            Qt.matrix4x4(0.999032, -0.0377825, -0.0225258, -0.0868195, -0.0386247, -0.998523, -0.0382006, 0.0068529, -0.0210493, 0.0390338, -0.999016, -0.0139862, 0, 0, 0, 1),
            Qt.matrix4x4(0.999032, -0.0377825, -0.0225258, -0.0964013, -0.0385935, -0.99858, -0.036724, 0.00755837, -0.0211064, 0.0375579, -0.999072, -0.0139936, 0, 0, 0, 1),
            Qt.matrix4x4(0.0390618, -0.99458, 0.096359, 0.0226253, -0.999237, -0.0388336, 0.00424438, 0.0841004, -0.000479409, -0.0964512, -0.995338, 0.0152534, 0, 0, 0, 1),
            Qt.matrix4x4(0.313788, -0.945081, 0.0914301, -0.0151517, -0.949493, -0.312281, 0.0307183, 0.0831523, -0.000479411, -0.0964512, -0.995338, 0.0152534, 0, 0, 0, 1),
            Qt.matrix4x4(0.999654, -0.0199017, 0.017235, -0.0868506, -0.0202451, -0.999595, 0.0199835, 0.00556478, 0.0168303, -0.0203254, -0.999652, 0.013504, 0, 0, 0, 1),
            Qt.matrix4x4(0.999654, -0.0199017, 0.017235, -0.0964324, -0.02022, -0.999625, 0.018491, 0.00626975, 0.0168605, -0.018833, -0.999681, 0.0135131, 0, 0, 0, 1),
            Qt.matrix4x4(-0.92353, -0.383526, 1.28444e-06, -0.00892063, -0.383526, 0.92353, 3.94869e-06, -0.0362633, -2.67084e-06, 3.15412e-06, -1, -0.000196826, 0, 0, 0, 1),
            Qt.matrix4x4(-0.967621, -0.252407, 8.17075e-07, -0.034033, -0.252407, 0.967621, 1.73365e-06, -0.0318448, -1.1984e-06, 1.47128e-06, -1, -0.000196729, 0, 0, 0, 1),
            Qt.matrix4x4(-0.977472, -0.211068, 8.89995e-07, -0.069047, -0.211068, 0.977472, 1.69737e-06, -0.0289104, -1.1984e-06, 1.47128e-06, -1, -0.000196729, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: bigrat
        objectName: "bigrat"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_Rat_Template_Biped1_0_mesh.mesh"
                skin: skin
                materials: [
                    r_Side1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.000159418, 0.0487345, -0.000548217)
                rotation: Qt.quaternion(0.500011, -0.500011, 0.499989, 0.499989)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(3.90637e-05, 0.00125004, 0)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-2.23517e-08, 2.39816e-08, 0.0194999)
                        rotation: Qt.quaternion(-0.00597421, -0.22196, 0.974997, 0.00887891)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.023853, 0, 0)
                            rotation: Qt.quaternion(0.907365, 8.33953e-10, 2.56601e-10, -0.420343)
                            Node {
                                id: bip01_L_Leg2
                                objectName: "Bip01 L Leg2"
                                position: Qt.vector3d(0.018931, 0, -1.86265e-09)
                                rotation: Qt.quaternion(0.786106, 5.92364e-10, -1.85114e-10, 0.618091)
                                Node {
                                    id: bip01_L_Foot
                                    objectName: "Bip01 L Foot"
                                    position: Qt.vector3d(0.0077445, 0, 1.86265e-09)
                                    rotation: Qt.quaternion(0.973365, 0.00882023, -0.00606673, -0.22901)
                                    Node {
                                        id: bip01_L_Toe0
                                        objectName: "Bip01 L Toe0"
                                        position: Qt.vector3d(0.00864077, 0.0152182, -1.86265e-09)
                                        rotation: Qt.quaternion(0.522607, -8.70152e-13, -8.70152e-13, 0.852574)
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(2.23517e-08, -2.39816e-08, -0.0194999)
                        rotation: Qt.quaternion(0.0305899, 0.448599, 0.893078, 0.0153043)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.0238531, 3.72529e-09, 1.86265e-09)
                            rotation: Qt.quaternion(0.823454, -1.3033e-09, -1.71748e-09, -0.567384)
                            Node {
                                id: bip01_R_Leg2
                                objectName: "Bip01 R Leg2"
                                position: Qt.vector3d(0.018931, 0, 0)
                                rotation: Qt.quaternion(0.9893, -6.83983e-10, 2.26966e-09, 0.145897)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_R_Foot
                                    objectName: "Bip01 R Foot"
                                    position: Qt.vector3d(0.0077445, 0, 0)
                                    rotation: Qt.quaternion(0.999378, 0.00024695, 0.0342009, -0.00856162)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Toe0
                                        objectName: "Bip01 R Toe0"
                                        position: Qt.vector3d(0.00864077, 0.0152182, 1.86265e-09)
                                        rotation: Qt.quaternion(0.707107, -3.56412e-14, -1.19665e-12, 0.707107)
                                        scale: Qt.vector3d(1, 1, 1)
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(-0.00339055, 0.00551202, -3.60887e-08)
                        rotation: Qt.quaternion(0.691416, -0.0125941, 0.0120696, 0.722246)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0211636, -1.68495e-05, -1.16415e-10)
                            rotation: Qt.quaternion(0.999762, -2.91107e-11, 2.71115e-20, 0.0218022)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0211636, -1.6842e-05, 1.16415e-10)
                                rotation: Qt.quaternion(1, 5.82077e-11, 0, -1.86265e-09)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0211654, -1.45473e-05, 2.32831e-10)
                                    rotation: Qt.quaternion(0.999848, 5.82165e-11, 0, 0.0174487)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0184031, -9.045e-06, 2.32831e-10)
                                        rotation: Qt.quaternion(1, 0, -9.31323e-10, -1.86265e-09)
                                        Node {
                                            id: bip01_Head
                                            objectName: "Bip01 Head"
                                            position: Qt.vector3d(0.01136, 0, 2.32831e-10)
                                            rotation: Qt.quaternion(0.999703, -0.0016751, -0.0173538, 0.0170378)
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-0.000881396, 0.0129327, 0.00519154)
                                            rotation: Qt.quaternion(0.000101768, 0.928838, -0.000352635, 0.370485)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.00775224, -3.72529e-09, 0)
                                                rotation: Qt.quaternion(0.272891, -0.639775, 0.676001, -0.243395)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.0141982, 0, 9.31323e-10)
                                                    rotation: Qt.quaternion(0.905334, -1.02871e-09, 6.42941e-10, -0.4247)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.00953358, 7.45058e-09, -9.31323e-10)
                                                        rotation: Qt.quaternion(0.910639, -0.020114, 0.00277711, -0.412703)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(-0.000881396, 0.0129327, -0.00524417)
                                            rotation: Qt.quaternion(0.00034946, -0.492815, 0.000193492, 0.870134)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.00775224, 0, 7.45058e-09)
                                                rotation: Qt.quaternion(0.8778, 0.0968746, -0.465957, -0.0544734)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.0141983, -1.86265e-09, 1.86265e-09)
                                                    rotation: Qt.quaternion(0.852109, -8.88031e-10, 2.18592e-09, -0.523365)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.00953359, -1.11759e-08, 0)
                                                        rotation: Qt.quaternion(0.992753, 0.0234462, -0.031553, -0.113558)
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.00958178, -0.000684787, -1.84309e-05)
                                                            rotation: Qt.quaternion(0.99028, 0.000743847, -0.000101263, 0.139084)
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
                    Node {
                        id: bip01_Tail
                        objectName: "Bip01 Tail"
                        position: Qt.vector3d(-0.0186655, -0.0227292, 8.40519e-08)
                        rotation: Qt.quaternion(0.650127, 0.0627644, 0.0539402, -0.755305)
                        Node {
                            id: bip01_Tail1
                            objectName: "Bip01 Tail1"
                            position: Qt.vector3d(0.0203921, -2.65911e-05, 9.31323e-10)
                            rotation: Qt.quaternion(0.990698, -0.00803622, 0.117202, 0.0686833)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_Tail2
                                objectName: "Bip01 Tail2"
                                position: Qt.vector3d(0.0337234, -2.69525e-05, -1.86265e-09)
                                rotation: Qt.quaternion(0.993354, -0.00231555, 0.11312, 0.021108)
                            }
                        }
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: idle4_timeline
        objectName: "idle4"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2667
        currentFrame: 0
        KeyframeGroup {
            target: bip01_Tail2
            property: "position"
            keyframeSource: "animations/bip01_Tail2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail2
            property: "rotation"
            keyframeSource: "animations/bip01_Tail2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail1
            property: "position"
            keyframeSource: "animations/bip01_Tail1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail1
            property: "rotation"
            keyframeSource: "animations/bip01_Tail1_rotation_0.qad"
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
            target: bip01_R_Leg2
            property: "position"
            keyframeSource: "animations/bip01_R_Leg2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Leg2
            property: "rotation"
            keyframeSource: "animations/bip01_R_Leg2_rotation_0.qad"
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
            target: bip01_L_Leg2
            property: "position"
            keyframeSource: "animations/bip01_L_Leg2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Leg2
            property: "rotation"
            keyframeSource: "animations/bip01_L_Leg2_rotation_0.qad"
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
            target: bip01_Spine2
            property: "position"
            keyframeSource: "animations/bip01_Spine2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine2
            property: "rotation"
            keyframeSource: "animations/bip01_Spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine3
            property: "position"
            keyframeSource: "animations/bip01_Spine3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine3
            property: "rotation"
            keyframeSource: "animations/bip01_Spine3_rotation_0.qad"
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
            target: bip01_L_Hand
            property: "position"
            keyframeSource: "animations/bip01_L_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Hand
            property: "rotation"
            keyframeSource: "animations/bip01_L_Hand_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger0
            property: "position"
            keyframeSource: "animations/bip01_L_Finger0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger0
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger0_rotation_0.qad"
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
            target: bip01_R_Hand
            property: "position"
            keyframeSource: "animations/bip01_R_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Hand
            property: "rotation"
            keyframeSource: "animations/bip01_R_Hand_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger0
            property: "position"
            keyframeSource: "animations/bip01_R_Finger0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger0
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger0_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail
            property: "position"
            keyframeSource: "animations/bip01_Tail_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail
            property: "rotation"
            keyframeSource: "animations/bip01_Tail_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "idle4": idle4_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle4_timeline,
    ]
}
