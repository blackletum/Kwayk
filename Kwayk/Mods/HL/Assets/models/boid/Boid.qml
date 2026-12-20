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
        id: images_B_Top1_png_texture
        objectName: "images/B_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/B_Top1.png"
    }
    StudioMaterial {
        id: b_Top1_material
        objectName: "B_Top1"
        colorMap: images_B_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bone01,
            bone02,
            bone03,
            bone06,
            bone07
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -6e-06, -1, 0, 0, 0.000114, 0, 1, 0, 0.000228, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.046363, -1, 0, 0, -0.01663, 0, 1, 0, 0.000228, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.29624, -1, 0, 0, -0.068151, 0, 1, 0, 0.000228, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.051527, -1, 0, 0, -0.020494, 0, 1, 0, 0.000228, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.312996, -1, 0, 0, -0.064287, 0, 1, 0, 0.000228, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: boid
        objectName: "boid"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_bird_fly1_0_mesh.mesh"
                skin: skin
                materials: [
                    b_Top1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bone01
                objectName: "Bone01"
                position: Qt.vector3d(-3.19107e-06, 0.0307495, -8.41274e-05)
                rotation: Qt.quaternion(2.10734e-08, -2.10734e-08, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone02
                    objectName: "Bone02"
                    position: Qt.vector3d(-0.046369, 0.016744, 0)
                    Node {
                        id: bone03
                        objectName: "Bone03"
                        position: Qt.vector3d(-0.249877, 0.051521, 0)
                    }
                }
                Node {
                    id: bone06
                    objectName: "Bone06"
                    position: Qt.vector3d(0.051521, 0.020608, 0)
                    Node {
                        id: bone07
                        objectName: "Bone07"
                        position: Qt.vector3d(0.261469, 0.043793, 0)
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
        endFrame: 1000
        currentFrame: 0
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
        "idle": idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle_timeline,
    ]
}
