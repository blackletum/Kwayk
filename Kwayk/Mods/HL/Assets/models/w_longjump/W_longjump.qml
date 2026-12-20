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
        id: images_black_chrome_png_texture
        objectName: "images/black_chrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black_chrome.png"
    }
    Texture {
        id: images_jets_png_texture
        objectName: "images/jets.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/jets.png"
    }
    Texture {
        id: images_back_png_texture
        objectName: "images/back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/back.png"
    }
    Texture {
        id: images_filler_png_texture
        objectName: "images/filler.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/filler.png"
    }
    Texture {
        id: images_backpackfront_png_texture
        objectName: "images/backpackfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/backpackfront.png"
    }
    StudioMaterial {
        id: black_chrome_material
        objectName: "black_chrome"
        colorMap: images_black_chrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: jets_material
        objectName: "jets"
        colorMap: images_jets_png_texture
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
    StudioMaterial {
        id: filler_material
        objectName: "filler"
        colorMap: images_filler_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: backpackfront_material
        objectName: "backpackfront"
        colorMap: images_backpackfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            cylinder01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -6.6521e-05, -1, 0, 0, 0.0321272, 0, 1, 0, -0.19091, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_longjump
        objectName: "w_longjump"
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
                    black_chrome_material,
                    jets_material,
                    back_material,
                    filler_material,
                    backpackfront_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: cylinder01
                objectName: "CYLINDER01"
                position: Qt.vector3d(-6.13093e-05, 0.19091, -0.0320987)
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
            target: cylinder01
            property: "position"
            keyframeSource: "animations/cylinder01_position_0.qad"
        }
        KeyframeGroup {
            target: cylinder01
            property: "rotation"
            keyframeSource: "animations/cylinder01_rotation_0.qad"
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
