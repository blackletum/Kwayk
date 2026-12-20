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
    readonly property alias mouth: bone02

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_PLAYER_Chrome1_png_texture
        objectName: "images/PLAYER_Chrome1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Chrome1.png"
    }
    Texture {
        id: images_PLAYER_Teeth1_png_texture
        objectName: "images/PLAYER_Teeth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Teeth1.png"
    }
    Texture {
        id: images_headside_png_texture
        objectName: "images/headside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/headside.png"
    }
    Texture {
        id: images_olderface_png_texture
        objectName: "images/olderface.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/olderface.png"
    }
    Texture {
        id: images_olderside_png_texture
        objectName: "images/olderside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/olderside.png"
    }
    Texture {
        id: images_PLAYER_Shldr_Joint_png_texture
        objectName: "images/PLAYER_Shldr-Joint.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Shldr-Joint.png"
    }
    Texture {
        id: images_PLAYER_Cuff1_png_texture
        objectName: "images/PLAYER_Cuff1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Cuff1.png"
    }
    Texture {
        id: images_PLAYER_Hand_Top1_png_texture
        objectName: "images/PLAYER_Hand-Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Hand-Top1.png"
    }
    Texture {
        id: images_PLAYER_Hand_Btm1_png_texture
        objectName: "images/PLAYER_Hand-Btm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Hand-Btm1.png"
    }
    Texture {
        id: images_PLAYER_FootTop1_png_texture
        objectName: "images/PLAYER_FootTop1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_FootTop1.png"
    }
    Texture {
        id: images_PLAYER_Boots_png_texture
        objectName: "images/PLAYER_Boots.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Boots.png"
    }
    Texture {
        id: images_PLAYER_Calf1_png_texture
        objectName: "images/PLAYER_Calf1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Calf1.png"
    }
    Texture {
        id: images_PLAYER_Knee_Bck1_png_texture
        objectName: "images/PLAYER_Knee-Bck1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Knee-Bck1.png"
    }
    Texture {
        id: images_PLAYER_ForeArm1_png_texture
        objectName: "images/PLAYER_ForeArm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_ForeArm1.png"
    }
    Texture {
        id: images_PLAYER_Bicep1_png_texture
        objectName: "images/PLAYER_Bicep1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Bicep1.png"
    }
    Texture {
        id: images_PLAYER_Legs1_png_texture
        objectName: "images/PLAYER_Legs1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Legs1.png"
    }
    Texture {
        id: images_PLAYER_Shoulders1_png_texture
        objectName: "images/PLAYER_Shoulders1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Shoulders1.png"
    }
    Texture {
        id: images_PLAYER_Chest1_png_texture
        objectName: "images/PLAYER_Chest1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Chest1.png"
    }
    Texture {
        id: images_PLAYER_Back1_png_texture
        objectName: "images/PLAYER_Back1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Back1.png"
    }
    Texture {
        id: images_PLAYER_LegBck1_png_texture
        objectName: "images/PLAYER_LegBck1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_LegBck1.png"
    }
    Texture {
        id: images_PLAYER_FootBtm1_png_texture
        objectName: "images/PLAYER_FootBtm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_FootBtm1.png"
    }
    Texture {
        id: images_PLAYER_Deltoid1_png_texture
        objectName: "images/PLAYER_Deltoid1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Deltoid1.png"
    }
    StudioMaterial {
        id: player_Shldr_Joint_material
        objectName: "PLAYER_Shldr-Joint"
        colorMap: images_PLAYER_Shldr_Joint_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Hand_Top1_material
        objectName: "PLAYER_Hand-Top1"
        colorMap: images_PLAYER_Hand_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: olderside_material
        objectName: "olderside"
        colorMap: images_olderside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Back1_material
        objectName: "PLAYER_Back1"
        colorMap: images_PLAYER_Back1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: olderface_material
        objectName: "olderface"
        colorMap: images_olderface_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: headside_material
        objectName: "headside"
        colorMap: images_headside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Deltoid1_material
        objectName: "PLAYER_Deltoid1"
        colorMap: images_PLAYER_Deltoid1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Teeth1_material
        objectName: "PLAYER_Teeth1"
        colorMap: images_PLAYER_Teeth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Chrome1_material
        objectName: "PLAYER_Chrome1"
        colorMap: images_PLAYER_Chrome1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_L_Toe01,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_R_Foot,
            bip01_R_Toe01,
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_Spine3,
            bip01_L_Arm,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_Pelvis,
            bip01_L_Hand,
            bip01_L_Finger02,
            bip01_L_Finger1,
            bip01_L_Finger11,
            bip01_L_Finger12,
            bip01_R_Hand,
            bip01_R_Finger02,
            bip01_R_Finger1,
            bip01_R_Finger11,
            bip01_R_Finger12,
            bip01_Head,
            bone02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.0214638, -0.999429, 0.0260847, 0.396031, 0.999766, 0.0215246, 0.00205083, -0.0100093, -0.00261115, 0.0260345, 0.999658, 0.0291712, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998684, -0.99467, 0.0256438, 0.215198, 0.994997, -0.0997672, 0.00519723, 0.0161926, -0.00261115, 0.0260345, 0.999658, 0.0291712, 0, 0, 0, 1),
            Qt.matrix4x4(-4.87983e-07, -1, 1.4808e-06, 0.0398689, 1, -4.50754e-07, -9.82777e-07, 0.0121184, 9.53908e-07, 1.48639e-06, 1, 0.0302511, 0, 0, 0, 1),
            Qt.matrix4x4(1, -8.08382e-07, -9.82777e-07, -0.0613113, 8.4561e-07, 1, -1.4808e-06, -0.001938, 9.53908e-07, 1.48639e-06, 1, 0.0302511, 0, 0, 0, 1),
            Qt.matrix4x4(0.0244425, -0.999551, -0.0173538, 0.395649, 0.999697, 0.02449, -0.00252609, -0.0111744, 0.00294992, -0.0172868, 0.999846, -0.0279606, 0, 0, 0, 1),
            Qt.matrix4x4(-0.102923, -0.994546, -0.0168915, 0.214865, 0.994685, -0.102857, -0.00471307, 0.0162899, 0.00294992, -0.0172868, 0.999846, -0.0279606, 0, 0, 0, 1),
            Qt.matrix4x4(3.31388e-08, -1, 1.30758e-06, 0.0398689, 1, 7.44143e-08, -3.94182e-07, 0.0121183, 3.64613e-07, 1.31317e-06, 1, -0.02869, 0, 0, 0, 1),
            Qt.matrix4x4(1, -2.83214e-07, -3.94182e-07, -0.0613113, 3.24489e-07, 1, -1.30758e-06, -0.00193805, 3.64613e-07, 1.31317e-06, 1, -0.02869, 0, 0, 0, 1),
            Qt.matrix4x4(0.113937, 0.993488, -1.28183e-06, -0.4065, 0.993488, -0.113937, 1.54252e-06, 0.0381363, 1.41622e-06, -1.44924e-06, -1, -0.00233792, 0, 0, 0, 1),
            Qt.matrix4x4(0.0443927, 0.999014, -1.38626e-06, -0.46114, 0.999014, -0.0443927, 1.44939e-06, 0.00603802, 1.41622e-06, -1.44924e-06, -1, -0.00233792, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0515139, 0.998672, -1.51873e-06, -0.507648, 0.998672, 0.0515139, 1.30992e-06, -0.0427437, 1.41622e-06, -1.44924e-06, -1, -0.00233792, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0340861, 0.999419, -1.49565e-06, -0.566234, 0.999419, 0.0340861, 1.33622e-06, -0.0328188, 1.41622e-06, -1.44924e-06, -1, -0.00233792, 0, 0, 0, 1),
            Qt.matrix4x4(0.00692815, -0.19855, -0.980066, 0.0740022, -0.999391, -0.0348819, 2.00095e-06, 0.0326796, -0.0341868, 0.97947, -0.198671, -0.595381, 0, 0, 0, 1),
            Qt.matrix4x4(-2.56222e-07, -0.994096, -0.108506, 0.575828, -1, -6.68046e-08, 1.88234e-06, 0.0121274, -1.76377e-06, 0.108506, -0.994096, -0.156473, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97428, -0.106343, 0.452763, -0.980067, -0.197496, -0.021555, 0.104154, -1.76206e-06, 0.108506, -0.994096, -0.156473, 0, 0, 0, 1),
            Qt.matrix4x4(0.00693166, -0.198547, 0.980067, 0.0810944, -0.999391, -0.0348825, 1.66567e-06, 0.0327327, 0.0341868, -0.979471, -0.198668, 0.596689, 0, 0, 0, 1),
            Qt.matrix4x4(8.54562e-07, -0.995004, 0.0998342, 0.580089, -1, -6.9963e-07, 2.31847e-06, 0.0120966, -2.24817e-06, -0.0998343, -0.995004, 0.146439, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.97517, 0.0978437, 0.452578, -0.980066, -0.197677, 0.0198363, 0.104085, -2.24821e-06, -0.0998343, -0.995004, 0.146439, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.395261, 1, -2.98023e-07, -2.47359e-06, -0.00158267, -2.44379e-06, 3.73035e-13, -1, -0.00233849, 0, 0, 0, 1),
            Qt.matrix4x4(0.266517, -0.958139, -0.104582, 0.341505, -0.000765785, -0.108717, 0.994072, 0.156575, -0.96383, -0.264858, -0.0297086, 0.128151, 0, 0, 0, 1),
            Qt.matrix4x4(0.644004, -0.746415, 0.167701, 0.239463, -0.189614, 0.0566341, 0.980224, 0.100016, -0.741152, -0.663066, -0.105058, 0.270685, 0, 0, 0, 1),
            Qt.matrix4x4(0.224244, -0.968779, -0.105743, 0.317062, 1.58697e-06, -0.108506, 0.994096, 0.160335, -0.974533, -0.22292, -0.0243301, 0.115007, 0, 0, 0, 1),
            Qt.matrix4x4(0.21328, -0.954925, 0.206469, 0.337396, -0.0692596, 0.196022, 0.97815, 0.0590106, -0.974533, -0.22292, -0.0243301, 0.115007, 0, 0, 0, 1),
            Qt.matrix4x4(0.204877, -0.92922, 0.307533, 0.326943, -0.0911632, 0.294716, 0.951226, 0.0249897, -0.974533, -0.22292, -0.0243301, 0.115007, 0, 0, 0, 1),
            Qt.matrix4x4(0.266518, -0.959015, 0.0962226, 0.343196, -0.00100885, -0.100111, -0.994976, 0.146573, 0.963829, 0.265082, -0.0276489, -0.128172, 0, 0, 0, 1),
            Qt.matrix4x4(0.607741, -0.728641, -0.315805, 0.251789, -0.292003, 0.164776, -0.942116, 0.0576233, 0.738502, 0.664779, -0.112624, -0.270582, 0, 0, 0, 1),
            Qt.matrix4x4(0.224245, -0.969664, 0.0972908, 0.321672, -2.72132e-06, -0.0998339, -0.995004, 0.150712, 0.974533, 0.223124, -0.0223899, -0.114857, 0, 0, 0, 1),
            Qt.matrix4x4(0.212039, -0.949375, -0.231788, 0.339601, -0.0729739, 0.221138, -0.972509, 0.0425162, 0.974533, 0.223124, -0.0223898, -0.114857, 0, 0, 0, 1),
            Qt.matrix4x4(0.212039, -0.949375, -0.231788, 0.324748, -0.0729739, 0.221138, -0.972509, 0.0425162, 0.974533, 0.223124, -0.0223898, -0.114857, 0, 0, 0, 1),
            Qt.matrix4x4(0.2755, 0.961301, -1.99877e-06, -0.632393, 0.961301, -0.2755, 1.57489e-06, 0.160562, 9.93084e-07, -2.3553e-06, -1, -0.00233734, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.57629e-07, 3.67185e-08, 0.0286452, -3.57626e-07, 1, -1.3553e-06, -0.660394, -6.91611e-09, -1.3553e-06, -1, -0.00115941, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: player_Legs1_material
        objectName: "PLAYER_Legs1"
        colorMap: images_PLAYER_Legs1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Cuff1_material
        objectName: "PLAYER_Cuff1"
        colorMap: images_PLAYER_Cuff1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_LegBck1_material
        objectName: "PLAYER_LegBck1"
        colorMap: images_PLAYER_LegBck1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Hand_Btm1_material
        objectName: "PLAYER_Hand-Btm1"
        colorMap: images_PLAYER_Hand_Btm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_FootTop1_material
        objectName: "PLAYER_FootTop1"
        colorMap: images_PLAYER_FootTop1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_FootBtm1_material
        objectName: "PLAYER_FootBtm1"
        colorMap: images_PLAYER_FootBtm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Boots_material
        objectName: "PLAYER_Boots"
        colorMap: images_PLAYER_Boots_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Calf1_material
        objectName: "PLAYER_Calf1"
        colorMap: images_PLAYER_Calf1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Chest1_material
        objectName: "PLAYER_Chest1"
        colorMap: images_PLAYER_Chest1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Knee_Bck1_material
        objectName: "PLAYER_Knee-Bck1"
        colorMap: images_PLAYER_Knee_Bck1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_ForeArm1_material
        objectName: "PLAYER_ForeArm1"
        colorMap: images_PLAYER_ForeArm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Shoulders1_material
        objectName: "PLAYER_Shoulders1"
        colorMap: images_PLAYER_Shoulders1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Bicep1_material
        objectName: "PLAYER_Bicep1"
        colorMap: images_PLAYER_Bicep1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: holo
        objectName: "holo"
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
                    player_Chrome1_material,
                    player_Deltoid1_material,
                    player_Back1_material,
                    player_Legs1_material,
                    player_LegBck1_material,
                    player_FootBtm1_material,
                    player_Chest1_material,
                    player_Shoulders1_material,
                    player_Bicep1_material,
                    player_ForeArm1_material,
                    player_Knee_Bck1_material,
                    player_Calf1_material,
                    player_Boots_material,
                    player_FootTop1_material,
                    player_Hand_Btm1_material,
                    player_Hand_Top1_material,
                    player_Cuff1_material,
                    player_Shldr_Joint_material,
                    olderside_material,
                    olderface_material,
                    headside_material,
                    player_Teeth1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.00232359, 0.024627, 0.00342426)
                rotation: Qt.quaternion(0.521327, -0.521327, 0.477722, 0.477722)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(0.00320322, 0.000390637, -1.86265e-09)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-5.02914e-08, 7.0082e-08, 0.0371326)
                        rotation: Qt.quaternion(0.019093, 0.16505, 0.98292, 0.0791337)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.180457, 0, 0)
                            rotation: Qt.quaternion(0.998155, 0, 3.26565e-09, -0.0607131)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.175976, -1.11759e-08, 3.72529e-09)
                                rotation: Qt.quaternion(0.99302, 0.0398197, 0.0204364, 0.109124)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.0379309, 0.0640722, 3.72529e-09)
                                    rotation: Qt.quaternion(0.707107, -1.53329e-19, -3.85866e-12, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_L_Toe01
                                        objectName: "Bip01 L Toe01"
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(5.02914e-08, -2.98023e-08, -0.0371326)
                        rotation: Qt.quaternion(-0.0256682, -0.1615, 0.986537, 0.00183112)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.180457, 1.86265e-09, 0)
                            rotation: Qt.quaternion(0.981124, 0, 0, -0.193377)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.175976, -3.72529e-09, 0)
                                rotation: Qt.quaternion(0.99944, 0.0072712, -0.0234477, -0.0227294)
                                Node {
                                    id: bip01_R_Toe0
                                    objectName: "Bip01 R Toe0"
                                    position: Qt.vector3d(0.0379309, 0.0640722, -1.86265e-09)
                                    rotation: Qt.quaternion(0.707107, 1.31709e-09, -7.85046e-17, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Toe01
                                        objectName: "Bip01 R Toe01"
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0129367, 0.00684478, -9.77889e-09)
                        rotation: Qt.quaternion(0.999754, -1.98607e-06, -5.44399e-07, 0.0222019)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0530968, -3.83393e-05, 0)
                            rotation: Qt.quaternion(0.99696, 0.0696759, 0.00237635, -0.0347988)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0482679, -4.59105e-05, -1.16415e-10)
                                rotation: Qt.quaternion(0.992545, 0.121804, -0.000628208, 0.00432658)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0579277, -5.30388e-05, 3.49246e-10)
                                    rotation: Qt.quaternion(0.998593, -0.0523011, 0.000497832, 0.0087119)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0666232, -1.453e-05, 1.81899e-12)
                                        rotation: Qt.quaternion(0.972398, 1.14931e-07, -4.85804e-07, 0.233329)
                                        Node {
                                            id: bip01_Head
                                            objectName: "Bip01 Head"
                                            position: Qt.vector3d(0.0204698, -7.45058e-09, -1.10413e-09)
                                            rotation: Qt.quaternion(0.985289, -0.088422, 0.0422546, -0.140007)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: dummy08
                                                objectName: "Dummy08"
                                                position: Qt.vector3d(0.0103863, 0.00548043, -0.00144017)
                                                rotation: Qt.quaternion(0.601872, 9.90201e-08, 7.00091e-07, -0.798593)
                                                Node {
                                                    id: bone02
                                                    objectName: "Bone02"
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-0.0311202, 0.0151725, 0.0434191)
                                            rotation: Qt.quaternion(0.104623, 0.588827, -0.238514, 0.765146)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0482723, -1.86265e-09, 0)
                                                rotation: Qt.quaternion(0.790249, 0.149366, 0.594102, -0.015451)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.111398, 0, 0)
                                                    rotation: Qt.quaternion(0.996944, -1.74004e-18, 4.67089e-10, -0.0781184)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.103146, -1.86265e-09, 1.49012e-08)
                                                        rotation: Qt.quaternion(0.699627, -0.69907, -0.104418, 0.104501)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0164674, 0.00449549, -0.0170225)
                                                            rotation: Qt.quaternion(0.965758, 0.0441144, 0.226963, 0.117699)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0297584, -0.00386307, -0.00044143)
                                                            rotation: Qt.quaternion(0.999762, -0.000398023, -0.0218038, 8.80775e-06)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0143889, 1.49012e-08, -1.86265e-09)
                                                                rotation: Qt.quaternion(0.987701, 3.77168e-09, -7.54336e-09, 0.156356)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0148531, -7.45058e-09, 5.58794e-09)
                                                                    rotation: Qt.quaternion(0.998631, -7.46079e-09, -3.7304e-09, 0.0523096)
                                                                    scale: Qt.vector3d(1, 1, 1)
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
                                            position: Qt.vector3d(-0.028699, 0.0139966, -0.041404)
                                            rotation: Qt.quaternion(0.223376, -0.626574, 0.0950803, 0.740586)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0497205, 2.67755e-09, 0)
                                                rotation: Qt.quaternion(0.798425, -0.0552604, -0.59046, -0.104021)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.115854, 2.32831e-10, 0)
                                                    rotation: Qt.quaternion(0.994097, 0, 7.49482e-09, -0.108496)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.101271, 1.86265e-09, 0)
                                                        rotation: Qt.quaternion(0.707045, 0.706307, -0.0246524, -0.0246781)
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.0153367, 0.00109715, 0.0166449)
                                                            rotation: Qt.quaternion(0.954289, -0.0671898, -0.223435, 0.186801)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                                Node {
                                                                    id: bip01_R_Finger02
                                                                    objectName: "Bip01 R Finger02"
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger1
                                                            objectName: "Bip01 R Finger1"
                                                            position: Qt.vector3d(0.0268375, -0.00427338, 0.000442041)
                                                            rotation: Qt.quaternion(0.999762, 0.000521881, 0.0218038, 1.16033e-05)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0143889, 0, -1.86265e-09)
                                                                rotation: Qt.quaternion(0.986299, 7.55408e-09, 1.32196e-08, 0.164965)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.014853, 1.49012e-08, -1.67638e-08)
                                                                    rotation: Qt.quaternion(1, 1.49012e-08, 1.86264e-09, -1.11759e-08)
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
                }
            }
        }
    }

    // Animations:
    Timeline {
        id: walk_timeline
        objectName: "walk"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 924
        currentFrame: 0
        KeyframeGroup {
            target: bip01_R_Finger12
            property: "position"
            keyframeSource: "animations/bip01_R_Finger12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger12
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger12_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger11
            property: "position"
            keyframeSource: "animations/bip01_R_Finger11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger11
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger11_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger1
            property: "position"
            keyframeSource: "animations/bip01_R_Finger1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger02
            property: "position"
            keyframeSource: "animations/bip01_R_Finger02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger02
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger01
            property: "position"
            keyframeSource: "animations/bip01_R_Finger01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger01
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger0
            property: "position"
            keyframeSource: "animations/bip01_R_Finger0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger0
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger0_rotation_0.qad"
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
            target: bip01_R_Leg1
            property: "position"
            keyframeSource: "animations/bip01_R_Leg1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Leg1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Leg1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe01
            property: "position"
            keyframeSource: "animations/bip01_R_Toe01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe01
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe01_rotation_0.qad"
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
            target: bip01_R_Toe0
            property: "position"
            keyframeSource: "animations/bip01_R_Toe0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe0
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe0_rotation_0.qad"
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
            target: bip01_R_Foot
            property: "position"
            keyframeSource: "animations/bip01_R_Foot_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Foot
            property: "rotation"
            keyframeSource: "animations/bip01_R_Foot_rotation_0.qad"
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
            target: bip01_R_Leg
            property: "position"
            keyframeSource: "animations/bip01_R_Leg_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Leg
            property: "rotation"
            keyframeSource: "animations/bip01_R_Leg_rotation_0.qad"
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
            target: bip01_L_Toe0
            property: "position"
            keyframeSource: "animations/bip01_L_Toe0_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe0
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe0_rotation_0.qad"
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
            target: bip01_L_Toe01
            property: "position"
            keyframeSource: "animations/bip01_L_Toe01_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe01
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe01_rotation_0.qad"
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
            target: dummy08
            property: "position"
            keyframeSource: "animations/dummy08_position_0.qad"
        }
        KeyframeGroup {
            target: dummy08
            property: "rotation"
            keyframeSource: "animations/dummy08_rotation_0.qad"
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
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "walk": walk_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        walk_timeline,
    ]
}
