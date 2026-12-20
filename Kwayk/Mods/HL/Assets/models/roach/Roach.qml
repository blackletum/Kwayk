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
        id: images_top_png_texture
        objectName: "images/top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/top.png"
    }
    Texture {
        id: images_Untitled_5_png_texture
        objectName: "images/Untitled-5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Untitled-5.png"
    }
    StudioMaterial {
        id: top_material
        objectName: "top"
        colorMap: images_top_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: untitled_5_material
        objectName: "Untitled-5"
        colorMap: images_Untitled_5_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            dummy01,
            dummy13,
            dummy12,
            dummy11,
            dummy10,
            dummy14,
            dummy03,
            dummy15,
            dummy16
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0.00186573, -1, 0, 0, 0.0138419, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.00505149, -1, 0, 0, -0.0116966, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.00103929, -1, 0, 0, -0.0116966, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.0033819, -1, 0, 0, -0.00396603, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.00736434, -1, 0, 0, 0.00540441, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.00669132, -1, 0, 0, -0.0042003, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.0106738, -1, 0, 0, 0.00353031, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.0057243, -1, 0, 0, 0.0189142, 0, 1, 0, -0.00808428, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.00067227, -1, 0, 0, 0.0185732, 0, 1, 0, -0.00808428, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: roach
        objectName: "roach"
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
                    top_material,
                    untitled_5_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: dummy01
                objectName: "Dummy01"
                position: Qt.vector3d(0.00188839, 0, -0.0138379)
                rotation: Qt.quaternion(2.10734e-08, -2.10734e-08, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: dummy02
                    objectName: "Dummy02"
                    Node {
                        id: dummy13
                        objectName: "Dummy13"
                        position: Qt.vector3d(-0.00345456, 0.0166879, 0)
                        rotation: Qt.quaternion(0.991445, 0, 0, -0.130522)
                    }
                    Node {
                        id: dummy12
                        objectName: "Dummy12"
                        position: Qt.vector3d(0.00263622, 0.0166879, 0)
                    }
                    Node {
                        id: dummy11
                        objectName: "Dummy11"
                        position: Qt.vector3d(0.00497883, 0.00895725, 0)
                        rotation: Qt.quaternion(0.939693, 0, 0, 0.34202)
                    }
                    Node {
                        id: dummy10
                        objectName: "Dummy10"
                        position: Qt.vector3d(0.00896127, -0.00041319, 0)
                        rotation: Qt.quaternion(0.991446, 0, 0, -0.130517)
                    }
                    Node {
                        id: dummy14
                        objectName: "Dummy14"
                        position: Qt.vector3d(-0.00509439, 0.00919152, 0)
                        rotation: Qt.quaternion(0.95372, 0, 0, 0.300697)
                        scale: Qt.vector3d(1, 1, 1)
                    }
                    Node {
                        id: dummy03
                        objectName: "Dummy03"
                    }
                }
                Node {
                    id: dummy15
                    objectName: "Dummy15"
                }
                Node {
                    id: dummy16
                    objectName: "Dummy16"
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: run_timeline
        objectName: "run"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 200
        currentFrame: 0
        KeyframeGroup {
            target: dummy16
            property: "position"
            keyframeSource: "animations/dummy16_position_0.qad"
        }
        KeyframeGroup {
            target: dummy16
            property: "rotation"
            keyframeSource: "animations/dummy16_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy15
            property: "position"
            keyframeSource: "animations/dummy15_position_0.qad"
        }
        KeyframeGroup {
            target: dummy15
            property: "rotation"
            keyframeSource: "animations/dummy15_rotation_0.qad"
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
            target: dummy14
            property: "position"
            keyframeSource: "animations/dummy14_position_0.qad"
        }
        KeyframeGroup {
            target: dummy14
            property: "rotation"
            keyframeSource: "animations/dummy14_rotation_0.qad"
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
            target: dummy11
            property: "position"
            keyframeSource: "animations/dummy11_position_0.qad"
        }
        KeyframeGroup {
            target: dummy11
            property: "rotation"
            keyframeSource: "animations/dummy11_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy12
            property: "position"
            keyframeSource: "animations/dummy12_position_0.qad"
        }
        KeyframeGroup {
            target: dummy12
            property: "rotation"
            keyframeSource: "animations/dummy12_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy13
            property: "position"
            keyframeSource: "animations/dummy13_position_0.qad"
        }
        KeyframeGroup {
            target: dummy13
            property: "rotation"
            keyframeSource: "animations/dummy13_rotation_0.qad"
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
        "run": run_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        run_timeline,
    ]
}
