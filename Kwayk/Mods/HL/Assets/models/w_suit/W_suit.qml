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
        id: images_PLAYER_Chrome1_png_texture
        objectName: "images/PLAYER_Chrome1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Chrome1.png"
    }
    Texture {
        id: images_front_png_texture
        objectName: "images/front.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/front.png"
    }
    Texture {
        id: images_back_png_texture
        objectName: "images/back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/back.png"
    }
    StudioMaterial {
        id: player_Chrome1_material
        objectName: "PLAYER_Chrome1"
        colorMap: images_PLAYER_Chrome1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: front_material
        objectName: "front"
        colorMap: images_front_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: back_material
        objectName: "back"
        colorMap: images_back_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            player_Mesh
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0.0443113, -0.000798285, 1, 0, -0.513726, 1, 0.000798285, 0, -0.019249, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_suit
        objectName: "w_suit"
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
                    player_Chrome1_material,
                    front_material,
                    back_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: player_Mesh
                objectName: "Player_Mesh"
                position: Qt.vector3d(0.0443084, 0.513741, -0.0188157)
                rotation: Qt.quaternion(2.98023e-08, -2.98023e-08, 1, 0.00039912)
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
            target: player_Mesh
            property: "position"
            keyframeSource: "animations/player_Mesh_position_0.qad"
        }
        KeyframeGroup {
            target: player_Mesh
            property: "rotation"
            keyframeSource: "animations/player_Mesh_rotation_0.qad"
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
