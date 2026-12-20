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
        id: images_medkit_top_png_texture
        objectName: "images/medkit_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkit_top.png"
    }
    Texture {
        id: images_medkit_strap_png_texture
        objectName: "images/medkit_strap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkit_strap.png"
    }
    StudioMaterial {
        id: medkit_top_material
        objectName: "medkit_top"
        colorMap: images_medkit_top_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: medkit_strap_material
        objectName: "medkit_strap"
        colorMap: images_medkit_strap_png_texture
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
            Qt.matrix4x4(-1, 0, -3.57628e-07, -0.0555089, -3.57628e-07, 0, 1, -0.00436248, 0, 1, 0, -0.00136584, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_medkit
        objectName: "w_medkit"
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
                    medkit_top_material,
                    medkit_strap_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box01
                objectName: "Box01"
                position: Qt.vector3d(0.00433668, 0.00136584, 0.0554968)
                rotation: Qt.quaternion(-0.5, 0.5, 0.5, 0.5)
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
