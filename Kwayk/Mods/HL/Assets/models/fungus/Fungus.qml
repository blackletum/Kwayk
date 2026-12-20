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
            Qt.matrix4x4(-8.5e-05, -4.84535e-12, -1, -0.0333146, 4.65097e-06, 1, -3.95332e-10, -1.10745, 1, -4.65097e-06, -8.5e-05, -0.00146156, 0, 0, 0, 1),
            Qt.matrix4x4(-8.48998e-05, 0.258824, -0.965925, -0.258312, 4.49248e-06, 0.965925, 0.258823, -1.2045, 1, 1.76347e-05, -8.31696e-05, -0.00148909, 0, 0, 0, 1),
            Qt.matrix4x4(-8.52712e-05, 0.0871553, -0.996195, -0.25047, 5.04147e-06, 0.996195, 0.0871553, -1.20527, 1, 2.40955e-06, -8.53861e-05, -0.00147025, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.965e-05, 0.000185643, 0.163488, 7.93965e-05, 0.999999, -0.00136501, -0.247146, -0.000185752, -0.00136499, -0.999999, 0.404837, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: fungus
        objectName: "fungus"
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
                position: Qt.vector3d(-0.0101956, 0.895241, -7.06673e-06)
                rotation: Qt.quaternion(-4.25503e-05, 0, 1, -2.37674e-06)
                Node {
                    id: bone27
                    objectName: "Bone27"
                    Node {
                        id: bone28
                        objectName: "Bone28"
                        position: Qt.vector3d(0.0231119, 0.21221, 0.00146482)
                        Node {
                            id: bone29
                            objectName: "Bone29"
                            position: Qt.vector3d(-0.0955562, 0.122858, -1.00117e-08)
                            rotation: Qt.quaternion(0.991445, -1.11669e-05, 5.47076e-07, 0.130528)
                        }
                        Node {
                            id: bone31
                            objectName: "Bone31"
                            position: Qt.vector3d(0.111157, 0.115057, 0)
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
                        position: Qt.vector3d(-0.220313, -0.124907, 0.115864)
                        rotation: Qt.quaternion(0.707107, -3.53554e-06, 0.707107, 3.53553e-06)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bone12
                            objectName: "Bone12"
                            Node {
                                id: bone13
                                objectName: "Bone13"
                                position: Qt.vector3d(-0.0097423, -0.239467, -0.0814747)
                                rotation: Qt.quaternion(1, -1.53558e-14, 0, 1.13687e-13)
                                Node {
                                    id: bone14
                                    objectName: "Bone14"
                                    position: Qt.vector3d(-0.0379438, -0.283179, -0.112903)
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
