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
    readonly property alias muzzle: bip01_R_Hand
    readonly property alias leftHand: bone33
    readonly property alias rightHand: bip01_R_Hand

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_Side1_png_texture
        objectName: "images/Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Side1.png"
    }
    Texture {
        id: images_Back1_png_texture
        objectName: "images/Back1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Back1.png"
    }
    Texture {
        id: images_Throat2_png_texture
        objectName: "images/Throat2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Throat2.png"
    }
    Texture {
        id: images_Lft_Arm_Fnt1_png_texture
        objectName: "images/Lft-Arm-Fnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Lft-Arm-Fnt1.png"
    }
    Texture {
        id: images_Lft_Arm_Bck1_png_texture
        objectName: "images/Lft-Arm-Bck1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Lft-Arm-Bck1.png"
    }
    Texture {
        id: images_B_Calf1_png_texture
        objectName: "images/B_Calf1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/B_Calf1.png"
    }
    Texture {
        id: images_Toe_Clip1_png_texture
        objectName: "images/Toe_Clip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Toe_Clip1.png"
    }
    Texture {
        id: images_FPrint1_png_texture
        objectName: "images/FPrint1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/FPrint1.png"
    }
    Texture {
        id: images_Thigh1_png_texture
        objectName: "images/Thigh1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Thigh1.png"
    }
    Texture {
        id: images_Claw1_png_texture
        objectName: "images/Claw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Claw1.png"
    }
    Texture {
        id: images_AGRNT_Chest1_png_texture
        objectName: "images/AGRNT_Chest1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/AGRNT_Chest1.png"
    }
    Texture {
        id: images_Small_Tth1_png_texture
        objectName: "images/Small_Tth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Small_Tth1.png"
    }
    Texture {
        id: images_Gun_Top1_png_texture
        objectName: "images/Gun_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Gun_Top1.png"
    }
    Texture {
        id: images_Gun_Back1_png_texture
        objectName: "images/Gun_Back1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Gun_Back1.png"
    }
    Texture {
        id: images_Gun_Back2_png_texture
        objectName: "images/Gun_Back2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Gun_Back2.png"
    }
    Texture {
        id: images_Gun_Jaw1_png_texture
        objectName: "images/Gun_Jaw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Gun_Jaw1.png"
    }
    Texture {
        id: images_Gun_Top2_png_texture
        objectName: "images/Gun_Top2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Gun_Top2.png"
    }
    Texture {
        id: images_GUN_Cheek1_png_texture
        objectName: "images/GUN_Cheek1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GUN_Cheek1.png"
    }
    Texture {
        id: images_GUN_Mouth1_png_texture
        objectName: "images/GUN_Mouth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GUN_Mouth1.png"
    }
    Texture {
        id: images_Tounge1_png_texture
        objectName: "images/Tounge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tounge1.png"
    }
    Texture {
        id: images_Smll_Arm2_png_texture
        objectName: "images/Smll_Arm2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Smll_Arm2.png"
    }
    Texture {
        id: images_Hnd_Top1_png_texture
        objectName: "images/Hnd-Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Hnd-Top1.png"
    }
    Texture {
        id: images_Chrome2_png_texture
        objectName: "images/Chrome2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Chrome2.png"
    }
    Texture {
        id: images_C_Deltiod_png_texture
        objectName: "images/C-Deltiod.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C-Deltiod.png"
    }
    Texture {
        id: images_Face2_png_texture
        objectName: "images/Face2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Face2.png"
    }
    Texture {
        id: images_In_Mouth1_png_texture
        objectName: "images/In_Mouth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/In_Mouth1.png"
    }
    Texture {
        id: images_Teeth1_png_texture
        objectName: "images/Teeth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Teeth1.png"
    }
    Texture {
        id: images_Jaw1_png_texture
        objectName: "images/Jaw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Jaw1.png"
    }
    StudioMaterial {
        id: gun_Top1_material
        objectName: "Gun_Top1"
        colorMap: images_Gun_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: small_Tth1_material
        objectName: "Small_Tth1"
        colorMap: images_Small_Tth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Back1_material
        objectName: "Gun_Back1"
        colorMap: images_Gun_Back1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tounge1_material
        objectName: "Tounge1"
        colorMap: images_Tounge1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Back2_material
        objectName: "Gun_Back2"
        colorMap: images_Gun_Back2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Jaw1_material
        objectName: "Gun_Jaw1"
        colorMap: images_Gun_Jaw1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: face2_material
        objectName: "Face2"
        colorMap: images_Face2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Top2_material
        objectName: "Gun_Top2"
        colorMap: images_Gun_Top2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Cheek1_material
        objectName: "GUN_Cheek1"
        colorMap: images_GUN_Cheek1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: in_Mouth1_material
        objectName: "In_Mouth1"
        colorMap: images_In_Mouth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gun_Mouth1_material
        objectName: "GUN_Mouth1"
        colorMap: images_GUN_Mouth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: agrnt_Chest1_material
        objectName: "AGRNT_Chest1"
        colorMap: images_AGRNT_Chest1_png_texture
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
            bip01_Spine2,
            bip01_Spine3,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Head,
            bone01,
            bone04,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_L_Toe0,
            bone27,
            bone30,
            bip01_R_Leg1,
            bip01_R_Foot,
            bip01_R_Toe0,
            bone24,
            bone21,
            bip01_L_Arm1,
            bip01_R_Arm1,
            bone07,
            bone08,
            bone09,
            bone10,
            bone11,
            bone14,
            bone17,
            bone18,
            bip01_L_Arm2,
            bip01_L_Leg,
            bip01_R_Leg,
            bone33,
            bone36,
            bip01_R_Arm2,
            bone39X,
            bone41X,
            bone43X,
            bone47X,
            bone44X,
            bone48X,
            bone39,
            bone42
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.350038, 0.936736, -4.24183e-07, -0.391535, 0.936736, -0.350038, -2.45923e-06, 0.0391648, -2.38461e-06, 4.29759e-07, -1, -0.00479559, 0, 0, 0, 1),
            Qt.matrix4x4(0.148523, 0.988909, -1.90586e-06, -0.424578, 0.988909, -0.148523, 1.50624e-06, 0.00545174, 1.27398e-06, -2.14215e-06, -1, -0.00479491, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0602222, 0.998185, -1.17726e-06, -0.473205, 0.998185, 0.0602222, 1.0773e-06, -0.0949012, 1.21375e-06, -1.14396e-06, -1, -0.00479538, 0, 0, 0, 1),
            Qt.matrix4x4(-0.146947, 0.989144, -1.26663e-06, -0.532445, 0.989144, 0.146947, 9.70653e-07, -0.141771, 1.21375e-06, -1.14396e-06, -1, -0.00479538, 0, 0, 0, 1),
            Qt.matrix4x4(-0.207028, 0.978335, -1.3235e-06, -0.587316, 0.978335, 0.207029, 8.91557e-07, -0.177864, 1.21375e-06, -1.14396e-06, -1, -0.00479538, 0, 0, 0, 1),
            Qt.matrix4x4(-0.190525, -0.24358, -0.950983, 0.119796, -0.949143, -0.20164, 0.241803, 0.187867, -0.250655, 0.948688, -0.192775, -0.671848, 0, 0, 0, 1),
            Qt.matrix4x4(-0.190522, -0.243577, 0.950985, 0.128916, -0.949144, -0.201641, -0.2418, 0.185548, 0.250655, -0.948689, -0.192773, 0.67, 0, 0, 0, 1),
            Qt.matrix4x4(0.350036, 0.936736, -2.63879e-06, -0.692769, 0.936736, -0.350036, 2.46236e-06, 0.230917, 1.45042e-06, -3.36747e-06, -1, -0.00479377, 0, 0, 0, 1),
            Qt.matrix4x4(1.56963e-06, -3.13278e-06, -1, -0.0539931, -1, -3.57633e-07, -1.52895e-06, 0.0993035, -3.87426e-07, 1, -2.94292e-06, -0.73293, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0441322, 0.0072559, -0.998999, 0.0435873, -0.999026, -0.000162499, 0.0441323, 0.0974561, 0.000157872, 0.999974, 0.00725611, -0.733259, 0, 0, 0, 1),
            Qt.matrix4x4(0.110973, -0.964831, -0.238299, 0.199185, -0.990583, -0.0880379, -0.104853, -0.0441953, 0.0801865, 0.247691, -0.965515, -0.173049, 0, 0, 0, 1),
            Qt.matrix4x4(-0.00872176, -0.999962, 1.58269e-06, 0.117357, 0.999962, -0.00872174, -2.06499e-06, 0.039983, 2.01856e-06, 1.63649e-06, 1, 0.15227, 0, 0, 0, 1),
            Qt.matrix4x4(0.999962, -0.0087221, -2.06499e-06, -0.0663178, 0.00872212, 0.999962, -1.58269e-06, -0.00251551, 2.01856e-06, 1.63649e-06, 1, 0.15227, 0, 0, 0, 1),
            Qt.matrix4x4(-2.04836e-06, -1.96431e-06, -1, -0.219641, -7.86972e-07, 1, -1.86237e-06, -0.0245755, 1, 8.01865e-07, -2.11111e-06, 0.000620981, 0, 0, 0, 1),
            Qt.matrix4x4(-2.04836e-06, -1.96431e-06, -1, -0.0716014, -7.86972e-07, 1, -1.86237e-06, -0.0244706, 1, 8.01865e-07, -2.11111e-06, 0.000455812, 0, 0, 0, 1),
            Qt.matrix4x4(0.0774892, -0.977253, 0.197412, 0.200152, -0.995213, -0.0639916, 0.0738679, -0.0419793, -0.0595549, -0.202191, -0.977534, 0.145172, 0, 0, 0, 1),
            Qt.matrix4x4(-0.00872268, -0.999962, 2.34006e-06, 0.115383, 0.999962, -0.00872255, -1.76407e-06, 0.0412037, 1.70019e-06, 2.29494e-06, 1, -0.127018, 0, 0, 0, 1),
            Qt.matrix4x4(0.999962, -0.00872291, -1.76407e-06, -0.0665455, 0.00872303, 0.999962, -2.34006e-06, -0.00223226, 1.70019e-06, 2.29494e-06, 1, -0.127018, 0, 0, 0, 1),
            Qt.matrix4x4(-1.72999e-06, -2.62276e-06, -1, 0.0612277, 1.33175e-07, 1, -2.62233e-06, -0.0234591, 1, -1.21114e-08, -1.81681e-06, 0.000491291, 0, 0, 0, 1),
            Qt.matrix4x4(-1.72999e-06, -2.62276e-06, -1, 0.192959, 1.33175e-07, 1, -2.62233e-06, -0.0235366, 1, -1.21114e-08, -1.81681e-06, 0.000491467, 0, 0, 0, 1),
            Qt.matrix4x4(-0.325184, -0.870222, -0.370093, 0.519009, -0.936735, 0.350038, 2.5332e-07, -0.228138, 0.129546, 0.346679, -0.928994, -0.406675, 0, 0, 0, 1),
            Qt.matrix4x4(-0.329503, -0.881784, 0.337467, 0.531447, -0.936736, 0.350038, 4.54485e-07, -0.228865, -0.118127, -0.316117, -0.941337, 0.385503, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.00356e-07, 8.53755e-07, 0.158819, 7.33884e-07, 1, -1.11025e-06, -0.55032, -7.86247e-07, -1.14396e-06, -1, 4.41771e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.00356e-07, 8.53755e-07, 0.285022, 7.33884e-07, 1, -1.11025e-06, -0.480074, -7.86247e-07, -1.14396e-06, -1, 4.31771e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.00356e-07, 8.53755e-07, 0.361816, 7.33884e-07, 1, -1.11025e-06, -0.498529, -7.86247e-07, -1.14396e-06, -1, 4.31771e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.00356e-07, 8.53755e-07, 0.422368, 7.33884e-07, 1, -1.11025e-06, -0.532649, -7.86247e-07, -1.14396e-06, -1, -0.0217091, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.00356e-07, 8.53755e-07, 0.462858, 7.33884e-07, 1, -1.11025e-06, -0.53386, -7.86247e-07, -1.14396e-06, -1, -0.0401018, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.00356e-07, 8.53755e-07, 0.389199, 7.33884e-07, 1, -1.11025e-06, -0.454477, -7.86247e-07, -1.14396e-06, -1, 4.31771e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.00356e-07, 8.53755e-07, 0.421872, 7.33884e-07, 1, -1.11025e-06, -0.532801, -7.86247e-07, -1.14396e-06, -1, 0.018673, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.00356e-07, 8.53755e-07, 0.463405, 7.33884e-07, 1, -1.11025e-06, -0.53402, -7.86247e-07, -1.14396e-06, -1, 0.0398012, 0, 0, 0, 1),
            Qt.matrix4x4(0.360194, -0.889343, -0.281654, 0.366669, -0.923839, -0.298131, -0.240083, 0.0127775, 0.129546, 0.346679, -0.928994, -0.406675, 0, 0, 0, 1),
            Qt.matrix4x4(-0.694675, -0.680769, -0.232336, 0.311708, -0.71484, 0.68935, 0.117476, -0.181925, 0.0801865, 0.247691, -0.965515, -0.173049, 0, 0, 0, 1),
            Qt.matrix4x4(-0.673281, -0.714855, 0.188878, 0.327526, -0.736984, 0.669403, -0.0935583, -0.174764, -0.0595549, -0.202191, -0.977534, 0.145172, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 4.69386e-07, -3.12925e-07, 0.0380584, 5.21541e-07, 1, -1.69873e-06, -0.224553, 3.27825e-07, -1.69873e-06, -1, -0.350162, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 4.69386e-07, -3.12925e-07, -0.0056996, 5.21541e-07, 1, -1.69873e-06, -0.210532, 3.27825e-07, -1.69873e-06, -1, -0.348965, 0, 0, 0, 1),
            Qt.matrix4x4(0.356907, -0.898142, 0.256824, 0.382721, -0.926641, -0.305632, 0.218919, 0.0255055, -0.118127, -0.316117, -0.941337, 0.385503, 0, 0, 0, 1),
            Qt.matrix4x4(1.20898e-07, -1.73411e-06, -1, 0.234496, -5.36442e-07, 1, -1.81193e-06, -0.28659, 1, 5.36442e-07, 5.04069e-08, -0.0241134, 0, 0, 0, 1),
            Qt.matrix4x4(-5.44592e-07, -1.99099e-06, -1, 0.379201, 4.17232e-07, 1, -2.10025e-06, -0.316679, 1, -2.68222e-07, -4.90341e-07, -0.00902568, 0, 0, 0, 1),
            Qt.matrix4x4(-7.29533e-07, -1.6482e-06, -1, 0.393535, -0.514803, 0.857309, -1.06213e-06, -0.0975395, 0.857309, 0.514803, -1.49715e-06, -0.172954, 0, 0, 0, 1),
            Qt.matrix4x4(-1.50969e-07, -2.97421e-06, -1, 0.270066, -0.514803, 0.857309, -2.505e-06, -0.0689507, 0.857309, 0.514803, -1.70509e-06, -0.166356, 0, 0, 0, 1),
            Qt.matrix4x4(-7.29533e-07, -1.6482e-06, -1, 0.418451, -0.514803, 0.857309, -1.06213e-06, -0.0381241, 0.857309, 0.514803, -1.49715e-06, -0.172954, 0, 0, 0, 1),
            Qt.matrix4x4(-1.50969e-07, -2.97421e-06, -1, 0.266221, -0.514803, 0.857309, -2.505e-06, -0.00401042, 0.857309, 0.514803, -1.70509e-06, -0.172245, 0, 0, 0, 1),
            Qt.matrix4x4(2.01166e-07, -2.11596e-06, -1, 0.331445, -2.30968e-07, 1, -2.14577e-06, -0.224204, 1, 2.57045e-07, 5.21535e-08, -0.0383908, 0, 0, 0, 1),
            Qt.matrix4x4(2.01166e-07, -2.11596e-06, -1, 0.340391, -2.30968e-07, 1, -2.14577e-06, -0.20724, 1, 2.57045e-07, 5.21535e-08, 0.00546509, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: toe_Clip1_material
        objectName: "Toe_Clip1"
        colorMap: images_Toe_Clip1_png_texture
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
        id: hnd_Top1_material
        objectName: "Hnd-Top1"
        colorMap: images_Hnd_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: throat2_material
        objectName: "Throat2"
        colorMap: images_Throat2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: lft_Arm_Fnt1_material
        objectName: "Lft-Arm-Fnt1"
        colorMap: images_Lft_Arm_Fnt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: smll_Arm2_material
        objectName: "Smll_Arm2"
        colorMap: images_Smll_Arm2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: lft_Arm_Bck1_material
        objectName: "Lft-Arm-Bck1"
        colorMap: images_Lft_Arm_Bck1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: b_Calf1_material
        objectName: "B_Calf1"
        colorMap: images_B_Calf1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: c_Deltiod_material
        objectName: "C-Deltiod"
        colorMap: images_C_Deltiod_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: fprint1_material
        objectName: "FPrint1"
        colorMap: images_FPrint1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: teeth1_material
        objectName: "Teeth1"
        colorMap: images_Teeth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: thigh1_material
        objectName: "Thigh1"
        colorMap: images_Thigh1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: claw1_material
        objectName: "Claw1"
        colorMap: images_Claw1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: jaw1_material
        objectName: "Jaw1"
        colorMap: images_Jaw1_png_texture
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
        id: chrome2_material
        objectName: "Chrome2"
        colorMap: images_Chrome2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }

    // Nodes:
    Node {
        id: agrunt
        objectName: "agrunt"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: body_0
                castsShadows: modelGroup.castsShadows
                objectName: "body_0"
                source: "meshes/body_0_mesh.mesh"
                skin: skin
                materials: [
                    agrnt_Chest1_material,
                    in_Mouth1_material,
                    face2_material,
                    tounge1_material,
                    chrome2_material,
                    jaw1_material,
                    teeth1_material,
                    c_Deltiod_material,
                    smll_Arm2_material,
                    hnd_Top1_material,
                    back1_material,
                    throat2_material,
                    lft_Arm_Fnt1_material,
                    lft_Arm_Bck1_material,
                    b_Calf1_material,
                    toe_Clip1_material,
                    fprint1_material,
                    thigh1_material,
                    claw1_material,
                    side1_material,
                    small_Tth1_material
                ]
            }
            Model {
                id: arm_0
                castsShadows: modelGroup.castsShadows
                objectName: "arm_0"
                source: "meshes/arm_0_mesh.mesh"
                skin: skin
                materials: [
                    chrome2_material,
                    gun_Top1_material,
                    gun_Back1_material,
                    gun_Back2_material,
                    gun_Jaw1_material,
                    gun_Top2_material,
                    gun_Cheek1_material,
                    gun_Mouth1_material
                ]
            }
            Model {
                id: arm_1
                castsShadows: modelGroup.castsShadows
                objectName: "arm_1"
                source: "meshes/arm_1_mesh.mesh"
                skin: skin
                materials: [
                    chrome2_material,
                    lft_Arm_Fnt1_material,
                    lft_Arm_Bck1_material,
                    claw1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.0047847, 0.399378, -0.0535081)
                rotation: Qt.quaternion(-0.403104, 0.580957, -0.580954, -0.403099)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(-0.011401, -7.80872e-05, -0.0359638)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-8.9407e-08, 1.19209e-07, 0.0684928)
                        rotation: Qt.quaternion(-0.184055, 0.141804, -0.0303472, 0.97216)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.219343, 0, -1.49012e-08)
                            rotation: Qt.quaternion(0.796496, -2.33855e-09, 4.6771e-09, -0.604644)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.117586, 1.21072e-08, 1.49012e-08)
                                rotation: Qt.quaternion(0.083929, 0.949967, 0.276658, -0.118233)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.114842, 0.106301, -1.49012e-08)
                                    rotation: Qt.quaternion(0.704019, -9.58802e-13, -1.293e-12, 0.710181)
                                }
                                Node {
                                    id: bone27
                                    objectName: "Bone27"
                                    position: Qt.vector3d(0.0927879, 0.0391477, -0.0673708)
                                    rotation: Qt.quaternion(0.537959, -0.553809, 0.426032, 0.471586)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                                Node {
                                    id: bone30
                                    objectName: "Bone30"
                                    position: Qt.vector3d(0.0928913, 0.0393138, 0.0806688)
                                    rotation: Qt.quaternion(0.429671, -0.448605, 0.55925, 0.548977)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(8.9407e-08, -8.9407e-08, -0.0684928)
                        rotation: Qt.quaternion(-0.172194, -0.113561, 0.0284288, 0.978082)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.221315, -1.49012e-08, 0)
                            rotation: Qt.quaternion(0.798874, 3.49738e-09, 2.33159e-09, -0.601499)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.109006, 1.25729e-08, -1.49012e-08)
                                rotation: Qt.quaternion(-0.0635933, 0.949748, 0.290317, 0.0982388)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_R_Toe0
                                    objectName: "Bip01 R Toe0"
                                    position: Qt.vector3d(0.113151, 0.107749, 0)
                                    rotation: Qt.quaternion(0.707107, 2.12528e-12, -2.30113e-12, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                                Node {
                                    id: bone24
                                    objectName: "Bone24"
                                    position: Qt.vector3d(0.0919293, 0.0405078, -0.0657903)
                                    rotation: Qt.quaternion(-0.497815, 0.502176, -0.497815, -0.502176)
                                }
                                Node {
                                    id: bone21
                                    objectName: "Bone21"
                                    position: Qt.vector3d(0.0918518, 0.040507, 0.0659405)
                                    rotation: Qt.quaternion(-0.497815, 0.502176, -0.497815, -0.502176)
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0227157, -0.0540686, 1.90455e-07)
                        rotation: Qt.quaternion(0.989087, -2.12551e-06, -6.94422e-07, -0.147333)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0580181, -5.41881e-05, 0)
                            rotation: Qt.quaternion(0.997992, -0.0043522, -0.000270305, -0.0631948)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.069566, -5.12619e-05, -4.65661e-10)
                                rotation: Qt.quaternion(0.998515, -2.33177e-10, -1.45736e-11, -0.0544833)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0646299, -7.55712e-05, 0)
                                    rotation: Qt.quaternion(0.999104, 0.00870942, 0.000352735, -0.0414108)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0950806, -2.0802e-05, 4.65661e-10)
                                        rotation: Qt.quaternion(0.999762, 2.32886e-10, -5.82215e-11, -0.0218038)
                                        Node {
                                            id: bip01_Head
                                            objectName: "Bip01 Head"
                                            position: Qt.vector3d(0.0261672, -1.49012e-08, 4.65661e-10)
                                            rotation: Qt.quaternion(0.946413, -0.00416795, 0.00189874, 0.322927)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone01
                                                objectName: "Bone01"
                                                position: Qt.vector3d(0.0285527, 0.0673858, 0.0491992)
                                                rotation: Qt.quaternion(0.125761, 0.695834, -0.125761, 0.695833)
                                            }
                                            Node {
                                                id: bone04
                                                objectName: "Bone04"
                                                position: Qt.vector3d(0.0285954, 0.0674737, -0.0493593)
                                                rotation: Qt.quaternion(0.109915, 0.69541, -0.141546, 0.695909)
                                            }
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(0, 2.06977e-05, 0.0562217)
                                            rotation: Qt.quaternion(-0.0110615, 0.632665, 0.0202969, 0.774081)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.131127, 0, 1.19209e-07)
                                                rotation: Qt.quaternion(0.838003, 0.229611, 0.454043, 0.197168)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.231672, 5.96046e-08, 0)
                                                    rotation: Qt.quaternion(0.791092, 4.70905e-09, -5.88631e-09, -0.611697)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bone33
                                                        objectName: "Bone33"
                                                        position: Qt.vector3d(0.279298, -0.00526081, 0.00140154)
                                                        rotation: Qt.quaternion(0.56362, 0.0472826, 0.182393, 0.804257)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                    }
                                                    Node {
                                                        id: bone36
                                                        objectName: "Bone36"
                                                        position: Qt.vector3d(0.275669, 0.0390573, -0.0102397)
                                                        rotation: Qt.quaternion(0.56362, 0.0472826, 0.182393, 0.804257)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(0, 2.09659e-05, -0.0562217)
                                            rotation: Qt.quaternion(-0.154619, -0.657912, 0.140327, 0.72357)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.138927, 1.49012e-08, 0)
                                                rotation: Qt.quaternion(0.820001, -0.303579, -0.481646, -0.0587724)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.223637, -1.49012e-08, 2.98023e-08)
                                                    rotation: Qt.quaternion(0.842712, -4.4206e-09, -2.2103e-09, -0.538364)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.28122, -1.49012e-08, 0)
                                                        rotation: Qt.quaternion(0.707751, 0.706449, 0.00308083, 0.00308653)
                                                        Node {
                                                            id: dummy08X
                                                            objectName: "Dummy08X"
                                                            position: Qt.vector3d(0.0891553, -0.0535021, 0.0384983)
                                                            rotation: Qt.quaternion(0.694835, 0.0622241, -0.109799, 0.708009)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone43X
                                                                objectName: "Bone43X"
                                                                position: Qt.vector3d(0.00102922, 0.00730696, -0.0058226)
                                                                rotation: Qt.quaternion(0.991718, -0.0519135, -0.00637658, 0.117306)
                                                                Node {
                                                                    id: bone44X
                                                                    objectName: "Bone44X"
                                                                    position: Qt.vector3d(-0.0249161, -0.0594154, -8.9407e-08)
                                                                    rotation: Qt.quaternion(1, 0, -1.86265e-09, 3.72529e-09)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: dummy07X
                                                            objectName: "Dummy07X"
                                                            position: Qt.vector3d(0.0810892, 0.0671192, 0.0675618)
                                                            rotation: Qt.quaternion(0.701096, 0.0611881, -0.113092, 0.701377)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone47X
                                                                objectName: "Bone47X"
                                                                position: Qt.vector3d(0.00356914, 0.00313674, -0.00879788)
                                                                rotation: Qt.quaternion(0.990872, -0.0475706, -0.00604863, 0.12599)
                                                                Node {
                                                                    id: bone48X
                                                                    objectName: "Bone48X"
                                                                    position: Qt.vector3d(0.00384444, -0.0649403, 0.00588965)
                                                                    rotation: Qt.quaternion(1, 1.49012e-08, 5.58794e-09, 1.11759e-08)
                                                                }
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: dummy02X
                                                        objectName: "Dummy02X"
                                                        position: Qt.vector3d(0.198834, -0.031941, 0.0748496)
                                                        rotation: Qt.quaternion(-0.454784, -0.55011, 0.563861, -0.415465)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bone39X
                                                            objectName: "Bone39X"
                                                            position: Qt.vector3d(-0.00323299, 0.00450414, 0.00223017)
                                                            rotation: Qt.quaternion(0.966835, 0.2142, 0.0303572, 0.135749)
                                                        }
                                                    }
                                                    Node {
                                                        id: dummy06X
                                                        objectName: "Dummy06X"
                                                        position: Qt.vector3d(0.199209, 0.00456111, -0.0696393)
                                                        rotation: Qt.quaternion(-0.433994, -0.535242, 0.573188, -0.443419)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bone41X
                                                            objectName: "Bone41X"
                                                            position: Qt.vector3d(-0.00261626, 0.000392795, 0.00185478)
                                                            rotation: Qt.quaternion(0.974549, 0.198324, 0.0197099, 0.102632)
                                                        }
                                                    }
                                                    Node {
                                                        id: bone39
                                                        objectName: "Bone39"
                                                        position: Qt.vector3d(0.280178, -0.00603361, -0.00190836)
                                                        rotation: Qt.quaternion(0.282586, 0.540124, -0.517039, 0.600901)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                    }
                                                    Node {
                                                        id: bone42
                                                        objectName: "Bone42"
                                                        position: Qt.vector3d(0.282059, 0.0417482, 0.000213474)
                                                        rotation: Qt.quaternion(0.282586, 0.540124, -0.517039, 0.600901)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: dummy01
                                objectName: "Dummy01"
                                position: Qt.vector3d(0.0231334, 0.0625047, -0.00479556)
                                rotation: Qt.quaternion(0.728088, 6.84944e-07, 7.27948e-07, -0.685484)
                                Node {
                                    id: bone07
                                    objectName: "Bone07"
                                    position: Qt.vector3d(-0.0315893, 0.0454031, -9.98261e-09)
                                    rotation: Qt.quaternion(1, -2.00089e-11, 0, -2.32831e-10)
                                    Node {
                                        id: bone08
                                        objectName: "Bone08"
                                        position: Qt.vector3d(-0.126203, -0.0702453, 1.02154e-08)
                                        rotation: Qt.quaternion(1, -2.00089e-11, 0, -2.32831e-10)
                                        Node {
                                            id: bone09
                                            objectName: "Bone09"
                                            position: Qt.vector3d(-0.0767936, 0.0184542, -4.07454e-10)
                                            rotation: Qt.quaternion(1, -2.00089e-11, 0, -2.32831e-10)
                                            Node {
                                                id: bone10
                                                objectName: "Bone10"
                                                position: Qt.vector3d(-0.0605523, 0.0341202, 0.0217095)
                                                rotation: Qt.quaternion(1, -2.00089e-11, 0, -2.32831e-10)
                                                Node {
                                                    id: bone11
                                                    objectName: "Bone11"
                                                    position: Qt.vector3d(-0.0404898, 0.00121075, 0.0183927)
                                                    rotation: Qt.quaternion(1, -2.00089e-11, 0, -2.32831e-10)
                                                }
                                            }
                                            Node {
                                                id: bone14
                                                objectName: "Bone14"
                                                position: Qt.vector3d(-0.0273837, -0.0440522, 2.91038e-10)
                                                rotation: Qt.quaternion(1, -2.00089e-11, 0, -2.32831e-10)
                                            }
                                            Node {
                                                id: bone17
                                                objectName: "Bone17"
                                                position: Qt.vector3d(-0.0600559, 0.0342725, -0.0186726)
                                                rotation: Qt.quaternion(1, -2.00089e-11, 0, -2.32831e-10)
                                                Node {
                                                    id: bone18
                                                    objectName: "Bone18"
                                                    position: Qt.vector3d(-0.0415338, 0.00121886, -0.0211281)
                                                    rotation: Qt.quaternion(1, -2.00089e-11, 0, -2.32831e-10)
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
        endFrame: 2000
        currentFrame: 0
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
            target: bone41X
            property: "position"
            keyframeSource: "animations/bone41X_position_0.qad"
        }
        KeyframeGroup {
            target: bone41X
            property: "rotation"
            keyframeSource: "animations/bone41X_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy06X
            property: "position"
            keyframeSource: "animations/dummy06X_position_0.qad"
        }
        KeyframeGroup {
            target: dummy06X
            property: "rotation"
            keyframeSource: "animations/dummy06X_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone39X
            property: "position"
            keyframeSource: "animations/bone39X_position_0.qad"
        }
        KeyframeGroup {
            target: bone39X
            property: "rotation"
            keyframeSource: "animations/bone39X_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy02X
            property: "position"
            keyframeSource: "animations/dummy02X_position_0.qad"
        }
        KeyframeGroup {
            target: dummy02X
            property: "rotation"
            keyframeSource: "animations/dummy02X_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone48X
            property: "position"
            keyframeSource: "animations/bone48X_position_0.qad"
        }
        KeyframeGroup {
            target: bone48X
            property: "rotation"
            keyframeSource: "animations/bone48X_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone47X
            property: "position"
            keyframeSource: "animations/bone47X_position_0.qad"
        }
        KeyframeGroup {
            target: bone47X
            property: "rotation"
            keyframeSource: "animations/bone47X_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy07X
            property: "position"
            keyframeSource: "animations/dummy07X_position_0.qad"
        }
        KeyframeGroup {
            target: dummy07X
            property: "rotation"
            keyframeSource: "animations/dummy07X_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone44X
            property: "position"
            keyframeSource: "animations/bone44X_position_0.qad"
        }
        KeyframeGroup {
            target: bone44X
            property: "rotation"
            keyframeSource: "animations/bone44X_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone43X
            property: "position"
            keyframeSource: "animations/bone43X_position_0.qad"
        }
        KeyframeGroup {
            target: bone43X
            property: "rotation"
            keyframeSource: "animations/bone43X_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy08X
            property: "position"
            keyframeSource: "animations/dummy08X_position_0.qad"
        }
        KeyframeGroup {
            target: dummy08X
            property: "rotation"
            keyframeSource: "animations/dummy08X_rotation_0.qad"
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
            target: dummy01
            property: "position"
            keyframeSource: "animations/dummy01_position_0.qad"
        }
        KeyframeGroup {
            target: dummy01
            property: "rotation"
            keyframeSource: "animations/dummy01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone24
            property: "position"
            keyframeSource: "animations/bone24_position_0.qad"
        }
        KeyframeGroup {
            target: bone24
            property: "rotation"
            keyframeSource: "animations/bone24_rotation_0.qad"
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
            target: bone21
            property: "position"
            keyframeSource: "animations/bone21_position_0.qad"
        }
        KeyframeGroup {
            target: bone21
            property: "rotation"
            keyframeSource: "animations/bone21_rotation_0.qad"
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
            target: bone36
            property: "position"
            keyframeSource: "animations/bone36_position_0.qad"
        }
        KeyframeGroup {
            target: bone36
            property: "rotation"
            keyframeSource: "animations/bone36_rotation_0.qad"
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
