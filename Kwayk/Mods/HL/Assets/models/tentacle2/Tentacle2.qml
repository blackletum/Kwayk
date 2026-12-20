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
        id: images_Tent_Side_Mid_png_texture
        objectName: "images/Tent_Side-Mid.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Side-Mid.png"
    }
    Texture {
        id: images_Tent_Toe1_png_texture
        objectName: "images/Tent_Toe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Toe1.png"
    }
    Texture {
        id: images_Tent_Tounge1_png_texture
        objectName: "images/Tent_Tounge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Tounge1.png"
    }
    Texture {
        id: images_Tent_Eye1_png_texture
        objectName: "images/Tent_Eye1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Eye1.png"
    }
    Texture {
        id: images_Tent_Neck1_png_texture
        objectName: "images/Tent_Neck1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Neck1.png"
    }
    Texture {
        id: images_Tent_Back2_png_texture
        objectName: "images/Tent_Back2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Back2.png"
    }
    Texture {
        id: images_Tent_ToungeTip1_png_texture
        objectName: "images/Tent_ToungeTip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_ToungeTip1.png"
    }
    Texture {
        id: images_Tent_Lip1_png_texture
        objectName: "images/Tent_Lip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Lip1.png"
    }
    Texture {
        id: images_Tent_Hook2_png_texture
        objectName: "images/Tent_Hook2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Hook2.png"
    }
    Texture {
        id: images_Tent_Hook3_png_texture
        objectName: "images/Tent_Hook3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Hook3.png"
    }
    Texture {
        id: images_Tent_Side_Btm_png_texture
        objectName: "images/Tent_Side-Btm.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Side-Btm.png"
    }
    Texture {
        id: images_Tent_Claw1_png_texture
        objectName: "images/Tent_Claw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Claw1.png"
    }
    Texture {
        id: images_Tent_Throat1_png_texture
        objectName: "images/Tent_Throat1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Throat1.png"
    }
    Texture {
        id: images_Tent_Side1_png_texture
        objectName: "images/Tent_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tent_Side1.png"
    }
    Skin {
        id: skin
        joints: [
            bone02,
            bone03,
            bone04,
            bone05,
            bone06,
            bone07,
            bone08,
            bone01,
            bone09,
            dummy03,
            bone11,
            dummy02,
            bone15,
            bone22,
            bone19,
            bone20,
            bone21,
            bone12,
            bone13,
            bone16,
            bone17
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, -0.00126204, -5.96048e-08, 1, 4.17233e-07, -1.24453, 4.17233e-07, 3.27826e-07, -1, -0.0211668, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0229775, -5.96048e-08, 1, 4.17233e-07, -2.33343, 4.17233e-07, 3.27826e-07, -1, -0.0544436, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.107816, -5.96048e-08, 1, 4.17233e-07, -3.36361, 4.17233e-07, 3.27826e-07, -1, -0.0544436, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.180534, -5.96048e-08, 1, 4.17233e-07, -4.16351, 4.17233e-07, 3.27826e-07, -1, -0.0544436, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.241133, -5.96048e-08, 1, 4.17233e-07, -4.90282, 4.17233e-07, 3.27826e-07, -1, -0.0544436, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.313852, -5.96048e-08, 1, 4.17233e-07, -5.67848, 4.17233e-07, 3.27826e-07, -1, -0.0544436, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.38657, -5.96048e-08, 1, 4.17233e-07, -6.36509, 4.17233e-07, 3.27826e-07, -1, -0.0634653, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, -0.0133819, -5.96048e-08, 1, 4.17233e-07, -0.0338077, 4.17233e-07, 3.27826e-07, -1, -3.86488e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.459289, -5.96048e-08, 1, 4.17233e-07, -7.05592, 4.17233e-07, 3.27826e-07, -1, -0.0634653, 0, 0, 0, 1),
            Qt.matrix4x4(4.89366e-08, 3.43618e-07, -1, -0.197245, -5.96047e-08, 1, 4.17233e-07, -7.79128, 1, 1.19209e-07, -6.14672e-08, -0.798388, 0, 0, 0, 1),
            Qt.matrix4x4(4.89366e-08, 3.43618e-07, -1, -0.241972, -5.96047e-08, 1, 4.17233e-07, -7.81577, 1, 1.19209e-07, -6.14672e-08, -0.805596, 0, 0, 0, 1),
            Qt.matrix4x4(4.89366e-08, 3.43618e-07, -1, 0.0955072, -5.96047e-08, 1, 4.17233e-07, -7.79194, 1, 1.19209e-07, -6.14672e-08, -0.797892, 0, 0, 0, 1),
            Qt.matrix4x4(4.89366e-08, 3.43618e-07, -1, 0.158, -5.96047e-08, 1, 4.17233e-07, -7.80607, 1, 1.19209e-07, -6.14672e-08, -0.807252, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 3.27826e-07, 1.71543e-07, 0.906007, 3.57628e-07, 1, 4.65361e-07, -7.74902, -4.04704e-08, 4.03223e-07, -1, -0.0734967, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 3.27826e-07, 1.71543e-07, 0.783263, 3.57628e-07, 1, 4.65361e-07, -7.76035, -4.04704e-08, 4.03223e-07, -1, -0.0734967, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 3.27826e-07, 1.71543e-07, 0.82676, 3.57628e-07, 1, 4.65361e-07, -7.76094, -4.04704e-08, 4.03223e-07, -1, -0.0734967, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 3.27826e-07, 1.71543e-07, 0.869065, 3.57628e-07, 1, 4.65361e-07, -7.75558, -4.04704e-08, 4.03223e-07, -1, -0.0734967, 0, 0, 0, 1),
            Qt.matrix4x4(4.89366e-08, 3.43618e-07, -1, -0.394398, -5.96047e-08, 1, 4.17233e-07, -7.88367, 1, 1.19209e-07, -6.14672e-08, -0.805596, 0, 0, 0, 1),
            Qt.matrix4x4(4.89366e-08, 3.43618e-07, -1, -0.478063, -5.96047e-08, 1, 4.17233e-07, -7.92042, 1, 1.19209e-07, -6.14672e-08, -0.948361, 0, 0, 0, 1),
            Qt.matrix4x4(4.89366e-08, 3.43618e-07, -1, 0.296569, -5.96047e-08, 1, 4.17233e-07, -7.86982, 1, 1.19209e-07, -6.14672e-08, -0.807252, 0, 0, 0, 1),
            Qt.matrix4x4(4.89366e-08, 3.43618e-07, -1, 0.353448, -5.96047e-08, 1, 4.17233e-07, -7.89476, 1, 1.19209e-07, -6.14672e-08, -0.935803, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: tent_Hook3_material
        objectName: "Tent_Hook3"
        colorMap: images_Tent_Hook3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Side_Mid_material
        objectName: "Tent_Side-Mid"
        colorMap: images_Tent_Side_Mid_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Toe1_material
        objectName: "Tent_Toe1"
        colorMap: images_Tent_Toe1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Side1_material
        objectName: "Tent_Side1"
        colorMap: images_Tent_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Tounge1_material
        objectName: "Tent_Tounge1"
        colorMap: images_Tent_Tounge1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Eye1_material
        objectName: "Tent_Eye1"
        colorMap: images_Tent_Eye1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Throat1_material
        objectName: "Tent_Throat1"
        colorMap: images_Tent_Throat1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Neck1_material
        objectName: "Tent_Neck1"
        colorMap: images_Tent_Neck1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Back2_material
        objectName: "Tent_Back2"
        colorMap: images_Tent_Back2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Claw1_material
        objectName: "Tent_Claw1"
        colorMap: images_Tent_Claw1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_ToungeTip1_material
        objectName: "Tent_ToungeTip1"
        colorMap: images_Tent_ToungeTip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Lip1_material
        objectName: "Tent_Lip1"
        colorMap: images_Tent_Lip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Side_Btm_material
        objectName: "Tent_Side-Btm"
        colorMap: images_Tent_Side_Btm_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tent_Hook2_material
        objectName: "Tent_Hook2"
        colorMap: images_Tent_Hook2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: tentacle2
        objectName: "tentacle2"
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
                    tent_Side_Mid_material,
                    tent_Side1_material,
                    tent_Throat1_material,
                    tent_Claw1_material,
                    tent_Side_Btm_material,
                    tent_Hook3_material,
                    tent_Hook2_material,
                    tent_Lip1_material,
                    tent_ToungeTip1_material,
                    tent_Back2_material,
                    tent_Neck1_material,
                    tent_Eye1_material,
                    tent_Tounge1_material,
                    tent_Toe1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: dummy01
                objectName: "Dummy01"
                position: Qt.vector3d(-0.0580711, -9.82219, 0.014102)
                rotation: Qt.quaternion(0.698075, -1.46421e-07, -0.716025, -8.50508e-08)
                Node {
                    id: bone01
                    objectName: "Bone01"
                    position: Qt.vector3d(0.0626579, -0.0213718, 0)
                    rotation: Qt.quaternion(1, -3.46987e-18, -4.65661e-10, 0)
                    Node {
                        id: bone02
                        objectName: "Bone02"
                        position: Qt.vector3d(-0.0121199, 1.21073, 0.0211667)
                        rotation: Qt.quaternion(1, -3.46987e-18, -4.65661e-10, 0)
                        Node {
                            id: bone03
                            objectName: "Bone03"
                            position: Qt.vector3d(-0.0242396, 1.08889, 0.0332768)
                            rotation: Qt.quaternion(0.999658, 3.87323e-15, -4.65821e-10, -0.0261585)
                            Node {
                                id: bone04
                                objectName: "Bone04"
                                position: Qt.vector3d(-0.0848384, 1.03018, 0)
                                rotation: Qt.quaternion(0.999848, 5.82165e-11, 0, -0.017442)
                                Node {
                                    id: bone05
                                    objectName: "Bone05"
                                    position: Qt.vector3d(-0.0727186, 0.799904, 0)
                                    rotation: Qt.quaternion(0.999391, 0.00131456, 0.000130454, 0.0348563)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bone06
                                        objectName: "Bone06"
                                        position: Qt.vector3d(-0.0605988, 0.739305, 0)
                                        rotation: Qt.quaternion(0.998137, -0.00153274, -0.000180259, -0.0609956)
                                        Node {
                                            id: bone07
                                            objectName: "Bone07"
                                            position: Qt.vector3d(-0.0727186, 0.775665, 7.45058e-09)
                                            rotation: Qt.quaternion(0.998635, -0.0369057, -0.00388416, 0.0367456)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone08
                                                objectName: "Bone08"
                                                position: Qt.vector3d(-0.0727187, 0.686613, 0.00902173)
                                                rotation: Qt.quaternion(0.999836, 0.00145061, 0.00462992, 0.0174673)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone09
                                                    objectName: "Bone09"
                                                    position: Qt.vector3d(-0.0727185, 0.690826, 1.49012e-08)
                                                    rotation: Qt.quaternion(0.990471, 0.000319195, 0.0102344, -0.137341)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bone10
                                                        objectName: "Bone10"
                                                        position: Qt.vector3d(-0.0484791, 0.278754, 0)
                                                        rotation: Qt.quaternion(1, -5.2969e-09, 0, -1.49012e-08)
                                                        Node {
                                                            id: dummy04
                                                            objectName: "Dummy04"
                                                            position: Qt.vector3d(-0.108842, 0.437211, -0.00263438)
                                                            rotation: Qt.quaternion(0.699797, 0.101413, -0.699796, 0.101413)
                                                            Node {
                                                                id: dummy05
                                                                objectName: "Dummy05"
                                                                position: Qt.vector3d(0.0164546, 0.0313077, 0.153471)
                                                                rotation: Qt.quaternion(0.699797, -0.101413, 0.699797, -0.101413)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bone19
                                                                    objectName: "Bone19"
                                                                    position: Qt.vector3d(-0.0106122, 0.00200665, -0.0037892)
                                                                    rotation: Qt.quaternion(1, -3.7835e-09, -9.8953e-10, -7.45058e-09)
                                                                    Node {
                                                                        id: bone20
                                                                        objectName: "Bone20"
                                                                        position: Qt.vector3d(-0.0434967, 0.000596046, 1.49012e-08)
                                                                        rotation: Qt.quaternion(1, -3.7835e-09, -9.8953e-10, -7.45058e-09)
                                                                        Node {
                                                                            id: bone21
                                                                            objectName: "Bone21"
                                                                            position: Qt.vector3d(-0.042305, -0.00536275, 0)
                                                                            rotation: Qt.quaternion(1, -3.7835e-09, -9.8953e-10, -7.45058e-09)
                                                                            Node {
                                                                                id: bone22
                                                                                objectName: "Bone22"
                                                                                position: Qt.vector3d(-0.0369425, -0.00655472, 1.49012e-08)
                                                                                rotation: Qt.quaternion(1, -3.7835e-09, -9.8953e-10, -7.45058e-09)
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: dummy03
                                                                objectName: "Dummy03"
                                                                position: Qt.vector3d(0.136415, 0.070204, 0.168793)
                                                                rotation: Qt.quaternion(0.989662, -0.14342, 5.88157e-11, -5.33017e-10)
                                                                Node {
                                                                    id: bone11
                                                                    objectName: "Bone11"
                                                                    position: Qt.vector3d(0.0447266, 0.0244884, 0.00720853)
                                                                    rotation: Qt.quaternion(0.930494, -1.60143e-08, 8.13224e-09, 0.366308)
                                                                    Node {
                                                                        id: bone12
                                                                        objectName: "Bone12"
                                                                        position: Qt.vector3d(0.152426, 0.0678993, 8.9407e-08)
                                                                        rotation: Qt.quaternion(0.958863, -0.208971, 0.192002, 0.00692353)
                                                                        Node {
                                                                            id: bone13
                                                                            objectName: "Bone13"
                                                                            position: Qt.vector3d(0.0836655, 0.0367506, 0.142765)
                                                                            rotation: Qt.quaternion(1, 2.23517e-08, 7.45058e-09, 7.45058e-09)
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: dummy02
                                                                objectName: "Dummy02"
                                                                position: Qt.vector3d(-0.156338, 0.0706916, 0.168131)
                                                                rotation: Qt.quaternion(0.989662, -0.14342, 5.88157e-11, -5.33017e-10)
                                                                Node {
                                                                    id: bone15
                                                                    objectName: "Bone15"
                                                                    position: Qt.vector3d(-0.0624931, 0.0141333, 0.00936007)
                                                                    rotation: Qt.quaternion(0.923957, -0.00967586, 0.10533, -0.367581)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                    Node {
                                                                        id: bone16
                                                                        objectName: "Bone16"
                                                                        position: Qt.vector3d(-0.138569, 0.063742, -5.96046e-08)
                                                                        rotation: Qt.quaternion(0.87605, -0.173552, -0.388531, -0.226848)
                                                                        Node {
                                                                            id: bone17
                                                                            objectName: "Bone17"
                                                                            position: Qt.vector3d(-0.0568783, 0.024947, 0.128551)
                                                                            rotation: Qt.quaternion(1, -3.72529e-09, 1.49012e-08, 8.88178e-16)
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
        }
    }

    // Animations:
    Timeline {
        id: pit_Idle_timeline
        objectName: "Pit_Idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: bone17
            property: "position"
            keyframeSource: "animations/bone17_position_0.qad"
        }
        KeyframeGroup {
            target: bone17
            property: "rotation"
            keyframeSource: "animations/bone17_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone16
            property: "position"
            keyframeSource: "animations/bone16_position_0.qad"
        }
        KeyframeGroup {
            target: bone16
            property: "rotation"
            keyframeSource: "animations/bone16_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone15
            property: "position"
            keyframeSource: "animations/bone15_position_0.qad"
        }
        KeyframeGroup {
            target: bone15
            property: "rotation"
            keyframeSource: "animations/bone15_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy02
            property: "position"
            keyframeSource: "animations/dummy02_position_0.qad"
        }
        KeyframeGroup {
            target: dummy02
            property: "rotation"
            keyframeSource: "animations/dummy02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone13
            property: "position"
            keyframeSource: "animations/bone13_position_0.qad"
        }
        KeyframeGroup {
            target: bone13
            property: "rotation"
            keyframeSource: "animations/bone13_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone12
            property: "position"
            keyframeSource: "animations/bone12_position_0.qad"
        }
        KeyframeGroup {
            target: bone12
            property: "rotation"
            keyframeSource: "animations/bone12_rotation_0.qad"
        }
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
            target: bone22
            property: "position"
            keyframeSource: "animations/bone22_position_0.qad"
        }
        KeyframeGroup {
            target: bone22
            property: "rotation"
            keyframeSource: "animations/bone22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone21
            property: "position"
            keyframeSource: "animations/bone21_position_0.qad"
        }
        KeyframeGroup {
            target: bone21
            property: "rotation"
            keyframeSource: "animations/bone21_rotation_0.qad"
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
            target: bone19
            property: "position"
            keyframeSource: "animations/bone19_position_0.qad"
        }
        KeyframeGroup {
            target: bone19
            property: "rotation"
            keyframeSource: "animations/bone19_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy01
            property: "position"
            keyframeSource: "animations/dummy01_position_0.qad"
        }
        KeyframeGroup {
            target: dummy01
            property: "rotation"
            keyframeSource: "animations/dummy01_rotation_0.qad"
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
            target: bone09
            property: "position"
            keyframeSource: "animations/bone09_position_0.qad"
        }
        KeyframeGroup {
            target: bone09
            property: "rotation"
            keyframeSource: "animations/bone09_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone10
            property: "position"
            keyframeSource: "animations/bone10_position_0.qad"
        }
        KeyframeGroup {
            target: bone10
            property: "rotation"
            keyframeSource: "animations/bone10_rotation_0.qad"
        }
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
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "Pit_Idle": pit_Idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        pit_Idle_timeline,
    ]
}
