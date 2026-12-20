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
        id: images_Gun_Back2_png_texture
        objectName: "images/Gun_Back2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Gun_Back2.png"
    }
    Texture {
        id: images_Gun_Jaw1_png_texture
        objectName: "images/Gun_Jaw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Gun_Jaw1.png"
    }
    Texture {
        id: images_Gun_Top2_png_texture
        objectName: "images/Gun_Top2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Gun_Top2.png"
    }
    Texture {
        id: images_GUN_Cheek1_png_texture
        objectName: "images/GUN_Cheek1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GUN_Cheek1.png"
    }
    Texture {
        id: images_GUN_Mouth1_png_texture
        objectName: "images/GUN_Mouth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GUN_Mouth1.png"
    }
    Texture {
        id: images_Gun_Top1_png_texture
        objectName: "images/Gun_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Gun_Top1.png"
    }
    Texture {
        id: images_HG_Side1_png_texture
        objectName: "images/HG_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HG_Side1.png"
    }
    StudioMaterial {
        id: gun_Back2_material
        objectName: "Gun_Back2"
        colorMap: images_Gun_Back2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Jaw1_material
        objectName: "Gun_Jaw1"
        colorMap: images_Gun_Jaw1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Top2_material
        objectName: "Gun_Top2"
        colorMap: images_Gun_Top2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Cheek1_material
        objectName: "GUN_Cheek1"
        colorMap: images_GUN_Cheek1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Mouth1_material
        objectName: "GUN_Mouth1"
        colorMap: images_GUN_Mouth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Top1_material
        objectName: "Gun_Top1"
        colorMap: images_Gun_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hg_Side1_material
        objectName: "HG_Side1"
        colorMap: images_HG_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            dummy01,
            bone01,
            bone02,
            bone05,
            bone06,
            bone07
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 1.19209e-07, -3.27826e-07, 0.0289142, -5.96048e-08, 1, -4.17233e-07, -0.0443002, 4.17233e-07, 3.27826e-07, 1, -0.0365381, 0, 0, 0, 1),
            Qt.matrix4x4(1, 1.19209e-07, -3.27826e-07, 0.0861207, -5.96048e-08, 1, -4.17233e-07, -0.0984274, 4.17233e-07, 3.27826e-07, 1, -0.0357309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 1.19209e-07, -3.27826e-07, 0.17653, -5.96048e-08, 1, -4.17233e-07, -0.0976202, 4.17233e-07, 3.27826e-07, 1, -0.0357309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 1.19209e-07, -3.27826e-07, -0.0147822, -5.96048e-08, 1, -4.17233e-07, -0.100849, 4.17233e-07, 3.27826e-07, 1, -0.0357309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 1.19209e-07, -3.27826e-07, -0.0842033, -5.96048e-08, 1, -4.17233e-07, -0.0951985, 4.17233e-07, 3.27826e-07, 1, -0.0357309, 0, 0, 0, 1),
            Qt.matrix4x4(1, 1.19209e-07, -3.27826e-07, -0.152817, -5.96048e-08, 1, -4.17233e-07, -0.0847046, 4.17233e-07, 3.27826e-07, 1, -0.0357309, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_hgun
        objectName: "w_hgun"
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
                    gun_Back2_material,
                    gun_Jaw1_material,
                    gun_Top2_material,
                    gun_Cheek1_material,
                    gun_Mouth1_material,
                    gun_Top1_material,
                    hg_Side1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: dummy01
                objectName: "Dummy01"
                position: Qt.vector3d(0.0365175, 0.0443002, 0.0289207)
                rotation: Qt.quaternion(0.707107, -1.26441e-07, 0.707107, 1.26441e-07)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone01
                    objectName: "Bone01"
                    position: Qt.vector3d(-0.0572065, 0.0541273, -0.000807207)
                    rotation: Qt.quaternion(1, 1.42109e-14, 7.10543e-15, 5.0822e-21)
                    Node {
                        id: bone02
                        objectName: "Bone02"
                        position: Qt.vector3d(-0.090409, -0.000807241, 0)
                        rotation: Qt.quaternion(1, 1.42109e-14, 7.10543e-15, 5.0822e-21)
                    }
                }
                Node {
                    id: bone05
                    objectName: "Bone05"
                    position: Qt.vector3d(0.0436964, 0.0565489, -0.0008072)
                    rotation: Qt.quaternion(1, 1.42109e-14, 7.10543e-15, 5.0822e-21)
                    Node {
                        id: bone06
                        objectName: "Bone06"
                        position: Qt.vector3d(0.0694212, -0.00565058, 0)
                        rotation: Qt.quaternion(1, 1.42109e-14, 7.10543e-15, 5.0822e-21)
                        Node {
                            id: bone07
                            objectName: "Bone07"
                            position: Qt.vector3d(0.0686139, -0.0104939, 0)
                            rotation: Qt.quaternion(1, 1.42109e-14, 7.10543e-15, 5.0822e-21)
                        }
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: stayput_timeline
        objectName: "stayput"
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
        "stayput": stayput_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        stayput_timeline,
    ]
}
