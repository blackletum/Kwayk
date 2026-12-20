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
        id: images_new_worldrpg_combo_png_texture
        objectName: "images/new_worldrpg_combo.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/new_worldrpg_combo.png"
    }
    StudioMaterial {
        id: new_worldrpg_combo_material
        objectName: "new_worldrpg_combo"
        colorMap: images_new_worldrpg_combo_png_texture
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
            Qt.matrix4x4(1.7054e-14, 3.89414e-07, 1, -0.107196, -3.57628e-07, 1, -3.89414e-07, -0.104929, -1, -3.57628e-07, 1.53476e-13, 0.374219, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_rpg
        objectName: "w_rpg"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: body_0
                castsShadows: modelGroup.castsShadows
                objectName: "body_0"
                source: "meshes/body_newrpg_worldmodel_0_mesh.mesh"
                skin: skin
                materials: [
                    new_worldrpg_combo_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: cylinder01
                objectName: "Cylinder01"
                position: Qt.vector3d(0.107219, 0.104929, -0.374186)
                rotation: Qt.quaternion(1, 1.3411e-07, -7.45058e-09, 2.01166e-07)
            }
        }
    }

    // Animations:
    Timeline {
        id: stayput_timeline
        objectName: "stayput"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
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
        "stayput": stayput_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        stayput_timeline,
    ]
}
