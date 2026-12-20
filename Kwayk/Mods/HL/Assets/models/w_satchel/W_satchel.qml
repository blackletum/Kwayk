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
        id: images_wrldsatchel_png_texture
        objectName: "images/wrldsatchel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wrldsatchel.png"
    }
    Texture {
        id: images_tag_png_texture
        objectName: "images/tag.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tag.png"
    }
    Texture {
        id: images_radioside_png_texture
        objectName: "images/radioside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/radioside.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    StudioMaterial {
        id: wrldsatchel_material
        objectName: "wrldsatchel"
        colorMap: images_wrldsatchel_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tag_material
        objectName: "tag"
        colorMap: images_tag_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: radioside_material
        objectName: "radioside"
        colorMap: images_radioside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: black_material
        objectName: "black"
        colorMap: images_black_png_texture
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
            Qt.matrix4x4(1, 1.19209e-07, -3.27826e-07, 0, -5.96048e-08, 1, -4.17233e-07, 0, 4.17233e-07, 3.27826e-07, 1, 0, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_satchel
        objectName: "w_satchel"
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
                    wrldsatchel_material,
                    tag_material,
                    radioside_material,
                    black_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: box05
                objectName: "Box05"
                position: Qt.vector3d(0, 0.0734397, 0)
                rotation: Qt.quaternion(0.707124, -1.26443e-07, 0.70709, 1.26438e-07)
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
