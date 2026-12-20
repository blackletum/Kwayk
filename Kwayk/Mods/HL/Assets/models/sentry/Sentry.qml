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
    readonly property alias pitchBone: dummy04
    readonly property alias muzzle: attachment0

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_SENTRY_Base1_png_texture
        objectName: "images/SENTRY_Base1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_Base1.png"
    }
    Texture {
        id: images_SENTRY_Chrome3_png_texture
        objectName: "images/SENTRY_Chrome3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_Chrome3.png"
    }
    Texture {
        id: images_SENTRY_GTip1_png_texture
        objectName: "images/SENTRY_GTip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_GTip1.png"
    }
    Texture {
        id: images_SENTRY_GTop1_png_texture
        objectName: "images/SENTRY_GTop1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_GTop1.png"
    }
    Texture {
        id: images_SENTRY_GSide1_png_texture
        objectName: "images/SENTRY_GSide1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_GSide1.png"
    }
    Texture {
        id: images_SENTRY_Ammo2_png_texture
        objectName: "images/SENTRY_Ammo2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_Ammo2.png"
    }
    Texture {
        id: images_SENTRY_Ammo1_png_texture
        objectName: "images/SENTRY_Ammo1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_Ammo1.png"
    }
    Texture {
        id: images_SENTRY_Side1_png_texture
        objectName: "images/SENTRY_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_Side1.png"
    }
    Texture {
        id: images_SENTRY_Frnt1_png_texture
        objectName: "images/SENTRY_Frnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_Frnt1.png"
    }
    Texture {
        id: images_SENTRY_Chrome2_png_texture
        objectName: "images/SENTRY_Chrome2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_Chrome2.png"
    }
    Texture {
        id: images_SENTRY_Leg1_png_texture
        objectName: "images/SENTRY_Leg1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_Leg1.png"
    }
    Texture {
        id: images_SENTRY_MBase1_png_texture
        objectName: "images/SENTRY_MBase1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SENTRY_MBase1.png"
    }
    StudioMaterial {
        id: sentry_Leg1_material
        objectName: "SENTRY_Leg1"
        colorMap: images_SENTRY_Leg1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            base01,
            frame01,
            radar01,
            ammo01,
            gbutt01,
            cylinder01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.295604, -0.000795404, 1, 0, -0.466034, 1, 0.000795404, 0, -0.00672602, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.179004, -0.000795404, 1, 0, -0.470449, 1, 0.000795404, 0, -0.0062128, 0, 0, 0, 1),
            Qt.matrix4x4(-5.96318e-07, -1, -0.000796258, 0.405713, -0.000796633, 0.000796259, -0.999999, 0.0947286, 1, 3.79889e-08, -0.000796633, -0.00627987, 0, 0, 0, 1),
            Qt.matrix4x4(3.18712e-07, 9.56751e-07, -1, 0.00810055, 0.999947, 0.0103133, 4.2401e-07, 0.0267208, 0.0103133, -0.999947, -1.05949e-06, 0.311056, 0, 0, 0, 1),
            Qt.matrix4x4(0.000689924, 5.48745e-07, -1, 0.00535564, -0.0015914, 0.999999, -5.49192e-07, -0.458871, 0.999999, 0.0015914, 0.000689903, -0.138613, 0, 0, 0, 1),
            Qt.matrix4x4(0.00146195, 1.77798e-06, -0.999999, -0.000239398, -0.999999, 0.00032602, -0.00146199, 0.0115978, 0.000325987, 1, 2.22422e-06, -0.314159, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: sentry_Base1_material
        objectName: "SENTRY_Base1"
        colorMap: images_SENTRY_Base1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sentry_Chrome3_material
        objectName: "SENTRY_Chrome3"
        colorMap: images_SENTRY_Chrome3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: sentry_MBase1_material
        objectName: "SENTRY_MBase1"
        colorMap: images_SENTRY_MBase1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sentry_GTip1_material
        objectName: "SENTRY_GTip1"
        colorMap: images_SENTRY_GTip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sentry_GTop1_material
        objectName: "SENTRY_GTop1"
        colorMap: images_SENTRY_GTop1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sentry_Frnt1_material
        objectName: "SENTRY_Frnt1"
        colorMap: images_SENTRY_Frnt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sentry_GSide1_material
        objectName: "SENTRY_GSide1"
        colorMap: images_SENTRY_GSide1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sentry_Ammo2_material
        objectName: "SENTRY_Ammo2"
        colorMap: images_SENTRY_Ammo2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sentry_Chrome2_material
        objectName: "SENTRY_Chrome2"
        colorMap: images_SENTRY_Chrome2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: sentry_Ammo1_material
        objectName: "SENTRY_Ammo1"
        colorMap: images_SENTRY_Ammo1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sentry_Side1_material
        objectName: "SENTRY_Side1"
        colorMap: images_SENTRY_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: sentry
        objectName: "sentry"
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
                    sentry_Base1_material,
                    sentry_MBase1_material,
                    sentry_Leg1_material,
                    sentry_Chrome2_material,
                    sentry_Frnt1_material,
                    sentry_Side1_material,
                    sentry_Ammo1_material,
                    sentry_Ammo2_material,
                    sentry_GSide1_material,
                    sentry_GTop1_material,
                    sentry_GTip1_material,
                    sentry_Chrome3_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: dummy01
                objectName: "Dummy01"
                position: Qt.vector3d(-0.00126663, 0.00136698, -0.000251754)
                rotation: Qt.quaternion(0, 0, 1, -3.57628e-07)
                Node {
                    id: base01
                    objectName: "Base01"
                    position: Qt.vector3d(0.294337, 0.464672, 0.00613727)
                    rotation: Qt.quaternion(1, -0.000398, 0, 0)
                    Node {
                        id: dummy02
                        objectName: "Dummy02"
                        position: Qt.vector3d(-0.297346, -0.168728, -0.00530105)
                        rotation: Qt.quaternion(1, 0.000398, 0, 0)
                        Node {
                            id: frame01
                            objectName: "Frame01"
                            position: Qt.vector3d(0.180746, 0.173147, 0.00465)
                            rotation: Qt.quaternion(1, -0.000398, 0, 0)
                            Node {
                                id: dummy05
                                objectName: "Dummy05"
                                position: Qt.vector3d(-0.179573, -0.00843444, -0.050216)
                                rotation: Qt.quaternion(0.502176, 0.497815, 0.502176, 0.497815)
                                Node {
                                    id: ammo01
                                    objectName: "Ammo01"
                                    position: Qt.vector3d(-0.151347, 0.0130035, -0.00753171)
                                    rotation: Qt.quaternion(0.707107, -0.000281429, -0.707107, -0.000281429)
                                }
                            }
                            Node {
                                id: dummy03
                                objectName: "Dummy03"
                                position: Qt.vector3d(-0.212622, 0.0520259, -0.00460854)
                                rotation: Qt.quaternion(0.707388, 0.000281316, 0.000281541, -0.706825)
                                Node {
                                    id: radar01
                                    objectName: "Radar01"
                                    position: Qt.vector3d(0.11679, -0.0615215, 0.00516693)
                                    rotation: Qt.quaternion(1, -0.000398, -1.42109e-14, 3.14079e-12)
                                }
                            }
                            Node {
                                id: dummy04
                                objectName: "Dummy04"
                                Node {
                                    id: attachment0
                                    objectName: "attachment0"
                                    position: Qt.vector3d(-0.02, -0.17, 0)
                                }
                                position: Qt.vector3d(-0.179292, 0.00420499, -0.00318041)
                                rotation: Qt.quaternion(0.707369, 0, 0.706845, 0)
                                Node {
                                    id: gbutt01
                                    objectName: "GButt01"
                                    position: Qt.vector3d(-0.135215, -0.0156732, -0.00506939)
                                    rotation: Qt.quaternion(0.707107, -0.000281429, -0.707107, -0.000281429)
                                    Node {
                                        id: dummy06
                                        objectName: "Dummy06"
                                        position: Qt.vector3d(0.00528992, -0.0499856, -0.126959)
                                        rotation: Qt.quaternion(0.70738, 8.03589e-14, 0.706834, 4.11432e-11)
                                        Node {
                                            id: cylinder01
                                            objectName: "Cylinder01"
                                            position: Qt.vector3d(-0.000546022, -0.0947489, 0.00029612)
                                            rotation: Qt.quaternion(0.500479, -0.499521, -0.500479, -0.49952)
                                            scale: Qt.vector3d(1, 1, 1)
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
        id: idle_off_timeline
        objectName: "idle_off"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: cylinder01
            property: "position"
            keyframeSource: "animations/cylinder01_position_0.qad"
        }
        KeyframeGroup {
            target: cylinder01
            property: "rotation"
            keyframeSource: "animations/cylinder01_rotation_0.qad"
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
            target: gbutt01
            property: "position"
            keyframeSource: "animations/gbutt01_position_0.qad"
        }
        KeyframeGroup {
            target: gbutt01
            property: "rotation"
            keyframeSource: "animations/gbutt01_rotation_0.qad"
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
            target: radar01
            property: "position"
            keyframeSource: "animations/radar01_position_0.qad"
        }
        KeyframeGroup {
            target: radar01
            property: "rotation"
            keyframeSource: "animations/radar01_rotation_0.qad"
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
            target: ammo01
            property: "position"
            keyframeSource: "animations/ammo01_position_0.qad"
        }
        KeyframeGroup {
            target: ammo01
            property: "rotation"
            keyframeSource: "animations/ammo01_rotation_0.qad"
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
            target: frame01
            property: "position"
            keyframeSource: "animations/frame01_position_0.qad"
        }
        KeyframeGroup {
            target: frame01
            property: "rotation"
            keyframeSource: "animations/frame01_rotation_0.qad"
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
