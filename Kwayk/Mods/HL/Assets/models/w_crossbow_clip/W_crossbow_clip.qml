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
        id: images_wrld_bolt_png_texture
        objectName: "images/wrld_bolt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wrld_bolt.png"
    }
    Texture {
        id: images_clip_side_png_texture
        objectName: "images/clip_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/clip_side.png"
    }
    Texture {
        id: images_cliprear_png_texture
        objectName: "images/cliprear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cliprear.png"
    }
    Texture {
        id: images_wrld_fins_png_texture
        objectName: "images/wrld_fins.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wrld_fins.png"
    }
    StudioMaterial {
        id: wrld_bolt_material
        objectName: "wrld_bolt"
        colorMap: images_wrld_bolt_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: clip_side_material
        objectName: "clip_side"
        colorMap: images_clip_side_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: cliprear_material
        objectName: "cliprear"
        colorMap: images_cliprear_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: wrld_fins_material
        objectName: "wrld_fins"
        colorMap: images_wrld_fins_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            crossbow08
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1.19086e-07, 1, -0.0003452, -0.0086862, -3.57669e-07, -0.00034532, -1, 0.161947, -1, -2.9648e-08, 4.47045e-07, 0.196027, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_crossbow_clip
        objectName: "w_crossbow_clip"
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
                    wrld_bolt_material,
                    clip_side_material,
                    cliprear_material,
                    wrld_fins_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: crossbow08
                objectName: "Crossbow08"
                position: Qt.vector3d(0.161964, 0.00874208, -0.195997)
                rotation: Qt.quaternion(0.706985, 7.09035e-08, 1.76289e-07, 0.707229)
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
            target: crossbow08
            property: "position"
            keyframeSource: "animations/crossbow08_position_0.qad"
        }
        KeyframeGroup {
            target: crossbow08
            property: "rotation"
            keyframeSource: "animations/crossbow08_rotation_0.qad"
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
