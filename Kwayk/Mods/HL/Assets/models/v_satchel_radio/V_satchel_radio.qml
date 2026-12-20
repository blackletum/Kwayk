import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_xbow_sleeve_png_texture
        objectName: "images/xbow_sleeve.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xbow_sleeve.png"
    }
    Texture {
        id: images_flapchrome_png_texture
        objectName: "images/flapchrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flapchrome.png"
    }
    Texture {
        id: images_detbutn_bright_png_texture
        objectName: "images/detbutn_bright.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/detbutn_bright.png"
    }
    Texture {
        id: images_det_front_png_texture
        objectName: "images/det_front.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/det_front.png"
    }
    Texture {
        id: images_det_side_png_texture
        objectName: "images/det_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/det_side.png"
    }
    Texture {
        id: images_dettop_png_texture
        objectName: "images/dettop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/dettop.png"
    }
    Texture {
        id: images_GLOVED_knuckle_png_texture
        objectName: "images/GLOVED_knuckle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_knuckle.png"
    }
    Texture {
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_rubbergloveCHROME_png_texture
        objectName: "images/rubbergloveCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rubbergloveCHROME.png"
    }
    StudioMaterial {
        id: gloved_knuckle_material
        objectName: "GLOVED_knuckle"
        colorMap: images_GLOVED_knuckle_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_R_Arm2,
            bip01_R_Hand,
            bip01_R_Finger0,
            bip01_R_Finger01,
            bip01_R_Finger02,
            bip01_R_Finger1,
            bip01_R_Finger11,
            bip01_R_Finger12,
            bip01_R_Finger2,
            bip01_R_Finger21,
            bip01_R_Finger22,
            bip01_R_Finger3,
            bip01_R_Finger31,
            bip01_R_Finger32,
            bip01_R_Finger4,
            bip01_R_Finger41,
            bip01_R_Finger42,
            dummy22,
            bone03,
            bone01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.932477, 0.361181, 0.0059405, -0.218147, 0.361176, -0.932496, 0.00192739, 0.460446, 0.00623561, 0.000348235, -0.99998, 0.0672522, 0, 0, 0, 1),
            Qt.matrix4x4(0.889036, 0.304328, 0.342052, -0.317377, 0.212594, 0.387273, -0.897119, -0.181721, -0.405486, 0.870289, 0.279602, -0.439198, 0, 0, 0, 1),
            Qt.matrix4x4(-0.513728, 0.678985, -0.524464, -0.268421, 0.840885, 0.27715, -0.464866, -0.245629, -0.170282, -0.679828, -0.713328, 0.462638, 0, 0, 0, 1),
            Qt.matrix4x4(0.89328, 0.199108, -0.402996, -0.211249, 0.415998, -0.705825, 0.573373, 0.317905, -0.170282, -0.679828, -0.713328, 0.462638, 0, 0, 0, 1),
            Qt.matrix4x4(0.802566, 0.324339, -0.500691, -0.276159, 0.571745, -0.657752, 0.490378, 0.272157, -0.170282, -0.679828, -0.713328, 0.462638, 0, 0, 0, 1),
            Qt.matrix4x4(0.257218, 0.58577, -0.768578, -0.313502, -0.874746, -0.196866, -0.44279, 0.300008, -0.41068, 0.786204, 0.461763, -0.417084, 0, 0, 0, 1),
            Qt.matrix4x4(-0.16773, 0.432655, -0.885819, -0.15336, -0.896219, -0.44124, -0.0458132, 0.414761, -0.41068, 0.786204, 0.461763, -0.417084, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0652489, 0.479801, -0.874947, -0.210599, -0.909442, -0.389453, -0.145746, 0.393459, -0.41068, 0.786204, 0.461763, -0.417084, 0, 0, 0, 1),
            Qt.matrix4x4(0.274876, 0.579829, -0.766969, -0.311933, -0.899282, -0.127203, -0.418462, 0.263454, -0.340197, 0.804747, 0.486465, -0.434474, 0, 0, 0, 1),
            Qt.matrix4x4(-0.163128, 0.458973, -0.873346, -0.170238, -0.926097, -0.376466, -0.0248646, 0.382335, -0.340197, 0.804747, 0.486465, -0.434474, 0, 0, 0, 1),
            Qt.matrix4x4(-0.195332, 0.445562, -0.873682, -0.170053, -0.919843, -0.392246, 0.00561452, 0.388503, -0.340197, 0.804747, 0.486465, -0.434474, 0, 0, 0, 1),
            Qt.matrix4x4(0.22739, 0.56731, -0.791488, -0.293189, -0.936235, -0.0962217, -0.337943, 0.247336, -0.267877, 0.817863, 0.509255, -0.449096, 0, 0, 0, 1),
            Qt.matrix4x4(-0.222212, 0.461875, -0.858658, -0.159161, -0.937477, -0.343177, 0.058013, 0.358606, -0.267877, 0.817863, 0.509255, -0.449096, 0, 0, 0, 1),
            Qt.matrix4x4(-0.832783, 0.0692368, -0.549252, 0.142587, -0.484473, -0.571231, 0.662556, 0.370604, -0.267877, 0.817863, 0.509255, -0.449096, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0600924, 0.543647, -0.837159, -0.223192, -0.989973, -0.139866, -0.0197669, 0.257777, -0.127837, 0.827577, 0.546601, -0.475414, 0, 0, 0, 1),
            Qt.matrix4x4(-0.502777, 0.420984, -0.754975, -0.0903585, -0.854911, -0.371332, 0.36227, 0.335288, -0.127837, 0.827578, 0.546601, -0.475414, 0, 0, 0, 1),
            Qt.matrix4x4(-0.786304, 0.251324, -0.564413, 0.0329705, -0.604469, -0.501948, 0.6186, 0.348277, -0.127837, 0.827578, 0.546601, -0.475414, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0944796, 0.0885752, -0.991578, 0.0159232, -0.994999, -0.0408161, 0.0911595, 0.180002, -0.0323979, 0.995233, 0.0919886, -0.555939, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0944796, 0.0885752, -0.991578, 0.0167779, -0.994999, -0.0408161, 0.0911595, 0.174314, -0.0323979, 0.995233, 0.0919886, -0.577682, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0944796, 0.0885752, -0.991578, 0.0168371, -0.994999, -0.0408161, 0.0911595, 0.173427, -0.0323979, 0.995233, 0.0919886, -0.586668, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: dettop_material
        objectName: "dettop"
        colorMap: images_dettop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: det_side_material
        objectName: "det_side"
        colorMap: images_det_side_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: glove_handpak_bmp_material
        objectName: "GLOVE_handpak.bmp"
        colorMap: images_GLOVE_handpak_bmp_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: det_front_material
        objectName: "det_front"
        colorMap: images_det_front_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: detbutn_bright_material
        objectName: "detbutn_bright"
        colorMap: images_detbutn_bright_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: rubbergloveCHROME_material
        objectName: "rubbergloveCHROME"
        colorMap: images_rubbergloveCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: flapchrome_material
        objectName: "flapchrome"
        colorMap: images_flapchrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: xbow_sleeve_material
        objectName: "xbow_sleeve"
        colorMap: images_xbow_sleeve_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: v_satchel_radio
        objectName: "v_satchel_radio"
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
                    xbow_sleeve_material,
                    rubbergloveCHROME_material,
                    glove_handpak_bmp_material,
                    gloved_knuckle_material
                ]
            }
            Model {
                id: body_0_node
                castsShadows: modelGroup.castsShadows
                objectName: "body_0_node"
                source: "meshes/body_0_node_mesh.mesh"
                skin: skin
                materials: [
                    dettop_material,
                    det_side_material,
                    det_front_material,
                    detbutn_bright_material,
                    flapchrome_material,
                    rubbergloveCHROME_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: hands_biped
                objectName: "Hands biped"
                position: Qt.vector3d(-1.49035e-05, -0.246023, 0.0372277)
                rotation: Qt.quaternion(0.5, -0.5, 0.5, 0.5)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132632, -3.92087e-05, 2.00007e-08)
                        rotation: Qt.quaternion(1, -1.9998e-06, -5.00796e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0492631, -3.92348e-05, 0)
                            rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0492631, -3.92273e-05, 0)
                                rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0492631, -3.92273e-05, 0)
                                    rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0492632, -1.50874e-05, 0)
                                        rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(-1.11759e-08, 1.51396e-05, -0.0189474)
                                            rotation: Qt.quaternion(0.000308945, -0.632982, 0.000250806, 0.774167)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0492631, 0, -7.45058e-09)
                                                rotation: Qt.quaternion(0.726727, 0.221765, -0.593008, -0.266513)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.113684, 0, 0)
                                                    rotation: Qt.quaternion(0.81613, 1.42643e-10, -1.42643e-10, -0.577869)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.113684, 1.49012e-08, 0)
                                                        rotation: Qt.quaternion(0.585887, 0.791968, 0.117037, -0.125797)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104084, 0.0135837)
                                                            rotation: Qt.quaternion(-0.371352, 0.38387, 0.844789, 0.0327647)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                                position: Qt.vector3d(0.0237363, 7.45058e-09, 7.45058e-09)
                                                                rotation: Qt.quaternion(0.6662, -5.59185e-09, 1.95715e-08, 0.745773)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_R_Finger02
                                                                    objectName: "Bip01 R Finger02"
                                                                    position: Qt.vector3d(0.010719, -1.49012e-08, 3.72529e-09)
                                                                    rotation: Qt.quaternion(0.995809, 0, 3.74097e-09, -0.0914555)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger1
                                                            objectName: "Bip01 R Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.05246e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.751488, 0.085381, -0.0527267, 0.65207)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0113684, -1.49012e-08, 1.49012e-08)
                                                                rotation: Qt.quaternion(0.972398, 7.66207e-09, -7.66207e-09, 0.233329)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.0113684, -1.49012e-08, 2.23517e-08)
                                                                    rotation: Qt.quaternion(0.998393, -7.46257e-09, 2.79846e-09, -0.0566641)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger2
                                                            objectName: "Bip01 R Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.02494e-06, 0.00378948)
                                                            rotation: Qt.quaternion(0.752958, 0.110904, -0.0231947, 0.648242)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger21
                                                                objectName: "Bip01 R Finger21"
                                                                position: Qt.vector3d(0.0132631, 1.49012e-08, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.972398, 0, 5.74655e-09, 0.233329)
                                                                Node {
                                                                    id: bip01_R_Finger22
                                                                    objectName: "Bip01 R Finger22"
                                                                    position: Qt.vector3d(0.0132632, -2.98023e-08, 0)
                                                                    rotation: Qt.quaternion(0.999848, -8.88314e-16, -3.72586e-09, 0.0174436)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger3
                                                            objectName: "Bip01 R Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.02494e-06, -0.00378944)
                                                            rotation: Qt.quaternion(0.730366, 0.136396, 0.0016155, 0.669298)
                                                            Node {
                                                                id: bip01_R_Finger31
                                                                objectName: "Bip01 R Finger31"
                                                                position: Qt.vector3d(0.0113684, 0, -7.45058e-09)
                                                                rotation: Qt.quaternion(0.972398, 7.66207e-09, -1.05353e-08, 0.233329)
                                                                Node {
                                                                    id: bip01_R_Finger32
                                                                    objectName: "Bip01 R Finger32"
                                                                    position: Qt.vector3d(0.0113684, -1.49012e-08, -2.98023e-08)
                                                                    rotation: Qt.quaternion(0.918872, -8.1084e-09, -5.06775e-09, 0.394555)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger4
                                                            objectName: "Bip01 R Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.03755e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.613122, 0.192137, 0.025176, 0.765853)
                                                            Node {
                                                                id: bip01_R_Finger41
                                                                objectName: "Bip01 R Finger41"
                                                                position: Qt.vector3d(0.00947367, -2.98023e-08, 1.11759e-08)
                                                                rotation: Qt.quaternion(0.972398, 9.57759e-09, 2.49017e-08, 0.233329)
                                                                Node {
                                                                    id: bip01_R_Finger42
                                                                    objectName: "Bip01 R Finger42"
                                                                    position: Qt.vector3d(0.0094737, -1.49012e-08, 2.6077e-08)
                                                                    rotation: Qt.quaternion(0.981646, -7.58989e-09, 1.32823e-08, 0.190714)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: dummy22
                                                            objectName: "Dummy22"
                                                            position: Qt.vector3d(0.0146445, 0.0240961, -0.00431512)
                                                            rotation: Qt.quaternion(0.547647, 0.0444677, 0.213363, 0.807826)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: dummy23
                                                                objectName: "Dummy23"
                                                                position: Qt.vector3d(0.000702217, -0.000702202, 0.0220994)
                                                                rotation: Qt.quaternion(1, 0, 1.16415e-10, -1.86265e-09)
                                                                Node {
                                                                    id: bone01
                                                                    objectName: "Bone01"
                                                                }
                                                                Node {
                                                                    id: bone03
                                                                    objectName: "Bone03"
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
        endFrame: 2667
        currentFrame: 0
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
            target: bip01_R_Finger01
            property: "position"
            keyframeSource: "animations/bip01_R_Finger01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger01
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger01_rotation_0.qad"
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
            target: hands_biped
            property: "position"
            keyframeSource: "animations/hands_biped_position_0.qad"
        }
        KeyframeGroup {
            target: hands_biped
            property: "rotation"
            keyframeSource: "animations/hands_biped_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger02
            property: "position"
            keyframeSource: "animations/bip01_R_Finger02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger02
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger1
            property: "position"
            keyframeSource: "animations/bip01_R_Finger1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger11
            property: "position"
            keyframeSource: "animations/bip01_R_Finger11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger11
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger11_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger12
            property: "position"
            keyframeSource: "animations/bip01_R_Finger12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger12
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger12_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger2
            property: "position"
            keyframeSource: "animations/bip01_R_Finger2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger2
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger21
            property: "position"
            keyframeSource: "animations/bip01_R_Finger21_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger21
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger21_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger22
            property: "position"
            keyframeSource: "animations/bip01_R_Finger22_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger22
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger3
            property: "position"
            keyframeSource: "animations/bip01_R_Finger3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger3
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger3_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger31
            property: "position"
            keyframeSource: "animations/bip01_R_Finger31_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger31
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger31_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger32
            property: "position"
            keyframeSource: "animations/bip01_R_Finger32_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger32
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger32_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger4
            property: "position"
            keyframeSource: "animations/bip01_R_Finger4_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger4
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger4_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger41
            property: "position"
            keyframeSource: "animations/bip01_R_Finger41_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger41
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger41_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger42
            property: "position"
            keyframeSource: "animations/bip01_R_Finger42_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger42
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger42_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy22
            property: "position"
            keyframeSource: "animations/dummy22_position_0.qad"
        }
        KeyframeGroup {
            target: dummy22
            property: "rotation"
            keyframeSource: "animations/dummy22_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy23
            property: "position"
            keyframeSource: "animations/dummy23_position_0.qad"
        }
        KeyframeGroup {
            target: dummy23
            property: "rotation"
            keyframeSource: "animations/dummy23_rotation_0.qad"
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
