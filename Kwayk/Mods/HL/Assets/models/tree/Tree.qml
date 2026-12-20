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
        id: images_treeside_png_texture
        objectName: "images/treeside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/treeside.png"
    }
    StudioMaterial {
        id: treeside_material
        objectName: "treeside"
        colorMap: images_treeside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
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
            bone08
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.00453108, -5.96048e-08, 1, 4.17233e-07, 0.0009191, 4.17233e-07, 3.27826e-07, -1, -1.58921e-09, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.113456, -5.96048e-08, 1, 4.17233e-07, -0.958449, 4.17233e-07, 3.27826e-07, -1, -3.15892e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.0829318, -5.96048e-08, 1, 4.17233e-07, -1.59121, 4.17233e-07, 3.27826e-07, -1, -5.15892e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.208488, -5.96048e-08, 1, 4.17233e-07, -1.77057, 4.17233e-07, 3.27826e-07, -1, -6.15892e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.422915, -5.96048e-08, 1, 4.17233e-07, -1.78486, 4.17233e-07, 3.27826e-07, -1, -6.15892e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.19209e-07, -3.27826e-07, 0.664375, -5.96048e-08, 1, 4.17233e-07, -1.50611, 4.17233e-07, 3.27826e-07, -1, -6.15892e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-0.999324, 0.0325013, 0.0172098, 0.809007, 0.0270076, 0.966186, -0.256426, -1.29805, -0.024962, -0.255788, -0.966411, 0.358831, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: tree
        objectName: "tree"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_tree_0_mesh.mesh"
                skin: skin
                materials: [
                    treeside_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bone01
                objectName: "Bone01"
                position: Qt.vector3d(3.87555e-05, -0.0009191, -0.00449232)
                rotation: Qt.quaternion(0.707107, -1.26441e-07, -0.707107, -1.26441e-07)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone02
                    objectName: "Bone02"
                    Node {
                        id: bone03
                        objectName: "Bone03"
                        position: Qt.vector3d(-0.108925, 0.959368, 2.99988e-08)
                        rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                        Node {
                            id: bone04
                            objectName: "Bone04"
                            position: Qt.vector3d(0.0305241, 0.632756, 2.00016e-08)
                            rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                            Node {
                                id: bone05
                                objectName: "Bone05"
                                position: Qt.vector3d(-0.125556, 0.179365, 1.00008e-08)
                                rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                                Node {
                                    id: bone06
                                    objectName: "Bone06"
                                    position: Qt.vector3d(-0.214428, 0.0142878, 3.63798e-12)
                                    rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                                    Node {
                                        id: bone07
                                        objectName: "Bone07"
                                        position: Qt.vector3d(-0.24146, -0.278745, 3.63798e-12)
                                        rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                                        Node {
                                            id: bone08
                                            objectName: "Bone08"
                                            position: Qt.vector3d(-0.188099, -0.186467, 0)
                                            rotation: Qt.quaternion(0.991453, 0.129158, 0.010634, 0.0150055)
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
