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
        id: images_file2_png_texture
        objectName: "images/file2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/file2.png"
    }
    Texture {
        id: images_file1_png_texture
        objectName: "images/file1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/file1.png"
    }
    StudioMaterial {
        id: file2_material
        objectName: "file2"
        colorMap: images_file2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: file1_material
        objectName: "file1"
        colorMap: images_file1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            filecabinet
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0.18313, -3.57628e-07, 1, 0, -0.000899422, 1, 3.57628e-07, 0, 0.510013, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: filecabinet_model
        objectName: "filecabinet_model"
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
                    file2_material,
                    file1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: filecabinet
                objectName: "filecabinet"
                position: Qt.vector3d(-0.096875, 0.00089924, 0.150043)
                rotation: Qt.quaternion(1.49012e-08, -1.49012e-08, 1, 1.63913e-07)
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
            target: filecabinet
            property: "position"
            keyframeSource: "animations/filecabinet_position_0.qad"
        }
        KeyframeGroup {
            target: filecabinet
            property: "rotation"
            keyframeSource: "animations/filecabinet_rotation_0.qad"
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
