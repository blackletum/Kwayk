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
        id: images_clipside_png_texture
        objectName: "images/clipside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/clipside.png"
    }
    StudioMaterial {
        id: clipside_material
        objectName: "clipside"
        colorMap: images_clipside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            box01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.0017254, -3.57628e-07, -1, 0, 0.0128128, -1, 3.57628e-07, 0, 0.0413164, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_9mmarclip
        objectName: "w_9mmarclip"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_clip_0_mesh.mesh"
                skin: skin
                materials: [
                    clipside_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box01
                objectName: "Box01"
                position: Qt.vector3d(-0.00169272, 0.0128127, -0.0412969)
                rotation: Qt.quaternion(1.49012e-08, -1.49012e-08, 1.63913e-07, 1)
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
            target: box01
            property: "position"
            keyframeSource: "animations/box01_position_0.qad"
        }
        KeyframeGroup {
            target: box01
            property: "rotation"
            keyframeSource: "animations/box01_rotation_0.qad"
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
