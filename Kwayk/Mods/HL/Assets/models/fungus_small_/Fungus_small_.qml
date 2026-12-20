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
        id: images_fungusside_png_texture
        objectName: "images/fungusside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fungusside.png"
    }
    Texture {
        id: images_fungustop_png_texture
        objectName: "images/fungustop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fungustop.png"
    }
    Texture {
        id: images_fungusbottom_png_texture
        objectName: "images/fungusbottom.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fungusbottom.png"
    }
    StudioMaterial {
        id: fungusside_material
        objectName: "fungusside"
        colorMap: images_fungusside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fungustop_material
        objectName: "fungustop"
        colorMap: images_fungustop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fungusbottom_material
        objectName: "fungusbottom"
        colorMap: images_fungusbottom_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bone28,
            bone29,
            bone32,
            bone14
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-8.5e-05, -4.84535e-12, -1, -0.0166573, 4.65097e-06, 1, -3.95332e-10, -0.553726, 1, -4.65097e-06, -8.5e-05, -0.000730782, 0, 0, 0, 1),
            Qt.matrix4x4(-8.48998e-05, 0.258824, -0.965925, -0.129156, 4.49248e-06, 0.965925, 0.258823, -0.602248, 1, 1.76347e-05, -8.31696e-05, -0.000744543, 0, 0, 0, 1),
            Qt.matrix4x4(-8.52712e-05, 0.0871553, -0.996195, -0.125235, 5.04147e-06, 0.996195, 0.0871553, -0.602633, 1, 2.40955e-06, -8.53861e-05, -0.000735125, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.965e-05, 0.000185643, 0.0817439, 7.93965e-05, 0.999999, -0.00136501, -0.123573, -0.000185752, -0.00136499, -0.999999, 0.202418, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: fungus_small_
        objectName: "fungus(small)"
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
                    fungusside_material,
                    fungustop_material,
                    fungusbottom_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bone26
                objectName: "Bone26"
                position: Qt.vector3d(-0.00507826, 0.447621, -2.30652e-05)
                rotation: Qt.quaternion(-4.25503e-05, 0, 1, -2.37674e-06)
                Node {
                    id: bone27
                    objectName: "Bone27"
                    Node {
                        id: bone28
                        objectName: "Bone28"
                        position: Qt.vector3d(0.011556, 0.106105, 0.00073241)
                        Node {
                            id: bone29
                            objectName: "Bone29"
                            position: Qt.vector3d(-0.0477781, 0.061429, -5.00586e-09)
                            rotation: Qt.quaternion(0.991445, -1.11669e-05, 5.47076e-07, 0.130528)
                        }
                        Node {
                            id: bone31
                            objectName: "Bone31"
                            position: Qt.vector3d(0.0555786, 0.0575287, 0)
                            rotation: Qt.quaternion(0.999048, -3.51848e-06, 3.46857e-07, 0.0436192)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bone32
                                objectName: "Bone32"
                            }
                        }
                    }
                    Node {
                        id: bone11
                        objectName: "Bone11"
                        position: Qt.vector3d(-0.110156, -0.0624536, 0.0579322)
                        rotation: Qt.quaternion(0.707107, -3.53554e-06, 0.707107, 3.53553e-06)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bone12
                            objectName: "Bone12"
                            Node {
                                id: bone13
                                objectName: "Bone13"
                                position: Qt.vector3d(-0.00487115, -0.119733, -0.0407374)
                                rotation: Qt.quaternion(1, -1.53558e-14, 0, 1.13687e-13)
                                Node {
                                    id: bone14
                                    objectName: "Bone14"
                                    position: Qt.vector3d(-0.0189719, -0.14159, -0.0564516)
                                    rotation: Qt.quaternion(1, 0.000687498, 5.05258e-05, 3.74653e-05)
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
            target: bone14
            property: "position"
            keyframeSource: "animations/bone14_position_0.qad"
        }
        KeyframeGroup {
            target: bone14
            property: "rotation"
            keyframeSource: "animations/bone14_rotation_0.qad"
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
            target: bone32
            property: "position"
            keyframeSource: "animations/bone32_position_0.qad"
        }
        KeyframeGroup {
            target: bone32
            property: "rotation"
            keyframeSource: "animations/bone32_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone31
            property: "position"
            keyframeSource: "animations/bone31_position_0.qad"
        }
        KeyframeGroup {
            target: bone31
            property: "rotation"
            keyframeSource: "animations/bone31_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone29
            property: "position"
            keyframeSource: "animations/bone29_position_0.qad"
        }
        KeyframeGroup {
            target: bone29
            property: "rotation"
            keyframeSource: "animations/bone29_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone28
            property: "position"
            keyframeSource: "animations/bone28_position_0.qad"
        }
        KeyframeGroup {
            target: bone28
            property: "rotation"
            keyframeSource: "animations/bone28_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone27
            property: "position"
            keyframeSource: "animations/bone27_position_0.qad"
        }
        KeyframeGroup {
            target: bone27
            property: "rotation"
            keyframeSource: "animations/bone27_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone26
            property: "position"
            keyframeSource: "animations/bone26_position_0.qad"
        }
        KeyframeGroup {
            target: bone26
            property: "rotation"
            keyframeSource: "animations/bone26_rotation_0.qad"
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
