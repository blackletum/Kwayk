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
        id: images_aliengeneric3_png_texture
        objectName: "images/aliengeneric3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aliengeneric3.png"
    }
    Texture {
        id: images_top1_png_texture
        objectName: "images/top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/top1.png"
    }
    Texture {
        id: images_crown_png_texture
        objectName: "images/crown.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crown.png"
    }
    Texture {
        id: images_crown2_png_texture
        objectName: "images/crown2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crown2.png"
    }
    Texture {
        id: images_leg1_png_texture
        objectName: "images/leg1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/leg1.png"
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
        id: aliengeneric3_material
        objectName: "aliengeneric3"
        colorMap: images_aliengeneric3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: top1_material
        objectName: "top1"
        colorMap: images_top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: crown_material
        objectName: "crown"
        colorMap: images_crown_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: crown2_material
        objectName: "crown2"
        colorMap: images_crown2_png_texture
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
    Skin {
        id: skin
        joints: [
            big_Mama
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.0213519, -1, 0, 0, -0.0367089, 0, 1, 0, -0.156367, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: bm_shell
        objectName: "bm_shell"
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
                    aliengeneric3_material,
                    top1_material,
                    crown_material,
                    crown2_material,
                    leg1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: big_Mama
                objectName: "Big Mama"
                position: Qt.vector3d(-0.0367089, 0.156367, -0.0213519)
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
            target: big_Mama
            property: "position"
            keyframeSource: "animations/big_Mama_position_0.qad"
        }
        KeyframeGroup {
            target: big_Mama
            property: "rotation"
            keyframeSource: "animations/big_Mama_rotation_0.qad"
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
