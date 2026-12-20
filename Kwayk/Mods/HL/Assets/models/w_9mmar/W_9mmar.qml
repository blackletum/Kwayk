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
        id: images_MP5sideview_png_texture
        objectName: "images/MP5sideview.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MP5sideview.png"
    }
    Texture {
        id: images_M203_png_texture
        objectName: "images/M203.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M203.png"
    }
    StudioMaterial {
        id: mp5sideview_material
        objectName: "MP5sideview"
        colorMap: images_MP5sideview_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m203_material
        objectName: "M203"
        colorMap: images_M203_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            line02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0.0595296, -1, 0, 0, 0.0260289, 0, 1, 0, -0.000291616, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_9mmar
        objectName: "w_9mmar"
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
                    mp5sideview_material,
                    m203_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: line02
                objectName: "Line02"
                position: Qt.vector3d(0.0595065, 0.000291616, -0.0260199)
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
            target: line02
            property: "position"
            keyframeSource: "animations/line02_position_0.qad"
        }
        KeyframeGroup {
            target: line02
            property: "rotation"
            keyframeSource: "animations/line02_rotation_0.qad"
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
