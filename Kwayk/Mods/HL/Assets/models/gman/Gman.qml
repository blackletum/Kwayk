import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias head: bip01_Head
    readonly property alias mouth: dummy25

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_GMan_Back2_png_texture
        objectName: "images/GMan_Back2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Back2.png"
    }
    Texture {
        id: images_GMan_Hand_Top1_png_texture
        objectName: "images/GMan_Hand-Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Hand-Top1.png"
    }
    Texture {
        id: images_GMan_Hand_Btm1_png_texture
        objectName: "images/GMan_Hand-Btm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Hand-Btm1.png"
    }
    Texture {
        id: images_GMan_Hair1_png_texture
        objectName: "images/GMan_Hair1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Hair1.png"
    }
    Texture {
        id: images_GMan_FootBtm1_png_texture
        objectName: "images/GMan_FootBtm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_FootBtm1.png"
    }
    Texture {
        id: images_GMan_PantsBtm1_png_texture
        objectName: "images/GMan_PantsBtm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_PantsBtm1.png"
    }
    Texture {
        id: images_GMan_Arm_L1_png_texture
        objectName: "images/GMan_Arm-L1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Arm-L1.png"
    }
    Texture {
        id: images_GMan_Shin1_png_texture
        objectName: "images/GMan_Shin1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Shin1.png"
    }
    Texture {
        id: images_GMan_SlvTip1_png_texture
        objectName: "images/GMan_SlvTip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_SlvTip1.png"
    }
    Texture {
        id: images_GMan_Arm_R1_png_texture
        objectName: "images/GMan_Arm-R1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Arm-R1.png"
    }
    Texture {
        id: images_GMan_Mouth1_png_texture
        objectName: "images/GMan_Mouth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Mouth1.png"
    }
    Texture {
        id: images_GMan_Case1_png_texture
        objectName: "images/GMan_Case1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Case1.png"
    }
    Texture {
        id: images_GMan_Collar1_png_texture
        objectName: "images/GMan_Collar1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Collar1.png"
    }
    Texture {
        id: images_GMAN_Face2_png_texture
        objectName: "images/GMAN_Face2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMAN_Face2.png"
    }
    Texture {
        id: images_GMan_Shoe1_png_texture
        objectName: "images/GMan_Shoe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Shoe1.png"
    }
    Texture {
        id: images_GMan_PantsBck1_png_texture
        objectName: "images/GMan_PantsBck1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_PantsBck1.png"
    }
    Texture {
        id: images_GMan_Cheek1_png_texture
        objectName: "images/GMan_Cheek1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Cheek1.png"
    }
    Texture {
        id: images_inside_2_png_texture
        objectName: "images/inside_2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/inside_2.png"
    }
    Texture {
        id: images_GMan_BArm_1_png_texture
        objectName: "images/GMan_BArm-1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_BArm-1.png"
    }
    Texture {
        id: images_GMan_SuitTop2_png_texture
        objectName: "images/GMan_SuitTop2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_SuitTop2.png"
    }
    Texture {
        id: images_GMan_Teeth1_png_texture
        objectName: "images/GMan_Teeth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Teeth1.png"
    }
    Texture {
        id: images_GMan_Pelvis1_png_texture
        objectName: "images/GMan_Pelvis1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GMan_Pelvis1.png"
    }
    Texture {
        id: images_inside_1_png_texture
        objectName: "images/inside_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/inside_1.png"
    }
    StudioMaterial {
        id: gman_Case1_material
        objectName: "GMan_Case1"
        colorMap: images_GMan_Case1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: inside_2_material
        objectName: "inside_2"
        colorMap: images_inside_2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_SlvTip1_material
        objectName: "GMan_SlvTip1"
        colorMap: images_GMan_SlvTip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Teeth1_material
        objectName: "GMan_Teeth1"
        colorMap: images_GMan_Teeth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: inside_1_material
        objectName: "inside_1"
        colorMap: images_inside_1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_PantsBtm1_material
        objectName: "GMan_PantsBtm1"
        colorMap: images_GMan_PantsBtm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Back2_material
        objectName: "GMan_Back2"
        colorMap: images_GMan_Back2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_R_Leg,
            bip01_Spine,
            bip01_Spine2,
            bip01_Spine3,
            bip01_Neck,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_R_Leg1,
            bip01_Head,
            bone11,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_R_Foot,
            bone09,
            bone05,
            bip01_R_Hand,
            bip01_L_Hand,
            bip01_L_Finger01,
            bip01_L_Finger02,
            bip01_L_Finger2,
            bip01_L_Finger21,
            bip01_L_Finger22,
            bip01_R_Finger0,
            bip01_R_Finger01,
            bone03
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.406065, 1, -2.98023e-07, -2.47359e-06, 1.15252e-07, -2.44379e-06, 3.73035e-13, -1, -0.00233029, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0830588, -0.996392, 0.017445, 0.405319, 0.996543, -0.0830714, -1.46555e-06, 0.0337323, 0.00145061, 0.0173846, 0.999847, 0.0342087, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0830431, -0.996202, -0.0261624, 0.40548, 0.996544, -0.0830715, -1.46567e-06, 0.0337324, -0.00217192, -0.0260721, 0.999658, -0.0260142, 0, 0, 0, 1),
            Qt.matrix4x4(-0.103683, 0.99461, -1.74353e-06, -0.417433, 0.99461, 0.103683, 1.53974e-06, -0.0434749, 1.74202e-06, -1.57449e-06, -1, -0.00232965, 0, 0, 0, 1),
            Qt.matrix4x4(-0.103683, 0.99461, -1.74353e-06, -0.518687, 0.99461, 0.103683, 1.53974e-06, -0.0433943, 1.74202e-06, -1.57449e-06, -1, -0.00232965, 0, 0, 0, 1),
            Qt.matrix4x4(-0.103683, 0.99461, -1.74353e-06, -0.569314, 0.99461, 0.103683, 1.53974e-06, -0.043354, 1.74202e-06, -1.57449e-06, -1, -0.00232965, 0, 0, 0, 1),
            Qt.matrix4x4(0.242575, 0.970133, -2.11212e-06, -0.597413, 0.970133, -0.242575, 2.04301e-06, 0.171215, 1.49944e-06, -2.54462e-06, -1, -0.00232905, 0, 0, 0, 1),
            Qt.matrix4x4(0.0207549, -0.197584, -0.980066, 0.10179, -0.994527, -0.104475, 1.44914e-06, 0.0438477, -0.102393, 0.974703, -0.198671, -0.611881, 0, 0, 0, 1),
            Qt.matrix4x4(0.0207571, -0.197581, 0.980067, 0.106356, -0.994528, -0.104475, 1.38581e-06, 0.0438475, 0.102392, -0.974703, -0.198668, 0.610956, 0, 0, 0, 1),
            Qt.matrix4x4(-0.099822, -0.994852, 0.0174426, 0.210002, 0.995004, -0.0998321, 0.00029219, 0.0372726, 0.00145061, 0.0173846, 0.999847, 0.0342087, 0, 0, 0, 1),
            Qt.matrix4x4(-8.68181e-07, -1, 1.49012e-06, 0.0257801, 1, -8.83138e-07, -1.84844e-06, 0.0348629, 1.81864e-06, 1.48825e-06, 1, 0.0346116, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998064, -0.994663, -0.0261587, 0.210163, 0.995005, -0.099829, -0.000441863, 0.0372754, -0.00217192, -0.0260721, 0.999658, -0.0260142, 0, 0, 0, 1),
            Qt.matrix4x4(0.199267, 0.979945, -2.20074e-06, -0.639634, 0.979945, -0.199267, 1.94723e-06, 0.14296, 1.49944e-06, -2.54462e-06, -1, -0.00232905, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.04372e-07, -7.06494e-05, 0.00626681, 5.72263e-07, 1, 0.000335756, -0.661177, 7.06708e-05, 0.000335801, -1, -0.00022327, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0435985, -0.83582, -0.547269, 0.478774, -0.999049, 0.036475, 0.0238833, -0.0412555, -4.1537e-07, 0.54779, -0.836616, -0.386402, 0, 0, 0, 1),
            Qt.matrix4x4(0.155751, -0.826406, -0.541105, 0.362923, -0.987796, -0.130304, -0.0853184, 0.0314737, -4.09782e-07, 0.54779, -0.836616, -0.386402, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0348816, -0.836105, 0.54746, 0.478583, -0.999391, 0.0291833, -0.0191065, -0.036968, -1.64658e-06, -0.547793, -0.836614, 0.385634, 0, 0, 0, 1),
            Qt.matrix4x4(0.164362, -0.825236, 0.540343, 0.361885, -0.9864, -0.137507, 0.0900378, 0.0356378, -1.63913e-06, -0.547793, -0.836614, 0.385634, 0, 0, 0, 1),
            Qt.matrix4x4(-7.07949e-07, -1, 9.01521e-07, 0.0257817, 1, -6.88918e-07, -1.38418e-06, 0.0348641, 1.35414e-06, 9.05245e-07, 1, -0.0266197, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.04372e-07, -7.06494e-05, 0.0279637, 5.72263e-07, 1, 0.000335756, -0.665493, 7.06708e-05, 0.000335801, -1, -0.000225805, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.04372e-07, -7.06494e-05, 0.0340296, 5.72263e-07, 1, 0.000335756, -0.694889, 7.06708e-05, 0.000335801, -1, -0.000236176, 0, 0, 0, 1),
            Qt.matrix4x4(0.164362, -0.825236, 0.540343, 0.256631, -0.000787072, -0.547902, -0.836542, 0.385662, 0.9864, 0.137071, -0.090704, -0.0353307, 0, 0, 0, 1),
            Qt.matrix4x4(0.153835, -0.730591, -0.665259, 0.207891, 0.0235664, -0.670369, 0.741653, 0.424148, -0.987815, -0.12977, -0.085909, 0.0311359, 0, 0, 0, 1),
            Qt.matrix4x4(0.143382, -0.974712, -0.171398, 0.382444, -0.0608276, -0.181539, 0.981501, 0.256709, -0.987796, -0.130304, -0.0853188, 0.0503741, 0, 0, 0, 1),
            Qt.matrix4x4(0.143382, -0.974712, -0.171398, 0.372708, -0.0608276, -0.181539, 0.981501, 0.256709, -0.987796, -0.130304, -0.0853188, 0.0503741, 0, 0, 0, 1),
            Qt.matrix4x4(0.142299, -0.977731, -0.154251, 0.374249, -0.0633189, -0.16451, 0.984341, 0.266046, -0.987796, -0.130303, -0.0853183, 0.0354598, 0, 0, 0, 1),
            Qt.matrix4x4(0.142299, -0.977731, -0.154251, 0.360618, -0.0633189, -0.16451, 0.984341, 0.266046, -0.987796, -0.130303, -0.0853183, 0.0354598, 0, 0, 0, 1),
            Qt.matrix4x4(0.142299, -0.977731, -0.154251, 0.346988, -0.0633189, -0.16451, 0.984341, 0.266046, -0.987796, -0.130303, -0.0853183, 0.0354598, 0, 0, 0, 1),
            Qt.matrix4x4(0.124084, -0.982245, -0.140708, 0.444232, -0.107788, 0.127623, -0.985948, 0.126181, 0.9864, 0.137507, -0.090038, -0.050425, 0, 0, 0, 1),
            Qt.matrix4x4(0.124084, -0.982245, -0.140708, 0.434496, -0.107788, 0.127623, -0.985948, 0.126181, 0.9864, 0.137507, -0.090038, -0.050425, 0, 0, 0, 1),
            Qt.matrix4x4(-4.9919e-07, -2.09548e-06, -1, 0.253393, 5.66243e-07, 1, -2.07499e-06, -0.306437, 1, -5.96048e-07, -5.36441e-07, 3.35414e-07, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: gman_Hand_Btm1_material
        objectName: "GMan_Hand-Btm1"
        colorMap: images_GMan_Hand_Btm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Hand_Top1_material
        objectName: "GMan_Hand-Top1"
        colorMap: images_GMan_Hand_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Hair1_material
        objectName: "GMan_Hair1"
        colorMap: images_GMan_Hair1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_FootBtm1_material
        objectName: "GMan_FootBtm1"
        colorMap: images_GMan_FootBtm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Arm_L1_material
        objectName: "GMan_Arm-L1"
        colorMap: images_GMan_Arm_L1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Shin1_material
        objectName: "GMan_Shin1"
        colorMap: images_GMan_Shin1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Arm_R1_material
        objectName: "GMan_Arm-R1"
        colorMap: images_GMan_Arm_R1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Mouth1_material
        objectName: "GMan_Mouth1"
        colorMap: images_GMan_Mouth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Collar1_material
        objectName: "GMan_Collar1"
        colorMap: images_GMan_Collar1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Face2_material
        objectName: "GMAN_Face2"
        colorMap: images_GMAN_Face2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Shoe1_material
        objectName: "GMan_Shoe1"
        colorMap: images_GMan_Shoe1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Pelvis1_material
        objectName: "GMan_Pelvis1"
        colorMap: images_GMan_Pelvis1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_SuitTop2_material
        objectName: "GMan_SuitTop2"
        colorMap: images_GMan_SuitTop2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_BArm_1_material
        objectName: "GMan_BArm-1"
        colorMap: images_GMan_BArm_1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_Cheek1_material
        objectName: "GMan_Cheek1"
        colorMap: images_GMan_Cheek1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gman_PantsBck1_material
        objectName: "GMan_PantsBck1"
        colorMap: images_GMan_PantsBck1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: gman
        objectName: "gman"
        Model {
            id: studio_0
            objectName: "studio_0"
            source: "meshes/studio_0_mesh.mesh"
            skin: skin
            materials: [
                gman_Back2_material,
                gman_PantsBck1_material,
                gman_Cheek1_material,
                gman_BArm_1_material,
                gman_SuitTop2_material,
                gman_Pelvis1_material,
                gman_Shoe1_material,
                gman_Face2_material,
                gman_Collar1_material,
                gman_Mouth1_material,
                gman_Arm_R1_material,
                gman_Shin1_material,
                gman_Arm_L1_material,
                gman_FootBtm1_material,
                gman_Hair1_material,
                gman_Hand_Top1_material,
                gman_Hand_Btm1_material,
                gman_PantsBtm1_material,
                gman_SlvTip1_material,
                gman_Case1_material,
                inside_1_material,
                gman_Teeth1_material,
                inside_2_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.00230476, 0.406065, -2.55306e-05)
                rotation: Qt.quaternion(0.500002, -0.500002, 0.499998, 0.499998)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-5.96046e-08, 7.52516e-08, 0.038944)
                        rotation: Qt.quaternion(-0.00434309, -0.0110584, 0.999929, -0.000312201)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.19472, 0, -3.72529e-09)
                            rotation: Qt.quaternion(0.997881, -1.45828e-11, -3.73229e-10, -0.0650629)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.187231, 0, 3.72529e-09)
                                rotation: Qt.quaternion(0.997092, -2.87372e-05, -0.00435604, 0.076087)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(5.96046e-08, -3.22489e-08, -0.038944)
                        rotation: Qt.quaternion(0.0169482, -0.0104536, 0.993977, -0.107762)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.19472, 3.49246e-10, 0)
                            rotation: Qt.quaternion(0.998156, 3.73217e-09, 5.83152e-10, -0.0607052)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.187302, 3.72529e-09, 0)
                                rotation: Qt.quaternion(0.99584, 0.0564506, 0.0219092, 0.0680919)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0136262, -4.0076e-05, 2.14204e-08)
                        rotation: Qt.quaternion(0.998652, -2.04921e-06, -8.94828e-07, -0.0519117)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0506272, -4.03151e-05, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0506271, -4.03151e-05, 2.32831e-10)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0506272, -4.03114e-05, -2.32831e-10)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0506368, -2.63602e-05, 0)
                                        rotation: Qt.quaternion(0.984823, 8.67809e-08, -4.92412e-07, 0.173561)
                                        Node {
                                            id: bip01_Head
                                            objectName: "Bip01 Head"
                                            position: Qt.vector3d(0.0352443, 0, 0)
                                            rotation: Qt.quaternion(0.999753, 2.2743e-13, -2.84287e-14, -0.0222027)
                                            Node {
                                                id: dummy25
                                                objectName: "Dummy25"
                                                position: Qt.vector3d(0.010534, 0.0116196, -0.000897453)
                                                rotation: Qt.quaternion(-0.447496, 0.54765, 0.447341, 0.547461)
                                                Node {
                                                    id: bone11
                                                    objectName: "Bone11"
                                                    position: Qt.vector3d(-0.00143281, -0.00212413, 0.0054166)
                                                    rotation: Qt.quaternion(0.707107, 1.50562e-11, 0.707107, -4.46527e-12)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                }
                                            }
                                            Node {
                                                id: dummy24
                                                objectName: "Dummy24"
                                                position: Qt.vector3d(0.0177588, 0.0340769, -0.00103359)
                                                rotation: Qt.quaternion(-0.447496, 0.54765, 0.447341, 0.547461)
                                                Node {
                                                    id: bone09
                                                    objectName: "Bone09"
                                                    position: Qt.vector3d(-0.00129664, -0.000413001, 0.00366685)
                                                    rotation: Qt.quaternion(0.707107, 1.50562e-11, 0.707107, -4.46527e-12)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                }
                                            }
                                            Node {
                                                id: dummy22
                                                objectName: "Dummy22"
                                                position: Qt.vector3d(0.0478506, 0.0336717, -0.00198675)
                                                rotation: Qt.quaternion(-0.447496, 0.54765, 0.447341, 0.547461)
                                                Node {
                                                    id: bone05
                                                    objectName: "Bone05"
                                                    position: Qt.vector3d(-0.000343505, -0.000586331, 0.00413345)
                                                    rotation: Qt.quaternion(0.707107, 1.50562e-11, 0.707107, -4.46527e-12)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(0, 2.80142e-05, 0.019472)
                                            rotation: Qt.quaternion(0.134668, 0.623331, -0.11011, 0.762364)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0392459, 1.49012e-08, 5.96046e-08)
                                                rotation: Qt.quaternion(0.806956, 0.0808586, 0.582306, 0.0566012)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.116832, -7.45058e-09, -2.98023e-08)
                                                    rotation: Qt.quaternion(0.969345, 0, -4.58133e-16, -0.245706)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.091275, -4.47035e-08, 0)
                                                        rotation: Qt.quaternion(0.70521, -0.704648, -0.055473, -0.0554288)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0112188, -0.00136174, -0.0188993)
                                                            rotation: Qt.quaternion(0.961301, -0.000382574, 0.000109848, 0.275501)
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
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0387943, -0.00278601, -0.00398411)
                                                            rotation: Qt.quaternion(0.958861, -0.00038173, 0.000112785, 0.283875)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0136304, -2.32831e-09, 1.49012e-08)
                                                                rotation: Qt.quaternion(1, 0, 0, -1.11759e-08)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0136304, 3.25963e-09, -1.49012e-08)
                                                                    rotation: Qt.quaternion(1, 0, 0, -1.11759e-08)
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
                                            position: Qt.vector3d(5.96046e-08, 2.81036e-05, -0.019472)
                                            rotation: Qt.quaternion(0.13467, -0.623331, 0.110108, 0.762364)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0436441, 0, -5.96046e-08)
                                                rotation: Qt.quaternion(0.810969, -0.0385223, -0.581177, 0.0554909)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.116832, 0, -1.49012e-08)
                                                    rotation: Qt.quaternion(0.995004, 2.34e-10, 3.07124e-10, -0.0998334)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.105254, 0, -1.49012e-08)
                                                        rotation: Qt.quaternion(0.706575, 0.706012, -0.0339192, 0.0338922)
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.00400662, -0.00095807, 0.0147865)
                                                            rotation: Qt.quaternion(0.936736, 0.000372849, -0.000139306, 0.350037)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                            }
                                                        }
                                                        Node {
                                                            id: bone01
                                                            objectName: "Bone01"
                                                            position: Qt.vector3d(0.0413197, 0.00766856, 0.000244595)
                                                            rotation: Qt.quaternion(0.473856, 0.0727318, 0.0388616, 0.876733)
                                                            Node {
                                                                id: bone02
                                                                objectName: "Bone02"
                                                                position: Qt.vector3d(-0.0495996, -0.0873474, -2.32831e-10)
                                                                rotation: Qt.quaternion(1, -1.16415e-10, 0, -7.38601e-09)
                                                                Node {
                                                                    id: bone03
                                                                    objectName: "Bone03"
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
        id: idle01_timeline
        objectName: "idle01"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 3693
        currentFrame: 0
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
            target: dummy25
            property: "position"
            keyframeSource: "animations/dummy25_position_0.qad"
        }
        KeyframeGroup {
            target: dummy25
            property: "rotation"
            keyframeSource: "animations/dummy25_rotation_0.qad"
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
            target: dummy24
            property: "position"
            keyframeSource: "animations/dummy24_position_0.qad"
        }
        KeyframeGroup {
            target: dummy24
            property: "rotation"
            keyframeSource: "animations/dummy24_rotation_0.qad"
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
            target: dummy22
            property: "position"
            keyframeSource: "animations/dummy22_position_0.qad"
        }
        KeyframeGroup {
            target: dummy22
            property: "rotation"
            keyframeSource: "animations/dummy22_rotation_0.qad"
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
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "idle01": idle01_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle01_timeline,
    ]
}
