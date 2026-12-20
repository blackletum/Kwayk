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
        id: images_boxside_png_texture
        objectName: "images/boxside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxside.png"
    }
    Texture {
        id: images_boxtop_png_texture
        objectName: "images/boxtop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxtop.png"
    }
    Texture {
        id: images_hinge_png_texture
        objectName: "images/hinge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/hinge.png"
    }
    StudioMaterial {
        id: boxside_material
        objectName: "boxside"
        colorMap: images_boxside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: boxtop_material
        objectName: "boxtop"
        colorMap: images_boxtop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hinge_material
        objectName: "hinge"
        colorMap: images_hinge_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            box05
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.000567098, -1, 0, 0, -0.0645212, 0, 1, 0, -0.000120923, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_gaussammo
        objectName: "w_gaussammo"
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
                    boxside_material,
                    boxtop_material,
                    hinge_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box05
                objectName: "Box05"
                position: Qt.vector3d(-0.000573926, 0.000120923, 0.064513)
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
            target: box05
            property: "position"
            keyframeSource: "animations/box05_position_0.qad"
        }
        KeyframeGroup {
            target: box05
            property: "rotation"
            keyframeSource: "animations/box05_rotation_0.qad"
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
