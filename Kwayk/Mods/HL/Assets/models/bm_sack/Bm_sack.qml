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
        id: images_bottom_png_texture
        objectName: "images/bottom.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bottom.png"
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
        id: bottom_material
        objectName: "bottom"
        colorMap: images_bottom_png_texture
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
            big_Mama01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0.0199023, -1, 0, 0, 0.00103113, 0, 1, 0, -0.14966, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: bm_sack
        objectName: "bm_sack"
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
                    bottom_material,
                    aliengeneric3_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: big_Mama01
                objectName: "Big Mama01"
                position: Qt.vector3d(0.00103113, 0.14966, 0.0199023)
                rotation: Qt.quaternion(0.5, -0.5, 0.5, 0.5)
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
            target: big_Mama01
            property: "position"
            keyframeSource: "animations/big_Mama01_position_0.qad"
        }
        KeyframeGroup {
            target: big_Mama01
            property: "rotation"
            keyframeSource: "animations/big_Mama01_rotation_0.qad"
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
