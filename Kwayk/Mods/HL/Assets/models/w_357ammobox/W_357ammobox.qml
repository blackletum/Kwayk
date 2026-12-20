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
        id: images_cardboard_png_texture
        objectName: "images/cardboard.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardboard.png"
    }
    Texture {
        id: images_bulletCHROME_png_texture
        objectName: "images/bulletCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bulletCHROME.png"
    }
    Texture {
        id: images_boxart2_png_texture
        objectName: "images/boxart2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxart2.png"
    }
    Texture {
        id: images_boxart1_png_texture
        objectName: "images/boxart1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxart1.png"
    }
    StudioMaterial {
        id: cardboard_material
        objectName: "cardboard"
        colorMap: images_cardboard_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bulletCHROME_material
        objectName: "bulletCHROME"
        colorMap: images_bulletCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: boxart2_material
        objectName: "boxart2"
        colorMap: images_boxart2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: boxart1_material
        objectName: "boxart1"
        colorMap: images_boxart1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            box02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -8.204e-05, -1, 0, 0, 0, 0, 1, 0, -0.0210136, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_357ammobox
        objectName: "w_357ammobox"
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
                    cardboard_material,
                    bulletCHROME_material,
                    boxart2_material,
                    boxart1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box02
                objectName: "Box02"
                position: Qt.vector3d(-7.81274e-05, 0.0210136, -3.91262e-06)
                rotation: Qt.quaternion(2.10734e-08, -2.10734e-08, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
            }
        }
    }

    // Animations:
    Timeline {
        id: idle_timeline
        objectName: "idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: box02
            property: "position"
            keyframeSource: "animations/box02_position_0.qad"
        }
        KeyframeGroup {
            target: box02
            property: "rotation"
            keyframeSource: "animations/box02_rotation_0.qad"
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
