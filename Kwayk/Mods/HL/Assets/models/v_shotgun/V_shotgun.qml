import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup
    readonly property alias muzzle: attachment0
    readonly property alias lightPoint: lightPoint
    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_HAND_ForeArm1_png_texture
        objectName: "images/HAND_ForeArm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/HAND_ForeArm1.png"
    }
    Texture {
        id: images_rubbergloveCHROME_png_texture
        objectName: "images/rubbergloveCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rubbergloveCHROME.png"
    }
    Texture {
        id: images_shell_png_texture
        objectName: "images/shell.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shell.png"
    }
    Texture {
        id: images_sidemap_png_texture
        objectName: "images/sidemap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sidemap.png"
    }
    Texture {
        id: images_sight_png_texture
        objectName: "images/sight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sight.png"
    }
    Texture {
        id: images_bodyback_png_texture
        objectName: "images/bodyback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bodyback.png"
    }
    Texture {
        id: images_barrelltop_png_texture
        objectName: "images/barrelltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrelltop.png"
    }
    Texture {
        id: images_barrel_chrome_png_texture
        objectName: "images/barrel_chrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel_chrome.png"
    }
    Texture {
        id: images_grip_png_texture
        objectName: "images/grip.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grip.png"
    }
    Texture {
        id: images_handle_png_texture
        objectName: "images/handle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/handle.png"
    }
    Skin {
        id: skin
        joints: [
            bip01_L_Arm2,
            bip01_L_Hand,
            bip01_L_Finger0,
            bip01_L_Finger01,
            bip01_L_Finger02,
            bip01_L_Finger1,
            bip01_L_Finger11,
            bip01_L_Finger12,
            bip01_L_Finger2,
            bip01_L_Finger21,
            bip01_L_Finger22,
            bip01_L_Finger3,
            bip01_L_Finger31,
            bip01_L_Finger32,
            bip01_L_Finger4,
            bip01_L_Finger41,
            bip01_L_Finger42,
            bip01_R_Hand,
            bone01,
            shell
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.999583, 0.0221589, 0.0184943, -0.0822124, 0.0221479, -0.999755, 0.000796434, 0.498316, 0.0185074, -0.000386411, -0.999829, -0.0697229, 0, 0, 0, 1),
            Qt.matrix4x4(0.980707, -0.194645, 0.0180567, -0.0951562, 0.194589, 0.980873, 0.00479678, -0.531374, -0.018645, -0.00119068, 0.999825, 0.0705428, 0, 0, 0, 1),
            Qt.matrix4x4(0.611107, 0.666877, -0.426407, -0.501129, -0.434879, 0.732979, 0.523089, -0.233932, 0.661383, -0.134228, 0.73794, -0.013139, 0, 0, 0, 1),
            Qt.matrix4x4(0.611107, 0.666877, -0.426407, -0.511008, -0.434879, 0.732979, 0.523089, -0.233932, 0.661383, -0.134228, 0.73794, -0.013139, 0, 0, 0, 1),
            Qt.matrix4x4(0.611107, 0.666877, -0.426407, -0.520886, -0.434879, 0.732979, 0.523089, -0.233932, 0.661383, -0.134228, 0.73794, -0.013139, 0, 0, 0, 1),
            Qt.matrix4x4(0.971537, -0.192187, -0.138495, -0.142784, 0.194604, 0.980874, 0.00400083, -0.528664, 0.135077, -0.0308386, 0.990355, 0.0618016, 0, 0, 0, 1),
            Qt.matrix4x4(0.971537, -0.192187, -0.138495, -0.154638, 0.194604, 0.980874, 0.00400083, -0.528664, 0.135077, -0.0308386, 0.990355, 0.0618016, 0, 0, 0, 1),
            Qt.matrix4x4(0.971537, -0.192187, -0.138495, -0.166492, 0.194604, 0.980874, 0.00400083, -0.528664, 0.135077, -0.0308386, 0.990355, 0.0618016, 0, 0, 0, 1),
            Qt.matrix4x4(0.962426, -0.270965, 0.0176869, -0.088749, 0.270911, 0.962589, 0.00540413, -0.538443, -0.0184895, -0.000409586, 0.999829, 0.0754639, 0, 0, 0, 1),
            Qt.matrix4x4(0.962426, -0.270965, 0.0176869, -0.102579, 0.270911, 0.962589, 0.00540413, -0.538443, -0.0184895, -0.000409586, 0.999829, 0.0754639, 0, 0, 0, 1),
            Qt.matrix4x4(0.962426, -0.270965, 0.0176869, -0.113908, 0.270911, 0.962589, 0.00540413, -0.538443, -0.0184895, -0.000409586, 0.999829, 0.0754639, 0, 0, 0, 1),
            Qt.matrix4x4(0.952391, -0.304377, 0.017488, -0.0716153, 0.304318, 0.952552, 0.00601815, -0.541375, -0.01849, -0.00040982, 0.999829, 0.0661677, 0, 0, 0, 1),
            Qt.matrix4x4(0.952391, -0.304377, 0.017488, -0.0822948, 0.304318, 0.952552, 0.00601815, -0.541375, -0.01849, -0.00040982, 0.999829, 0.0661677, 0, 0, 0, 1),
            Qt.matrix4x4(0.952391, -0.304377, 0.017488, -0.092603, 0.304318, 0.952552, 0.00601815, -0.541375, -0.01849, -0.00040982, 0.999829, 0.0661677, 0, 0, 0, 1),
            Qt.matrix4x4(0.948008, -0.303472, 0.0958401, -0.0669506, 0.304318, 0.952551, 0.00601761, -0.540817, -0.0931188, 0.023461, 0.995378, 0.0625894, 0, 0, 0, 1),
            Qt.matrix4x4(0.948008, -0.303472, 0.0958401, -0.076183, 0.304318, 0.952551, 0.00601761, -0.540817, -0.0931188, 0.023461, 0.995378, 0.0625894, 0, 0, 0, 1),
            Qt.matrix4x4(0.948008, -0.303472, 0.0958401, -0.0860616, 0.304318, 0.952551, 0.00601761, -0.540817, -0.0931188, 0.023461, 0.995378, 0.0625894, 0, 0, 0, 1),
            Qt.matrix4x4(0.999896, -0.00608035, 0.0130482, -0.0892161, 0.012951, -0.0157727, -0.999792, 0.066902, 0.00628488, 0.999857, -0.0156922, -0.516961, 0, 0, 0, 1),
            Qt.matrix4x4(-0.999662, 0.025483, -0.00504645, 0.266679, 0.0251276, 0.997816, 0.0610888, -0.555751, 0.00659216, 0.0609413, -0.99812, 0.0213241, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, -2.979e-05, -3.57628e-07, 1, 0, -0.00412586, 1, 3.57628e-07, 0, 0.0116214, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: hand_ForeArm1_material
        objectName: "HAND_ForeArm1"
        colorMap: images_HAND_ForeArm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shell_material
        objectName: "shell"
        colorMap: images_shell_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: grip_material
        objectName: "grip"
        colorMap: images_grip_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: handle_material
        objectName: "handle"
        colorMap: images_handle_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: barrel_chrome_material
        objectName: "barrel_chrome"
        colorMap: images_barrel_chrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: barrelltop_material
        objectName: "barrelltop"
        colorMap: images_barrelltop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bodyback_material
        objectName: "bodyback"
        colorMap: images_bodyback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sight_material
        objectName: "sight"
        colorMap: images_sight_png_texture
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
        id: rubbergloveCHROME_material
        objectName: "rubbergloveCHROME"
        colorMap: images_rubbergloveCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }

    // Nodes:
    Node {
        id: v_shotgun
        objectName: "v_shotgun"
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
                    hand_ForeArm1_material,
                    rubbergloveCHROME_material,
                    sidemap_material,
                    sight_material,
                    bodyback_material,
                    barrelltop_material,
                    barrel_chrome_material,
                    handle_material,
                    grip_material
                ]
            }
            Model {
                id: studio_0_node
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0_node"
                source: "meshes/studio_shell_9_mesh.mesh"
                skin: skin
                materials: [
                    shell_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.0231648, -0.200293, 0.0287991)
                rotation: Qt.quaternion(0.486753, -0.486753, 0.512905, 0.512905)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0138301, -4.08795e-05, 2.04891e-08)
                        rotation: Qt.quaternion(1, -2.00048e-06, -5.00795e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0513687, -4.09e-05, 1.86265e-09)
                            rotation: Qt.quaternion(1, 1.86265e-09, 9.09495e-13, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0513688, -4.09e-05, 0)
                                rotation: Qt.quaternion(1, 1.86265e-09, 9.09495e-13, 0)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0513688, -4.09e-05, 0)
                                    rotation: Qt.quaternion(0.993579, -0.113143, 8.40314e-05, 3.53801e-06)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0513688, -1.573e-05, 0)
                                        rotation: Qt.quaternion(1, 3.72529e-09, 0, -4.36557e-11)
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-4.28408e-08, 1.56779e-05, 0.0197572)
                                            rotation: Qt.quaternion(0.0682237, 0.306336, 0.205285, 0.927018)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0513688, 1.86265e-09, 1.90921e-08)
                                                rotation: Qt.quaternion(0.985557, -0.0028759, 0.038245, -0.164944)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.143437, 1.49012e-08, -2.67755e-09)
                                                    rotation: Qt.quaternion(0.743598, 2.00393e-08, -3.00589e-08, -0.668627)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.125656, 0, 7.45058e-09)
                                                        rotation: Qt.quaternion(0.388562, 0.905396, 0.0118531, -0.170694)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0143774, 0.00397868, -0.0156398)
                                                            rotation: Qt.quaternion(0.808652, 0.181972, 0.322591, 0.457059)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0098786, 0, 7.45058e-09)
                                                                rotation: Qt.quaternion(0.996569, 7.47623e-09, 2.78511e-17, -0.0827607)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.00987858, 0, -1.49012e-08)
                                                                    rotation: Qt.quaternion(0.990278, 7.52373e-09, 3.76186e-09, -0.139102)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0362082, -0.00277609, -0.0132446)
                                                            rotation: Qt.quaternion(0.992339, 0.00711395, 0.0780997, 0.0954627)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0118543, 2.98023e-08, -4.47035e-08)
                                                                rotation: Qt.quaternion(0.977255, 8.99392e-09, 3.04959e-08, 0.212065)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0118543, -4.47035e-08, 0)
                                                                    rotation: Qt.quaternion(0.952444, 7.82259e-09, 1.17339e-08, 0.304715)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0355439, -0.00160898, -0.00534309)
                                                            rotation: Qt.quaternion(0.997861, -0.000399214, 2.08466e-05, 0.0653648)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0138301, 7.45058e-09, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.928882, -3.00788e-09, 1.6042e-08, 0.370375)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0113287, 0, 0)
                                                                    rotation: Qt.quaternion(0.96708, 7.7042e-09, -7.7042e-09, 0.254472)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0372537, -0.00163101, 0.00395341)
                                                            rotation: Qt.quaternion(0.98701, -0.000392344, 6.05401e-05, 0.160658)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0106796, 1.49012e-08, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.942705, -6.42152e-09, 7.90341e-09, 0.333629)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0103081, -2.98023e-08, -1.49012e-08)
                                                                    rotation: Qt.quaternion(0.971373, 2.30105e-08, -3.83508e-09, 0.237559)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0372279, -0.00218248, 0.0129747)
                                                            rotation: Qt.quaternion(0.946251, -0.0171027, -0.0353707, 0.321038)
                                                            Node {
                                                                id: bip01_L_Finger41
                                                                objectName: "Bip01 L Finger41"
                                                                position: Qt.vector3d(0.00923236, 1.49012e-08, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.95635, -5.80448e-17, -3.89532e-09, 0.292224)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_L_Finger42
                                                                    objectName: "Bip01 L Finger42"
                                                                    position: Qt.vector3d(0.00987862, -2.98023e-08, 0)
                                                                    rotation: Qt.quaternion(0.987703, 7.54334e-09, 1.88584e-09, 0.156345)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(-4.47035e-08, 1.57859e-05, -0.0197572)
                                            rotation: Qt.quaternion(0.000308951, -0.632982, 0.0002508, 0.774167)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0513688, -3.72529e-09, -1.86265e-08)
                                                rotation: Qt.quaternion(0.702306, -0.280773, -0.653807, 0.0216683)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.118543, 0, -7.45058e-09)
                                                    rotation: Qt.quaternion(0.550793, -1.21713e-08, 2.41882e-15, -0.834642)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.118543, -1.49012e-08, 7.45058e-09)
                                                        rotation: Qt.quaternion(0.779763, 0.609076, 0.141182, -0.0326183)
                                                        Node {
                                                            id: attachment0
                                                            objectName: "attachment 0"
                                                            position: Qt.vector3d(0.3, 0.01, 0.06)
                                                        }
                                                        Node {
                                                            id: bone01
                                                            objectName: "Bone01"
                                                            position: Qt.vector3d(0.188583, 0.00534664, 0.0302774)
                                                            rotation: Qt.quaternion(-0.00959535, 0.00425041, 0.679458, 0.733639)
                                                            scale: Qt.vector3d(1, 1, 1)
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
            Node {
                id: shell
                objectName: "shell"
                position: Qt.vector3d(-0.0116214, 0.00412586, -2.979e-05)
                rotation: Qt.quaternion(0.707107, -1.26441e-07, 0.707107, 1.26441e-07)
                scale: Qt.vector3d(1, 1, 1)
            }
        }
    }

    // Animations:
    Timeline {
        id: sm_idle_timeline
        objectName: "sm_idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2223
        currentFrame: 0
        KeyframeGroup {
            target: shell
            property: "position"
            keyframeSource: "animations/shell_position_0.qad"
        }
        KeyframeGroup {
            target: shell
            property: "rotation"
            keyframeSource: "animations/shell_rotation_0.qad"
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
            target: bip01_R_Hand
            property: "position"
            keyframeSource: "animations/bip01_R_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Hand
            property: "rotation"
            keyframeSource: "animations/bip01_R_Hand_rotation_0.qad"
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
            target: bip01_L_Finger01
            property: "position"
            keyframeSource: "animations/bip01_L_Finger01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger01
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger01_rotation_0.qad"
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
            target: bip01_L_Finger0
            property: "position"
            keyframeSource: "animations/bip01_L_Finger0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger0
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger0_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Hand
            property: "position"
            keyframeSource: "animations/bip01_L_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Hand
            property: "rotation"
            keyframeSource: "animations/bip01_L_Hand_rotation_0.qad"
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
            target: bip01_L_Finger02
            property: "position"
            keyframeSource: "animations/bip01_L_Finger02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger02
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger02_rotation_0.qad"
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
        KeyframeGroup {
            target: bip01_L_Finger1
            property: "position"
            keyframeSource: "animations/bip01_L_Finger1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger11
            property: "position"
            keyframeSource: "animations/bip01_L_Finger11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger11
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger11_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger12
            property: "position"
            keyframeSource: "animations/bip01_L_Finger12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger12
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger12_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger2
            property: "position"
            keyframeSource: "animations/bip01_L_Finger2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger2
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger21
            property: "position"
            keyframeSource: "animations/bip01_L_Finger21_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger21
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger21_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger22
            property: "position"
            keyframeSource: "animations/bip01_L_Finger22_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger22
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger3
            property: "position"
            keyframeSource: "animations/bip01_L_Finger3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger3
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger3_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger31
            property: "position"
            keyframeSource: "animations/bip01_L_Finger31_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger31
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger31_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger32
            property: "position"
            keyframeSource: "animations/bip01_L_Finger32_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger32
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger32_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger4
            property: "position"
            keyframeSource: "animations/bip01_L_Finger4_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger4
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger4_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger41
            property: "position"
            keyframeSource: "animations/bip01_L_Finger41_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger41
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger41_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger42
            property: "position"
            keyframeSource: "animations/bip01_L_Finger42_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger42
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger42_rotation_0.qad"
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
            target: bip01_R_Arm2
            property: "position"
            keyframeSource: "animations/bip01_R_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm2
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm2_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "sm_idle": sm_idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        sm_idle_timeline,
    ]
}
