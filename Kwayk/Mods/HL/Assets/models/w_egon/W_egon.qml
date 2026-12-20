import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_world_egon_combined_png_texture
        objectName: "images/world_egon_combined.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/world_egon_combined.png"
    }
    Texture {
        id: images_egonchrome2_png_texture
        objectName: "images/egonchrome2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/egonchrome2.png"
    }
    StudioMaterial {
        id: world_egon_combined_material
        objectName: "world_egon_combined"
        colorMap: images_world_egon_combined_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: egonchrome2_material
        objectName: "egonchrome2"
        colorMap: images_egonchrome2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            box02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.00079065, -1, 0, 0, -0.0072084, 0, 1, 0, -0.322027, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_egon
        objectName: "w_egon"
        Model {
            castsShadows: false
            id: w_egon_mesh
            objectName: "body_0"
            source: "meshes/body_0_mesh.mesh"
            skin: skin
            materials: [
                world_egon_combined_material,
                egonchrome2_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box02
                objectName: "Box02"
                position: Qt.vector3d(-0.000801955, 0.322027, 0.00717834)
                rotation: Qt.quaternion(2.10734e-08, -2.10734e-08, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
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
            target: box02
            property: "position"
            keyframeSource: "animations/box02_position_0.qad"
        }
        KeyframeGroup {
            target: box02
            property: "rotation"
            keyframeSource: "animations/box02_rotation_0.qad"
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
