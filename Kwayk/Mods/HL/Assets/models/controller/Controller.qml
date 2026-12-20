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
    readonly property alias head: bip01_Head
    readonly property alias leftHand: bip01_L_Hand
    readonly property alias rightHand: bip01_R_Hand

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_Back_1_png_texture
        objectName: "images/Back_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Back_1.png"
    }
    Texture {
        id: images_C_In_Mouth1_png_texture
        objectName: "images/C_In-Mouth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_In-Mouth1.png"
    }
    Texture {
        id: images_C_Lid_Fnt1_png_texture
        objectName: "images/C_Lid-Fnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Lid-Fnt1.png"
    }
    Texture {
        id: images_Head_face1_png_texture
        objectName: "images/Head-face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Head-face1.png"
    }
    Texture {
        id: images_C_Arm_Fnt2_png_texture
        objectName: "images/C_Arm-Fnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Arm-Fnt2.png"
    }
    Texture {
        id: images_Teeth_1_png_texture
        objectName: "images/Teeth_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Teeth_1.png"
    }
    Texture {
        id: images_C_Palm1_png_texture
        objectName: "images/C_Palm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Palm1.png"
    }
    Texture {
        id: images_C_Arm_Fnt1_png_texture
        objectName: "images/C_Arm-Fnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Arm-Fnt1.png"
    }
    Texture {
        id: images_C_Cheek1_png_texture
        objectName: "images/C_Cheek1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Cheek1.png"
    }
    Texture {
        id: images_C_Finger1_png_texture
        objectName: "images/C_Finger1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Finger1.png"
    }
    Texture {
        id: images_C_Spare1_png_texture
        objectName: "images/C_Spare1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Spare1.png"
    }
    Texture {
        id: images_C_Head_Lip1_png_texture
        objectName: "images/C_Head-Lip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Head-Lip1.png"
    }
    Texture {
        id: images_Chrome_1_png_texture
        objectName: "images/Chrome_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Chrome_1.png"
    }
    Texture {
        id: images_Foot_Btm1_png_texture
        objectName: "images/Foot_Btm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Foot_Btm1.png"
    }
    Texture {
        id: images_Legs_1_png_texture
        objectName: "images/Legs_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Legs_1.png"
    }
    Texture {
        id: images_Spine_1_png_texture
        objectName: "images/Spine_1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Spine_1.png"
    }
    Texture {
        id: images_Chest_Frnt1_png_texture
        objectName: "images/Chest_Frnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Chest_Frnt1.png"
    }
    Texture {
        id: images_C_InHead_Base1_png_texture
        objectName: "images/C_InHead_Base1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_InHead_Base1.png"
    }
    Texture {
        id: images_C_Small_Arm1_png_texture
        objectName: "images/C_Small-Arm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Small-Arm1.png"
    }
    Texture {
        id: images_Head_Sde1_png_texture
        objectName: "images/Head_Sde1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Head_Sde1.png"
    }
    Texture {
        id: images_Prong1_png_texture
        objectName: "images/Prong1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Prong1.png"
    }
    Texture {
        id: images_Head_Sde2_png_texture
        objectName: "images/Head_Sde2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Head_Sde2.png"
    }
    Texture {
        id: images_C_Head_Lip2_png_texture
        objectName: "images/C_Head-Lip2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_Head-Lip2.png"
    }
    StudioMaterial {
        id: c_Head_Lip1_material
        objectName: "C_Head-Lip1"
        colorMap: images_C_Head_Lip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_InHead_Base1_material
        objectName: "C_InHead_Base1"
        colorMap: images_C_InHead_Base1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_Cheek1_material
        objectName: "C_Cheek1"
        colorMap: images_C_Cheek1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: prong1_material
        objectName: "Prong1"
        colorMap: images_Prong1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_Head_Lip2_material
        objectName: "C_Head-Lip2"
        colorMap: images_C_Head_Lip2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: teeth_1_material
        objectName: "Teeth_1"
        colorMap: images_Teeth_1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: back_1_material
        objectName: "Back_1"
        colorMap: images_Back_1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_Pelvis,
            bip01_Spine,
            bip01_Spine1,
            bip01_L_Arm,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_Head,
            bip01_Spine2,
            bone25,
            bone26,
            bone27,
            bone28,
            bone29,
            bone30,
            bone33,
            bone34,
            bone37,
            bone38,
            bone39,
            bone13,
            bone14,
            bone15,
            bone16,
            bone07,
            bone08,
            bone09,
            bone10,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_L_Toe0,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_R_Foot,
            bip01_R_Toe0,
            bip01_L_Hand,
            bip01_L_Finger0,
            bip01_L_Finger1,
            bip01_L_Finger11,
            bip01_L_Finger12,
            bip01_R_Hand,
            bip01_R_Finger0,
            bip01_R_Finger1,
            bip01_R_Finger11,
            bip01_R_Finger12,
            bip01_R_Finger01,
            bip01_R_Finger02,
            bone49,
            bone50,
            bone44,
            bip01_L_Finger01,
            bip01_L_Finger02,
            bone43,
            bone22,
            bone23,
            bone19,
            bone20,
            bone01,
            bone02,
            bone03,
            bone04
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.493788, 1, -2.98023e-07, -2.47359e-06, 0.00215949, -2.44379e-06, 3.73035e-13, -1, 0.00281712, 0, 0, 0, 1),
            Qt.matrix4x4(0.174346, 0.984685, -1.43126e-06, -0.521788, 0.984685, -0.174346, 2.56429e-06, 0.0946183, 2.30529e-06, -1.85641e-06, -1, 0.00281807, 0, 0, 0, 1),
            Qt.matrix4x4(0.0269601, 0.999637, -7.94391e-07, -0.578487, 0.999637, -0.02696, 1.32471e-06, 0.00931112, 1.33261e-06, -8.29816e-07, -1, 0.00281748, 0, 0, 0, 1),
            Qt.matrix4x4(-0.223033, -0.0902767, -0.970622, 0.036441, -0.964087, -0.126859, 0.23333, 0.0962564, -0.144197, 0.987804, -0.0587407, -0.686616, 0, 0, 0, 1),
            Qt.matrix4x4(0.0334222, -0.759656, -0.649466, 0.459847, -0.629103, 0.488951, -0.604282, -0.403226, 0.776603, 0.428777, -0.46156, -0.328434, 0, 0, 0, 1),
            Qt.matrix4x4(0.629867, -0.542924, 0.555428, 0.425683, -0.0124374, -0.722069, -0.691709, 0.293156, 0.776603, 0.428777, -0.46156, -0.328434, 0, 0, 0, 1),
            Qt.matrix4x4(-0.22303, -0.0902749, 0.970622, 0.0309714, -0.964087, -0.126859, -0.233327, 0.097571, 0.144196, -0.987804, -0.0587398, 0.686947, 0, 0, 0, 1),
            Qt.matrix4x4(0.0404254, -0.77008, 0.636664, 0.464759, -0.623637, 0.478391, 0.618238, -0.400723, -0.780668, -0.42204, -0.460912, 0.326282, 0, 0, 0, 1),
            Qt.matrix4x4(0.624376, -0.558209, -0.546404, 0.433612, -0.0266807, -0.714342, 0.699288, 0.2834, -0.780668, -0.42204, -0.460912, 0.326282, 0, 0, 0, 1),
            Qt.matrix4x4(0.655784, 0.754948, -1.88883e-06, -0.531392, 0.754948, -0.655784, 2.24847e-06, 0.45263, 4.88612e-07, -2.90048e-06, -1, 0.00281892, 0, 0, 0, 1),
            Qt.matrix4x4(-0.12967, 0.991557, -9.91746e-07, -0.640079, 0.991557, 0.129671, 1.18421e-06, -0.0918613, 1.33261e-06, -8.29816e-07, -1, 0.00281748, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.0656999, 6.40751e-07, 1, -8.29816e-07, -0.616414, -6.67391e-07, -8.29815e-07, -1, 0.00179328, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.160526, 6.40751e-07, 1, -8.29816e-07, -0.586413, -6.67391e-07, -8.29815e-07, -1, 0.00179328, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.229636, 6.40751e-07, 1, -8.29816e-07, -0.602485, -6.67391e-07, -8.29815e-07, -1, 0.00179328, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.26178, 6.40751e-07, 1, -8.29816e-07, -0.619629, -6.67391e-07, -8.29815e-07, -1, -0.00492959, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.286424, 6.40751e-07, 1, -8.29816e-07, -0.629808, -6.67391e-07, -8.29815e-07, -1, -0.0147182, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.306782, 6.40751e-07, 1, -8.29816e-07, -0.618557, -6.67391e-07, -8.29815e-07, -1, -0.0252689, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.240886, 6.40751e-07, 1, -8.29816e-07, -0.597128, -6.67391e-07, -8.29815e-07, -1, 0.0017937, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.248922, 6.40751e-07, 1, -8.29816e-07, -0.571948, -6.67391e-07, -8.29815e-07, -1, 0.0017937, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.261228, 6.40751e-07, 1, -8.29816e-07, -0.619958, -6.67391e-07, -8.29815e-07, -1, 0.00793227, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.285337, 6.40751e-07, 1, -8.29816e-07, -0.630137, -6.67391e-07, -8.29815e-07, -1, 0.0165526, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.30998, 6.40751e-07, 1, -8.29816e-07, -0.616744, -6.67391e-07, -8.29815e-07, -1, 0.0297722, 0, 0, 0, 1),
            Qt.matrix4x4(0.600917, 4.29225e-07, 0.799311, 0.128914, 9.02878e-07, 1, -1.28588e-06, -0.827297, -0.799311, 1.47852e-06, 0.600917, 0.0160287, 0, 0, 0, 1),
            Qt.matrix4x4(0.600917, 4.29225e-07, 0.799311, 0.113891, 9.02878e-07, 1, -1.28588e-06, -0.908379, -0.799311, 1.47852e-06, 0.600917, 0.015192, 0, 0, 0, 1),
            Qt.matrix4x4(0.600917, 4.29225e-07, 0.799311, 0.0605245, 9.02878e-07, 1, -1.28588e-06, -0.978924, -0.799311, 1.47852e-06, 0.600917, 0.0135756, 0, 0, 0, 1),
            Qt.matrix4x4(0.600917, 4.29225e-07, 0.799311, 0.0335544, 9.02878e-07, 1, -1.28588e-06, -0.989287, -0.799311, 1.47852e-06, 0.600917, 0.0145412, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616651, 1.16543e-06, 0.787237, -0.143663, 7.57478e-08, 1, -1.39893e-06, -0.830058, -0.787237, -7.99322e-07, -0.616651, 0.0314828, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616651, 1.16543e-06, 0.787237, -0.130866, 7.57478e-08, 1, -1.39893e-06, -0.914514, -0.787237, -7.99322e-07, -0.616651, 0.0314828, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616651, 1.16543e-06, 0.787237, -0.0820891, 7.57478e-08, 1, -1.39893e-06, -0.976252, -0.787237, -7.99322e-07, -0.616651, 0.03157, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616651, 1.16543e-06, 0.787237, -0.0449264, 7.57478e-08, 1, -1.39893e-06, -0.991531, -0.787237, -7.99322e-07, -0.616651, 0.0316851, 0, 0, 0, 1),
            Qt.matrix4x4(0.0480403, -0.811834, -0.581908, 0.386172, 0.217216, 0.577129, -0.787235, -0.30454, 0.974941, -0.0885805, 0.204068, 0.0510373, 0, 0, 0, 1),
            Qt.matrix4x4(-0.205883, -0.706777, 0.676815, 0.347147, 0.0842784, -0.701869, -0.707303, 0.22082, 0.974941, -0.0885805, 0.204068, 0.0510373, 0, 0, 0, 1),
            Qt.matrix4x4(0.00545476, -0.0269736, 0.999621, 0.0439763, -0.0493425, -0.998425, -0.026672, 0.345659, 0.998767, -0.0491782, -0.00677744, 0.0303741, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0488421, -0.997876, 0.0430872, 0.30259, -0.00888168, -0.0427029, -0.999048, 0.014101, 0.998767, -0.0491782, -0.00677744, 0.0303801, 0, 0, 0, 1),
            Qt.matrix4x4(0.0486779, -0.800595, 0.597226, 0.376869, 0.218521, 0.591985, 0.775759, -0.315952, -0.974618, 0.0927442, 0.203764, -0.0542329, 0, 0, 0, 1),
            Qt.matrix4x4(-0.206747, -0.722024, -0.660255, 0.357577, 0.0858873, -0.685624, 0.722872, 0.208402, -0.974617, 0.0927442, 0.203764, -0.0542329, 0, 0, 0, 1),
            Qt.matrix4x4(0.0054528, -0.0269758, -0.999622, 0.052623, -0.0493424, -0.998426, 0.0266745, 0.345429, -0.998767, 0.0491783, -0.00677494, -0.0303156, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0488421, -0.997877, -0.0430847, 0.303058, -0.00887971, -0.0427007, 0.999049, 0.00325978, -0.998767, 0.0491783, -0.00677494, -0.0303031, 0, 0, 0, 1),
            Qt.matrix4x4(0.348457, -0.930574, 0.112293, 0.430147, 0.014374, 0.125093, 0.992041, 0.0252192, -0.937214, -0.34407, 0.0569656, 0.26728, 0, 0, 0, 1),
            Qt.matrix4x4(0.55043, -0.827115, 0.11361, 0.296833, 0.00482199, 0.139226, 0.990249, 0.0242642, -0.834867, -0.544515, 0.0806227, 0.352341, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0853229, -0.948624, 0.304683, 0.441277, 0.0218084, 0.303947, 0.952439, -0.0460064, -0.996114, 0.0879096, -0.00524568, 0.0736109, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0568196, -0.596037, 0.800944, 0.304149, 0.067284, 0.79813, 0.598716, -0.273302, -0.996114, 0.0879096, -0.00524569, 0.073611, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0501126, -0.516837, 0.854616, 0.244219, 0.0724178, 0.851558, 0.519234, -0.298068, -0.996114, 0.0879096, -0.00524569, 0.073611, 0, 0, 0, 1),
            Qt.matrix4x4(0.335477, -0.933511, -0.126537, 0.431024, 0.0132298, 0.138976, -0.990207, 0.0243534, 0.941955, 0.330518, 0.0589736, -0.260278, 0, 0, 0, 1),
            Qt.matrix4x4(0.560528, -0.821132, -0.107477, 0.290906, 0.0142759, 0.139343, -0.990141, 0.0310332, 0.828012, 0.553467, 0.0898281, -0.354366, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0729957, -0.945284, -0.317977, 0.438418, 0.0232043, 0.317132, -0.948097, -0.0477542, 0.997062, -0.0765853, -0.00121458, -0.0782673, 0, 0, 0, 1),
            Qt.matrix4x4(-0.049624, -0.63381, -0.771895, 0.316907, 0.0583461, 0.769687, -0.635749, -0.254202, 0.997062, -0.0765853, -0.00121457, -0.0782674, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0480804, -0.613455, -0.788264, 0.285536, 0.0596245, 0.786007, -0.615335, -0.261762, 0.997062, -0.0765853, -0.00121457, -0.0782674, 0, 0, 0, 1),
            Qt.matrix4x4(0.284496, -0.276645, -0.917894, 0.147906, -0.483174, 0.785583, -0.386524, -0.202541, 0.828012, 0.553467, 0.0898281, -0.354367, 0, 0, 0, 1),
            Qt.matrix4x4(-0.126018, 0.339796, -0.932018, -0.0603362, -0.546365, 0.760403, 0.351103, -0.221907, 0.828012, 0.553467, 0.0898281, -0.354367, 0, 0, 0, 1),
            Qt.matrix4x4(1.45286e-07, -1.28336e-06, -1, 0.0766071, 2.68221e-07, 1, -1.03749e-06, -0.48285, 1, -8.94067e-08, 1.52737e-07, -0.115317, 0, 0, 0, 1),
            Qt.matrix4x4(1.45286e-07, -1.28336e-06, -1, 0.0497176, 2.68221e-07, 1, -1.03749e-06, -0.495066, 1, -8.94067e-08, 1.52737e-07, -0.124768, 0, 0, 0, 1),
            Qt.matrix4x4(1.51561e-06, -3.57532e-07, -1, -0.0395554, 0.580447, 0.814297, 4.9372e-07, -0.47552, 0.814298, -0.580447, 1.52376e-06, 0.186005, 0, 0, 0, 1),
            Qt.matrix4x4(0.339108, -0.393404, 0.85454, 0.174447, -0.433592, 0.740767, 0.51309, -0.187291, -0.834867, -0.544515, 0.0806228, 0.352341, 0, 0, 0, 1),
            Qt.matrix4x4(-0.109237, 0.307446, 0.945274, -0.0543523, -0.539503, 0.780372, -0.316158, -0.224655, -0.834867, -0.544515, 0.0806228, 0.352341, 0, 0, 0, 1),
            Qt.matrix4x4(1.51561e-06, -3.57532e-07, -1, -0.0660214, 0.580447, 0.814297, 4.9372e-07, -0.460042, 0.814298, -0.580447, 1.52376e-06, 0.186338, 0, 0, 0, 1),
            Qt.matrix4x4(-0.917143, 4.49138e-07, -0.398558, 0.0256111, 9.47413e-07, 1, -1.04276e-06, -0.694992, 0.398558, -1.35927e-06, -0.917143, -0.0308275, 0, 0, 0, 1),
            Qt.matrix4x4(-0.917143, 4.49138e-07, -0.398558, 0.0547207, 9.47413e-07, 1, -1.04276e-06, -0.673011, 0.398558, -1.35927e-06, -0.917143, -0.032576, 0, 0, 0, 1),
            Qt.matrix4x4(-0.802122, -0.0473145, 0.595282, 0.0426022, -0.0192528, 0.998387, 0.0534117, -0.694586, -0.596849, 0.0313817, -0.80174, 0.0252349, 0, 0, 0, 1),
            Qt.matrix4x4(-0.802122, -0.0473145, 0.595282, 0.0797256, -0.0192528, 0.998387, 0.0534117, -0.660791, -0.596849, 0.0313817, -0.80174, 0.0197785, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45057e-07, 5.41187e-07, 0.187198, 7.74862e-07, 1, -9.00484e-07, -0.829567, -5.11386e-07, -9.00484e-07, -1, 0.0112907, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45057e-07, 5.41187e-07, 0.177927, 7.74862e-07, 1, -9.00484e-07, -0.917174, -5.11386e-07, -9.00484e-07, -1, 0.0112907, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45057e-07, 5.41187e-07, 0.118131, 7.74862e-07, 1, -9.00484e-07, -0.980215, -5.11386e-07, -9.00484e-07, -1, 0.0112907, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45057e-07, 5.41187e-07, 0.0791947, 7.74862e-07, 1, -9.00484e-07, -0.995048, -5.11386e-07, -9.00484e-07, -1, 0.0112907, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: c_Lid_Fnt1_material
        objectName: "C_Lid-Fnt1"
        colorMap: images_C_Lid_Fnt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_In_Mouth1_material
        objectName: "C_In-Mouth1"
        colorMap: images_C_In_Mouth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: head_face1_material
        objectName: "Head-face1"
        colorMap: images_Head_face1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_Arm_Fnt2_material
        objectName: "C_Arm-Fnt2"
        colorMap: images_C_Arm_Fnt2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_Palm1_material
        objectName: "C_Palm1"
        colorMap: images_C_Palm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_Arm_Fnt1_material
        objectName: "C_Arm-Fnt1"
        colorMap: images_C_Arm_Fnt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_Finger1_material
        objectName: "C_Finger1"
        colorMap: images_C_Finger1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_Spare1_material
        objectName: "C_Spare1"
        colorMap: images_C_Spare1_png_texture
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
        id: foot_Btm1_material
        objectName: "Foot_Btm1"
        colorMap: images_Foot_Btm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: legs_1_material
        objectName: "Legs_1"
        colorMap: images_Legs_1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: head_Sde2_material
        objectName: "Head_Sde2"
        colorMap: images_Head_Sde2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: head_Sde1_material
        objectName: "Head_Sde1"
        colorMap: images_Head_Sde1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_Small_Arm1_material
        objectName: "C_Small-Arm1"
        colorMap: images_C_Small_Arm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chest_Frnt1_material
        objectName: "Chest_Frnt1"
        colorMap: images_Chest_Frnt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: spine_1_material
        objectName: "Spine_1"
        colorMap: images_Spine_1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: controller
        objectName: "controller"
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
                    back_1_material,
                    spine_1_material,
                    chest_Frnt1_material,
                    c_Small_Arm1_material,
                    head_Sde1_material,
                    head_Sde2_material,
                    legs_1_material,
                    foot_Btm1_material,
                    chrome_1_material,
                    c_Spare1_material,
                    c_Finger1_material,
                    c_Arm_Fnt1_material,
                    c_Palm1_material,
                    c_Arm_Fnt2_material,
                    head_face1_material,
                    c_In_Mouth1_material,
                    c_Lid_Fnt1_material,
                    teeth_1_material,
                    c_Cheek1_material,
                    c_Head_Lip1_material,
                    c_Head_Lip2_material,
                    prong1_material,
                    c_InHead_Base1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.00280175, 0.137331, 0.0136378)
                rotation: Qt.quaternion(-0.42068, 0.568387, -0.568355, -0.420638)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(0.0119926, 0, -1.49012e-08)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-4.47035e-08, 5.96046e-08, 0.0282602)
                        rotation: Qt.quaternion(-0.202939, 0.105181, 0.888199, 0.398568)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.109536, 3.72529e-09, 0)
                            rotation: Qt.quaternion(0.843888, -2.42794e-08, 0, -0.53652)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.0807434, 1.67638e-08, -7.45058e-09)
                                rotation: Qt.quaternion(0.844677, -0.0344719, -0.345196, -0.407643)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.0369463, 0.0428227, -6.00517e-06)
                                    rotation: Qt.quaternion(0.731341, -6.36722e-10, -2.38771e-10, 0.682012)
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(2.98023e-08, -1.86265e-08, -0.0282602)
                        rotation: Qt.quaternion(0.188986, 0.0997261, 0.888924, -0.405158)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.109536, -3.72529e-09, 7.45058e-09)
                            rotation: Qt.quaternion(0.83404, -1.45163e-08, -4.46656e-09, -0.551704)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.0807434, -3.72529e-09, 0)
                                rotation: Qt.quaternion(0.859449, 0.0333531, 0.340792, -0.379599)
                                Node {
                                    id: bip01_R_Toe0
                                    objectName: "Bip01 R Toe0"
                                    position: Qt.vector3d(0.0347455, 0.0428814, -1.24425e-05)
                                    rotation: Qt.quaternion(0.731341, 0, 1.05855e-08, 0.682011)
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0365048, -3.83891e-05, 5.00586e-08)
                        rotation: Qt.quaternion(0.999647, -2.48584e-06, -5.66236e-07, 0.0265651)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0489763, -5.36144e-05, 0)
                            rotation: Qt.quaternion(0.994974, 5.47558e-07, 4.47419e-07, -0.100136)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0680823, -3.73963e-05, 2.32831e-10)
                                rotation: Qt.quaternion(0.994974, 1.82818e-12, -2.28522e-13, -0.100134)
                                Node {
                                    id: bip01_Neck
                                    objectName: "Bip01 Neck"
                                    position: Qt.vector3d(0.0475618, -2.86475e-06, 0)
                                    rotation: Qt.quaternion(0.882163, 2.98614e-08, -1.11763e-06, 0.470944)
                                    Node {
                                        id: bip01_L_Arm
                                        objectName: "Bip01 L Arm"
                                        position: Qt.vector3d(4.47035e-08, 5.02169e-06, 0.0302384)
                                        rotation: Qt.quaternion(0.314478, 0.476749, -0.361838, 0.736809)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bip01_L_Arm1
                                            objectName: "Bip01 L Arm1"
                                            position: Qt.vector3d(0.0712723, 0, 2.98023e-08)
                                            rotation: Qt.quaternion(0.76497, 0.589996, 0.224753, -0.127322)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm2
                                                objectName: "Bip01 L Arm2"
                                                position: Qt.vector3d(0.136497, 1.49012e-08, -3.72529e-08)
                                                rotation: Qt.quaternion(0.732378, 1.52597e-08, 5.08657e-09, -0.680898)
                                                Node {
                                                    id: bip01_L_Hand
                                                    objectName: "Bip01 L Hand"
                                                    position: Qt.vector3d(0.174105, -2.42144e-08, -1.49012e-08)
                                                    rotation: Qt.quaternion(-0.164855, 0.930787, 0.290635, -0.148289)
                                                    Node {
                                                        id: bip01_L_Finger0
                                                        objectName: "Bip01 L Finger0"
                                                        position: Qt.vector3d(0.062138, -0.0040853, -0.00940355)
                                                        rotation: Qt.quaternion(0.993541, 0.00103706, 0.113147, 0.0085134)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger01
                                                            objectName: "Bip01 L Finger01"
                                                            position: Qt.vector3d(0.0420371, 0, 4.47035e-08)
                                                            rotation: Qt.quaternion(0.896976, -5.19146e-09, -4.15317e-09, 0.44208)
                                                            Node {
                                                                id: bip01_L_Finger02
                                                                objectName: "Bip01 L Finger02"
                                                                position: Qt.vector3d(0.0389991, 2.23517e-08, -2.98023e-08)
                                                                rotation: Qt.quaternion(0.908235, -8.20336e-09, -1.79449e-09, 0.418461)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: bip01_L_Finger1
                                                        objectName: "Bip01 L Finger1"
                                                        position: Qt.vector3d(0.0624977, -0.00939398, 0.0105762)
                                                        rotation: Qt.quaternion(0.971271, -0.0160194, -0.219613, 0.090258)
                                                        Node {
                                                            id: bip01_L_Finger11
                                                            objectName: "Bip01 L Finger11"
                                                            position: Qt.vector3d(0.034972, 1.49012e-08, -7.45058e-09)
                                                            rotation: Qt.quaternion(0.952444, 5.86695e-09, 7.8226e-09, 0.304715)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger12
                                                                objectName: "Bip01 L Finger12"
                                                                position: Qt.vector3d(0.0324992, 7.45058e-09, 3.72529e-09)
                                                                rotation: Qt.quaternion(0.99885, -7.45916e-09, 7.45916e-09, 0.0479541)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: bone42
                                                        objectName: "Bone42"
                                                        position: Qt.vector3d(0.0144692, 0.00925912, -0.00810058)
                                                        rotation: Qt.quaternion(0.329567, -0.578999, 0.668198, -0.331145)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bone43
                                                            objectName: "Bone43"
                                                            position: Qt.vector3d(-0.0121766, 0.0039279, 1.21072e-08)
                                                            rotation: Qt.quaternion(1, 0, -1.36424e-12, 1.0842e-19)
                                                            Node {
                                                                id: bone44
                                                                objectName: "Bone44"
                                                                position: Qt.vector3d(-0.026466, 0.015478, 0.000333182)
                                                                rotation: Qt.quaternion(1, 0, -1.36424e-12, 1.0842e-19)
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
                                        position: Qt.vector3d(4.47035e-08, 5.23031e-06, -0.0302384)
                                        rotation: Qt.quaternion(0.322285, -0.460584, 0.354885, 0.747029)
                                        Node {
                                            id: bip01_R_Arm1
                                            objectName: "Bip01 R Arm1"
                                            position: Qt.vector3d(0.0712723, -7.45058e-09, 0)
                                            rotation: Qt.quaternion(0.766313, -0.593494, -0.214643, -0.120243)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_R_Arm2
                                                objectName: "Bip01 R Arm2"
                                                position: Qt.vector3d(0.136497, 0, -7.45058e-09)
                                                rotation: Qt.quaternion(0.744053, 1.00135e-08, 0, -0.66812)
                                                Node {
                                                    id: bip01_R_Hand
                                                    objectName: "Bip01 R Hand"
                                                    position: Qt.vector3d(0.174106, 1.86265e-09, 7.45058e-09)
                                                    rotation: Qt.quaternion(0.162482, 0.934585, 0.278505, 0.150286)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_R_Finger0
                                                        objectName: "Bip01 R Finger0"
                                                        position: Qt.vector3d(0.0606926, -0.00698002, 0.00997745)
                                                        rotation: Qt.quaternion(0.992013, 0.000550819, -0.126135, -7.0014e-05)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_R_Finger01
                                                            objectName: "Bip01 R Finger01"
                                                            position: Qt.vector3d(0.042037, 7.45058e-09, 1.49012e-08)
                                                            rotation: Qt.quaternion(0.861766, -1.08071e-09, 4.32286e-09, 0.507306)
                                                            Node {
                                                                id: bip01_R_Finger02
                                                                objectName: "Bip01 R Finger02"
                                                                position: Qt.vector3d(0.0389991, -2.23517e-08, 0)
                                                                rotation: Qt.quaternion(0.928881, 4.01051e-09, 2.00526e-09, 0.370379)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: bip01_R_Finger1
                                                        objectName: "Bip01 R Finger1"
                                                        position: Qt.vector3d(0.0609962, -0.00842394, -0.0100348)
                                                        rotation: Qt.quaternion(0.974061, 0.0171992, 0.206887, 0.0900401)
                                                        Node {
                                                            id: bip01_R_Finger11
                                                            objectName: "Bip01 R Finger11"
                                                            position: Qt.vector3d(0.034972, 0, 0)
                                                            rotation: Qt.quaternion(0.961301, -1.93763e-09, -3.87526e-09, 0.275501)
                                                            Node {
                                                                id: bip01_R_Finger12
                                                                objectName: "Bip01 R Finger12"
                                                                position: Qt.vector3d(0.0246206, 2.98023e-08, -7.45058e-09)
                                                                rotation: Qt.quaternion(0.999914, -7.45122e-09, -3.72561e-09, 0.0130831)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: bone48
                                                        objectName: "Bone48"
                                                        position: Qt.vector3d(0.0103747, 0.00813574, 0.0103814)
                                                        rotation: Qt.quaternion(0.742878, 0.106777, 0.132744, 0.647387)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bone49
                                                            objectName: "Bone49"
                                                            Node {
                                                                id: bone50
                                                                objectName: "Bone50"
                                                                position: Qt.vector3d(0.0268895, 0.0122165, 0.00945066)
                                                                rotation: Qt.quaternion(1, -7.45058e-09, -2.1684e-19, 1.36424e-12)
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: bip01_Head
                                        objectName: "Bip01 Head"
                                        position: Qt.vector3d(0.00645216, 0, 0)
                                        rotation: Qt.quaternion(0.997403, 1.08703e-19, -9.11863e-13, -0.0720283)
                                        Node {
                                            id: dummy05
                                            objectName: "Dummy05"
                                            position: Qt.vector3d(0.054042, -0.138519, 0.115391)
                                            rotation: Qt.quaternion(-0.398804, -0.250675, -0.114295, 0.874674)
                                            Node {
                                                id: bone13
                                                objectName: "Bone13"
                                                position: Qt.vector3d(0.00102592, -0.00288865, 0.0007497)
                                                rotation: Qt.quaternion(0.6759, -1.3779e-09, 0.736993, 8.21292e-17)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone14
                                                    objectName: "Bone14"
                                                    position: Qt.vector3d(0.0150231, 0.0810825, 0.000836721)
                                                    rotation: Qt.quaternion(1, -9.31323e-10, 1.49012e-08, 1.86265e-09)
                                                    Node {
                                                        id: bone15
                                                        objectName: "Bone15"
                                                        position: Qt.vector3d(0.0533666, 0.070545, 0.00161634)
                                                        rotation: Qt.quaternion(1, -9.31323e-10, 1.49012e-08, 1.86265e-09)
                                                        Node {
                                                            id: bone16
                                                            objectName: "Bone16"
                                                            position: Qt.vector3d(0.0269701, 0.0103629, -0.000965571)
                                                            rotation: Qt.quaternion(1, -9.31323e-10, 1.49012e-08, 1.86265e-09)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bone22
                                            objectName: "Bone22"
                                            position: Qt.vector3d(0.0167524, 0.0238743, 0.0208834)
                                            rotation: Qt.quaternion(-0.406175, 0.185198, 0.0844395, 0.890839)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone23
                                                objectName: "Bone23"
                                                position: Qt.vector3d(-0.0291095, -0.0219814, 0.00174851)
                                                rotation: Qt.quaternion(1, -4.65661e-10, -7.45058e-09, 0)
                                            }
                                        }
                                        Node {
                                            id: bone19
                                            objectName: "Bone19"
                                            position: Qt.vector3d(0.0165792, 0.0241368, -0.0291535)
                                            rotation: Qt.quaternion(-0.377736, -0.276488, -0.150615, 0.870738)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone20
                                                objectName: "Bone20"
                                                position: Qt.vector3d(-0.0371234, -0.033795, 0.00545645)
                                                rotation: Qt.quaternion(1, -9.31323e-10, 7.45058e-09, 9.31323e-10)
                                            }
                                        }
                                        Node {
                                            id: dummy04
                                            objectName: "Dummy04"
                                            position: Qt.vector3d(0.0548005, -0.140016, -0.1299)
                                            rotation: Qt.quaternion(-0.186788, 0.812443, 0.37043, 0.409669)
                                            Node {
                                                id: bone07
                                                objectName: "Bone07"
                                                position: Qt.vector3d(0.000274345, -0.00168288, 5.09992e-05)
                                                rotation: Qt.quaternion(0.0138794, 1.73489e-18, 0.999904, 1.86283e-09)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone08
                                                    objectName: "Bone08"
                                                    position: Qt.vector3d(-0.0127964, 0.0844567, 3.72529e-09)
                                                    rotation: Qt.quaternion(1, 9.31322e-10, 8.88178e-16, 0)
                                                    Node {
                                                        id: bone09
                                                        objectName: "Bone09"
                                                        position: Qt.vector3d(-0.0487771, 0.0617375, -8.71606e-05)
                                                        rotation: Qt.quaternion(1, 9.31322e-10, 8.88178e-16, 0)
                                                        Node {
                                                            id: bone10
                                                            objectName: "Bone10"
                                                            position: Qt.vector3d(-0.0371627, 0.0152796, -0.000115108)
                                                            rotation: Qt.quaternion(1, 9.31322e-10, 8.88178e-16, 0)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: dummy03
                                            objectName: "Dummy03"
                                            position: Qt.vector3d(0.213061, 0.0483334, -0.00770407)
                                            rotation: Qt.quaternion(-0.414859, -4.00847e-08, -1.11732e-06, 0.909886)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone01
                                                objectName: "Bone01"
                                                Node {
                                                    id: bone02
                                                    objectName: "Bone02"
                                                    position: Qt.vector3d(0.00927064, 0.0876077, -9.31323e-09)
                                                    rotation: Qt.quaternion(1, 0, 1.81899e-12, 0)
                                                    Node {
                                                        id: bone03
                                                        objectName: "Bone03"
                                                        position: Qt.vector3d(0.0597957, 0.0630404, -1.02445e-08)
                                                        rotation: Qt.quaternion(1, 0, 1.81899e-12, 0)
                                                        Node {
                                                            id: bone04
                                                            objectName: "Bone04"
                                                            position: Qt.vector3d(0.0389367, 0.014833, -1.02445e-08)
                                                            rotation: Qt.quaternion(1, 0, 1.81899e-12, 0)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: dummy08
                                objectName: "Dummy08"
                                position: Qt.vector3d(0.0321879, 0.0509572, -0.00163307)
                                rotation: Qt.quaternion(0.69751, 7.16572e-07, 6.97511e-07, -0.716575)
                                Node {
                                    id: bone25
                                    objectName: "Bone25"
                                    position: Qt.vector3d(-0.00760556, 0.00708383, 0.00265739)
                                    rotation: Qt.quaternion(0.945573, 0, -9.61845e-13, 0.325409)
                                    Node {
                                        id: bone26
                                        objectName: "Bone26"
                                        position: Qt.vector3d(-0.0948256, -0.0300013, 0)
                                        rotation: Qt.quaternion(0.999763, 1.09293e-19, -9.09711e-13, -0.0217844)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone27
                                            objectName: "Bone27"
                                            position: Qt.vector3d(-0.0691102, 0.0160722, -1.16415e-10)
                                            rotation: Qt.quaternion(1, 1.81899e-12, 1.81899e-12, 0)
                                            Node {
                                                id: bone28
                                                objectName: "Bone28"
                                                position: Qt.vector3d(-0.0321443, 0.0171436, 0.00672287)
                                                rotation: Qt.quaternion(0.982468, 1.38859e-12, 3.7029e-12, -0.18643)
                                                Node {
                                                    id: bone29
                                                    objectName: "Bone29"
                                                    position: Qt.vector3d(-0.0246439, 0.010179, 0.00978859)
                                                    rotation: Qt.quaternion(0.957616, -1.42462e-12, 0, -0.288047)
                                                    Node {
                                                        id: bone30
                                                        objectName: "Bone30"
                                                        position: Qt.vector3d(-0.020358, -0.0112505, 0.0105507)
                                                        rotation: Qt.quaternion(1, 0, 1.81899e-12, -3.72529e-09)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: bone33
                                                objectName: "Bone33"
                                                position: Qt.vector3d(-0.0112505, -0.00535738, -4.20026e-07)
                                                rotation: Qt.quaternion(0.979945, 1.85622e-12, 1.85622e-12, 0.199268)
                                                Node {
                                                    id: bone34
                                                    objectName: "Bone34"
                                                    position: Qt.vector3d(-0.00803608, -0.0251797, 0)
                                                    rotation: Qt.quaternion(0.992014, 1.83363e-12, 1.14602e-12, 0.126131)
                                                }
                                            }
                                            Node {
                                                id: bone37
                                                objectName: "Bone37"
                                                position: Qt.vector3d(-0.0315926, 0.0174728, -0.00613899)
                                                rotation: Qt.quaternion(0.97817, 9.29792e-13, 3.71917e-12, -0.207804)
                                                Node {
                                                    id: bone38
                                                    objectName: "Bone38"
                                                    position: Qt.vector3d(-0.0241082, 0.010179, -0.0086203)
                                                    rotation: Qt.quaternion(0.965961, 7.06158e-13, 1.88309e-12, -0.258688)
                                                    Node {
                                                        id: bone39
                                                        objectName: "Bone39"
                                                        position: Qt.vector3d(-0.024644, -0.0133935, -0.0132197)
                                                        rotation: Qt.quaternion(1, -2.27374e-13, 3.63798e-12, 0)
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
        id: attack1_timeline
        objectName: "attack1"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 3334
        currentFrame: 0
        KeyframeGroup {
            target: bone39
            property: "position"
            keyframeSource: "animations/bone39_position_0.qad"
        }
        KeyframeGroup {
            target: bone39
            property: "rotation"
            keyframeSource: "animations/bone39_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone38
            property: "position"
            keyframeSource: "animations/bone38_position_0.qad"
        }
        KeyframeGroup {
            target: bone38
            property: "rotation"
            keyframeSource: "animations/bone38_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone37
            property: "position"
            keyframeSource: "animations/bone37_position_0.qad"
        }
        KeyframeGroup {
            target: bone37
            property: "rotation"
            keyframeSource: "animations/bone37_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone34
            property: "position"
            keyframeSource: "animations/bone34_position_0.qad"
        }
        KeyframeGroup {
            target: bone34
            property: "rotation"
            keyframeSource: "animations/bone34_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone33
            property: "position"
            keyframeSource: "animations/bone33_position_0.qad"
        }
        KeyframeGroup {
            target: bone33
            property: "rotation"
            keyframeSource: "animations/bone33_rotation_0.qad"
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
            target: bone29
            property: "position"
            keyframeSource: "animations/bone29_position_0.qad"
        }
        KeyframeGroup {
            target: bone29
            property: "rotation"
            keyframeSource: "animations/bone29_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone28
            property: "position"
            keyframeSource: "animations/bone28_position_0.qad"
        }
        KeyframeGroup {
            target: bone28
            property: "rotation"
            keyframeSource: "animations/bone28_rotation_0.qad"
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
            target: bone25
            property: "position"
            keyframeSource: "animations/bone25_position_0.qad"
        }
        KeyframeGroup {
            target: bone25
            property: "rotation"
            keyframeSource: "animations/bone25_rotation_0.qad"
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
            target: bone44
            property: "position"
            keyframeSource: "animations/bone44_position_0.qad"
        }
        KeyframeGroup {
            target: bone44
            property: "rotation"
            keyframeSource: "animations/bone44_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone43
            property: "position"
            keyframeSource: "animations/bone43_position_0.qad"
        }
        KeyframeGroup {
            target: bone43
            property: "rotation"
            keyframeSource: "animations/bone43_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone42
            property: "position"
            keyframeSource: "animations/bone42_position_0.qad"
        }
        KeyframeGroup {
            target: bone42
            property: "rotation"
            keyframeSource: "animations/bone42_rotation_0.qad"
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
            target: bone48
            property: "position"
            keyframeSource: "animations/bone48_position_0.qad"
        }
        KeyframeGroup {
            target: bone48
            property: "rotation"
            keyframeSource: "animations/bone48_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone49
            property: "position"
            keyframeSource: "animations/bone49_position_0.qad"
        }
        KeyframeGroup {
            target: bone49
            property: "rotation"
            keyframeSource: "animations/bone49_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone50
            property: "position"
            keyframeSource: "animations/bone50_position_0.qad"
        }
        KeyframeGroup {
            target: bone50
            property: "rotation"
            keyframeSource: "animations/bone50_rotation_0.qad"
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
            target: dummy05
            property: "position"
            keyframeSource: "animations/dummy05_position_0.qad"
        }
        KeyframeGroup {
            target: dummy05
            property: "rotation"
            keyframeSource: "animations/dummy05_rotation_0.qad"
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
            target: bone14
            property: "position"
            keyframeSource: "animations/bone14_position_0.qad"
        }
        KeyframeGroup {
            target: bone14
            property: "rotation"
            keyframeSource: "animations/bone14_rotation_0.qad"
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
            target: dummy03
            property: "position"
            keyframeSource: "animations/dummy03_position_0.qad"
        }
        KeyframeGroup {
            target: dummy03
            property: "rotation"
            keyframeSource: "animations/dummy03_rotation_0.qad"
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
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "attack1": attack1_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        attack1_timeline,
    ]
}
