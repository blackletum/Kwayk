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
        id: images_shotside_png_texture
        objectName: "images/shotside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shotside.png"
    }
    Texture {
        id: images_shotdark_png_texture
        objectName: "images/shotdark.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shotdark.png"
    }
    Texture {
        id: images_shothole_png_texture
        objectName: "images/shothole.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shothole.png"
    }
    Texture {
        id: images_shottop_png_texture
        objectName: "images/shottop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shottop.png"
    }
    StudioMaterial {
        id: shotside_material
        objectName: "shotside"
        colorMap: images_shotside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shotdark_material
        objectName: "shotdark"
        colorMap: images_shotdark_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shothole_material
        objectName: "shothole"
        colorMap: images_shothole_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shottop_material
        objectName: "shottop"
        colorMap: images_shottop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            dummy01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.00035984, -1, 0, 0, 0.0001773, 0, 1, 0, 0, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: scigun
        objectName: "scigun"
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
                    shotside_material,
                    shotdark_material,
                    shothole_material,
                    shottop_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: dummy01
                objectName: "Dummy01"
                position: Qt.vector3d(-0.000330528, 0, -0.000203585)
                rotation: Qt.quaternion(3.30853e-05, -3.30853e-05, 0.707107, 0.707107)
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
        "idle": idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle_timeline,
    ]
}
