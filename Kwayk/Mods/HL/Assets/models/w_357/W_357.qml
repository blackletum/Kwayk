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
        id: images_wrld_python_png_texture
        objectName: "images/wrld_python.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wrld_python.png"
    }
    StudioMaterial {
        id: wrld_python_material
        objectName: "wrld_python"
        colorMap: images_wrld_python_png_texture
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
            Qt.matrix4x4(-1.19086e-07, -1, -0.0003452, 0.00121021, -3.57669e-07, -0.00034532, 1, -0.00766989, -1, -2.9648e-08, -4.47045e-07, 0.0257853, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: w_357
        objectName: "w_357"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: studio_0
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0"
                source: "meshes/studio_w_python_0_mesh.mesh"
                skin: skin
                materials: [
                    wrld_python_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: cylinder01
                objectName: "Cylinder01"
                position: Qt.vector3d(0.00726915, 0.024802, -0.0257682)
                rotation: Qt.quaternion(0.748479, 0.0253017, 0.0240107, -0.662241)
                scale: Qt.vector3d(1, 1, 1)
            }
        }
    }

    // Animations:
    Timeline {
        id: position_timeline
        objectName: "position"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 34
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
        "position": position_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        position_timeline,
    ]
}
