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
    readonly property alias yawBone: bone01
    readonly property alias pitchBone: bone03
    readonly property alias muzzle: attachment0

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_MT_GunFrnt1_png_texture
        objectName: "images/MT_GunFrnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_GunFrnt1.png"
    }
    Texture {
        id: images_MT_Front1_png_texture
        objectName: "images/MT_Front1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_Front1.png"
    }
    Texture {
        id: images_MT_Base1_png_texture
        objectName: "images/MT_Base1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_Base1.png"
    }
    Texture {
        id: images_MT_Tip1_png_texture
        objectName: "images/MT_Tip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_Tip1.png"
    }
    Texture {
        id: images_MT_Side1_png_texture
        objectName: "images/MT_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_Side1.png"
    }
    Texture {
        id: images_MT_Nozzle1_png_texture
        objectName: "images/MT_Nozzle1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_Nozzle1.png"
    }
    Texture {
        id: images_MT_GunBody1_png_texture
        objectName: "images/MT_GunBody1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_GunBody1.png"
    }
    Texture {
        id: images_null_png_texture
        objectName: "images/null.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/null.png"
    }
    Texture {
        id: images_MT_Bttm1_png_texture
        objectName: "images/MT_Bttm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_Bttm1.png"
    }
    Texture {
        id: images_MT_Side2_png_texture
        objectName: "images/MT_Side2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_Side2.png"
    }
    Texture {
        id: images_MT_Top1_png_texture
        objectName: "images/MT_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_Top1.png"
    }
    Texture {
        id: images_Chrome2_png_texture
        objectName: "images/Chrome2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Chrome2.png"
    }
    Texture {
        id: images_MT_Swivel1_png_texture
        objectName: "images/MT_Swivel1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MT_Swivel1.png"
    }
    StudioMaterial {
        id: mt_Side2_material
        objectName: "MT_Side2"
        colorMap: images_MT_Side2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            top01,
            gun01,
            bottom01,
            base01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(8.94069e-08, 2.08616e-07, -1, -0.0016278, -1, 2.08616e-07, 8.94071e-08, -0.00127342, 3.57628e-07, 1, 3.57628e-07, -0.261471, 0, 0, 0, 1),
            Qt.matrix4x4(5.96046e-08, 3.27826e-07, -1, -0.000187828, -1, -7.15256e-07, 2.9802e-08, -0.00048819, -6.55651e-07, 1, 4.17233e-07, -0.246014, 0, 0, 0, 1),
            Qt.matrix4x4(8.94069e-08, 2.08616e-07, -1, 0.000128235, -1, 2.08616e-07, 8.94071e-08, -0.00164999, 3.57628e-07, 1, 3.57628e-07, -0.030651, 0, 0, 0, 1),
            Qt.matrix4x4(8.94069e-08, 2.08616e-07, -1, -0.00172787, -1, 2.08616e-07, 8.94071e-08, -6.36245e-05, 3.57628e-07, 1, 3.57628e-07, -0.0263913, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: null_material
        objectName: "null"
        colorMap: images_null_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_Side1_material
        objectName: "MT_Side1"
        colorMap: images_MT_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_Swivel1_material
        objectName: "MT_Swivel1"
        colorMap: images_MT_Swivel1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_Front1_material
        objectName: "MT_Front1"
        colorMap: images_MT_Front1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_Base1_material
        objectName: "MT_Base1"
        colorMap: images_MT_Base1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_Tip1_material
        objectName: "MT_Tip1"
        colorMap: images_MT_Tip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_Nozzle1_material
        objectName: "MT_Nozzle1"
        colorMap: images_MT_Nozzle1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_GunBody1_material
        objectName: "MT_GunBody1"
        colorMap: images_MT_GunBody1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_GunFrnt1_material
        objectName: "MT_GunFrnt1"
        colorMap: images_MT_GunFrnt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_Bttm1_material
        objectName: "MT_Bttm1"
        colorMap: images_MT_Bttm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mt_Top1_material
        objectName: "MT_Top1"
        colorMap: images_MT_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chrome2_material
        objectName: "Chrome2"
        colorMap: images_Chrome2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }

    // Nodes:
    Node {
        id: miniturret
        objectName: "miniturret"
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
                    mt_Swivel1_material,
                    chrome2_material,
                    mt_Top1_material,
                    mt_Bttm1_material,
                    mt_GunFrnt1_material,
                    mt_GunBody1_material,
                    mt_Nozzle1_material,
                    mt_Tip1_material,
                    mt_Base1_material,
                    mt_Front1_material,
                    mt_Side1_material,
                    null_material,
                    mt_Side2_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: dummy01
                objectName: "Dummy01"
                position: Qt.vector3d(0.0012608, 0.0291956, 0.00299614)
                rotation: Qt.quaternion(0.707107, -1.26441e-07, -0.707107, -1.26441e-07)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone01
                    objectName: "Bone01"
                    Node {
                        id: bone02
                        objectName: "Bone02"
                        position: Qt.vector3d(-0.00203131, -0.108598, 0.00226569)
                        rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                        Node {
                            id: bone03
                            objectName: "Bone03"
                            Node {
                                id: top01
                                objectName: "Top01"
                                position: Qt.vector3d(-0.00059052, 0.0149637, -0.00049574)
                                rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                            Node {
                                id: dummy02
                                objectName: "Dummy02"
                                position: Qt.vector3d(-0.00086212, 0.0243749, -0.00130356)
                                rotation: Qt.quaternion(0.707107, 1.00486e-14, -0.707107, -1.00486e-14)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: gun01
                                    objectName: "Gun01"
                                    Node {
                                        id: attachment0
                                        objectName: "attachment0"
                                        position: Qt.vector3d(0, -0.24, 0.01)
                                    }
                                }
                            }
                        }
                        Node {
                            id: bottom01
                            objectName: "Bottom01"
                            position: Qt.vector3d(-0.00207952, -0.210038, -0.00012824)
                            rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                            scale: Qt.vector3d(1, 1, 1)
                        }
                    }
                }
                Node {
                    id: base01
                    objectName: "Base01"
                    position: Qt.vector3d(-0.00293352, -0.00280432, 0.0030052)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: idle_off_timeline
        objectName: "idle_off"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: base01
            property: "position"
            keyframeSource: "animations/base01_position_0.qad"
        }
        KeyframeGroup {
            target: base01
            property: "rotation"
            keyframeSource: "animations/base01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bottom01
            property: "position"
            keyframeSource: "animations/bottom01_position_0.qad"
        }
        KeyframeGroup {
            target: bottom01
            property: "rotation"
            keyframeSource: "animations/bottom01_rotation_0.qad"
        }
        KeyframeGroup {
            target: gun01
            property: "position"
            keyframeSource: "animations/gun01_position_0.qad"
        }
        KeyframeGroup {
            target: gun01
            property: "rotation"
            keyframeSource: "animations/gun01_rotation_0.qad"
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
            target: top01
            property: "position"
            keyframeSource: "animations/top01_position_0.qad"
        }
        KeyframeGroup {
            target: top01
            property: "rotation"
            keyframeSource: "animations/top01_rotation_0.qad"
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
        "idle_off": idle_off_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle_off_timeline,
    ]
}
