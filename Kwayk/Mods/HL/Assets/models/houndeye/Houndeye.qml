import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup
    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_rleg_png_texture
        objectName: "images/rleg.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rleg.png"
    }
    Texture {
        id: images_rleg_inside_png_texture
        objectName: "images/rleg_inside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rleg_inside.png"
    }
    Texture {
        id: images_hoof_png_texture
        objectName: "images/hoof.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/hoof.png"
    }
    Texture {
        id: images_side_png_texture
        objectName: "images/side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/side.png"
    }
    Texture {
        id: images_eye_png_texture
        objectName: "images/eye.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/eye.png"
    }
    Texture {
        id: images_belly_png_texture
        objectName: "images/belly.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/belly.png"
    }
    Texture {
        id: images_insidelegs_png_texture
        objectName: "images/insidelegs.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/insidelegs.png"
    }
    Texture {
        id: images_fleg_png_texture
        objectName: "images/fleg.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fleg.png"
    }
    StudioMaterial {
        id: belly_material
        objectName: "belly"
        colorMap: images_belly_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: eye_material
        objectName: "eye"
        colorMap: images_eye_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: insidelegs_material
        objectName: "insidelegs"
        colorMap: images_insidelegs_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: side_material
        objectName: "side"
        colorMap: images_side_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hoof_material
        objectName: "hoof"
        colorMap: images_hoof_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fleg_material
        objectName: "fleg"
        colorMap: images_fleg_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: rleg_inside_material
        objectName: "rleg_inside"
        colorMap: images_rleg_inside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: rleg_material
        objectName: "rleg"
        colorMap: images_rleg_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_Spine3,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_Head,
            bip01_Neck
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.0936682, -0.995604, 1.34981e-06, 0.267375, 0.995604, 0.0936682, -1.46272e-06, 0.144444, 1.30005e-06, 1.48089e-06, 1, 0.0369429, 0, 0, 0, 1),
            Qt.matrix4x4(-0.331509, -0.943452, 1.838e-06, 0.0535149, 0.943452, -0.331509, -7.63725e-07, 0.183689, 1.30005e-06, 1.48089e-06, 1, 0.0369429, 0, 0, 0, 1),
            Qt.matrix4x4(6.55653e-07, -1, 1.48089e-06, 0.021915, 1, 6.55649e-07, -1.32985e-06, 0.186999, 1.30005e-06, 1.48089e-06, 1, 0.0369429, 0, 0, 0, 1),
            Qt.matrix4x4(0.999848, -0.0174441, -1.17307e-06, -0.0774718, -0.0174441, -0.999848, 4.63798e-06, 0.285958, -1.22399e-06, -4.61681e-06, -1, -0.000309169, 0, 0, 0, 1),
            Qt.matrix4x4(-0.207302, -0.977875, -0.0280421, 0.301125, -0.97817, 0.20677, 0.0207461, 0.0695355, -0.0144887, 0.0317306, -0.999391, -0.115325, 0, 0, 0, 1),
            Qt.matrix4x4(0.241663, -0.969754, -0.0342932, 0.0671871, -0.970252, -0.242013, 0.0063825, 0.110033, -0.0144887, 0.0317306, -0.999391, -0.115325, 0, 0, 0, 1),
            Qt.matrix4x4(-0.207303, -0.977875, 0.0280462, 0.301143, -0.97817, 0.20677, -0.0207445, 0.0695226, 0.0144864, -0.0317343, -0.999391, 0.114705, 0, 0, 0, 1),
            Qt.matrix4x4(0.241662, -0.969754, 0.0342962, 0.0672085, -0.970252, -0.242012, -0.00637929, 0.110029, 0.0144864, -0.0317343, -0.999391, 0.114705, 0, 0, 0, 1),
            Qt.matrix4x4(0.96818, 0.250255, -1.39488e-06, 0.0582238, 0.250255, -0.96818, 4.38097e-06, 0.289126, -2.24334e-07, -4.59064e-06, -1, -0.000309116, 0, 0, 0, 1),
            Qt.matrix4x4(0.999658, 0.0261631, -1.37415e-06, 0.0524063, 0.026163, -0.999658, 4.58242e-06, 0.284687, -1.22399e-06, -4.61681e-06, -1, -0.000309169, 0, 0, 0, 1),
            Qt.matrix4x4(0.999962, -0.00872285, -1.21347e-06, -0.0088072, -0.00872288, -0.999962, 4.62757e-06, 0.285224, -1.22399e-06, -4.61681e-06, -1, -0.000309169, 0, 0, 0, 1),
            Qt.matrix4x4(-6.29591e-07, 1, -1.61681e-06, -0.283215, 1, 6.59379e-07, 3.7462e-06, -0.160607, 3.77601e-06, -1.6168e-06, -1, -0.000310821, 0, 0, 0, 1),
            Qt.matrix4x4(0.999848, -0.0174441, -1.17307e-06, -0.136768, -0.0174441, -0.999848, 4.63798e-06, 0.285973, -1.22399e-06, -4.61681e-06, -1, -0.000309169, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: houndeye
        objectName: "houndeye"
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
                    rleg_material,
                    fleg_material,
                    insidelegs_material,
                    belly_material,
                    eye_material,
                    side_material,
                    hoof_material,
                    rleg_inside_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.00158109, 0.293406, -0.042766)
                rotation: Qt.quaternion(0.500014, -0.500014, 0.499986, 0.499986)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(-0.211649, 2.69967e-07, -0.0374153)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-5.96046e-08, 8.9407e-08, 0.0353323)
                        rotation: Qt.quaternion(-0.0416492, 0.00164821, 0.999127, -0.0028006)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.141911, 1.49012e-08, -3.72529e-09)
                            rotation: Qt.quaternion(0.997411, 1.16717e-10, -2.65897e-09, -0.0719079)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.0948309, -1.49012e-08, 0)
                                rotation: Qt.quaternion(0.99666, 0.000148769, -0.041765, 0.0701734)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0126848, 0.0401275, -0.00130056)
                        rotation: Qt.quaternion(0.79065, -2.28276e-06, -1.13534e-06, 0.612268)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0711681, -5.51939e-05, 0)
                            rotation: Qt.quaternion(0.993577, 5.65783e-08, -4.9679e-07, 0.113157)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0711573, -5.66244e-05, 0)
                                rotation: Qt.quaternion(0.999848, 7.10651e-14, -1.81927e-12, 0.0174436)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0711558, -4.72069e-05, 0)
                                    rotation: Qt.quaternion(0.999991, 9.94769e-14, -9.09503e-13, 0.00435135)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0592961, -1.50204e-05, 0)
                                        rotation: Qt.quaternion(1, -1.42109e-13, -9.09495e-13, 0)
                                        Node {
                                            id: bip01_Head
                                            objectName: "Bip01 Head"
                                            position: Qt.vector3d(0.0188741, 0, 0)
                                            rotation: Qt.quaternion(0.700924, -6.82456e-07, 2.83448e-06, -0.713236)
                                            scale: Qt.vector3d(1, 1, 1)
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(0, 1.4931e-05, 0.0439767)
                                            rotation: Qt.quaternion(0.000307378, 0.632982, -0.000253118, 0.774167)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0652667, 2.98023e-08, 1.49012e-08)
                                                rotation: Qt.quaternion(0.595914, -0.419619, 0.481667, -0.486625)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.192561, 1.49012e-08, -7.45058e-09)
                                                    rotation: Qt.quaternion(0.979875, -7.12838e-10, -2.37613e-10, -0.199613)
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(1.49012e-08, 1.51396e-05, -0.0439767)
                                            rotation: Qt.quaternion(0.000308945, -0.632982, 0.000250806, 0.774167)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0652667, -2.98023e-08, 1.49012e-08)
                                                rotation: Qt.quaternion(0.611153, 0.434577, -0.466043, -0.469509)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.192561, -7.45058e-09, 0)
                                                    rotation: Qt.quaternion(0.979252, -5.66873e-17, 2.55596e-09, -0.202647)
                                                }
                                            }
                                        }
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
        endFrame: 1500
        currentFrame: 0
        KeyframeGroup {
            target: bip01_R_Arm2
            property: "position"
            keyframeSource: "animations/bip01_R_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm2
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm1
            property: "position"
            keyframeSource: "animations/bip01_R_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm
            property: "position"
            keyframeSource: "animations/bip01_R_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm2
            property: "position"
            keyframeSource: "animations/bip01_L_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm2
            property: "rotation"
            keyframeSource: "animations/bip01_L_Arm2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01
            property: "position"
            keyframeSource: "animations/bip01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01
            property: "rotation"
            keyframeSource: "animations/bip01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Head
            property: "position"
            keyframeSource: "animations/bip01_Head_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Head
            property: "rotation"
            keyframeSource: "animations/bip01_Head_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Pelvis
            property: "position"
            keyframeSource: "animations/bip01_Pelvis_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Pelvis
            property: "rotation"
            keyframeSource: "animations/bip01_Pelvis_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Leg
            property: "position"
            keyframeSource: "animations/bip01_L_Leg_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Leg
            property: "rotation"
            keyframeSource: "animations/bip01_L_Leg_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Leg1
            property: "position"
            keyframeSource: "animations/bip01_L_Leg1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Leg1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Leg1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine
            property: "position"
            keyframeSource: "animations/bip01_Spine_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine
            property: "rotation"
            keyframeSource: "animations/bip01_Spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Foot
            property: "position"
            keyframeSource: "animations/bip01_L_Foot_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Foot
            property: "rotation"
            keyframeSource: "animations/bip01_L_Foot_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine1
            property: "position"
            keyframeSource: "animations/bip01_Spine1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine1
            property: "rotation"
            keyframeSource: "animations/bip01_Spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine2
            property: "position"
            keyframeSource: "animations/bip01_Spine2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine2
            property: "rotation"
            keyframeSource: "animations/bip01_Spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine3
            property: "position"
            keyframeSource: "animations/bip01_Spine3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine3
            property: "rotation"
            keyframeSource: "animations/bip01_Spine3_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Neck
            property: "position"
            keyframeSource: "animations/bip01_Neck_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Neck
            property: "rotation"
            keyframeSource: "animations/bip01_Neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm
            property: "position"
            keyframeSource: "animations/bip01_L_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm
            property: "rotation"
            keyframeSource: "animations/bip01_L_Arm_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm1
            property: "position"
            keyframeSource: "animations/bip01_L_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Arm1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Arm1_rotation_0.qad"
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
