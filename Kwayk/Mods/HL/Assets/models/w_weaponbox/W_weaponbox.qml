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
        id: images_sidemap_png_texture
        objectName: "images/sidemap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sidemap.png"
    }
    Texture {
        id: images_itemc_chrome_png_texture
        objectName: "images/itemc_chrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/itemc_chrome.png"
    }
    Texture {
        id: images_itemtop_png_texture
        objectName: "images/itemtop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/itemtop.png"
    }
    StudioMaterial {
        id: sidemap_material
        objectName: "sidemap"
        colorMap: images_sidemap_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: itemc_chrome_material
        objectName: "itemc_chrome"
        colorMap: images_itemc_chrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: itemtop_material
        objectName: "itemtop"
        colorMap: images_itemtop_png_texture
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
            Qt.matrix4x4(0, 0, -1, 0.0009299, -1, 0, 0, 0.00089432, 0, 1, 0, -0.230868, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_weaponbox
        objectName: "w_weaponbox"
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
                    sidemap_material,
                    itemc_chrome_material,
                    itemtop_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: cylinder01
                objectName: "CYLINDER01"
                position: Qt.vector3d(0.00089432, 0.230868, -0.00086703)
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
        endFrame: 3334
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
        "idle": idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle_timeline,
    ]
}
