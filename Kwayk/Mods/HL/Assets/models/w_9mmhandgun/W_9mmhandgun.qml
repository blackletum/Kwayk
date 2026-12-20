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
        id: images_glockside_png_texture
        objectName: "images/glockside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glockside.png"
    }
    Texture {
        id: images_glockback_png_texture
        objectName: "images/glockback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glockback.png"
    }
    Texture {
        id: images_glocktop1_png_texture
        objectName: "images/glocktop1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glocktop1.png"
    }
    Texture {
        id: images_glockfront_png_texture
        objectName: "images/glockfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glockfront.png"
    }
    StudioMaterial {
        id: glockside_material
        objectName: "glockside"
        colorMap: images_glockside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: glockback_material
        objectName: "glockback"
        colorMap: images_glockback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: glocktop1_material
        objectName: "glocktop1"
        colorMap: images_glocktop1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: glockfront_material
        objectName: "glockfront"
        colorMap: images_glockfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            sides01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-1, 1.19209e-07, -3.27826e-07, 0.0106396, -5.96048e-08, -1, 4.17233e-07, 0.0124879, -4.17233e-07, 3.27826e-07, 1, 0.00242063, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_9mmhandgun
        objectName: "w_9mmhandgun"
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
                    glockside_material,
                    glockback_material,
                    glocktop1_material,
                    glockfront_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: sides01
                objectName: "sides01"
                position: Qt.vector3d(-0.00240764, 0.0124879, -0.010624)
                rotation: Qt.quaternion(-1.26441e-07, 0.707107, 1.26441e-07, 0.707107)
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
            target: sides01
            property: "position"
            keyframeSource: "animations/sides01_position_0.qad"
        }
        KeyframeGroup {
            target: sides01
            property: "rotation"
            keyframeSource: "animations/sides01_rotation_0.qad"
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
