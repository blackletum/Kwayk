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
    readonly property alias spine: bip01_Spine
    readonly property alias tail: bip01_Tail
    readonly property alias tail1: bip01_Tail1
    readonly property alias tail2: bip01_Tail2
    readonly property alias tail3: bip01_Tail3

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_mouth_png_texture
        objectName: "images/mouth.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/mouth.png"
    }
    Texture {
        id: images_frontquarterpanel_png_texture
        objectName: "images/frontquarterpanel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frontquarterpanel.png"
    }
    Texture {
        id: images_mad_eye_png_texture
        objectName: "images/mad_eye.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/mad_eye.png"
    }
    Texture {
        id: images_chrome_tooth_png_texture
        objectName: "images/chrome_tooth.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chrome_tooth.png"
    }
    Texture {
        id: images_Headmap_png_texture
        objectName: "images/Headmap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Headmap.png"
    }
    Texture {
        id: images_belly_png_texture
        objectName: "images/belly.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/belly.png"
    }
    Texture {
        id: images_Rightarm_png_texture
        objectName: "images/Rightarm.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Rightarm.png"
    }
    Texture {
        id: images_rearquarterpanel_png_texture
        objectName: "images/rearquarterpanel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rearquarterpanel.png"
    }
    Texture {
        id: images_leftarm_png_texture
        objectName: "images/leftarm.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/leftarm.png"
    }
    Skin {
        id: skin
        joints: [
            bip01_Head,
            dummy08,
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_Spine3,
            bip01_Spine4,
            bip01_L_Arm,
            bip01_L_Arm1,
            bip01_R_Arm,
            bip01_R_Arm1,
            dummy05,
            dummy07,
            dummy03,
            bip01_Tail,
            bip01_Tail1,
            bip01_Tail2,
            bip01_Tail3,
            bip01_Tail4,
            dummy04,
            bip01_L_Arm2,
            bip01_L_Hand,
            bip01_R_Arm2,
            bip01_R_Hand,
            bip01_L_Finger0,
            bip01_R_Finger0
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.173647, 0.984808, 2.59619e-07, -0.0892985, 0.984808, -0.173647, 2.2399e-07, -0.460299, 2.35867e-07, 1.57175e-07, -1, -1.88455e-06, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.15418e-13, 7.34331e-07, 0.504155, -2.98024e-08, 1, 2.1678e-07, 0.172208, -7.64133e-07, 1.57175e-07, -1, -5.40397e-07, 0, 0, 0, 1),
            Qt.matrix4x4(1, -0.000796328, -2.25298e-06, 0.270059, -0.000796298, -1, 3.39167e-06, 0.00962989, -2.28548e-06, -3.44948e-06, -1, -6.73614e-07, 0, 0, 0, 1),
            Qt.matrix4x4(1, -0.000796328, -2.25298e-06, 0.133776, -0.000796298, -1, 3.39167e-06, 0.00973841, -2.28548e-06, -3.44948e-06, -1, -6.73614e-07, 0, 0, 0, 1),
            Qt.matrix4x4(1, -0.000796328, -2.25298e-06, -0.00250728, -0.000796298, -1, 3.39167e-06, 0.00984693, -2.28548e-06, -3.44948e-06, -1, -6.73614e-07, 0, 0, 0, 1),
            Qt.matrix4x4(1, -0.000796328, -2.25298e-06, -0.13879, -0.000796298, -1, 3.39167e-06, 0.00995545, -2.28548e-06, -3.44948e-06, -1, -6.73614e-07, 0, 0, 0, 1),
            Qt.matrix4x4(1, -0.000796328, -2.25298e-06, -0.275073, -0.000796298, -1, 3.39167e-06, 0.010064, -2.28548e-06, -3.44948e-06, -1, -6.73614e-07, 0, 0, 0, 1),
            Qt.matrix4x4(0.0617585, -0.817588, -0.572482, -0.0503487, -1.2517e-06, 0.573577, -0.819152, -0.0526656, 0.998091, 0.0505903, 0.0354223, -0.409035, 0, 0, 0, 1),
            Qt.matrix4x4(0.0441125, -0.925128, -0.377085, -0.176505, -0.997144, -0.0176095, -0.0734465, 0.406907, 0.061307, 0.379248, -0.923262, -0.115192, 0, 0, 0, 1),
            Qt.matrix4x4(0.0617614, -0.817589, 0.572481, -0.0503481, 2.00421e-06, 0.573576, 0.819152, -0.0526642, -0.998091, -0.0505908, 0.0354263, 0.409035, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0204833, -0.899118, 0.437226, -0.155012, -0.998173, 0.0432536, 0.0421843, 0.418655, -0.0568404, -0.435563, -0.898362, 0.103417, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.79565e-07, 1.25568e-06, -0.0636288, -4.09378e-07, 1, -3.89875e-07, -0.223608, -1.28548e-06, -4.49481e-07, -1, -0.037495, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.79565e-07, 1.25568e-06, -0.0663948, -4.09378e-07, 1, -3.89875e-07, -0.221332, -1.28548e-06, -4.49481e-07, -1, 0.0461045, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.79565e-07, 1.25568e-06, -0.301373, -4.09378e-07, 1, -3.89875e-07, 0.142859, -1.28548e-06, -4.49481e-07, -1, -7.83664e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-0.999034, -0.0439562, 2.17975e-06, -0.374886, -0.0439563, 0.999034, 3.66279e-06, -0.0319842, -2.36845e-06, 3.50383e-06, -1, -7.30559e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-0.999999, -0.00147041, 2.3334e-06, -0.76535, -0.00147044, 0.999999, 2.56687e-06, 0.000758506, -2.36698e-06, 2.50383e-06, -1, -7.31318e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-0.998931, -0.04622, 2.21619e-06, -1.0464, -0.04622, 0.998931, 2.66872e-06, -0.0459249, -2.36697e-06, 2.50383e-06, -1, -7.31318e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-0.999993, -0.00373641, 2.32758e-06, -1.28641, -0.00373644, 0.999993, 3.57215e-06, 0.00889945, -2.37071e-06, 3.50383e-06, -1, -7.22419e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-0.998824, -0.0484834, 2.16539e-06, -1.48705, -0.0484834, 0.998824, 2.67274e-06, -0.0575814, -2.32223e-06, 2.505e-06, -1, -6.64837e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -4.0979e-07, 1.33864e-06, -0.542649, -4.3958e-07, 1, 5.63437e-07, -0.128008, -1.36844e-06, 5.03831e-07, -1, -7.73886e-07, 0, 0, 0, 1),
            Qt.matrix4x4(0.989558, -0.143985, 0.00656457, -0.469196, -0.130447, -0.914024, -0.384115, -0.315975, 0.061307, 0.379248, -0.923262, -0.115192, 0, 0, 0, 1),
            Qt.matrix4x4(0.888846, -0.305042, 0.34191, -0.594122, -0.343385, 0.0506055, 0.937831, 0.445364, -0.30338, -0.950994, -0.0597664, -0.146123, 0, 0, 0, 1),
            Qt.matrix4x4(0.988127, -0.15319, 0.0117528, -0.457295, -0.142739, -0.887027, 0.439099, -0.286937, -0.0568404, -0.435563, -0.898362, 0.103417, 0, 0, 0, 1),
            Qt.matrix4x4(0.985094, -0.0709497, -0.156703, -0.591401, -0.0757963, -0.996805, -0.0251655, -0.256876, -0.154417, 0.0366679, -0.987325, 0.329941, 0, 0, 0, 1),
            Qt.matrix4x4(0.113333, -0.993058, 0.0315051, -0.448265, -0.991972, -0.114886, -0.0528483, 0.650426, 0.0561007, -0.0252626, -0.998106, -0.248345, 0, 0, 0, 1),
            Qt.matrix4x4(0.0866838, -0.992259, -0.0889255, -0.387692, -0.993553, -0.0926509, 0.0653222, 0.666717, -0.0730558, 0.0826899, -0.993894, 0.278244, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: mouth_material
        objectName: "mouth"
        colorMap: images_mouth_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chrome_tooth_material
        objectName: "chrome_tooth"
        colorMap: images_chrome_tooth_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: rightarm_material
        objectName: "Rightarm"
        colorMap: images_Rightarm_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: leftarm_material
        objectName: "leftarm"
        colorMap: images_leftarm_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: rearquarterpanel_material
        objectName: "rearquarterpanel"
        colorMap: images_rearquarterpanel_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: belly_material
        objectName: "belly"
        colorMap: images_belly_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: headmap_material
        objectName: "Headmap"
        colorMap: images_Headmap_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mad_eye_material
        objectName: "mad_eye"
        colorMap: images_mad_eye_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: frontquarterpanel_material
        objectName: "frontquarterpanel"
        colorMap: images_frontquarterpanel_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: icky
        objectName: "icky"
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
                    mouth_material,
                    frontquarterpanel_material,
                    mad_eye_material,
                    headmap_material,
                    belly_material,
                    rearquarterpanel_material,
                    leftarm_material,
                    rightarm_material,
                    chrome_tooth_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-3.14331e-05, 0.00973642, 0.629472)
                rotation: Qt.quaternion(3.14476e-05, -0.707107, 0.707107, -3.14055e-05)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0394432, -0.00010853, 5.0004e-08)
                        rotation: Qt.quaternion(1, -2.4998e-06, -5.00995e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.136283, -0.000108521, 3.63798e-12)
                            rotation: Qt.quaternion(1, 8.17124e-14, 0, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.136283, -0.00010852, 1.81899e-12)
                                rotation: Qt.quaternion(1, 8.17124e-14, 0, 0)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.136283, -0.000108521, 0)
                                    rotation: Qt.quaternion(1, 8.17124e-14, 0, 0)
                                    Node {
                                        id: bip01_Spine4
                                        objectName: "Bip01 Spine4"
                                        position: Qt.vector3d(0.136283, -0.000108521, 0)
                                        rotation: Qt.quaternion(1, 8.17124e-14, 0, 0)
                                        Node {
                                            id: bip01_Neck
                                            objectName: "Bip01 Neck"
                                            position: Qt.vector3d(0.136284, -4.574e-05, 0)
                                            rotation: Qt.quaternion(0.999888, 4.99944e-07, 7.4969e-09, 0.0149994)
                                            Node {
                                                id: bip01_L_Arm
                                                objectName: "Bip01 L Arm"
                                                position: Qt.vector3d(-7.45058e-09, 4.56097e-05, 0.0574743)
                                                rotation: Qt.quaternion(0.345751, 0.651083, 0.306273, 0.602283)
                                                Node {
                                                    id: bip01_L_Arm1
                                                    objectName: "Bip01 L Arm1"
                                                    position: Qt.vector3d(0.149433, 3.72529e-09, 1.49012e-08)
                                                    rotation: Qt.quaternion(0.719845, -0.685061, 0.0827955, -0.0752258)
                                                    Node {
                                                        id: bip01_L_Arm2
                                                        objectName: "Bip01 L Arm2"
                                                        position: Qt.vector3d(0.216447, -1.49012e-08, 7.45058e-09)
                                                        rotation: Qt.quaternion(0.766284, 9.72301e-09, 1.24576e-08, -0.642502)
                                                        Node {
                                                            id: bip01_L_Hand
                                                            objectName: "Bip01 L Hand"
                                                            position: Qt.vector3d(0.208722, -2.98023e-08, 0)
                                                            rotation: Qt.quaternion(0.556766, -0.808008, 0.0957273, 0.167245)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger0
                                                                objectName: "Bip01 L Finger0"
                                                                position: Qt.vector3d(0.0836454, -0.00446543, 0.00865147)
                                                                rotation: Qt.quaternion(0.664519, 0.515393, -0.448375, 0.302892)
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: bip01_R_Arm
                                                objectName: "Bip01 R Arm"
                                                position: Qt.vector3d(7.45058e-09, 4.59291e-05, -0.0574743)
                                                rotation: Qt.quaternion(-0.345753, 0.651082, 0.306275, -0.602282)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_R_Arm1
                                                    objectName: "Bip01 R Arm1"
                                                    position: Qt.vector3d(0.149433, 3.72529e-09, 0)
                                                    rotation: Qt.quaternion(0.72292, 0.685172, -0.084074, -0.0292895)
                                                    Node {
                                                        id: bip01_R_Arm2
                                                        objectName: "Bip01 R Arm2"
                                                        position: Qt.vector3d(0.185838, -1.49012e-08, -2.98023e-08)
                                                        rotation: Qt.quaternion(0.749211, -6.52612e-09, 9.24534e-09, -0.662332)
                                                        Node {
                                                            id: bip01_R_Hand
                                                            objectName: "Bip01 R Hand"
                                                            position: Qt.vector3d(0.199647, 2.98023e-08, -3.72529e-08)
                                                            rotation: Qt.quaternion(0.967751, 0.233817, -0.0737512, -0.0578643)
                                                            Node {
                                                                id: bip01_R_Finger0
                                                                objectName: "Bip01 R Finger0"
                                                                position: Qt.vector3d(0.10771, 0.0286539, 0.0106372)
                                                                rotation: Qt.quaternion(0.763439, 0.044996, 0.0130607, 0.644178)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: bip01_Head
                                                objectName: "Bip01 Head"
                                                position: Qt.vector3d(0.0574743, -9.31323e-10, -1.81899e-12)
                                                rotation: Qt.quaternion(0.756056, 2.25709e-07, 1.78859e-06, -0.654507)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: dummy08
                                                    objectName: "Dummy08"
                                                    position: Qt.vector3d(-0.171346, 0.0661002, -8.40002e-07)
                                                    rotation: Qt.quaternion(0.642788, 3.83022e-07, 3.21391e-07, -0.766044)
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: dummy05
                                objectName: "Dummy05"
                                position: Qt.vector3d(0.0699688, -0.213819, 0.0374938)
                                rotation: Qt.quaternion(0.000398354, 4.99402e-07, -1.5002e-06, 1)
                            }
                            Node {
                                id: dummy07
                                objectName: "Dummy07"
                                position: Qt.vector3d(0.0672044, -0.21154, -0.0461058)
                                rotation: Qt.quaternion(0.000398354, 4.99402e-07, -1.5002e-06, 1)
                            }
                        }
                        Node {
                            id: dummy03
                            objectName: "Dummy03"
                            position: Qt.vector3d(-0.0312002, 0.152729, 8.40004e-07)
                            rotation: Qt.quaternion(0.000398354, 4.99402e-07, -1.5002e-06, 1)
                        }
                    }
                    Node {
                        id: bip01_Tail
                        objectName: "Bip01 Tail"
                        position: Qt.vector3d(-0.0664353, -0.00573824, -1.09998e-07)
                        rotation: Qt.quaternion(0.0219836, -5.21863e-07, -9.88766e-07, 0.999758)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Tail1
                            objectName: "Bip01 Tail1"
                            position: Qt.vector3d(0.389806, -0.000224397, -1.81899e-12)
                            rotation: Qt.quaternion(0.999774, 4.99887e-07, 1.06271e-08, 0.0212484)
                            Node {
                                id: bip01_Tail2
                                objectName: "Bip01 Tail2"
                                position: Qt.vector3d(0.282061, -0.00019028, -9.09495e-12)
                                rotation: Qt.quaternion(0.999749, -6.04113e-14, 3.63889e-12, -0.0223811)
                                Node {
                                    id: bip01_Tail3
                                    objectName: "Bip01 Tail3"
                                    position: Qt.vector3d(0.239219, -0.000160486, -1.63709e-11)
                                    rotation: Qt.quaternion(0.999774, -4.99887e-07, -1.06217e-08, 0.0212484)
                                    Node {
                                        id: bip01_Tail4
                                        objectName: "Bip01 Tail4"
                                        position: Qt.vector3d(0.201729, -0.00012389, 2.36469e-11)
                                        rotation: Qt.quaternion(0.999749, 4.99875e-07, -1.11896e-08, -0.0223811)
                                    }
                                }
                            }
                        }
                        Node {
                            id: dummy04
                            objectName: "Dummy04"
                            position: Qt.vector3d(0.161612, 0.119753, 9.69992e-07)
                            rotation: Qt.quaternion(0.999758, 1.51063e-06, -4.66902e-07, 0.0219832)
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
        endFrame: 10000
        currentFrame: 0
        KeyframeGroup {
            target: dummy04
            property: "position"
            keyframeSource: "animations/dummy04_position_0.qad"
        }
        KeyframeGroup {
            target: dummy04
            property: "rotation"
            keyframeSource: "animations/dummy04_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail4
            property: "position"
            keyframeSource: "animations/bip01_Tail4_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail4
            property: "rotation"
            keyframeSource: "animations/bip01_Tail4_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail3
            property: "position"
            keyframeSource: "animations/bip01_Tail3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail3
            property: "rotation"
            keyframeSource: "animations/bip01_Tail3_rotation_0.qad"
        }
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
            target: bip01_Tail
            property: "position"
            keyframeSource: "animations/bip01_Tail_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail
            property: "rotation"
            keyframeSource: "animations/bip01_Tail_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy03
            property: "position"
            keyframeSource: "animations/dummy03_position_0.qad"
        }
        KeyframeGroup {
            target: dummy03
            property: "rotation"
            keyframeSource: "animations/dummy03_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy07
            property: "position"
            keyframeSource: "animations/dummy07_position_0.qad"
        }
        KeyframeGroup {
            target: dummy07
            property: "rotation"
            keyframeSource: "animations/dummy07_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy05
            property: "position"
            keyframeSource: "animations/dummy05_position_0.qad"
        }
        KeyframeGroup {
            target: dummy05
            property: "rotation"
            keyframeSource: "animations/dummy05_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy08
            property: "position"
            keyframeSource: "animations/dummy08_position_0.qad"
        }
        KeyframeGroup {
            target: dummy08
            property: "rotation"
            keyframeSource: "animations/dummy08_rotation_0.qad"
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
            target: bip01_Spine4
            property: "position"
            keyframeSource: "animations/bip01_Spine4_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine4
            property: "rotation"
            keyframeSource: "animations/bip01_Spine4_rotation_0.qad"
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
