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
        id: images_mouth_teeth_png_texture
        objectName: "images/mouth_teeth.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/mouth_teeth.png"
    }
    Texture {
        id: images_gums_png_texture
        objectName: "images/gums.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gums.png"
    }
    Texture {
        id: images_sidemap_png_texture
        objectName: "images/sidemap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sidemap.png"
    }
    Texture {
        id: images_teeth_png_texture
        objectName: "images/teeth.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/teeth.png"
    }
    Texture {
        id: images_tounge_png_texture
        objectName: "images/tounge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tounge.png"
    }
    StudioMaterial {
        id: mouth_teeth_material
        objectName: "mouth_teeth"
        colorMap: images_mouth_teeth_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gums_material
        objectName: "gums"
        colorMap: images_gums_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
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
        id: teeth_material
        objectName: "teeth"
        colorMap: images_teeth_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bone02,
            bone05,
            bone11,
            bone04,
            bone10,
            bone14,
            bone15,
            bone16,
            bone17,
            bone18,
            bone19,
            bone20
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, 0.00916017, -3.57628e-07, 1, 0, -0.032258, 1, 3.57628e-07, 0, -3.38403e-09, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.11579, -3.57628e-07, 1, 0, 0.311585, 1, 3.57628e-07, 0, -1.3384e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.0980601, -3.57628e-07, 1, 0, 0.31918, 1, 3.57628e-07, 0, -2.3384e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.135107, -3.57628e-07, 1, 0, 0.19182, 1, 3.57628e-07, 0, -1.3384e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.12974, -3.57628e-07, 1, 0, 0.191687, 1, 3.57628e-07, 0, -1.3384e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.00144939, -3.57628e-07, 1, 0, -3.57628e-15, 1, 3.57628e-07, 0, 1e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.00457328, -3.57628e-07, 1, 0, 0.00921829, 1, 3.57628e-07, 0, -1e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.00446073, -3.57628e-07, 1, 0, 0.213989, 1, 3.57628e-07, 0, -2e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.00446073, -3.57628e-07, 1, 0, 0.385636, 1, 3.57628e-07, 0, -3e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.00446073, -3.57628e-07, 1, 0, 0.557282, 1, 3.57628e-07, 0, -4e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.00747207, -3.57628e-07, 1, 0, 0.701826, 1, 3.57628e-07, 0, -5e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.00747207, -3.57628e-07, 1, 0, 0.852393, 1, 3.57628e-07, 0, -6e-08, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: tounge_material
        objectName: "tounge"
        colorMap: images_tounge_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: barnacle
        objectName: "barnacle"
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
                    mouth_teeth_material,
                    gums_material,
                    sidemap_material,
                    teeth_material
                ]
            }
            Model {
                id: studio_0_node
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0_node"
                source: "meshes/studio_tongue_ref_4_mesh.mesh"
                skin: skin
                materials: [
                    tounge_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bone01
                objectName: "Bone01"
                position: Qt.vector3d(0.00910183, 0.0374244, 1.86396e-05)
                rotation: Qt.quaternion(1.49012e-08, -1.49012e-08, 1, 1.63913e-07)
                Node {
                    id: bone02
                    objectName: "Bone02"
                    Node {
                        id: bone03
                        objectName: "Bone03"
                        position: Qt.vector3d(-0.155309, -0.0834496, -3.63798e-12)
                        rotation: Qt.quaternion(1, -1.42109e-14, -1.77636e-15, -1.77636e-15)
                        Node {
                            id: bone04
                            objectName: "Bone04"
                            position: Qt.vector3d(0.0293619, -0.140628, 9.99717e-09)
                            rotation: Qt.quaternion(1, -1.42109e-14, -1.77636e-15, -1.77636e-15)
                            Node {
                                id: bone05
                                objectName: "Bone05"
                                position: Qt.vector3d(0.019317, -0.119766, -3.63798e-12)
                                rotation: Qt.quaternion(1, -1.42109e-14, -1.77636e-15, -1.77636e-15)
                            }
                        }
                    }
                    Node {
                        id: bone07
                        objectName: "Bone07"
                        position: Qt.vector3d(0.0443728, 0.00680041, -1.81899e-12)
                        rotation: Qt.quaternion(1, -1.42109e-14, -1.77636e-15, -1.77636e-15)
                        Node {
                            id: bone08
                            objectName: "Bone08"
                            Node {
                                id: bone09
                                objectName: "Bone09"
                                position: Qt.vector3d(0.100449, -0.0726321, 0)
                                rotation: Qt.quaternion(1, -1.42109e-14, -1.77636e-15, -1.77636e-15)
                                Node {
                                    id: bone10
                                    objectName: "Bone10"
                                    position: Qt.vector3d(-0.00618145, -0.152218, 9.99717e-09)
                                    rotation: Qt.quaternion(1, -1.42109e-14, -1.77636e-15, -1.77636e-15)
                                    Node {
                                        id: bone11
                                        objectName: "Bone11"
                                        position: Qt.vector3d(-0.0316799, -0.127492, 9.99898e-09)
                                        rotation: Qt.quaternion(1, -1.42109e-14, -1.77636e-15, -1.77636e-15)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: bone14
                objectName: "Bone14"
                position: Qt.vector3d(0.00144535, 0, 4.03345e-06)
                rotation: Qt.quaternion(1.95801e-05, -2.98023e-08, 1, 2.08616e-07)
                Node {
                    id: bone15
                    objectName: "Bone15"
                    Node {
                        id: bone16
                        objectName: "Bone16"
                        position: Qt.vector3d(-0.00903401, -0.204771, 9.99989e-09)
                        rotation: Qt.quaternion(0.999848, -1.4213e-14, 0.0174372, 8.67494e-19)
                        Node {
                            id: bone17
                            objectName: "Bone17"
                            position: Qt.vector3d(-9.31323e-10, -0.171646, 1.00117e-08)
                            rotation: Qt.quaternion(1, 0, 1.86265e-09, 4.44089e-16)
                            Node {
                                id: bone18
                                objectName: "Bone18"
                                position: Qt.vector3d(-9.31323e-10, -0.171646, 1.00117e-08)
                                rotation: Qt.quaternion(1, 0, 1.86265e-09, 4.44089e-16)
                                Node {
                                    id: bone19
                                    objectName: "Bone19"
                                    position: Qt.vector3d(-0.00301134, -0.144544, 1.00408e-08)
                                    rotation: Qt.quaternion(1, 0, 1.86265e-09, 4.44089e-16)
                                    Node {
                                        id: bone20
                                        objectName: "Bone20"
                                        position: Qt.vector3d(9.31323e-10, -0.150567, 9.98261e-09)
                                        rotation: Qt.quaternion(1, 0, 1.86265e-09, 4.44089e-16)
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: idle1_timeline
        objectName: "idle1"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 4000
        currentFrame: 0
        KeyframeGroup {
            target: bone20
            property: "position"
            keyframeSource: "animations/bone20_position_0.qad"
        }
        KeyframeGroup {
            target: bone20
            property: "rotation"
            keyframeSource: "animations/bone20_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone19
            property: "position"
            keyframeSource: "animations/bone19_position_0.qad"
        }
        KeyframeGroup {
            target: bone19
            property: "rotation"
            keyframeSource: "animations/bone19_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone18
            property: "position"
            keyframeSource: "animations/bone18_position_0.qad"
        }
        KeyframeGroup {
            target: bone18
            property: "rotation"
            keyframeSource: "animations/bone18_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone17
            property: "position"
            keyframeSource: "animations/bone17_position_0.qad"
        }
        KeyframeGroup {
            target: bone17
            property: "rotation"
            keyframeSource: "animations/bone17_rotation_0.qad"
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
            target: bone15
            property: "position"
            keyframeSource: "animations/bone15_position_0.qad"
        }
        KeyframeGroup {
            target: bone15
            property: "rotation"
            keyframeSource: "animations/bone15_rotation_0.qad"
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
        KeyframeGroup {
            target: bone16
            property: "position"
            keyframeSource: "animations/bone16_position_0.qad"
        }
        KeyframeGroup {
            target: bone16
            property: "rotation"
            keyframeSource: "animations/bone16_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone05
            property: "position"
            keyframeSource: "animations/bone05_position_0.qad"
        }
        KeyframeGroup {
            target: bone05
            property: "rotation"
            keyframeSource: "animations/bone05_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone07
            property: "position"
            keyframeSource: "animations/bone07_position_0.qad"
        }
        KeyframeGroup {
            target: bone07
            property: "rotation"
            keyframeSource: "animations/bone07_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone08
            property: "position"
            keyframeSource: "animations/bone08_position_0.qad"
        }
        KeyframeGroup {
            target: bone08
            property: "rotation"
            keyframeSource: "animations/bone08_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone09
            property: "position"
            keyframeSource: "animations/bone09_position_0.qad"
        }
        KeyframeGroup {
            target: bone09
            property: "rotation"
            keyframeSource: "animations/bone09_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone10
            property: "position"
            keyframeSource: "animations/bone10_position_0.qad"
        }
        KeyframeGroup {
            target: bone10
            property: "rotation"
            keyframeSource: "animations/bone10_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone11
            property: "position"
            keyframeSource: "animations/bone11_position_0.qad"
        }
        KeyframeGroup {
            target: bone11
            property: "rotation"
            keyframeSource: "animations/bone11_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone14
            property: "position"
            keyframeSource: "animations/bone14_position_0.qad"
        }
        KeyframeGroup {
            target: bone14
            property: "rotation"
            keyframeSource: "animations/bone14_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "idle1": idle1_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle1_timeline,
    ]
}
