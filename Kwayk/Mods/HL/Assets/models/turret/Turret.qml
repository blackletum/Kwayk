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
    readonly property alias yawBone: dummy02
    readonly property alias pitchBone: dummy05
    readonly property alias muzzle: attachment0
    readonly property alias eye: attachment1

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_T_Base1_png_texture
        objectName: "images/T_Base1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Base1.png"
    }
    Texture {
        id: images_T_Brace1_png_texture
        objectName: "images/T_Brace1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Brace1.png"
    }
    Texture {
        id: images_T_Tip1_png_texture
        objectName: "images/T_Tip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Tip1.png"
    }
    Texture {
        id: images_T_B_Base1_png_texture
        objectName: "images/T_B-Base1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_B-Base1.png"
    }
    Texture {
        id: images_T_Gun_Side1_png_texture
        objectName: "images/T_Gun_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Gun_Side1.png"
    }
    Texture {
        id: images_T_Side1_png_texture
        objectName: "images/T_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Side1.png"
    }
    Texture {
        id: images_T_Top1_png_texture
        objectName: "images/T_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Top1.png"
    }
    Texture {
        id: images_T_Lid_Bttm1_png_texture
        objectName: "images/T_Lid-Bttm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Lid-Bttm1.png"
    }
    Texture {
        id: images_Chrome2_png_texture
        objectName: "images/Chrome2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Chrome2.png"
    }
    Texture {
        id: images_T_Siren1_png_texture
        objectName: "images/T_Siren1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Siren1.png"
    }
    Texture {
        id: images_T_Trunk1_png_texture
        objectName: "images/T_Trunk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Trunk1.png"
    }
    Texture {
        id: images_T_Btm_Side1_png_texture
        objectName: "images/T_Btm-Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/T_Btm-Side1.png"
    }
    StudioMaterial {
        id: t_Trunk1_material
        objectName: "T_Trunk1"
        colorMap: images_T_Trunk1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            trim01,
            pivot01,
            top_Lid01,
            siren01,
            barrels01,
            flaps01,
            gun_Body01,
            brace02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(8.94069e-08, 2.08616e-07, -1, 4.88973e-05, -1, 2.08616e-07, 8.94071e-08, 0.00559982, 3.57628e-07, 1, 3.57628e-07, -0.0193939, 0, 0, 0, 1),
            Qt.matrix4x4(8.94069e-08, 2.08616e-07, -1, 0.0031786, -1, 2.08616e-07, 8.94071e-08, -0.0651129, 3.57628e-07, 1, 3.57628e-07, -0.154886, 0, 0, 0, 1),
            Qt.matrix4x4(8.94069e-08, 2.08616e-07, -1, 0.00103739, -1, 2.08616e-07, 8.94071e-08, 0.00551491, 3.57628e-07, 1, 3.57628e-07, -0.301117, 0, 0, 0, 1),
            Qt.matrix4x4(8.94069e-08, 2.08616e-07, -1, 0.00422216, -1, 2.08616e-07, 8.94071e-08, -0.0824035, 3.57628e-07, 1, 3.57628e-07, -0.487252, 0, 0, 0, 1),
            Qt.matrix4x4(6.4788e-06, -0.874764, -0.48455, 0.188205, -1, -2.08204e-05, 2.43266e-05, 0.246549, -3.13208e-05, 0.48455, -0.874764, -0.0972856, 0, 0, 0, 1),
            Qt.matrix4x4(8.94069e-08, 2.08616e-07, -1, -0.00722886, -1, 2.08616e-07, 8.94071e-08, -0.234427, 3.57628e-07, 1, 3.57628e-07, -0.81908, 0, 0, 0, 1),
            Qt.matrix4x4(9.04601e-08, 2.05759e-07, -1, 0.000182533, -0.999962, -0.00872968, 8.57772e-08, -0.0163237, -0.00872953, 0.999962, 3.5475e-07, -0.216453, 0, 0, 0, 1),
            Qt.matrix4x4(9.04601e-08, 2.05759e-07, -1, -0.00466405, -0.999962, -0.00872968, 8.57772e-08, 0.0356691, -0.00872953, 0.999962, 3.5475e-07, 0.102145, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: t_Base1_material
        objectName: "T_Base1"
        colorMap: images_T_Base1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: t_Brace1_material
        objectName: "T_Brace1"
        colorMap: images_T_Brace1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: t_Btm_Side1_material
        objectName: "T_Btm-Side1"
        colorMap: images_T_Btm_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: t_Tip1_material
        objectName: "T_Tip1"
        colorMap: images_T_Tip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: t_B_Base1_material
        objectName: "T_B-Base1"
        colorMap: images_T_B_Base1_png_texture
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
    StudioMaterial {
        id: t_Gun_Side1_material
        objectName: "T_Gun_Side1"
        colorMap: images_T_Gun_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: t_Side1_material
        objectName: "T_Side1"
        colorMap: images_T_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: t_Siren1_material
        objectName: "T_Siren1"
        colorMap: images_T_Siren1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: t_Top1_material
        objectName: "T_Top1"
        colorMap: images_T_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: t_Lid_Bttm1_material
        objectName: "T_Lid-Bttm1"
        colorMap: images_T_Lid_Bttm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: turret
        objectName: "turret"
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
                    t_Base1_material,
                    t_Btm_Side1_material,
                    t_Trunk1_material,
                    t_Siren1_material,
                    chrome2_material,
                    t_Lid_Bttm1_material,
                    t_Top1_material,
                    t_Side1_material,
                    t_Gun_Side1_material,
                    t_B_Base1_material,
                    t_Tip1_material,
                    t_Brace1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: dummy01
                objectName: "Dummy01"
                position: Qt.vector3d(0, -0.0249016, 0)
                rotation: Qt.quaternion(0.707107, -1.26441e-07, -0.707107, -1.26441e-07)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: trim01
                    objectName: "Trim01"
                    position: Qt.vector3d(-0.00559983, 0.0442955, -4.8885e-05)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                }
                Node {
                    id: dummy02
                    objectName: "Dummy02"
                    position: Qt.vector3d(0.00157549, -0.219195, -0.00207135)
                    rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                    Node {
                        id: pivot01
                        objectName: "Pivot01"
                        position: Qt.vector3d(0.0635373, 0.0635814, -0.00110724)
                        rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                        scale: Qt.vector3d(1, 1, 1)
                    }
                    Node {
                        id: dummy05
                        objectName: "Dummy05"
                        Node {
                            id: attachment0
                            objectName: "attachment0"
                            position: Qt.vector3d(-0.46, 0.045, 0)
                        }
                        position: Qt.vector3d(0.0452479, 0.118175, 2.32831e-10)
                        rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                        Node {
                            id: top_Lid01
                            objectName: "Top_Lid01"
                            position: Qt.vector3d(-0.0523384, 0.0916374, 0.00103401)
                            rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                            scale: Qt.vector3d(1, 1, 1)
                        }
                        Node {
                            id: dummy06
                            objectName: "Dummy06"
                            position: Qt.vector3d(0.0304002, 0.103648, 2.32831e-10)
                            rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                            Node {
                                id: flaps01
                                objectName: "Flaps01"
                                position: Qt.vector3d(0.299473, 0.523569, 0.00930024)
                                rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                        }
                        Node {
                            id: dummy07
                            objectName: "Dummy07"
                            Node {
                                id: attachment1
                                objectName: "attachment1"
                                position: Qt.vector3d(0, 0.085, 0)
                            }
                            position: Qt.vector3d(0.0348932, 0.164458, -0.000279135)
                            rotation: Qt.quaternion(1, 1.42109e-14, -3.55271e-15, -1.69407e-21)
                            Node {
                                id: siren01
                                objectName: "Siren01"
                                position: Qt.vector3d(0.000686765, 0.0462812, -0.00187164)
                                rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                        }
                        Node {
                            id: dummy03
                            objectName: "Dummy03"
                            position: Qt.vector3d(0.000895161, -0.000530526, -0.000245715)
                            rotation: Qt.quaternion(0.707388, 1.50669e-14, -1.22958e-14, 0.706825)
                            Node {
                                id: gun_Body01
                                objectName: "Gun_Body01"
                                position: Qt.vector3d(-0.0300442, 0.00783312, 0.00213456)
                                rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                            Node {
                                id: bone18
                                objectName: "Bone18"
                                position: Qt.vector3d(0.0411686, 0.0064897, 0.00387681)
                                rotation: Qt.quaternion(1, -1.54972e-05, 1.51535e-06, 3.59351e-06)
                                Node {
                                    id: barrels01
                                    objectName: "Barrels01"
                                    position: Qt.vector3d(-0.122347, 0.00796384, 0.00134097)
                                    rotation: Qt.quaternion(0.503155, 0.496825, 0.496824, -0.503156)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                            }
                            Node {
                                id: dummy04
                                objectName: "Dummy04"
                                position: Qt.vector3d(-0.00937498, -0.0313574, 0.000245715)
                                rotation: Qt.quaternion(1, 7.10543e-15, -7.10543e-15, -2.91038e-11)
                                Node {
                                    id: brace02
                                    objectName: "Brace02"
                                    position: Qt.vector3d(0.0789051, -0.278119, 0.0067354)
                                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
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
        id: idle_off_timeline
        objectName: "idle_off"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: brace02
            property: "position"
            keyframeSource: "animations/brace02_position_0.qad"
        }
        KeyframeGroup {
            target: brace02
            property: "rotation"
            keyframeSource: "animations/brace02_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy04
            property: "position"
            keyframeSource: "animations/dummy04_position_0.qad"
        }
        KeyframeGroup {
            target: dummy04
            property: "rotation"
            keyframeSource: "animations/dummy04_rotation_0.qad"
        }
        KeyframeGroup {
            target: barrels01
            property: "position"
            keyframeSource: "animations/barrels01_position_0.qad"
        }
        KeyframeGroup {
            target: barrels01
            property: "rotation"
            keyframeSource: "animations/barrels01_rotation_0.qad"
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
        KeyframeGroup {
            target: top_Lid01
            property: "position"
            keyframeSource: "animations/top_Lid01_position_0.qad"
        }
        KeyframeGroup {
            target: top_Lid01
            property: "rotation"
            keyframeSource: "animations/top_Lid01_rotation_0.qad"
        }
        KeyframeGroup {
            target: trim01
            property: "position"
            keyframeSource: "animations/trim01_position_0.qad"
        }
        KeyframeGroup {
            target: trim01
            property: "rotation"
            keyframeSource: "animations/trim01_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy05
            property: "position"
            keyframeSource: "animations/dummy05_position_0.qad"
        }
        KeyframeGroup {
            target: dummy05
            property: "rotation"
            keyframeSource: "animations/dummy05_rotation_0.qad"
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
            target: pivot01
            property: "position"
            keyframeSource: "animations/pivot01_position_0.qad"
        }
        KeyframeGroup {
            target: pivot01
            property: "rotation"
            keyframeSource: "animations/pivot01_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy06
            property: "position"
            keyframeSource: "animations/dummy06_position_0.qad"
        }
        KeyframeGroup {
            target: dummy06
            property: "rotation"
            keyframeSource: "animations/dummy06_rotation_0.qad"
        }
        KeyframeGroup {
            target: flaps01
            property: "position"
            keyframeSource: "animations/flaps01_position_0.qad"
        }
        KeyframeGroup {
            target: flaps01
            property: "rotation"
            keyframeSource: "animations/flaps01_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy07
            property: "position"
            keyframeSource: "animations/dummy07_position_0.qad"
        }
        KeyframeGroup {
            target: dummy07
            property: "rotation"
            keyframeSource: "animations/dummy07_rotation_0.qad"
        }
        KeyframeGroup {
            target: siren01
            property: "position"
            keyframeSource: "animations/siren01_position_0.qad"
        }
        KeyframeGroup {
            target: siren01
            property: "rotation"
            keyframeSource: "animations/siren01_rotation_0.qad"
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
            target: gun_Body01
            property: "position"
            keyframeSource: "animations/gun_Body01_position_0.qad"
        }
        KeyframeGroup {
            target: gun_Body01
            property: "rotation"
            keyframeSource: "animations/gun_Body01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone18
            property: "position"
            keyframeSource: "animations/bone18_position_0.qad"
        }
        KeyframeGroup {
            target: bone18
            property: "rotation"
            keyframeSource: "animations/bone18_rotation_0.qad"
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
