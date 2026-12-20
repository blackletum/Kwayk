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
        id: images_topo_png_texture
        objectName: "images/topo.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/topo.png"
    }
    Texture {
        id: images_orange_png_texture
        objectName: "images/orange.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/orange.png"
    }
    Texture {
        id: images_green_png_texture
        objectName: "images/green.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/green.png"
    }
    Texture {
        id: images_offline_png_texture
        objectName: "images/offline.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/offline.png"
    }
    Texture {
        id: images_array_png_texture
        objectName: "images/array.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/array.png"
    }
    StudioMaterial {
        id: topo_material
        objectName: "topo"
        colorMap: images_topo_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: orange_material
        objectName: "orange"
        colorMap: images_orange_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: green_material
        objectName: "green"
        colorMap: images_green_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: offline_material
        objectName: "offline"
        colorMap: images_offline_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: array_material
        objectName: "array"
        colorMap: images_array_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            innercylinder,
            bone_1,
            bone_2,
            bone_3,
            bone_5,
            bone_6
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 3.89414e-07, 3.57628e-07, 0, -3.57628e-07, 1.70539e-14, 1, 0, 3.89414e-07, -1, 1.53476e-13, 0, 0, 0, 0, 1),
            Qt.matrix4x4(1, 3.89414e-07, 3.57628e-07, 0.346608, -3.57628e-07, 1.70539e-14, 1, -0.466039, 3.89414e-07, -1, 1.53476e-13, 0.3, 0, 0, 0, 1),
            Qt.matrix4x4(1, 3.89414e-07, 3.57628e-07, 0.706608, -3.57628e-07, 1.70539e-14, 1, -0.0460395, 3.89414e-07, -1, 1.53476e-13, 0.0450003, 0, 0, 0, 1),
            Qt.matrix4x4(1, 3.89414e-07, 3.57628e-07, 0.180248, -3.57628e-07, 1.70539e-14, 1, -0.136194, 3.89414e-07, -1, 1.53476e-13, 0.64777, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: sat_globe
        objectName: "sat_globe"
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
                    topo_material,
                    orange_material,
                    green_material,
                    offline_material,
                    array_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: innercylinder
                objectName: "innercylinder"
                rotation: Qt.quaternion(0.5, 0.5, 0.5, -0.5)
            }
            Node {
                id: bone_1
                objectName: "bone_1"
                position: Qt.vector3d(0.466034, 0.3, 0.346621)
                rotation: Qt.quaternion(0.5, 0.5, 0.5, -0.5)
            }
            Node {
                id: bone_2
                objectName: "bone_2"
                position: Qt.vector3d(0.046034, 0.045, 0.706606)
                rotation: Qt.quaternion(0.5, 0.5, 0.5, -0.5)
            }
            Node {
                id: bone_3
                objectName: "bone_3"
                position: Qt.vector3d(0.136168, 0.64777, 0.180219)
                rotation: Qt.quaternion(0.5, 0.5, 0.5, -0.5)
            }
            Node {
                id: bone_4
                objectName: "bone_4"
                position: Qt.vector3d(0, 0.045, 0)
                rotation: Qt.quaternion(3.05565e-06, -3.05565e-06, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone_5
                    objectName: "bone_5"
                    position: Qt.vector3d(0, 0, -0.045)
                }
                Node {
                    id: bone_6
                    objectName: "bone_6"
                    position: Qt.vector3d(0, 0, -0.045)
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: orbit_timeline
        objectName: "orbit"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 6000
        currentFrame: 0
        KeyframeGroup {
            target: bone_6
            property: "position"
            keyframeSource: "animations/bone_6_position_0.qad"
        }
        KeyframeGroup {
            target: bone_6
            property: "rotation"
            keyframeSource: "animations/bone_6_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone_5
            property: "position"
            keyframeSource: "animations/bone_5_position_0.qad"
        }
        KeyframeGroup {
            target: bone_5
            property: "rotation"
            keyframeSource: "animations/bone_5_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone_4
            property: "position"
            keyframeSource: "animations/bone_4_position_0.qad"
        }
        KeyframeGroup {
            target: bone_4
            property: "rotation"
            keyframeSource: "animations/bone_4_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone_3
            property: "position"
            keyframeSource: "animations/bone_3_position_0.qad"
        }
        KeyframeGroup {
            target: bone_3
            property: "rotation"
            keyframeSource: "animations/bone_3_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone_2
            property: "position"
            keyframeSource: "animations/bone_2_position_0.qad"
        }
        KeyframeGroup {
            target: bone_2
            property: "rotation"
            keyframeSource: "animations/bone_2_rotation_0.qad"
        }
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
            target: innercylinder
            property: "position"
            keyframeSource: "animations/innercylinder_position_0.qad"
        }
        KeyframeGroup {
            target: innercylinder
            property: "rotation"
            keyframeSource: "animations/innercylinder_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "orbit": orbit_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        orbit_timeline,
    ]
}
