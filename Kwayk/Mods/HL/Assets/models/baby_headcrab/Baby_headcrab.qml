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
        id: images_babychrome_png_texture
        objectName: "images/babychrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babychrome.png"
    }
    StudioMaterial {
        id: babychrome_material
        objectName: "babychrome"
        colorMap: images_babychrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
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
            bone05,
            bone06,
            bone03,
            bone08
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.0897672, -0.980724, -0.17356, 0.0564612, 0.995837, 0.0911508, -1.47708e-06, 0.0363145, 0.0158215, -0.172837, 0.984824, 0.0393719, 0, 0, 0, 1),
            Qt.matrix4x4(-0.305698, -0.93862, -0.159817, 0.0110303, 0.951997, -0.29853, -0.0676863, 0.0441085, 0.0158215, -0.172837, 0.984824, 0.0393719, 0, 0, 0, 1),
            Qt.matrix4x4(0.089768, -0.980724, 0.173562, 0.0566186, 0.995837, 0.0911512, -1.48267e-06, 0.0363145, -0.015819, 0.17284, 0.984823, -0.038479, 0, 0, 0, 1),
            Qt.matrix4x4(-0.305697, -0.93862, 0.15982, 0.0111753, 0.951997, -0.298529, 0.0676845, 0.0441699, -0.0158189, 0.17284, 0.984823, -0.038479, 0, 0, 0, 1),
            Qt.matrix4x4(0.798832, -0.601554, 2.40145e-08, 0.0700367, -0.601554, -0.798832, 5.488e-06, 0.0234795, -3.25234e-06, -4.39844e-06, -1, -0.000453263, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, 0.0276999, -1, 5.96059e-07, 2.98455e-06, 0.0132361, 5.36427e-07, 1, -4.62253e-06, -0.0259788, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, 0.0299327, -1, 5.96059e-07, 2.98455e-06, 0.0485518, 5.36427e-07, 1, -4.62253e-06, -0.0259788, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, -0.0264313, -1, 5.96059e-07, 2.98455e-06, 0.0126897, 5.36427e-07, 1, -4.62253e-06, -0.0263265, 0, 0, 0, 1),
            Qt.matrix4x4(-3.04373e-06, -4.63685e-06, -1, -0.0307466, -1, 5.96059e-07, 2.98455e-06, 0.0494834, 5.36427e-07, 1, -4.62253e-06, -0.0263265, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: baby_headcrab
        objectName: "baby_headcrab"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_baby_headcrab_0_mesh.mesh"
                skin: skin
                materials: [
                    babychrome_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.000177922, 0.0588676, 0.0418526)
                rotation: Qt.quaternion(0.500009, -0.500009, 0.499991, 0.499991)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-4.09782e-08, 4.47035e-08, 0.0285216)
                        rotation: Qt.quaternion(-0.0870201, 0.0454497, 0.995161, 0.00397377)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.0291027, 3.72529e-09, -3.72529e-09)
                            rotation: Qt.quaternion(0.980006, -9.50324e-10, 6.53347e-10, -0.198969)
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(4.09782e-08, -2.98023e-08, -0.0285216)
                        rotation: Qt.quaternion(0.0870215, 0.0454498, 0.995161, -0.00397483)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.0291027, 0, 3.72529e-09)
                            rotation: Qt.quaternion(0.980006, -1.42548e-09, -3.35583e-09, -0.198969)
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.00201935, 3.12366e-05, 4.99131e-09)
                        rotation: Qt.quaternion(0.446344, -1.78755e-06, -1.34338e-06, 0.894861)
                        Node {
                            id: bip01_Neck
                            objectName: "Bip01 Neck"
                            position: Qt.vector3d(0.0652352, -2.24821e-06, 1.45519e-11)
                            rotation: Qt.quaternion(1, 0, -9.09495e-13, 0)
                            Node {
                                id: bone04
                                objectName: "Bone04"
                                position: Qt.vector3d(-0.00851983, 0.000992266, -0.0232793)
                                rotation: Qt.quaternion(0.632763, 0.315613, -0.632762, 0.315613)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bone05
                                    objectName: "Bone05"
                                    position: Qt.vector3d(-0.00487391, -0.010349, 0)
                                    rotation: Qt.quaternion(1, 1.42109e-14, 6.0652e-14, 0)
                                    Node {
                                        id: bone06
                                        objectName: "Bone06"
                                        position: Qt.vector3d(-0.00223282, -0.0353157, -1.86265e-09)
                                        rotation: Qt.quaternion(1, 1.42109e-14, 6.0652e-14, 0)
                                    }
                                }
                            }
                            Node {
                                id: bone01
                                objectName: "Bone01"
                                position: Qt.vector3d(-0.00924425, 0.00110252, 0.0212085)
                                rotation: Qt.quaternion(0.632763, 0.315613, -0.632762, 0.315613)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bone02
                                    objectName: "Bone02"
                                    Node {
                                        id: bone03
                                        objectName: "Bone03"
                                        position: Qt.vector3d(0.00476955, -0.0104476, 0)
                                        rotation: Qt.quaternion(1, 1.42109e-14, 6.0652e-14, 0)
                                        Node {
                                            id: bone08
                                            objectName: "Bone08"
                                            position: Qt.vector3d(0.00431531, -0.0367937, 0)
                                            rotation: Qt.quaternion(1, 1.42109e-14, 6.0652e-14, 0)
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
