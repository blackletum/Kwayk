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
        id: images_boltCHROME_png_texture
        objectName: "images/boltCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boltCHROME.png"
    }
    Texture {
        id: images_finCHOME_png_texture
        objectName: "images/finCHOME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/finCHOME.png"
    }
    StudioMaterial {
        id: boltCHROME_material
        objectName: "boltCHROME"
        colorMap: images_boltCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: finCHOME_material
        objectName: "finCHOME"
        colorMap: images_finCHOME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            crossbow03
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.89414e-07, 0, 1, 0, 1, 0, -3.89414e-07, 0, 0, 1, 0, 0, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: crossbow_bolt
        objectName: "crossbow_bolt"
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
                    boltCHROME_material,
                    finCHOME_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: crossbow03
                objectName: "Crossbow03"
                rotation: Qt.quaternion(0.707107, -0.707107, 1.26441e-07, 1.26441e-07)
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
            target: crossbow03
            property: "position"
            keyframeSource: "animations/crossbow03_position_0.qad"
        }
        KeyframeGroup {
            target: crossbow03
            property: "rotation"
            keyframeSource: "animations/crossbow03_rotation_0.qad"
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
