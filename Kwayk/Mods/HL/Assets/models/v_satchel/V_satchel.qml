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
        id: images_GLOVED_sleeve_png_texture
        objectName: "images/GLOVED_sleeve.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_sleeve.png"
    }
    Texture {
        id: images_expl_png_texture
        objectName: "images/expl.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/expl.png"
    }
    Texture {
        id: images_buckleCHROME_png_texture
        objectName: "images/buckleCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/buckleCHROME.png"
    }
    Texture {
        id: images_radioside_png_texture
        objectName: "images/radioside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/radioside.png"
    }
    Texture {
        id: images_strap_png_texture
        objectName: "images/strap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/strap.png"
    }
    Texture {
        id: images_satchel_body_png_texture
        objectName: "images/satchel_body.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/satchel_body.png"
    }
    Texture {
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_GLOVED_knuckle_png_texture
        objectName: "images/GLOVED_knuckle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_knuckle.png"
    }
    Texture {
        id: images_rubbergloveCHROME_png_texture
        objectName: "images/rubbergloveCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rubbergloveCHROME.png"
    }
    StudioMaterial {
        id: glove_handpak_bmp_material
        objectName: "GLOVE_handpak.bmp"
        colorMap: images_GLOVE_handpak_bmp_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_L_Arm2,
            bip01_L_Hand,
            bip01_L_Finger0,
            bip01_L_Finger01,
            bip01_L_Finger02,
            bip01_L_Finger1,
            bip01_L_Finger11,
            bip01_L_Finger12,
            bip01_L_Finger2,
            bip01_L_Finger21,
            bip01_L_Finger22,
            bip01_L_Finger3,
            bip01_L_Finger31,
            bip01_L_Finger32,
            bip01_L_Finger4,
            bip01_L_Finger41,
            bip01_L_Finger42,
            bone03,
            bone01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.929878, 0.341028, 0.137935, -0.161779, 0.351968, -0.933821, -0.0640037, 0.450304, 0.10698, 0.108064, -0.988371, -0.126706, 0, 0, 0, 1),
            Qt.matrix4x4(0.800368, 0.139964, -0.582941, -0.195804, 0.582409, 0.0490468, 0.811415, -0.0421647, 0.14216, -0.988941, -0.0422607, 0.503669, 0, 0, 0, 1),
            Qt.matrix4x4(0.696808, 0.552751, -0.457083, -0.41545, 0.330357, -0.812976, -0.479515, 0.374864, -0.636649, 0.18313, -0.749093, -0.069389, 0, 0, 0, 1),
            Qt.matrix4x4(0.702465, 0.538486, -0.465377, -0.427834, 0.318152, -0.822494, -0.471469, 0.382385, -0.636649, 0.18313, -0.749093, -0.069389, 0, 0, 0, 1),
            Qt.matrix4x4(0.591962, 0.738615, -0.322537, -0.523733, 0.494225, -0.648777, -0.578644, 0.251636, -0.636649, 0.18313, -0.749093, -0.069389, 0, 0, 0, 1),
            Qt.matrix4x4(0.829883, 0.220079, -0.512698, -0.274812, 0.520259, 0.0267145, 0.853591, -0.0179304, 0.201554, -0.975116, -0.0923281, 0.497414, 0, 0, 0, 1),
            Qt.matrix4x4(0.781408, 0.216915, -0.585106, -0.284926, 0.590574, 0.0457843, 0.805684, -0.0429138, 0.201554, -0.975116, -0.092328, 0.497414, 0, 0, 0, 1),
            Qt.matrix4x4(0.970191, 0.185805, 0.155581, -0.239197, -0.134554, -0.120934, 0.983499, 0.178341, 0.201554, -0.975116, -0.0923281, 0.497414, 0, 0, 0, 1),
            Qt.matrix4x4(0.82996, 0.220321, -0.51247, -0.275269, 0.518809, 0.0326577, 0.854266, -0.0210443, 0.204949, -0.974881, -0.0871999, 0.487536, 0, 0, 0, 1),
            Qt.matrix4x4(0.855962, 0.221728, -0.467082, -0.290318, 0.474684, 0.0210882, 0.879904, -0.00586604, 0.204949, -0.974881, -0.0871999, 0.487536, 0, 0, 0, 1),
            Qt.matrix4x4(0.48281, 0.0231977, 0.875418, -0.00877425, -0.851405, -0.221517, 0.475436, 0.305501, 0.204949, -0.974881, -0.0871999, 0.487536, 0, 0, 0, 1),
            Qt.matrix4x4(0.843567, 0.14344, -0.517513, -0.236317, 0.517738, 0.0387051, 0.854663, -0.0241082, 0.142624, -0.988902, -0.0416142, 0.499846, 0, 0, 0, 1),
            Qt.matrix4x4(0.923759, 0.148091, -0.353183, -0.249141, 0.355426, 0.0119308, 0.934628, 0.0216333, 0.142624, -0.988902, -0.0416142, 0.499846, 0, 0, 0, 1),
            Qt.matrix4x4(0.718879, 0.0745966, 0.691121, -0.094783, -0.680346, -0.128486, 0.72154, 0.248616, 0.142624, -0.988902, -0.0416142, 0.499846, 0, 0, 0, 1),
            Qt.matrix4x4(0.848863, 0.0477816, -0.526448, -0.18645, 0.523966, 0.0557051, 0.849916, -0.0342017, 0.0699362, -0.997303, 0.0222502, 0.510918, 0, 0, 0, 1),
            Qt.matrix4x4(0.981798, 0.0648663, -0.178508, -0.196416, 0.176584, 0.0343293, 0.983687, 0.0405706, 0.0699362, -0.997303, 0.0222502, 0.510918, 0, 0, 0, 1),
            Qt.matrix4x4(0.726267, 0.0661948, 0.684218, -0.0906779, -0.683845, -0.031692, 0.728938, 0.190586, 0.0699362, -0.997303, 0.0222502, 0.510918, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45058e-07, -4.47035e-07, 0.138922, 8.04663e-07, 1, -3.35276e-07, -0.515212, 4.47034e-07, -2.75672e-07, -1, -0.0397488, 0, 0, 0, 1),
            Qt.matrix4x4(0.375902, -9.68575e-08, 0.926659, -0.0424313, 0.270797, 0.956348, -0.109849, -0.592894, -0.886209, 0.292229, 0.359493, -0.0458003, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: satchel_body_material
        objectName: "satchel_body"
        colorMap: images_satchel_body_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: strap_material
        objectName: "strap"
        colorMap: images_strap_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gloved_knuckle_material
        objectName: "GLOVED_knuckle"
        colorMap: images_GLOVED_knuckle_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: radioside_material
        objectName: "radioside"
        colorMap: images_radioside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: buckleCHROME_material
        objectName: "buckleCHROME"
        colorMap: images_buckleCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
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
        id: expl_material
        objectName: "expl"
        colorMap: images_expl_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gloved_sleeve_material
        objectName: "GLOVED_sleeve"
        colorMap: images_GLOVED_sleeve_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: v_satchel
        objectName: "v_satchel"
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
                    gloved_sleeve_material,
                    rubbergloveCHROME_material,
                    gloved_knuckle_material,
                    glove_handpak_bmp_material
                ]
            }
            Model {
                id: body_0_node
                castsShadows: modelGroup.castsShadows
                objectName: "body_0_node"
                source: "meshes/body_0_node_mesh.mesh"
                skin: skin
                materials: [
                    satchel_body_material,
                    strap_material,
                    rubbergloveCHROME_material,
                    radioside_material,
                    buckleCHROME_material,
                    expl_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: hands_biped
                objectName: "Hands biped"
                position: Qt.vector3d(-0.0087235, -0.23602, 0.0251961)
                rotation: Qt.quaternion(0.486753, -0.486753, 0.512905, 0.512905)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132632, -3.92087e-05, 1.95578e-08)
                        rotation: Qt.quaternion(1, -2.00048e-06, -5.00795e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0492631, -3.9231e-05, 0)
                            rotation: Qt.quaternion(1, 1.86265e-09, 9.09495e-13, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0492632, -3.9231e-05, 0)
                                rotation: Qt.quaternion(1, 1.86265e-09, 9.09495e-13, 0)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0492631, -3.9231e-05, 0)
                                    rotation: Qt.quaternion(1, 1.86265e-09, 9.09495e-13, 0)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0492632, -1.5093e-05, 0)
                                        rotation: Qt.quaternion(1, 1.86265e-09, 9.09495e-13, 0)
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-1.86265e-09, 1.50278e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.000307378, 0.632982, -0.000253119, 0.774167)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0492632, 0, 3.72529e-09)
                                                rotation: Qt.quaternion(0.785117, -0.0710433, 0.58636, -0.186349)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.113684, 3.72529e-09, -7.45058e-09)
                                                    rotation: Qt.quaternion(0.716202, 0, -5.20145e-09, -0.697893)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.11367, 0, 7.45058e-09)
                                                        rotation: Qt.quaternion(0.665006, -0.64308, -0.333758, -0.181166)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0112773, 0.00106523, -0.0136227)
                                                            rotation: Qt.quaternion(0.575071, 0.738613, 0.343721, -0.0748324)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0237157, 1.49012e-08, -5.58794e-09)
                                                                rotation: Qt.quaternion(0.999962, -3.72543e-09, 1.73479e-18, 0.00872188)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.0107115, -1.49012e-08, 2.79397e-09)
                                                                    rotation: Qt.quaternion(0.990875, -1.50384e-08, 0, -0.134783)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0378687, -4.0804e-05, -0.0113959)
                                                            rotation: Qt.quaternion(0.998995, 0.00658128, -0.0217704, 0.0386231)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0114018, 1.49448e-08, 0)
                                                                rotation: Qt.quaternion(0.999049, -1.86442e-09, -1.86442e-09, -0.0435972)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0113506, -3.72529e-09, -7.45058e-09)
                                                                    rotation: Qt.quaternion(0.923956, 1.2016e-16, 0, 0.3825)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.01469e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.996267, 0.00341416, -0.05671, 0.0649928)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0132907, -1.86265e-09, 4.47035e-08)
                                                                rotation: Qt.quaternion(0.999658, 1.73532e-18, 9.31641e-10, 0.0261635)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0132995, 0, -1.49012e-08)
                                                                    rotation: Qt.quaternion(0.710464, 6.55433e-10, 6.55433e-10, 0.703734)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.01283e-06, 0.00378945)
                                                            rotation: Qt.quaternion(0.992815, 0.0040486, -0.113041, 0.0390318)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0113857, 1.44355e-08, 2.23517e-08)
                                                                rotation: Qt.quaternion(0.995809, 1.1149e-16, -9.35242e-10, 0.0914555)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0114002, 7.45058e-09, -4.47035e-08)
                                                                    rotation: Qt.quaternion(0.84588, -4.40404e-09, 2.20202e-09, 0.533373)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0378707, -3.77465e-06, 0.0113828)
                                                            rotation: Qt.quaternion(0.981713, 0.00114203, -0.186268, 0.0392779)
                                                            Node {
                                                                id: bip01_L_Finger41
                                                                objectName: "Bip01 L Finger41"
                                                                position: Qt.vector3d(0.00949511, -8.3819e-09, 0)
                                                                rotation: Qt.quaternion(0.982468, 9.47942e-10, 7.58353e-09, 0.186431)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_L_Finger42
                                                                    objectName: "Bip01 L Finger42"
                                                                    position: Qt.vector3d(0.00949427, -1.49012e-08, 0)
                                                                    rotation: Qt.quaternion(0.893085, -4.17126e-09, 2.08563e-09, 0.449887)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: dummy22
                                                            objectName: "Dummy22"
                                                            position: Qt.vector3d(0.0242155, 0.0427476, -0.00572222)
                                                            rotation: Qt.quaternion(-0.333911, 0.518497, 0.668017, -0.416433)
                                                            Node {
                                                                id: bone01
                                                                objectName: "Bone01"
                                                                position: Qt.vector3d(0.0223986, 0.0221074, 0.0376872)
                                                                rotation: Qt.quaternion(1, 7.45058e-09, -7.45058e-09, 1.86265e-09)
                                                            }
                                                            Node {
                                                                id: bone03
                                                                objectName: "Bone03"
                                                                position: Qt.vector3d(-0.00464523, -0.0360785, 0.00504281)
                                                                rotation: Qt.quaternion(0.552483, 0.0825269, -0.820327, -0.122536)
                                                                scale: Qt.vector3d(1, 1, 1)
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
        endFrame: 5000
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
            target: bip01_L_Finger42
            property: "position"
            keyframeSource: "animations/bip01_L_Finger42_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger42
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger42_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger41
            property: "position"
            keyframeSource: "animations/bip01_L_Finger41_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger41
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger41_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger4
            property: "position"
            keyframeSource: "animations/bip01_L_Finger4_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger4
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger4_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger32
            property: "position"
            keyframeSource: "animations/bip01_L_Finger32_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger32
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger32_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger31
            property: "position"
            keyframeSource: "animations/bip01_L_Finger31_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger31
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger31_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger3
            property: "position"
            keyframeSource: "animations/bip01_L_Finger3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger3
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger3_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger22
            property: "position"
            keyframeSource: "animations/bip01_L_Finger22_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger22
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger21
            property: "position"
            keyframeSource: "animations/bip01_L_Finger21_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger21
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger21_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger2
            property: "position"
            keyframeSource: "animations/bip01_L_Finger2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger2
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger12
            property: "position"
            keyframeSource: "animations/bip01_L_Finger12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger12
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger12_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger11
            property: "position"
            keyframeSource: "animations/bip01_L_Finger11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger11
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger11_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger1
            property: "position"
            keyframeSource: "animations/bip01_L_Finger1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger02
            property: "position"
            keyframeSource: "animations/bip01_L_Finger02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger02
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger02_rotation_0.qad"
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
            target: bip01_L_Finger01
            property: "position"
            keyframeSource: "animations/bip01_L_Finger01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger01
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger01_rotation_0.qad"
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
