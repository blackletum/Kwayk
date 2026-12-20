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
        id: images_shell_png_texture
        objectName: "images/shell.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shell.png"
    }
    Texture {
        id: images_box_png_texture
        objectName: "images/box.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/box.png"
    }
    Texture {
        id: images_topbox_shell_png_texture
        objectName: "images/topbox_shell.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/topbox_shell.png"
    }
    Texture {
        id: images_boxside_png_texture
        objectName: "images/boxside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxside.png"
    }
    StudioMaterial {
        id: shell_material
        objectName: "shell"
        colorMap: images_shell_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: box_material
        objectName: "box"
        colorMap: images_box_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: topbox_shell_material
        objectName: "topbox_shell"
        colorMap: images_topbox_shell_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: boxside_material
        objectName: "boxside"
        colorMap: images_boxside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            shell01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.0304149, -1, 0, 0, -6.0944e-05, 0, 1, 0, -0.0516811, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_shotbox
        objectName: "w_shotbox"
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
                    shell_material,
                    box_material,
                    topbox_shell_material,
                    boxside_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: shell01
                objectName: "SHELL01"
                position: Qt.vector3d(-0.0304134, 0.0516811, 5.48148e-05)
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
            target: shell01
            property: "position"
            keyframeSource: "animations/shell01_position_0.qad"
        }
        KeyframeGroup {
            target: shell01
            property: "rotation"
            keyframeSource: "animations/shell01_rotation_0.qad"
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
