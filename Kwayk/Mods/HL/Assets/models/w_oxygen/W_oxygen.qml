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
        id: images_chrome_scratch_png_texture
        objectName: "images/chrome_scratch.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chrome_scratch.png"
    }
    Texture {
        id: images_highlightchrome_png_texture
        objectName: "images/highlightchrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/highlightchrome.png"
    }
    Texture {
        id: images_back_png_texture
        objectName: "images/back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/back.png"
    }
    Texture {
        id: images_wing_png_texture
        objectName: "images/wing.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wing.png"
    }
    Texture {
        id: images_chromebump_png_texture
        objectName: "images/chromebump.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chromebump.png"
    }
    StudioMaterial {
        id: chrome_scratch_material
        objectName: "chrome_scratch"
        colorMap: images_chrome_scratch_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: highlightchrome_material
        objectName: "highlightchrome"
        colorMap: images_highlightchrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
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
        id: wing_material
        objectName: "wing"
        colorMap: images_wing_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chromebump_material
        objectName: "chromebump"
        colorMap: images_chromebump_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            sphere01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.0128141, 5.96047e-07, 1, 0, -0.0860377, 1, -5.96047e-07, 0, 5.12825e-08, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_oxygen
        objectName: "w_oxygen"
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
                    chrome_scratch_material,
                    highlightchrome_material,
                    back_material,
                    wing_material,
                    chromebump_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: sphere01
                objectName: "Sphere01"
                position: Qt.vector3d(-0.0128129, 0.0860377, -1.19925e-06)
                rotation: Qt.quaternion(0, 0, 1, -3.57628e-07)
            }
        }
    }

    // Animations:
    Timeline {
        id: stayput_timeline
        objectName: "stayput"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: sphere01
            property: "position"
            keyframeSource: "animations/sphere01_position_0.qad"
        }
        KeyframeGroup {
            target: sphere01
            property: "rotation"
            keyframeSource: "animations/sphere01_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "stayput": stayput_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        stayput_timeline,
    ]
}
