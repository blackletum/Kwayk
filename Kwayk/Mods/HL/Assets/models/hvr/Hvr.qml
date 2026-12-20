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
        id: images_HVR_png_texture
        objectName: "images/HVR.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HVR.png"
    }
    Texture {
        id: images_HVRfin_png_texture
        objectName: "images/HVRfin.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HVRfin.png"
    }
    StudioMaterial {
        id: hvr_material
        objectName: "HVR"
        colorMap: images_HVR_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hvrfin_material
        objectName: "HVRfin"
        colorMap: images_HVRfin_png_texture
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
            Qt.matrix4x4(0, 0, -1, -1e-08, -3.57628e-07, 1, 0, 5.26378e-08, 1, 3.57628e-07, 0, -0.119224, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: hvr
        objectName: "hvr"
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
                    hvr_material,
                    hvrfin_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: cylinder01
                objectName: "Cylinder01"
                position: Qt.vector3d(1.54495e-06, -1e-08, -0.119222)
                rotation: Qt.quaternion(1.49012e-08, -1.49012e-08, 1, 1.63913e-07)
            }
        }
    }

    // Animations:
    Timeline {
        id: idle1_timeline
        objectName: "idle1"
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
        "idle1": idle1_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle1_timeline,
    ]
}
