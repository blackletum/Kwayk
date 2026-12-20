import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_fl_side_png_texture
        objectName: "images/fl_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fl_side.png"
    }
    Texture {
        id: images_gus_hands_png_texture
        objectName: "images/gus_hands.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gus_hands.png"
    }
    Texture {
        id: images_gus_legside_png_texture
        objectName: "images/gus_legside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gus_legside.png"
    }
    Texture {
        id: images_gus_torso_png_texture
        objectName: "images/gus_torso.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gus_torso.png"
    }
    Texture {
        id: images_gus_arm_png_texture
        objectName: "images/gus_arm.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gus_arm.png"
    }
    Texture {
        id: images_gus_headside_png_texture
        objectName: "images/gus_headside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gus_headside.png"
    }
    Texture {
        id: images_gus_face_png_texture
        objectName: "images/gus_face.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gus_face.png"
    }
    Texture {
        id: images_fl_lift_png_texture
        objectName: "images/fl_lift.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fl_lift.png"
    }
    Texture {
        id: images_fl_gate_png_texture
        objectName: "images/fl_gate.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fl_gate.png"
    }
    Texture {
        id: images_fl_tire_png_texture
        objectName: "images/fl_tire.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fl_tire.png"
    }
    Texture {
        id: images_fl_front_png_texture
        objectName: "images/fl_front.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fl_front.png"
    }
    Texture {
        id: images_fl_grey_png_texture
        objectName: "images/fl_grey.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fl_grey.png"
    }
    Texture {
        id: images_fl_top_png_texture
        objectName: "images/fl_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fl_top.png"
    }
    Texture {
        id: images_fl_back_png_texture
        objectName: "images/fl_back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fl_back.png"
    }
    Skin {
        id: skin
        joints: [
            flmain,
            flw,
            frw,
            brw,
            blw,
            bone11,
            ljoin,
            rjoin,
            lift,
            rwrist,
            relb,
            lwrist,
            lelb
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0, 0, -1, -2e-08, -1, 0, 0, 0, 0, 1, 0, -0.238337, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.18, -1, 0, 0, 0.41764, 0, 1, 0, -0.113306, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.18, -1, 0, 0, 0.41764, 0, 1, 0, -0.113306, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0.05, -1, 0, 0, -0.302693, 0, 1, 0, -0.097295, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.05, -1, 0, 0, -0.302693, 0, 1, 0, -0.097295, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -2e-08, -0.622871, 0.782324, 0, -0.346362, 0.782324, 0.622871, 0, -0.464032, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -0.07, -0.999391, -0.034882, 0, 0.123238, -0.034882, 0.999391, 0, -0.589295, 0, 0, 0, 1),
            Qt.matrix4x4(0.00169104, 0.00444268, -0.999989, 0.0671901, -0.999194, -0.0401082, -0.00186789, 0.126449, -0.0401161, 0.999185, 0.00437127, -0.588942, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -2e-08, -1, 0, 0, 0.650659, 0, 1, 0, -0.0950883, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0257182, 0.0190396, -0.999488, 0.0601876, -0.997569, -0.0652582, 0.0244257, 0.0993889, -0.0647597, 0.997687, 0.0206717, -0.587628, 0, 0, 0, 1),
            Qt.matrix4x4(-1.18323e-07, 0.167042, -0.98595, 0.00736082, -1, -6.79955e-07, -9.03611e-10, -0.0538949, -6.60061e-07, 0.98595, 0.167042, -0.60716, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0757198, -0.0296096, -0.996689, -0.0474259, -0.99686, -0.0209682, 0.0763556, 0.0801839, -0.0231596, 0.999341, -0.027929, -0.591968, 0, 0, 0, 1),
            Qt.matrix4x4(-0.117692, 0.072546, -0.990397, -0.157293, -0.992046, -0.0534307, 0.113974, -0.00917896, -0.0446492, 0.995933, 0.0782573, -0.588525, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: fl_tire_material
        objectName: "fl_tire"
        colorMap: images_fl_tire_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fl_side_material
        objectName: "fl_side"
        colorMap: images_fl_side_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gus_hands_material
        objectName: "gus_hands"
        colorMap: images_gus_hands_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fl_back_material
        objectName: "fl_back"
        colorMap: images_fl_back_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gus_legside_material
        objectName: "gus_legside"
        colorMap: images_gus_legside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gus_torso_material
        objectName: "gus_torso"
        colorMap: images_gus_torso_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fl_top_material
        objectName: "fl_top"
        colorMap: images_fl_top_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gus_arm_material
        objectName: "gus_arm"
        colorMap: images_gus_arm_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gus_headside_material
        objectName: "gus_headside"
        colorMap: images_gus_headside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fl_grey_material
        objectName: "fl_grey"
        colorMap: images_fl_grey_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gus_face_material
        objectName: "gus_face"
        colorMap: images_gus_face_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fl_lift_material
        objectName: "fl_lift"
        colorMap: images_fl_lift_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fl_front_material
        objectName: "fl_front"
        colorMap: images_fl_front_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fl_gate_material
        objectName: "fl_gate"
        colorMap: images_fl_gate_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: forklift
        objectName: "forklift"
        Model {
            id: body_0
            objectName: "body_0"
            source: "meshes/body_0_mesh.mesh"
            skin: skin
            materials: [
                fl_side_material,
                fl_back_material,
                fl_top_material,
                fl_grey_material,
                fl_front_material,
                fl_tire_material,
                fl_gate_material,
                fl_lift_material,
                gus_face_material,
                gus_headside_material,
                gus_arm_material,
                gus_torso_material,
                gus_legside_material,
                gus_hands_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: flmain
                objectName: "flmain"
                position: Qt.vector3d(0, 0.238337, -2e-08)
                rotation: Qt.quaternion(1.26441e-07, -1.26441e-07, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: frontsusp
                    objectName: "frontsusp"
                    position: Qt.vector3d(-7.15256e-15, -0.416965, -0.124836)
                    Node {
                        id: flw
                        objectName: "FLw"
                        position: Qt.vector3d(0.18, -0.000675082, -0.000195369)
                    }
                    Node {
                        id: frw
                        objectName: "FRw"
                        position: Qt.vector3d(-0.18, -0.000675082, -0.000195369)
                    }
                }
                Node {
                    id: backsusp
                    objectName: "backsusp"
                    position: Qt.vector3d(-0.00225036, 0.302693, -0.141042)
                    Node {
                        id: brw
                        objectName: "Brw"
                        position: Qt.vector3d(-0.0477496, 0, 0)
                    }
                    Node {
                        id: blw
                        objectName: "BLw"
                        position: Qt.vector3d(0.0522504, 0, 0)
                    }
                }
                Node {
                    id: bone11
                    objectName: "Bone11"
                    position: Qt.vector3d(-4.71298e-17, -0.147285, 0.321663)
                    rotation: Qt.quaternion(0.900797, 0.43424, 0, 0)
                    Node {
                        id: bone12
                        objectName: "Bone12"
                        position: Qt.vector3d(0, 0.0684535, -0.000981748)
                        rotation: Qt.quaternion(0.893085, -0.449887, 2.23764e-15, -1.59121e-14)
                        Node {
                            id: rjoin
                            objectName: "rjoin"
                            position: Qt.vector3d(-0.07, 0.00195869, -0.0196499)
                            rotation: Qt.quaternion(0.999994, -0.00261701, -0.00218808, -0.000928223)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: rhand
                                objectName: "Rhand"
                                position: Qt.vector3d(0, 0.03, 5.96046e-08)
                                rotation: Qt.quaternion(0.999996, -0.00111897, -0.000807273, -0.0024394)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: rwrist
                                    objectName: "Rwrist"
                                    position: Qt.vector3d(0, 0.00999996, -5.96046e-08)
                                    rotation: Qt.quaternion(0.999786, -0.0112867, -0.00724851, 0.0157433)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: relb
                                        objectName: "Relb"
                                        position: Qt.vector3d(-0.0356749, 0.116823, 0.0141264)
                                        rotation: Qt.quaternion(0.996659, 0.0313597, -0.0738614, -0.0152262)
                                        scale: Qt.vector3d(1, 1, 1)
                                    }
                                }
                            }
                        }
                        Node {
                            id: ljoin
                            objectName: "ljoin"
                            position: Qt.vector3d(0.07, 0.00195868, -0.0196499)
                            rotation: Qt.quaternion(1, 0, 2.22045e-16, -7.10543e-15)
                            Node {
                                id: lhand
                                objectName: "lhand"
                                position: Qt.vector3d(-7.45058e-09, 0.03, -5.96046e-08)
                                rotation: Qt.quaternion(0.999991, 0.000798413, 0.00187403, 0.00378248)
                                Node {
                                    id: lwrist
                                    objectName: "Lwrist"
                                    position: Qt.vector3d(0, 0.00999998, -5.96046e-08)
                                    rotation: Qt.quaternion(0.999318, 0.00557045, 0.0118653, 0.0345194)
                                    Node {
                                        id: lelb
                                        objectName: "Lelb"
                                        position: Qt.vector3d(0.0472968, 0.113092, 0.00897425)
                                        rotation: Qt.quaternion(0.998344, -0.0158274, -0.0518336, 0.0193009)
                                    }
                                }
                            }
                        }
                    }
                }
                Node {
                    id: lift
                    objectName: "lift"
                    position: Qt.vector3d(-7.15256e-15, -0.650659, -0.143248)
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: dummy_timeline
        objectName: "dummy"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 0
        currentFrame: 0
        KeyframeGroup {
            target: lift
            property: "position"
            keyframeSource: "animations/lift_position_0.qad"
        }
        KeyframeGroup {
            target: lift
            property: "rotation"
            keyframeSource: "animations/lift_rotation_0.qad"
        }
        KeyframeGroup {
            target: lelb
            property: "position"
            keyframeSource: "animations/lelb_position_0.qad"
        }
        KeyframeGroup {
            target: lelb
            property: "rotation"
            keyframeSource: "animations/lelb_rotation_0.qad"
        }
        KeyframeGroup {
            target: lwrist
            property: "position"
            keyframeSource: "animations/lwrist_position_0.qad"
        }
        KeyframeGroup {
            target: lwrist
            property: "rotation"
            keyframeSource: "animations/lwrist_rotation_0.qad"
        }
        KeyframeGroup {
            target: lhand
            property: "position"
            keyframeSource: "animations/lhand_position_0.qad"
        }
        KeyframeGroup {
            target: lhand
            property: "rotation"
            keyframeSource: "animations/lhand_rotation_0.qad"
        }
        KeyframeGroup {
            target: ljoin
            property: "position"
            keyframeSource: "animations/ljoin_position_0.qad"
        }
        KeyframeGroup {
            target: ljoin
            property: "rotation"
            keyframeSource: "animations/ljoin_rotation_0.qad"
        }
        KeyframeGroup {
            target: flmain
            property: "position"
            keyframeSource: "animations/flmain_position_0.qad"
        }
        KeyframeGroup {
            target: flmain
            property: "rotation"
            keyframeSource: "animations/flmain_rotation_0.qad"
        }
        KeyframeGroup {
            target: blw
            property: "position"
            keyframeSource: "animations/blw_position_0.qad"
        }
        KeyframeGroup {
            target: blw
            property: "rotation"
            keyframeSource: "animations/blw_rotation_0.qad"
        }
        KeyframeGroup {
            target: frontsusp
            property: "position"
            keyframeSource: "animations/frontsusp_position_0.qad"
        }
        KeyframeGroup {
            target: frontsusp
            property: "rotation"
            keyframeSource: "animations/frontsusp_rotation_0.qad"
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
            target: flw
            property: "position"
            keyframeSource: "animations/flw_position_0.qad"
        }
        KeyframeGroup {
            target: flw
            property: "rotation"
            keyframeSource: "animations/flw_rotation_0.qad"
        }
        KeyframeGroup {
            target: frw
            property: "position"
            keyframeSource: "animations/frw_position_0.qad"
        }
        KeyframeGroup {
            target: frw
            property: "rotation"
            keyframeSource: "animations/frw_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone12
            property: "position"
            keyframeSource: "animations/bone12_position_0.qad"
        }
        KeyframeGroup {
            target: bone12
            property: "rotation"
            keyframeSource: "animations/bone12_rotation_0.qad"
        }
        KeyframeGroup {
            target: backsusp
            property: "position"
            keyframeSource: "animations/backsusp_position_0.qad"
        }
        KeyframeGroup {
            target: backsusp
            property: "rotation"
            keyframeSource: "animations/backsusp_rotation_0.qad"
        }
        KeyframeGroup {
            target: brw
            property: "position"
            keyframeSource: "animations/brw_position_0.qad"
        }
        KeyframeGroup {
            target: brw
            property: "rotation"
            keyframeSource: "animations/brw_rotation_0.qad"
        }
        KeyframeGroup {
            target: rjoin
            property: "position"
            keyframeSource: "animations/rjoin_position_0.qad"
        }
        KeyframeGroup {
            target: rjoin
            property: "rotation"
            keyframeSource: "animations/rjoin_rotation_0.qad"
        }
        KeyframeGroup {
            target: rhand
            property: "position"
            keyframeSource: "animations/rhand_position_0.qad"
        }
        KeyframeGroup {
            target: rhand
            property: "rotation"
            keyframeSource: "animations/rhand_rotation_0.qad"
        }
        KeyframeGroup {
            target: rwrist
            property: "position"
            keyframeSource: "animations/rwrist_position_0.qad"
        }
        KeyframeGroup {
            target: rwrist
            property: "rotation"
            keyframeSource: "animations/rwrist_rotation_0.qad"
        }
        KeyframeGroup {
            target: relb
            property: "position"
            keyframeSource: "animations/relb_position_0.qad"
        }
        KeyframeGroup {
            target: relb
            property: "rotation"
            keyframeSource: "animations/relb_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "dummy": dummy_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        dummy_timeline,
    ]
}
