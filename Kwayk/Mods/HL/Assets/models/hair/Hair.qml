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
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    StudioMaterial {
        id: black_material
        objectName: "black"
        colorMap: images_black_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bone02,
            bone03,
            bone04
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.961805, 0.178769, 0.207297, 0.00084334, -0.17231, 0.983826, -0.0489593, -0.000849109, -0.212696, 0.01137, 0.977052, 0.00450143, 0, 0, 0, 1),
            Qt.matrix4x4(0.972, -0.0243389, 0.233719, 0.0389506, -0.00482927, 0.992342, 0.123424, -0.181266, -0.234933, -0.121097, 0.964439, 0.0280159, 0, 0, 0, 1),
            Qt.matrix4x4(0.873295, -0.413438, 0.257731, 0.179081, 0.348296, 0.899706, 0.263094, -0.31512, -0.340655, -0.139992, 0.929708, 0.0313174, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: hair
        objectName: "hair"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_hair_0_mesh.mesh"
                skin: skin
                materials: [
                    black_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bone01
                objectName: "Bone01"
                position: Qt.vector3d(-0.00460952, 0.00063343, -5.01424e-06)
                rotation: Qt.quaternion(0.775223, 0.0519006, 0.625254, 0.0734413)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone02
                    objectName: "Bone02"
                    Node {
                        id: bone03
                        objectName: "Bone03"
                        position: Qt.vector3d(7.04313e-09, 0.186603, -1.07102e-08)
                        rotation: Qt.quaternion(0.992592, 0.0651772, -0.0173843, -0.101052)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bone04
                            objectName: "Bone04"
                            position: Qt.vector3d(-0.0030342, 0.179018, -5.58794e-09)
                            rotation: Qt.quaternion(0.979334, 0.0218226, -0.0520467, -0.194217)
                            scale: Qt.vector3d(1, 1, 1)
                        }
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: spin_timeline
        objectName: "spin"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2000
        currentFrame: 0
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
        "spin": spin_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        spin_timeline,
    ]
}
