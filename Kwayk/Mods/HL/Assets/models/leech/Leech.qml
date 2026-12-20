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
        id: images_mouth2_png_texture
        objectName: "images/mouth2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/mouth2.png"
    }
    Texture {
        id: images_Sidemap_png_texture
        objectName: "images/Sidemap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sidemap.png"
    }
    StudioMaterial {
        id: mouth2_material
        objectName: "mouth2"
        colorMap: images_mouth2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sidemap_material
        objectName: "Sidemap"
        colorMap: images_Sidemap_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bone15,
            bone16,
            bone10,
            bone11,
            dummy01,
            bone02,
            bone03,
            bone04,
            bone05,
            bone06,
            bone12
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0533205, -5.96048e-08, 1, 4.17233e-07, -0.00191502, 4.17233e-07, 3.27826e-07, -1, -2.15336e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-0.81933, 0.573323, -2.93881e-08, 0.0449293, 0.573323, 0.81933, 5.29801e-07, -0.0334095, 4.17233e-07, 3.27826e-07, -1, -2.15336e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0571923, -5.96048e-08, 1, 4.17233e-07, 0.00538138, 4.17233e-07, 3.27826e-07, -1, -2.15336e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0578718, -5.96048e-08, 1, 4.17233e-07, 0.00785073, 4.17233e-07, 3.27826e-07, -1, -2.15336e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.051276, -5.96048e-08, 1, 4.17233e-07, -0.000425817, 4.17233e-07, 3.27826e-07, -1, -2.15336e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-0.97632, -1.87305e-07, 0.216331, 0.0488527, -5.96048e-08, 1, 4.17233e-07, -0.00137376, -0.216331, 2.94274e-07, -0.97632, 0.0108247, 0, 0, 0, 1),
            Qt.matrix4x4(-0.852786, -2.7287e-07, 0.522261, 0.021155, -5.96048e-08, 1, 4.17233e-07, -0.00121897, -0.522261, 2.17307e-07, -0.852786, 0.018728, 0, 0, 0, 1),
            Qt.matrix4x4(-0.999848, -1.13472e-07, -0.0174444, 0.00257127, -5.96048e-08, 1, 4.17233e-07, -0.00106418, 0.0174446, 3.29855e-07, -0.999848, 0.0205645, 0, 0, 0, 1),
            Qt.matrix4x4(-0.883064, 4.8564e-08, -0.469254, -0.0303109, -5.96048e-08, 1, 4.17233e-07, -0.000599797, 0.469254, 3.4543e-07, -0.883064, 0.0385123, 0, 0, 0, 1),
            Qt.matrix4x4(-0.552353, 2.07433e-07, -0.83361, -0.0187497, -5.96048e-08, 1, 4.17233e-07, -0.000754597, 0.833611, 2.8045e-07, -0.552353, 0.053991, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0626704, -5.96048e-08, 1, 4.17233e-07, 0.0112562, 4.17233e-07, 3.27826e-07, -1, -2.15336e-08, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: leech
        objectName: "leech"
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
                    mouth2_material,
                    sidemap_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: dummy01
                objectName: "Dummy01"
                position: Qt.vector3d(2.44141e-05, 0.00042582, -0.0512516)
                rotation: Qt.quaternion(0.748967, 2.22582e-07, -0.662608, 1.11913e-08)
                Node {
                    id: bone01
                    objectName: "Bone01"
                    position: Qt.vector3d(0.00123837, 0.00094794, -9.31323e-10)
                    rotation: Qt.quaternion(0.993077, -2.68311e-15, 0.117467, 7.15496e-15)
                    Node {
                        id: bone02
                        objectName: "Bone02"
                        Node {
                            id: bone03
                            objectName: "Bone03"
                            position: Qt.vector3d(0.0227549, -0.00015479, -1.86265e-09)
                            rotation: Qt.quaternion(0.956351, 3.71487e-15, 0.292219, -3.71486e-15)
                            Node {
                                id: bone04
                                objectName: "Bone04"
                                position: Qt.vector3d(0.0300303, -0.00015479, 1.86265e-09)
                                rotation: Qt.quaternion(0.911859, 2.24027e-14, -0.410504, 0)
                                Node {
                                    id: bone05
                                    objectName: "Bone05"
                                    position: Qt.vector3d(0.0470578, -0.00046438, 0)
                                    rotation: Qt.quaternion(0.972398, -1.82678e-15, -0.233329, -7.30712e-15)
                                    Node {
                                        id: bone06
                                        objectName: "Bone06"
                                        position: Qt.vector3d(0.0119192, 0.0001548, -3.72529e-09)
                                        rotation: Qt.quaternion(0.969262, -1.09961e-14, -0.246031, -8.73895e-22)
                                    }
                                }
                            }
                        }
                    }
                }
                Node {
                    id: bone15
                    objectName: "Bone15"
                    Node {
                        id: bone16
                        objectName: "Bone16"
                        position: Qt.vector3d(-0.00264584, -0.00030062, -9.31323e-10)
                        rotation: Qt.quaternion(0.953763, 1.95294e-09, -1.95294e-09, 0.300558)
                    }
                }
                Node {
                    id: bone09
                    objectName: "Bone09"
                    Node {
                        id: bone10
                        objectName: "Bone10"
                        Node {
                            id: bone11
                            objectName: "Bone11"
                            Node {
                                id: bone12
                                objectName: "Bone12"
                            }
                        }
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: swim_timeline
        objectName: "swim"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 750
        currentFrame: 0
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
            target: dummy01
            property: "position"
            keyframeSource: "animations/dummy01_position_0.qad"
        }
        KeyframeGroup {
            target: dummy01
            property: "rotation"
            keyframeSource: "animations/dummy01_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "swim": swim_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        swim_timeline,
    ]
}
