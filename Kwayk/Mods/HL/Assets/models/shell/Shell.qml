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
        id: images_back_png_texture
        objectName: "images/back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/back.png"
    }
    Texture {
        id: images_bulletCHROME_png_texture
        objectName: "images/bulletCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bulletCHROME.png"
    }
    Texture {
        id: images_front_png_texture
        objectName: "images/front.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/front.png"
    }
    StudioMaterial {
        id: back_material
        objectName: "back"
        colorMap: images_back_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bulletCHROME_material
        objectName: "bulletCHROME"
        colorMap: images_bulletCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: front_material
        objectName: "front"
        colorMap: images_front_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bone_1
        ]
        inverseBindPoses: [
            Qt.matrix4x4(5.96046e-08, 3.27826e-07, -1, 9.19421e-05, -5.96048e-08, 1, 4.17233e-07, -0.00755637, 1, 1.19209e-07, -2.98023e-08, 0.0150912, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: shell
        objectName: "shell"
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
                    back_material,
                    bulletCHROME_material,
                    front_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: cylinder01
                objectName: "Cylinder01"
                position: Qt.vector3d(-7.93948e-05, 0.00747225, -8.853e-05)
                rotation: Qt.quaternion(0.707107, -1.26441e-07, -0.707107, -1.26441e-07)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone_1
                    objectName: "bone_1"
                    position: Qt.vector3d(0.015168, 8.41194e-05, -0.00018048)
                    rotation: Qt.quaternion(0.707107, 1.00486e-14, -0.707107, -1.00486e-14)
                    scale: Qt.vector3d(1, 1, 1)
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: shell2_timeline
        objectName: "shell2"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 3334
        currentFrame: 0
        KeyframeGroup {
            target: bone_1
            property: "position"
            keyframeSource: "animations/bone_1_position_0.qad"
        }
        KeyframeGroup {
            target: bone_1
            property: "rotation"
            keyframeSource: "animations/bone_1_rotation_0.qad"
        }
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
        "shell2": shell2_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        shell2_timeline,
    ]
}
