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
        id: images_glowskin_red_png_texture
        objectName: "images/glowskin_red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glowskin_red.png"
    }
    Texture {
        id: images_glowskin_png_texture
        objectName: "images/glowskin.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glowskin.png"
    }
    StudioMaterial {
        id: glowskin_red_material
        objectName: "glowskin_red"
        colorMap: images_glowskin_red_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: glowskin_material
        objectName: "glowskin"
        colorMap: images_glowskin_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            sphere02,
            sphere01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -0.893764, -1, 0, 0, 0.58, 0, 1, 0, -0.269162, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.733764, -1, 0, 0, 0.58, 0, 1, 0, -0.269162, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: protozoa
        objectName: "protozoa"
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
                    glowskin_red_material,
                    glowskin_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bone04
                objectName: "Bone04"
                rotation: Qt.quaternion(2.88074e-05, -2.88074e-05, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bone01
                    objectName: "Bone01"
                    position: Qt.vector3d(0.68, -0.56, 0.28)
                    Node {
                        id: bone02
                        objectName: "Bone02"
                        Node {
                            id: bone03
                            objectName: "Bone03"
                            position: Qt.vector3d(0.24, -0.04, 0)
                            Node {
                                id: sphere02
                                objectName: "Sphere02"
                                position: Qt.vector3d(-0.0262358, 0.02, -0.0108376)
                            }
                        }
                        Node {
                            id: sphere01
                            objectName: "Sphere01"
                            position: Qt.vector3d(0.0537642, -0.02, -0.0108376)
                        }
                    }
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
        endFrame: 7500
        currentFrame: 0
        KeyframeGroup {
            target: sphere01
            property: "position"
            keyframeSource: "animations/sphere01_position_0.qad"
        }
        KeyframeGroup {
            target: sphere01
            property: "rotation"
            keyframeSource: "animations/sphere01_rotation_0.qad"
        }
        KeyframeGroup {
            target: sphere02
            property: "position"
            keyframeSource: "animations/sphere02_position_0.qad"
        }
        KeyframeGroup {
            target: sphere02
            property: "rotation"
            keyframeSource: "animations/sphere02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone03
            property: "position"
            keyframeSource: "animations/bone03_position_0.qad"
        }
        KeyframeGroup {
            target: bone03
            property: "rotation"
            keyframeSource: "animations/bone03_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone02
            property: "position"
            keyframeSource: "animations/bone02_position_0.qad"
        }
        KeyframeGroup {
            target: bone02
            property: "rotation"
            keyframeSource: "animations/bone02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone01
            property: "position"
            keyframeSource: "animations/bone01_position_0.qad"
        }
        KeyframeGroup {
            target: bone01
            property: "rotation"
            keyframeSource: "animations/bone01_rotation_0.qad"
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
        "orbit": orbit_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        orbit_timeline,
    ]
}
