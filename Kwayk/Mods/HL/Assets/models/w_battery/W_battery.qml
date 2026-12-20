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
        id: images_batside_png_texture
        objectName: "images/batside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/batside.png"
    }
    Texture {
        id: images_battop_png_texture
        objectName: "images/battop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/battop.png"
    }
    Texture {
        id: images_batpanel_png_texture
        objectName: "images/batpanel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/batpanel.png"
    }
    Texture {
        id: images_grey_png_texture
        objectName: "images/grey.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grey.png"
    }
    Texture {
        id: images_batcontact_png_texture
        objectName: "images/batcontact.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/batcontact.png"
    }
    StudioMaterial {
        id: batside_material
        objectName: "batside"
        colorMap: images_batside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: battop_material
        objectName: "battop"
        colorMap: images_battop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: batpanel_material
        objectName: "batpanel"
        colorMap: images_batpanel_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: grey_material
        objectName: "grey"
        colorMap: images_grey_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: batcontact_material
        objectName: "batcontact"
        colorMap: images_batcontact_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            cylinder02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0.00103204, -1, 0, 0, 0.000572819, 0, 1, 0, -0.091967, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_battery
        objectName: "w_battery"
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
                    batside_material,
                    battop_material,
                    batpanel_material,
                    grey_material,
                    batcontact_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: cylinder02
                objectName: "Cylinder02"
                position: Qt.vector3d(0.00100252, 0.091967, -0.000569567)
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
            target: cylinder02
            property: "position"
            keyframeSource: "animations/cylinder02_position_0.qad"
        }
        KeyframeGroup {
            target: cylinder02
            property: "rotation"
            keyframeSource: "animations/cylinder02_rotation_0.qad"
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
