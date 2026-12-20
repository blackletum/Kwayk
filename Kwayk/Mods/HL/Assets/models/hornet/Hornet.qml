import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: studio_0

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_HGP_Side1_png_texture
        objectName: "images/HGP_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HGP_Side1.png"
    }
    StudioMaterial {
        id: hgp_Side1_material
        objectName: "HGP_Side1"
        colorMap: images_HGP_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bone04,
            bone_1,
            bone_2
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-1, 1.32196e-11, 3.63588e-06, -0.011142, -5.96183e-08, 1, -3.69549e-06, -0.001588, -3.69549e-06, -3.63588e-06, -1, -3.54013e-08, 0, 0, 0, 1),
            Qt.matrix4x4(-0.881243, 0.30057, 0.364785, -0.0220784, 0.277708, 0.95376, -0.11498, 0.000180368, -0.382477, -2.08765e-05, -0.923965, -0.00223666, 0, 0, 0, 1),
            Qt.matrix4x4(-0.879404, 0.317125, -0.355078, -0.0222127, 0.294043, 0.948384, 0.118772, 0.000621211, 0.374416, 3.99426e-05, -0.927261, 0.00176654, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: hornet
        objectName: "hornet"
        Model {
            castsShadows: false
            id: studio_0
            objectName: "studio_0"
            source: "meshes/studio_HG_BULLET_Template_Pose1_0_mesh.mesh"
            skin: skin
            materials: [
                hgp_Side1_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bone04
                objectName: "Bone04"
                position: Qt.vector3d(-8.84771e-06, 0.001588, 0.0111332)
                rotation: Qt.quaternion(0.707108, 1.30655e-06, -0.707105, 1.2644e-06)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone_1
                    objectName: "bone_1"
                    position: Qt.vector3d(0.00922, 0.004876, -0.006008)
                    rotation: Qt.quaternion(0.969403, 0.0296555, 0.192711, 0.149132)
                    scale: Qt.vector3d(1, 1, 1)
                }
                Node {
                    id: bone_2
                    objectName: "bone_2"
                    position: Qt.vector3d(0.009236, 0.004867, 0.006323)
                    rotation: Qt.quaternion(0.968897, -0.0306584, -0.188229, 0.157697)
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: idle_timeline
        objectName: "idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 100
        currentFrame: 0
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
            target: bone04
            property: "position"
            keyframeSource: "animations/bone04_position_0.qad"
        }
        KeyframeGroup {
            target: bone04
            property: "rotation"
            keyframeSource: "animations/bone04_rotation_0.qad"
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
