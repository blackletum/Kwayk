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
    readonly property alias leftHand: bip01_L_Hand
    readonly property alias rightHand: bip01_R_Hand

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_Toes1_png_texture
        objectName: "images/Toes1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Toes1.png"
    }
    Texture {
        id: images_Out_Arm1_png_texture
        objectName: "images/Out-Arm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Out-Arm1.png"
    }
    Texture {
        id: images_Hand_Side1_png_texture
        objectName: "images/Hand_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Hand_Side1.png"
    }
    Texture {
        id: images_Hand_Top_Sm1_png_texture
        objectName: "images/Hand_Top_Sm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Hand_Top_Sm1.png"
    }
    Texture {
        id: images_Chest1_png_texture
        objectName: "images/Chest1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Chest1.png"
    }
    Texture {
        id: images_Palm1_png_texture
        objectName: "images/Palm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Palm1.png"
    }
    Texture {
        id: images_Hand1_png_texture
        objectName: "images/Hand1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Hand1.png"
    }
    Texture {
        id: images_Leg_Out1_png_texture
        objectName: "images/Leg_Out1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Leg_Out1.png"
    }
    Texture {
        id: images_FootPrint1_png_texture
        objectName: "images/FootPrint1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/FootPrint1.png"
    }
    Texture {
        id: images_Shldrs1_png_texture
        objectName: "images/Shldrs1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Shldrs1.png"
    }
    Texture {
        id: images_Head_Top1_png_texture
        objectName: "images/Head_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Head_Top1.png"
    }
    Texture {
        id: images_Side1_png_texture
        objectName: "images/Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Side1.png"
    }
    Texture {
        id: images_Mouth1_png_texture
        objectName: "images/Mouth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Mouth1.png"
    }
    Texture {
        id: images_Nose1_png_texture
        objectName: "images/Nose1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Nose1.png"
    }
    Texture {
        id: images_B_Small_Arm1_png_texture
        objectName: "images/B-Small_Arm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/B-Small_Arm1.png"
    }
    Texture {
        id: images_Sml_Arm_Fnt1_png_texture
        objectName: "images/Sml_Arm_Fnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sml_Arm_Fnt1.png"
    }
    Texture {
        id: images_In_Arm1_png_texture
        objectName: "images/In_Arm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/In_Arm1.png"
    }
    Texture {
        id: images_Heel1_png_texture
        objectName: "images/Heel1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Heel1.png"
    }
    Texture {
        id: images_Back1_png_texture
        objectName: "images/Back1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Back1.png"
    }
    Texture {
        id: images_Pelvis_Fnt_png_texture
        objectName: "images/Pelvis_Fnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Pelvis_Fnt.png"
    }
    Texture {
        id: images_Eye1_png_texture
        objectName: "images/Eye1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Eye1.png"
    }
    Texture {
        id: images_Hip1_png_texture
        objectName: "images/Hip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Hip1.png"
    }
    Texture {
        id: images_Pelvis_Back1_png_texture
        objectName: "images/Pelvis_Back1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Pelvis_Back1.png"
    }
    Texture {
        id: images_Jaw_1_png_texture
        objectName: "images/Jaw_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Jaw_1.png"
    }
    Texture {
        id: images_Chrome_1_png_texture
        objectName: "images/Chrome_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Chrome_1.png"
    }
    Texture {
        id: images_Nostrils1_png_texture
        objectName: "images/Nostrils1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Nostrils1.png"
    }
    StudioMaterial {
        id: heel1_material
        objectName: "Heel1"
        colorMap: images_Heel1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: back1_material
        objectName: "Back1"
        colorMap: images_Back1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: in_Arm1_material
        objectName: "In_Arm1"
        colorMap: images_In_Arm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_Spine3,
            bip01_L_Arm1,
            bip01_R_Arm1,
            bip01_Pelvis,
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Head,
            bip01_Neck,
            bip01_Neck1,
            bip01_L_Arm2,
            bip01_R_Arm2,
            bone06,
            bone07,
            bone08,
            bone22,
            bone23,
            bone26,
            bone27,
            bone30,
            bone31,
            bone05,
            bip01_L_Hand,
            bip01_L_Finger01,
            bip01_L_Finger02,
            bip01_L_Finger11,
            bip01_L_Finger12,
            bip01_R_Hand,
            bip01_R_Finger01,
            bip01_R_Finger02,
            bip01_R_Finger11,
            bip01_R_Finger12,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_L_Toe0,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_R_Foot,
            bone16,
            bone13,
            bone19
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.992554, 0.121808, -1.49888e-06, -0.178392, 0.121808, -0.992554, 3.98012e-06, 0.457352, -9.73104e-07, -4.13306e-06, -1, 0.000224824, 0, 0, 0, 1),
            Qt.matrix4x4(-0.439673, -0.858962, -0.262434, 0.405842, -0.890831, 0.379809, 0.24933, -0.0319357, -0.11449, 0.343408, -0.932182, -0.248229, 0, 0, 0, 1),
            Qt.matrix4x4(-0.436215, -0.857398, 0.273104, 0.405184, -0.894384, 0.379739, -0.236379, -0.0324456, 0.0989625, -0.347372, -0.932491, 0.248047, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.311329, 1, -2.98023e-07, -2.47359e-06, 0.0210994, -2.44379e-06, 3.73035e-13, -1, 0.000223068, 0, 0, 0, 1),
            Qt.matrix4x4(0.573975, 0.818872, -1.41978e-06, -0.265234, 0.818872, -0.573975, 2.97444e-06, 0.223531, 1.65057e-06, -2.86988e-06, -1, 0.000224126, 0, 0, 0, 1),
            Qt.matrix4x4(0.760639, 0.649175, -1.63023e-06, -0.260395, 0.649175, -0.760639, 3.2351e-06, 0.298234, 8.89934e-07, -3.51905e-06, -1, 0.000224386, 0, 0, 0, 1),
            Qt.matrix4x4(0.870484, 0.492196, -1.98333e-06, -0.259409, 0.492196, -0.870484, 3.48663e-06, 0.354272, 1.94495e-08, -4.01125e-06, -1, 0.000224646, 0, 0, 0, 1),
            Qt.matrix4x4(-0.197172, -0.0243572, -0.980066, 0.00379859, -0.122598, 0.992456, -5.55068e-07, -0.427708, 0.972673, 0.120154, -0.198671, -0.195062, 0, 0, 0, 1),
            Qt.matrix4x4(-0.205645, -0.0254028, 0.978297, 0.00969671, -0.122599, 0.992456, -6.482e-07, -0.427424, -0.970917, -0.119938, -0.207208, 0.196487, 0, 0, 0, 1),
            Qt.matrix4x4(0.981798, -0.18993, -1.48432e-06, -0.172948, -0.18993, -0.981798, 3.72293e-06, 0.496291, -2.13839e-06, -3.37499e-06, -1, -0.000769032, 0, 0, 0, 1),
            Qt.matrix4x4(0.908456, -0.417981, -1.18356e-06, 0.0116644, -0.417981, -0.908456, 4.17389e-06, 0.530391, -2.79002e-06, -3.29709e-06, -1, 0.000224801, 0, 0, 0, 1),
            Qt.matrix4x4(0.772047, -0.634607, -0.034883, 0.112964, -0.634993, -0.772518, 3.23206e-05, 0.518716, -0.0269682, 0.0221255, -0.999391, -0.00370346, 0, 0, 0, 1),
            Qt.matrix4x4(0.74759, -0.588166, -0.308495, 0.0779001, -0.654217, -0.73221, -0.189389, 0.168318, -0.11449, 0.343408, -0.932182, -0.248229, 0, 0, 0, 1),
            Qt.matrix4x4(0.743643, -0.596855, 0.301262, 0.0803281, -0.661212, -0.723254, 0.199255, 0.166552, 0.0989625, -0.347372, -0.932491, 0.248047, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 5.96046e-07, 1.03504e-08, 0.136133, 6.25849e-07, 1, -1.01125e-06, -0.302591, 1.94516e-08, -1.01125e-06, -1, 2.21824e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 5.96046e-07, 1.03504e-08, 0.166943, 6.25849e-07, 1, -1.01125e-06, -0.248068, 1.94516e-08, -1.01125e-06, -1, 2.21824e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 5.96046e-07, 1.03504e-08, 0.197431, 6.25849e-07, 1, -1.01125e-06, -0.225366, 1.94516e-08, -1.01125e-06, -1, 2.21824e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-3.38176e-07, -1.01125e-06, -1, 0.0176485, 6.25849e-07, 1, -1.01125e-06, -0.212255, 1, -5.96047e-07, -3.67978e-07, -0.220883, 0, 0, 0, 1),
            Qt.matrix4x4(-3.38176e-07, -1.01125e-06, -1, 0.0269384, 6.25849e-07, 1, -1.01125e-06, -0.187693, 1, -5.96047e-07, -3.67978e-07, -0.243564, 0, 0, 0, 1),
            Qt.matrix4x4(-3.38176e-07, -1.01125e-06, -1, -0.0148661, 6.25849e-07, 1, -1.01125e-06, -0.212391, 1, -5.96047e-07, -3.67978e-07, -0.220815, 0, 0, 0, 1),
            Qt.matrix4x4(-3.38176e-07, -1.01125e-06, -1, -0.0261881, 6.25849e-07, 1, -1.01125e-06, -0.187837, 1, -5.96047e-07, -3.67978e-07, -0.243719, 0, 0, 0, 1),
            Qt.matrix4x4(-3.38176e-07, -1.01125e-06, -1, 0.0011009, 6.25849e-07, 1, -1.01125e-06, -0.213455, 1, -5.96047e-07, -3.67978e-07, -0.193186, 0, 0, 0, 1),
            Qt.matrix4x4(-3.38176e-07, -1.01125e-06, -1, 0.00197183, 6.25849e-07, 1, -1.01125e-06, -0.184277, 1, -5.96047e-07, -3.67978e-07, -0.191012, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 5.96046e-07, 1.03504e-08, 0.137213, 6.25849e-07, 1, -1.01125e-06, -0.368448, 1.94516e-08, -1.01125e-06, -1, 2.21824e-07, 0, 0, 0, 1),
            Qt.matrix4x4(0.924619, -0.262496, -0.275998, -0.128711, -0.258584, -0.964633, 0.0511619, 0.212111, -0.279666, 0.0240634, -0.959796, -0.177801, 0, 0, 0, 1),
            Qt.matrix4x4(0.952283, -0.271547, -0.139352, -0.2035, -0.266721, -0.962339, 0.0525712, 0.221732, -0.14838, -0.0128945, -0.988847, -0.19209, 0, 0, 0, 1),
            Qt.matrix4x4(0.593389, -0.801069, -0.0785941, -0.0545818, -0.791121, -0.598433, 0.126514, 0.32127, -0.14838, -0.0128945, -0.988847, -0.19209, 0, 0, 0, 1),
            Qt.matrix4x4(0.860386, -0.245473, -0.446631, -0.264585, -0.250814, -0.966834, 0.0482149, 0.217622, -0.443653, 0.0705378, -0.893419, -0.149283, 0, 0, 0, 1),
            Qt.matrix4x4(0.530144, -0.783113, -0.325087, -0.106174, -0.722578, -0.617866, 0.310035, 0.355651, -0.443653, 0.0705378, -0.893419, -0.149283, 0, 0, 0, 1),
            Qt.matrix4x4(0.917086, -0.272709, 0.290831, -0.130414, -0.271503, -0.96137, -0.0453265, 0.211391, 0.291957, -0.0373932, -0.9557, 0.174714, 0, 0, 0, 1),
            Qt.matrix4x4(0.95257, -0.283161, 0.111491, -0.197097, -0.279534, -0.958973, -0.0472429, 0.2211, 0.120294, 0.0138364, -0.992642, 0.196499, 0, 0, 0, 1),
            Qt.matrix4x4(0.58582, -0.808237, 0.0597272, -0.0498861, -0.801463, -0.588695, -0.105332, 0.316872, 0.120294, 0.0138364, -0.992642, 0.196499, 0, 0, 0, 1),
            Qt.matrix4x4(0.850851, -0.253113, 0.460419, -0.265615, -0.263804, -0.96365, -0.042255, 0.216893, 0.454379, -0.0855079, -0.886695, 0.146026, 0, 0, 0, 1),
            Qt.matrix4x4(0.514673, -0.787239, 0.339656, -0.107435, -0.727084, -0.61069, -0.313696, 0.355699, 0.454379, -0.0855079, -0.886695, 0.146026, 0, 0, 0, 1),
            Qt.matrix4x4(-0.726977, -0.684517, -0.0542356, 0.194338, -0.686587, 0.725794, 0.0426688, -0.237746, 0.0101564, 0.0682567, -0.997616, -0.0841957, 0, 0, 0, 1),
            Qt.matrix4x4(0.747957, -0.662675, -0.0377254, 0.236006, -0.66367, -0.74579, -0.0577834, 0.0301678, 0.0101564, 0.0682567, -0.997616, -0.0841957, 0, 0, 0, 1),
            Qt.matrix4x4(-8.22349e-07, -1, 1.20815e-06, 0.0957675, 0.996921, -9.44653e-07, -0.0784198, 0.0490156, 0.0784198, 1.13641e-06, 0.99692, 0.0825056, 0, 0, 0, 1),
            Qt.matrix4x4(0.995973, -0.0435985, -0.0783452, -0.0173424, 0.0434642, 0.999049, -0.00342012, -0.009519, 0.0784198, 1.13621e-06, 0.99692, 0.0825056, 0, 0, 0, 1),
            Qt.matrix4x4(-0.726976, -0.684517, 0.0542392, 0.194314, -0.686588, 0.725794, -0.0426694, -0.237727, -0.0101585, -0.0682596, -0.997616, 0.0846418, 0, 0, 0, 1),
            Qt.matrix4x4(0.747957, -0.662675, 0.0377257, 0.235989, -0.66367, -0.74579, 0.057787, 0.030142, -0.0101585, -0.0682596, -0.997616, 0.0846418, 0, 0, 0, 1),
            Qt.matrix4x4(-7.59367e-07, -1, 1.69656e-06, 0.0957675, 0.996921, -5.99053e-07, 0.0784186, 0.0489804, -0.0784186, 1.74363e-06, 0.996921, -0.0829514, 0, 0, 0, 1),
            Qt.matrix4x4(2.98021e-08, -1.62759e-06, -1, 0.130996, -1, 1.42253e-07, -2.32863e-13, -0.0668807, 1.67046e-07, 1, -1.63696e-06, -0.0329673, 0, 0, 0, 1),
            Qt.matrix4x4(8.94068e-07, -1.22947e-06, -1, -0.0412714, -1, 1.52722e-06, -8.49368e-07, -0.0670745, 1.49663e-06, 1, -1.26775e-06, -0.0331465, 0, 0, 0, 1),
            Qt.matrix4x4(2.98021e-08, -1.62759e-06, -1, 0.0359787, -1, 1.42253e-07, -2.32863e-13, -0.0667158, 1.67046e-07, 1, -1.63696e-06, -0.0331466, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: sml_Arm_Fnt1_material
        objectName: "Sml_Arm_Fnt1"
        colorMap: images_Sml_Arm_Fnt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hip1_material
        objectName: "Hip1"
        colorMap: images_Hip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shldrs1_material
        objectName: "Shldrs1"
        colorMap: images_Shldrs1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: b_Small_Arm1_material
        objectName: "B-Small_Arm1"
        colorMap: images_B_Small_Arm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: nose1_material
        objectName: "Nose1"
        colorMap: images_Nose1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: out_Arm1_material
        objectName: "Out-Arm1"
        colorMap: images_Out_Arm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: pelvis_Fnt_material
        objectName: "Pelvis_Fnt"
        colorMap: images_Pelvis_Fnt_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mouth1_material
        objectName: "Mouth1"
        colorMap: images_Mouth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: side1_material
        objectName: "Side1"
        colorMap: images_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: eye1_material
        objectName: "Eye1"
        colorMap: images_Eye1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: head_Top1_material
        objectName: "Head_Top1"
        colorMap: images_Head_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: toes1_material
        objectName: "Toes1"
        colorMap: images_Toes1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: pelvis_Back1_material
        objectName: "Pelvis_Back1"
        colorMap: images_Pelvis_Back1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: footPrint1_material
        objectName: "FootPrint1"
        colorMap: images_FootPrint1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: leg_Out1_material
        objectName: "Leg_Out1"
        colorMap: images_Leg_Out1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: jaw_1_material
        objectName: "Jaw_1"
        colorMap: images_Jaw_1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hand1_material
        objectName: "Hand1"
        colorMap: images_Hand1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: palm1_material
        objectName: "Palm1"
        colorMap: images_Palm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chrome_1_material
        objectName: "Chrome_1"
        colorMap: images_Chrome_1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: chest1_material
        objectName: "Chest1"
        colorMap: images_Chest1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hand_Top_Sm1_material
        objectName: "Hand_Top_Sm1"
        colorMap: images_Hand_Top_Sm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: nostrils1_material
        objectName: "Nostrils1"
        colorMap: images_Nostrils1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hand_Side1_material
        objectName: "Hand_Side1"
        colorMap: images_Hand_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: islave
        objectName: "islave"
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
                    shldrs1_material,
                    back1_material,
                    hip1_material,
                    pelvis_Fnt_material,
                    eye1_material,
                    pelvis_Back1_material,
                    jaw_1_material,
                    chrome_1_material,
                    nostrils1_material,
                    out_Arm1_material,
                    hand_Side1_material,
                    hand_Top_Sm1_material,
                    chest1_material,
                    palm1_material,
                    hand1_material,
                    leg_Out1_material,
                    footPrint1_material,
                    toes1_material,
                    head_Top1_material,
                    side1_material,
                    mouth1_material,
                    nose1_material,
                    b_Small_Arm1_material,
                    sml_Arm_Fnt1_material,
                    in_Arm1_material,
                    heel1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.000190432, 0.353596, -0.000401899)
                rotation: Qt.quaternion(0.557188, -0.435386, 0.435364, 0.557171)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(-0.00851588, -0.0207819, 0)
                    rotation: Qt.quaternion(0.502184, -0.497807, -0.497827, -0.502163)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-1.19209e-07, 9.68575e-08, 0.0635338)
                        rotation: Qt.quaternion(0.501406, -0.0250187, 0.00905371, -0.864803)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.185077, 0, -7.45058e-09)
                            rotation: Qt.quaternion(0.92145, -1.26339e-10, 6.11956e-10, -0.388497)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.134114, -1.49012e-08, 0)
                                rotation: Qt.quaternion(0.122681, 0.992131, 0.008451, -0.0235408)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.0870136, 0.0667565, 0)
                                    rotation: Qt.quaternion(0.691527, 3.36691e-10, -5.38705e-09, 0.722351)
                                }
                                Node {
                                    id: bone13
                                    objectName: "Bone13"
                                    position: Qt.vector3d(0.062621, -0.0146158, 0.0361013)
                                    rotation: Qt.quaternion(0.0277475, -0.706562, -0.027747, 0.706562)
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(8.9407e-08, -6.70552e-08, -0.0635338)
                        rotation: Qt.quaternion(-0.0288143, 0.00937628, -0.00052542, 0.999541)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.185077, 2.23517e-08, 0)
                            rotation: Qt.quaternion(0.926154, -1.25698e-10, -2.19971e-10, -0.377145)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.134114, 0, 0)
                                rotation: Qt.quaternion(-0.0850833, 0.888593, 0.446626, -0.0607355)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bone19
                                    objectName: "Bone19"
                                    position: Qt.vector3d(0.062621, -0.0147086, -0.0418518)
                                    rotation: Qt.quaternion(-0.0277467, -0.706562, 0.0277463, 0.706562)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                                Node {
                                    id: bone16
                                    objectName: "Bone16"
                                    position: Qt.vector3d(0.0628003, -0.00742185, 0.0528862)
                                    rotation: Qt.quaternion(-0.0277467, -0.706562, 0.0277463, 0.706562)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0341651, -0.00970599, 0.000273503)
                        rotation: Qt.quaternion(0.925078, 0.0955995, -0.0423434, 0.3651)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0615089, -4.76837e-05, -3.72529e-09)
                            rotation: Qt.quaternion(0.988374, 7.91513e-08, -4.89984e-07, 0.152042)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0618177, -6.27637e-05, 0)
                                rotation: Qt.quaternion(0.986263, 0.00859498, -0.00144289, 0.164952)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0803538, -6.6489e-05, -3.72529e-09)
                                    rotation: Qt.quaternion(0.967851, -0.0253214, 0.00656653, 0.25016)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0904187, -2.3067e-05, 7.45058e-09)
                                        rotation: Qt.quaternion(0.994927, -0.00215327, -0.021693, -0.0982054)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-0.0798384, 0.0138546, 0.0387692)
                                            rotation: Qt.quaternion(-0.0770801, 0.646582, 0.0602435, 0.756545)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0835607, -2.98023e-08, 1.49012e-08)
                                                rotation: Qt.quaternion(0.793153, -0.348176, 0.421151, -0.268913)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.223142, -4.47035e-08, 1.49012e-08)
                                                    rotation: Qt.quaternion(-0.457639, 1.04744e-09, -3.40419e-09, 0.889138)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.134664, 0, 1.49012e-08)
                                                        rotation: Qt.quaternion(0.941628, -0.300954, -0.0176995, -0.149836)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0664541, -0.00843862, -0.0111931)
                                                            rotation: Qt.quaternion(0.983889, -0.0116026, 0.06875, -0.164625)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0353061, -5.96046e-08, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.984057, -7.57129e-09, -1.89282e-09, -0.177853)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.0353061, 0, 0)
                                                                    rotation: Qt.quaternion(0.9154, 1.18272e-08, 0, 0.402545)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0669009, -0.00762454, 0.0104743)
                                                            rotation: Qt.quaternion(0.980705, 0.0153893, -0.0901553, -0.172778)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.036083, 0, 2.42144e-08)
                                                                rotation: Qt.quaternion(0.984057, 1.32498e-08, 1.70354e-08, -0.177853)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.036083, 0, 2.79397e-08)
                                                                    rotation: Qt.quaternion(0.9154, -1.78044e-09, 0, 0.402545)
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
                                            position: Qt.vector3d(-0.080543, 0.0146037, -0.0275275)
                                            rotation: Qt.quaternion(0.0561033, 0.789681, 0.0801921, -0.605661)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0835607, 8.9407e-08, -7.45058e-09)
                                                rotation: Qt.quaternion(0.57708, 0.651865, -0.314973, -0.377946)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.223142, -7.45058e-09, 2.98023e-08)
                                                    rotation: Qt.quaternion(0.792079, 5.29108e-09, -2.11643e-08, -0.610419)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.134664, -7.45058e-09, 0)
                                                        rotation: Qt.quaternion(0.813383, 0.489316, 0.0488879, 0.310785)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.0663559, -0.00843579, 0.011106)
                                                            rotation: Qt.quaternion(0.977525, 0.0179199, -0.0896894, -0.189947)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                                position: Qt.vector3d(0.0353062, -2.98023e-08, 1.11759e-08)
                                                                rotation: Qt.quaternion(0.998394, 8.39538e-09, 3.73128e-09, 0.056649)
                                                                Node {
                                                                    id: bip01_R_Finger02
                                                                    objectName: "Bip01 R Finger02"
                                                                    position: Qt.vector3d(0.0353061, 5.96046e-08, -2.98023e-08)
                                                                    rotation: Qt.quaternion(0.983269, -4.73585e-10, 7.10377e-09, 0.182161)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger1
                                                            objectName: "Bip01 R Finger1"
                                                            position: Qt.vector3d(0.0668101, -0.00762755, -0.0105466)
                                                            rotation: Qt.quaternion(0.995201, 0.00367851, 0.0913876, 0.0347759)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0360831, 0, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.998394, -7.46257e-09, -3.73128e-09, 0.0566511)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.036083, 0, 0)
                                                                    rotation: Qt.quaternion(0.925617, -8.04931e-09, 2.01233e-09, 0.378461)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_Neck1
                                            objectName: "Bip01 Neck1"
                                            position: Qt.vector3d(0.0340809, -2.19345e-05, 7.45058e-09)
                                            rotation: Qt.quaternion(0.991619, 0.0022196, -0.0173023, 0.128017)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_Head
                                                objectName: "Bip01 Head"
                                                position: Qt.vector3d(0.0284866, -5.96046e-08, 7.45058e-09)
                                                rotation: Qt.quaternion(0.988783, 0.0723592, 0.129891, -0.0141933)
                                                scale: Qt.vector3d(1, 1, 1)
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: dummy04
                                    objectName: "Dummy04"
                                    position: Qt.vector3d(0.0506799, 0.0723552, 0.000223231)
                                    rotation: Qt.quaternion(-0.254476, 3.81358e-07, -1.45417e-06, 0.967079)
                                    Node {
                                        id: bone05
                                        objectName: "Bone05"
                                        position: Qt.vector3d(-0.00604384, -0.0295799, -5.58794e-09)
                                        rotation: Qt.quaternion(0.967934, 0.107302, -0.201538, 0.104749)
                                        Node {
                                            id: bone06
                                            objectName: "Bone06"
                                            position: Qt.vector3d(0.00107996, -0.0658574, 0)
                                            rotation: Qt.quaternion(0.992555, 6.56816e-09, -3.75323e-09, 0.121798)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone07
                                                objectName: "Bone07"
                                                position: Qt.vector3d(-0.0308098, -0.0545227, 0)
                                                rotation: Qt.quaternion(0.995401, 3.7425e-09, -1.30988e-08, 0.0957969)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone08
                                                    objectName: "Bone08"
                                                    position: Qt.vector3d(-0.0304878, -0.0227024, 0)
                                                    rotation: Qt.quaternion(1, 4.44089e-16, -3.72529e-09, 8.88178e-16)
                                                    Node {
                                                        id: bone09
                                                        objectName: "Bone09"
                                                        position: Qt.vector3d(-0.0189081, -0.00908391, 1.49012e-08)
                                                        rotation: Qt.quaternion(1, 4.44089e-16, -3.72529e-09, 8.88178e-16)
                                                        Node {
                                                            id: bone22
                                                            objectName: "Bone22"
                                                            position: Qt.vector3d(-0.00454461, -0.00402743, -0.0176482)
                                                            rotation: Qt.quaternion(0.707107, -5.26836e-09, -0.707107, 1.31709e-08)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone23
                                                                objectName: "Bone23"
                                                                position: Qt.vector3d(-0.0092899, -0.0245618, 0.0226805)
                                                                rotation: Qt.quaternion(1, -7.45058e-09, 1.49012e-08, 5.58794e-09)
                                                            }
                                                        }
                                                        Node {
                                                            id: bone26
                                                            objectName: "Bone26"
                                                            position: Qt.vector3d(-0.00447595, -0.00389069, 0.0148664)
                                                            rotation: Qt.quaternion(0.707107, -5.26836e-09, -0.707107, 1.31709e-08)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone27
                                                                objectName: "Bone27"
                                                                position: Qt.vector3d(0.0113221, -0.0245543, 0.0229045)
                                                                rotation: Qt.quaternion(1, -7.45058e-09, 1.49012e-08, 5.58794e-09)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: bone30
                                                        objectName: "Bone30"
                                                        position: Qt.vector3d(0.0042446, -0.0119106, -0.00110059)
                                                        rotation: Qt.quaternion(0.707107, -5.26836e-09, -0.707107, 1.31709e-08)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bone31
                                                            objectName: "Bone31"
                                                            position: Qt.vector3d(-0.000870943, -0.0291787, -0.00217382)
                                                            rotation: Qt.quaternion(1, -7.45058e-09, 1.49012e-08, 5.58794e-09)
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
        id: idle1_timeline
        objectName: "idle1"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2134
        currentFrame: 0
        KeyframeGroup {
            target: bone31
            property: "position"
            keyframeSource: "animations/bone31_position_0.qad"
        }
        KeyframeGroup {
            target: bone31
            property: "rotation"
            keyframeSource: "animations/bone31_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone30
            property: "position"
            keyframeSource: "animations/bone30_position_0.qad"
        }
        KeyframeGroup {
            target: bone30
            property: "rotation"
            keyframeSource: "animations/bone30_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone27
            property: "position"
            keyframeSource: "animations/bone27_position_0.qad"
        }
        KeyframeGroup {
            target: bone27
            property: "rotation"
            keyframeSource: "animations/bone27_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone26
            property: "position"
            keyframeSource: "animations/bone26_position_0.qad"
        }
        KeyframeGroup {
            target: bone26
            property: "rotation"
            keyframeSource: "animations/bone26_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone23
            property: "position"
            keyframeSource: "animations/bone23_position_0.qad"
        }
        KeyframeGroup {
            target: bone23
            property: "rotation"
            keyframeSource: "animations/bone23_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone22
            property: "position"
            keyframeSource: "animations/bone22_position_0.qad"
        }
        KeyframeGroup {
            target: bone22
            property: "rotation"
            keyframeSource: "animations/bone22_rotation_0.qad"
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
            target: bone06
            property: "position"
            keyframeSource: "animations/bone06_position_0.qad"
        }
        KeyframeGroup {
            target: bone06
            property: "rotation"
            keyframeSource: "animations/bone06_rotation_0.qad"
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
            target: dummy04
            property: "position"
            keyframeSource: "animations/dummy04_position_0.qad"
        }
        KeyframeGroup {
            target: dummy04
            property: "rotation"
            keyframeSource: "animations/dummy04_rotation_0.qad"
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
            target: bip01_Neck1
            property: "position"
            keyframeSource: "animations/bip01_Neck1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Neck1
            property: "rotation"
            keyframeSource: "animations/bip01_Neck1_rotation_0.qad"
        }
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
            target: bone13
            property: "position"
            keyframeSource: "animations/bone13_position_0.qad"
        }
        KeyframeGroup {
            target: bone13
            property: "rotation"
            keyframeSource: "animations/bone13_rotation_0.qad"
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
            target: bip01_R_Arm1
            property: "position"
            keyframeSource: "animations/bip01_R_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Arm1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Arm1_rotation_0.qad"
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
