import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: body_0

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_HGUN_Bottom1_png_texture
        objectName: "images/HGUN_Bottom1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HGUN_Bottom1.png"
    }
    Texture {
        id: images_HGUN_Cheek1_png_texture
        objectName: "images/HGUN_Cheek1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HGUN_Cheek1.png"
    }
    Texture {
        id: images_HGUN_Horn1_png_texture
        objectName: "images/HGUN_Horn1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HGUN_Horn1.png"
    }
    Texture {
        id: images_HGUN_Back1_png_texture
        objectName: "images/HGUN_Back1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HGUN_Back1.png"
    }
    StudioMaterial {
        id: hgun_Bottom1_material
        objectName: "HGUN_Bottom1"
        colorMap: images_HGUN_Bottom1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hgun_Cheek1_material
        objectName: "HGUN_Cheek1"
        colorMap: images_HGUN_Cheek1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hgun_Horn1_material
        objectName: "HGUN_Horn1"
        colorMap: images_HGUN_Horn1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hgun_Back1_material
        objectName: "HGUN_Back1"
        colorMap: images_HGUN_Back1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_Pelvis,
            bip01_Spine1,
            bip01_Neck,
            bip01_Head,
            bone01,
            bone13,
            bone15,
            bone09,
            bone10,
            bone05,
            bone06,
            bone02,
            dummy07,
            dummy08
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, -3.86607e-07, -1.19236e-06, 0.061991, -4.18098e-07, -1, -0.000691563, 0.00972483, -1.25161e-06, 0.000691473, -1, 0.00698758, 0, 0, 0, 1),
            Qt.matrix4x4(0.998672, 0.0515138, 3.32267e-05, -0.00336626, 0.0515138, -0.998672, -0.000686764, 0.00961077, -2.2548e-06, 0.000687474, -1, 0.00698755, 0, 0, 0, 1),
            Qt.matrix4x4(0.999678, 0.0253669, 1.52468e-05, -0.0616931, 0.0253669, -0.999678, -0.000687398, 0.0112377, -2.2548e-06, 0.000687474, -1, 0.00698755, 0, 0, 0, 1),
            Qt.matrix4x4(0.984823, 0.173561, 0.000117172, -0.0738221, 0.173561, -0.984823, -0.000676509, 0.000276474, -2.08123e-06, 0.000686489, -1, 0.00698755, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000797017, 1.56893e-06, 0.111064, 0.00079705, 0.999999, 0.000690577, -0.0482202, -1.07804e-06, 0.000690488, -1, 0.00366731, 0, 0, 0, 1),
            Qt.matrix4x4(-1.58032e-06, 0.000690354, -1, -0.0489745, -1, 0.000797453, 2.16081e-06, 0.0366231, 0.000797575, 0.999999, 0.000690502, -0.0135088, 0, 0, 0, 1),
            Qt.matrix4x4(-1.58032e-06, 0.000690354, -1, 0.060365, -1, 0.000797453, 2.16081e-06, 0.0345793, 0.000797575, 0.999999, 0.000690502, -0.0135089, 0, 0, 0, 1),
            Qt.matrix4x4(-1.75341e-06, 0.000686489, -1, -0.0530619, -1, 0.000798045, 2.21749e-06, 0.0973924, 0.000798033, 0.999999, 0.000686639, 4.41237e-05, 0, 0, 0, 1),
            Qt.matrix4x4(-1.75341e-06, 0.000686489, -1, -0.0653243, -1, 0.000798045, 2.21749e-06, 0.150529, 0.000798033, 0.999999, 0.000686639, 4.41337e-05, 0, 0, 0, 1),
            Qt.matrix4x4(-1.75341e-06, 0.000686489, -1, 0.0654744, -1, 0.000798045, 2.21749e-06, 0.0994361, 0.000798033, 0.999999, 0.000686639, 4.47669e-05, 0, 0, 0, 1),
            Qt.matrix4x4(-1.75341e-06, 0.000686489, -1, 0.0797805, -1, 0.000798045, 2.21749e-06, 0.148486, 0.000798033, 0.999999, 0.000686639, 4.47769e-05, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000797017, 1.56893e-06, 0.146521, 0.00079705, 0.999999, 0.000690577, -0.0466787, -1.07804e-06, 0.000690488, -1, 0.00366731, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000797125, 1.74335e-06, 0.0065688, 0.000797158, 0.999999, 0.000690562, -0.0443663, -1.2524e-06, 0.000690473, -1, 0.0525945, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000797125, 1.74335e-06, 0.00631943, 0.000797158, 0.999999, 0.000690562, -0.0443662, -1.2524e-06, 0.000690473, -1, -0.0433847, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: v_hgun
        objectName: "v_hgun"
        Model {
            castsShadows: false
            id: body_0
            objectName: "body_0"
            source: "meshes/body_0_mesh.mesh"
            skin: skin
            materials: [
                hgun_Bottom1_material,
                hgun_Cheek1_material,
                hgun_Horn1_material,
                hgun_Back1_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.0849674, -0.127258, -0.0649993)
                rotation: Qt.quaternion(-4.89027e-07, -0.706863, 0.707351, 4.46874e-07)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(1.81347e-05, 0, -8.49366e-07)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0585971, -4.65959e-05, -7.45058e-09)
                            rotation: Qt.quaternion(0.999658, 1.64284e-11, -3.9804e-13, -0.0261635)
                            Node {
                                id: bip01_Neck
                                objectName: "Bip01 Neck"
                                position: Qt.vector3d(0.0585998, -8.9854e-06, 0)
                                rotation: Qt.quaternion(0.999914, -2.07105e-11, 2.27393e-13, 0.0130831)
                                Node {
                                    id: bip01_Head
                                    objectName: "Bip01 Head"
                                    position: Qt.vector3d(0.0112691, 1.49012e-08, 7.45058e-09)
                                    rotation: Qt.quaternion(0.997223, -4.98623e-07, 3.72304e-08, -0.0744685)
                                    Node {
                                        id: dummy04
                                        objectName: "Dummy04"
                                        position: Qt.vector3d(0.022071, 0.0173, 0.0518745)
                                        rotation: Qt.quaternion(0.454327, 0.541837, -0.454327, 0.541836)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone09
                                            objectName: "Bone09"
                                            Node {
                                                id: bone10
                                                objectName: "Bone10"
                                                position: Qt.vector3d(0.0122624, -0.053137, -1.49012e-08)
                                                rotation: Qt.quaternion(1, 0, -1.9517e-11, 2.84217e-14)
                                            }
                                        }
                                    }
                                    Node {
                                        id: dummy05
                                        objectName: "Dummy05"
                                        position: Qt.vector3d(0.0222612, 0.0173343, -0.0495025)
                                        rotation: Qt.quaternion(0.454327, 0.541837, -0.454327, 0.541836)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone05
                                            objectName: "Bone05"
                                            Node {
                                                id: bone06
                                                objectName: "Bone06"
                                                position: Qt.vector3d(-0.0143061, -0.0490495, 0)
                                                rotation: Qt.quaternion(1, 0, -1.9517e-11, 2.84217e-14)
                                            }
                                        }
                                    }
                                    Node {
                                        id: dummy06
                                        objectName: "Dummy06"
                                        position: Qt.vector3d(0.042228, -0.028929, 0.00162014)
                                        rotation: Qt.quaternion(-0.0875087, 6.73101e-07, -1.94854e-06, 0.996164)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone01
                                            objectName: "Bone01"
                                            Node {
                                                id: bone02
                                                objectName: "Bone02"
                                                position: Qt.vector3d(-0.0354566, -0.00154158, 0)
                                                rotation: Qt.quaternion(1, -2.91593e-11, 5.68434e-14, 0)
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: dummy10
                                objectName: "Dummy10"
                                position: Qt.vector3d(0.0327283, -0.0011214, 0.0554679)
                                rotation: Qt.quaternion(-0.0261639, 5.39074e-07, -1.4864e-06, 0.999658)
                                Node {
                                    id: bone13
                                    objectName: "Bone13"
                                    position: Qt.vector3d(-0.00113936, 0.000903323, 0.000494093)
                                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                            }
                            Node {
                                id: dummy09
                                objectName: "Dummy09"
                                position: Qt.vector3d(0.0307287, -0.0019978, -0.0537682)
                                rotation: Qt.quaternion(-0.0261639, 5.39074e-07, -1.4864e-06, 0.999658)
                                Node {
                                    id: bone15
                                    objectName: "Bone15"
                                    position: Qt.vector3d(-0.0011382, 0.000132523, 0.000390708)
                                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                            }
                            Node {
                                id: dummy07
                                objectName: "Dummy07"
                                position: Qt.vector3d(0.00551429, -0.0343511, -0.0456071)
                                rotation: Qt.quaternion(-0.0261639, 5.39074e-07, -1.4864e-06, 0.999658)
                            }
                            Node {
                                id: dummy08
                                objectName: "Dummy08"
                                position: Qt.vector3d(0.00526536, -0.0343643, 0.0503721)
                                rotation: Qt.quaternion(-0.0261639, 5.39074e-07, -1.4864e-06, 0.999658)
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
        endFrame: 1875
        currentFrame: 0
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
            target: dummy09
            property: "position"
            keyframeSource: "animations/dummy09_position_0.qad"
        }
        KeyframeGroup {
            target: dummy09
            property: "rotation"
            keyframeSource: "animations/dummy09_rotation_0.qad"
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
            target: dummy10
            property: "position"
            keyframeSource: "animations/dummy10_position_0.qad"
        }
        KeyframeGroup {
            target: dummy10
            property: "rotation"
            keyframeSource: "animations/dummy10_rotation_0.qad"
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
            target: dummy06
            property: "position"
            keyframeSource: "animations/dummy06_position_0.qad"
        }
        KeyframeGroup {
            target: dummy06
            property: "rotation"
            keyframeSource: "animations/dummy06_rotation_0.qad"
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
