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
        id: images_lightside_png_texture
        objectName: "images/lightside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lightside.png"
    }
    StudioMaterial {
        id: lightside_material
        objectName: "lightside"
        colorMap: images_lightside_png_texture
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
            bone06
        ]
        inverseBindPoses: [
            Qt.matrix4x4(8.07499e-10, -0.00872189, -0.999962, 0.0413412, -4.12919e-07, 0.999962, -0.00872189, -0.0122767, 1, 4.12908e-07, -3.60147e-09, -5.06934e-09, 0, 0, 0, 1),
            Qt.matrix4x4(5.46705e-08, -0.139103, -0.990278, 0.0675929, -4.09285e-07, 0.990278, -0.139103, -0.203844, 1, 4.12908e-07, -3.60148e-09, 4.93066e-09, 0, 0, 0, 1),
            Qt.matrix4x4(1.52014e-07, -0.374426, -0.927257, 0.143768, -3.8392e-07, 0.927257, -0.374426, -0.320207, 1, 4.12908e-07, -3.60147e-09, 9.93065e-09, 0, 0, 0, 1),
            Qt.matrix4x4(2.40335e-07, -0.587527, -0.809205, 0.219279, -3.35771e-07, 0.809205, -0.587527, -0.410887, 1, 4.12908e-07, -3.6015e-09, 1.49307e-08, 0, 0, 0, 1),
            Qt.matrix4x4(2.54744e-07, -0.622245, -0.782823, 0.187266, -3.24974e-07, 0.782823, -0.622245, -0.506205, 1, 4.12908e-07, -3.6015e-09, 1.99306e-08, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: light
        objectName: "light"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_light_0_mesh.mesh"
                skin: skin
                materials: [
                    lightside_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bone01
                objectName: "Bone01"
                position: Qt.vector3d(0.0412122, 0.0126368, 2.03228e-05)
                rotation: Qt.quaternion(3.72533e-08, -0.00436102, 0.99999, 1.86266e-07)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone02
                    objectName: "Bone02"
                    Node {
                        id: bone03
                        objectName: "Bone03"
                        position: Qt.vector3d(0.000919648, 0.198643, -9.99717e-09)
                        rotation: Qt.quaternion(0.997861, -7.12066e-15, -2.65265e-23, -0.0653704)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bone04
                            objectName: "Bone04"
                            position: Qt.vector3d(0.00551786, 0.141625, -5.0004e-09)
                            rotation: Qt.quaternion(0.992554, -1.33342e-23, 1.78968e-15, -0.121808)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bone05
                                objectName: "Bone05"
                                position: Qt.vector3d(0.0303482, 0.131509, -5.0004e-09)
                                rotation: Qt.quaternion(0.992554, 0, 7.15873e-15, -0.121807)
                                Node {
                                    id: bone06
                                    objectName: "Bone06"
                                    position: Qt.vector3d(0.054259, 0.103, -4.99858e-09)
                                    rotation: Qt.quaternion(0.999762, 1.77678e-14, 8.7371e-22, -0.0218022)
                                    scale: Qt.vector3d(1, 1, 1)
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
        endFrame: 3334
        currentFrame: 0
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
