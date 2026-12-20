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
        id: images_sid1_png_texture
        objectName: "images/sid1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sid1.png"
    }
    Texture {
        id: images_leg1_png_texture
        objectName: "images/leg1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/leg1.png"
    }
    Texture {
        id: images_aliengeneric3_png_texture
        objectName: "images/aliengeneric3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aliengeneric3.png"
    }
    StudioMaterial {
        id: sid1_material
        objectName: "sid1"
        colorMap: images_sid1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: leg1_material
        objectName: "leg1"
        colorMap: images_leg1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: aliengeneric3_material
        objectName: "aliengeneric3"
        colorMap: images_aliengeneric3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            leggib01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0.187263, -1, 0, 0, 0.188596, 0, 1, 0, -0.122854, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: bm_leg
        objectName: "bm_leg"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: parts_0
                castsShadows: modelGroup.castsShadows
                objectName: "parts_0"
                source: "meshes/parts_0_mesh.mesh"
                skin: skin
                materials: [
                    sid1_material,
                    leg1_material,
                    aliengeneric3_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: leggib01
                objectName: "leggib01"
                position: Qt.vector3d(0.187268, 0.122854, -0.188569)
                rotation: Qt.quaternion(2.10734e-08, -2.10734e-08, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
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
            target: leggib01
            property: "position"
            keyframeSource: "animations/leggib01_position_0.qad"
        }
        KeyframeGroup {
            target: leggib01
            property: "rotation"
            keyframeSource: "animations/leggib01_rotation_0.qad"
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
