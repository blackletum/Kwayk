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
        id: images_a_boxfront_png_texture
        objectName: "images/a_boxfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/a_boxfront.png"
    }
    Texture {
        id: images_a_boxgreen_png_texture
        objectName: "images/a_boxgreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/a_boxgreen.png"
    }
    Texture {
        id: images_a_boxside_png_texture
        objectName: "images/a_boxside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/a_boxside.png"
    }
    Texture {
        id: images_bullets_png_texture
        objectName: "images/bullets.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bullets.png"
    }
    Texture {
        id: images_a_boxtop_png_texture
        objectName: "images/a_boxtop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/a_boxtop.png"
    }
    StudioMaterial {
        id: a_boxfront_material
        objectName: "a_boxfront"
        colorMap: images_a_boxfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: a_boxgreen_material
        objectName: "a_boxgreen"
        colorMap: images_a_boxgreen_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: a_boxside_material
        objectName: "a_boxside"
        colorMap: images_a_boxside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bullets_material
        objectName: "bullets"
        colorMap: images_bullets_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: a_boxtop_material
        objectName: "a_boxtop"
        colorMap: images_a_boxtop_png_texture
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
            Qt.matrix4x4(0, 0, -1, -0.00515902, -3.57628e-07, 1, 0, -0.0566478, 1, 3.57628e-07, 0, 0.0732935, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_chainammo
        objectName: "w_chainammo"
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
                    a_boxfront_material,
                    a_boxgreen_material,
                    a_boxside_material,
                    bullets_material,
                    a_boxtop_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box01
                objectName: "Box01"
                position: Qt.vector3d(-0.00516641, 0.0566478, 0.0732809)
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
