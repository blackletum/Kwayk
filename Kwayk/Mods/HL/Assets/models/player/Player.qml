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
        id: images_PLAYER_Face1_png_texture
        objectName: "images/PLAYER_Face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Face1.png"
    }
    Texture {
        id: images_PLAYER_Knee_Bck1_png_texture
        objectName: "images/PLAYER_Knee-Bck1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Knee-Bck1.png"
    }
    Texture {
        id: images_PLAYER_Calf1_png_texture
        objectName: "images/PLAYER_Calf1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Calf1.png"
    }
    Texture {
        id: images_PLAYER_Boots_png_texture
        objectName: "images/PLAYER_Boots.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Boots.png"
    }
    Texture {
        id: images_PLAYER_FootTop1_png_texture
        objectName: "images/PLAYER_FootTop1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_FootTop1.png"
    }
    Texture {
        id: images_PLAYER_Hand_Btm1_png_texture
        objectName: "images/PLAYER_Hand-Btm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Hand-Btm1.png"
    }
    Texture {
        id: images_PLAYER_Hand_Top1_png_texture
        objectName: "images/PLAYER_Hand-Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Hand-Top1.png"
    }
    Texture {
        id: images_PLAYER_Cuff1_png_texture
        objectName: "images/PLAYER_Cuff1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Cuff1.png"
    }
    Texture {
        id: images_PLAYER_Shldr_Joint_png_texture
        objectName: "images/PLAYER_Shldr-Joint.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Shldr-Joint.png"
    }
    Texture {
        id: images_PLAYER_FaceSide1_png_texture
        objectName: "images/PLAYER_FaceSide1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_FaceSide1.png"
    }
    Texture {
        id: images_PLAYER_Chrome1_png_texture
        objectName: "images/PLAYER_Chrome1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Chrome1.png"
    }
    Texture {
        id: images_PLAYER_FaceTop1_png_texture
        objectName: "images/PLAYER_FaceTop1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_FaceTop1.png"
    }
    Texture {
        id: images_PLAYER_Inmouth1_png_texture
        objectName: "images/PLAYER_Inmouth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Inmouth1.png"
    }
    Texture {
        id: images_PLAYER_Teeth1_png_texture
        objectName: "images/PLAYER_Teeth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Teeth1.png"
    }
    Texture {
        id: images_PLAYER_Helm_Top__png_texture
        objectName: "images/PLAYER_Helm(Top).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Helm(Top).png"
    }
    Texture {
        id: images_PLAYER_Helm_Fnt_1_png_texture
        objectName: "images/PLAYER_Helm(Fnt)1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Helm(Fnt)1.png"
    }
    Texture {
        id: images_PLAYER_Helm_Sde1_png_texture
        objectName: "images/PLAYER_Helm(Sde1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Helm(Sde1.png"
    }
    Texture {
        id: images_PLAYER_Helm_Rim_1_png_texture
        objectName: "images/PLAYER_Helm(Rim)1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Helm(Rim)1.png"
    }
    Texture {
        id: images_PLAYER_Helm_Rim2__png_texture
        objectName: "images/PLAYER_Helm(Rim2).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Helm(Rim2).png"
    }
    Texture {
        id: images_PLAYER_Legs1_png_texture
        objectName: "images/PLAYER_Legs1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Legs1.png"
    }
    Texture {
        id: images_PLAYER_LegBck1_png_texture
        objectName: "images/PLAYER_LegBck1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_LegBck1.png"
    }
    Texture {
        id: images_PLAYER_Bicep1_png_texture
        objectName: "images/PLAYER_Bicep1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Bicep1.png"
    }
    Texture {
        id: images_PLAYER_ForeArm1_png_texture
        objectName: "images/PLAYER_ForeArm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_ForeArm1.png"
    }
    Texture {
        id: images_PLAYER_Shoulders1_png_texture
        objectName: "images/PLAYER_Shoulders1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Shoulders1.png"
    }
    Texture {
        id: images_PLAYER_Deltoid1_png_texture
        objectName: "images/PLAYER_Deltoid1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Deltoid1.png"
    }
    Texture {
        id: images_PLAYER_Chest1_png_texture
        objectName: "images/PLAYER_Chest1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Chest1.png"
    }
    Texture {
        id: images_PLAYER_FootBtm1_png_texture
        objectName: "images/PLAYER_FootBtm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_FootBtm1.png"
    }
    Texture {
        id: images_PLAYER_Back1_png_texture
        objectName: "images/PLAYER_Back1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/PLAYER_Back1.png"
    }
    StudioMaterial {
        id: player_Inmouth1_material
        objectName: "PLAYER_Inmouth1"
        colorMap: images_PLAYER_Inmouth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Face1_material
        objectName: "PLAYER_Face1"
        colorMap: images_PLAYER_Face1_png_texture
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
        id: player_Legs1_material
        objectName: "PLAYER_Legs1"
        colorMap: images_PLAYER_Legs1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_Pelvis,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_L_Toe0,
            bip01_L_Toe02,
            bip01_R_Leg1,
            bip01_R_Foot,
            bip01_R_Toe0,
            bip01_R_Toe02,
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
            bip01_L_Leg,
            bip01_R_Leg,
            bip01_L_Hand,
            bip01_L_Finger0,
            bip01_L_Finger02,
            bip01_L_Finger1,
            bip01_L_Finger12,
            bip01_R_Hand,
            bip01_R_Finger01,
            bip01_R_Finger02,
            bip01_R_Finger1,
            bip01_R_Finger12,
            bip01_Head,
            bone02,
            bone13,
            bone09,
            bone05,
            bone07
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.395261, 1, -2.98023e-07, -2.47359e-06, 0.00368175, -2.44379e-06, 3.73035e-13, -1, -0.0023385, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998684, -0.99467, 0.0256438, 0.214672, 0.994997, -0.0997672, 0.00519723, 0.0214307, -0.00261115, 0.0260345, 0.999658, 0.0291575, 0, 0, 0, 1),
            Qt.matrix4x4(-4.87983e-07, -1, 1.4808e-06, 0.0398689, 1, -4.50754e-07, -9.82777e-07, 0.0173828, 9.53908e-07, 1.48639e-06, 1, 0.0302511, 0, 0, 0, 1),
            Qt.matrix4x4(1, -8.08382e-07, -9.82777e-07, -0.0466894, 8.4561e-07, 1, -1.4808e-06, -0.00193801, 9.53908e-07, 1.48639e-06, 1, 0.0302511, 0, 0, 0, 1),
            Qt.matrix4x4(1, -8.08382e-07, -9.82777e-07, -0.0654042, 8.4561e-07, 1, -1.4808e-06, -0.00193801, 9.53908e-07, 1.48639e-06, 1, 0.0302511, 0, 0, 0, 1),
            Qt.matrix4x4(-0.102923, -0.994546, -0.0168915, 0.214323, 0.994685, -0.102857, -0.00471307, 0.0215263, 0.00294992, -0.0172868, 0.999846, -0.027945, 0, 0, 0, 1),
            Qt.matrix4x4(3.31388e-08, -1, 1.30758e-06, 0.0398689, 1, 7.44143e-08, -3.94182e-07, 0.0173827, 3.64613e-07, 1.31317e-06, 1, -0.02869, 0, 0, 0, 1),
            Qt.matrix4x4(1, -2.83214e-07, -3.94182e-07, -0.0466895, 3.24489e-07, 1, -1.30758e-06, -0.00193805, 3.64613e-07, 1.31317e-06, 1, -0.02869, 0, 0, 0, 1),
            Qt.matrix4x4(1, -2.83214e-07, -3.94182e-07, -0.0654043, 3.24489e-07, 1, -1.30758e-06, -0.00193805, 3.64613e-07, 1.31317e-06, 1, -0.02869, 0, 0, 0, 1),
            Qt.matrix4x4(0.113937, 0.993488, -1.28183e-06, -0.4059, 0.993488, -0.113937, 1.54252e-06, 0.0433664, 1.41622e-06, -1.44924e-06, -1, -0.00233791, 0, 0, 0, 1),
            Qt.matrix4x4(0.0443927, 0.999014, -1.38626e-06, -0.460906, 0.999014, -0.0443927, 1.44939e-06, 0.0112972, 1.41622e-06, -1.44924e-06, -1, -0.00233791, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0515139, 0.998672, -1.51873e-06, -0.507919, 0.998672, 0.0515139, 1.30992e-06, -0.0374863, 1.41622e-06, -1.44924e-06, -1, -0.00233791, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0340861, 0.999419, -1.49565e-06, -0.566414, 0.999419, 0.0340861, 1.33622e-06, -0.0275574, 1.41622e-06, -1.44924e-06, -1, -0.00233791, 0, 0, 0, 1),
            Qt.matrix4x4(0.00692815, -0.19855, -0.980066, 0.0740387, -0.999391, -0.0348819, 2.00095e-06, 0.0274184, -0.0341868, 0.97947, -0.198671, -0.595561, 0, 0, 0, 1),
            Qt.matrix4x4(-2.56222e-07, -0.994096, -0.108506, 0.575828, -1, -6.68046e-08, 1.88234e-06, 0.00686294, -1.76377e-06, 0.108506, -0.994096, -0.156473, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97428, -0.106343, 0.453809, -0.980067, -0.197496, -0.021555, 0.0989942, -1.76206e-06, 0.108506, -0.994096, -0.156473, 0, 0, 0, 1),
            Qt.matrix4x4(0.00693166, -0.198547, 0.980067, 0.0811309, -0.999391, -0.0348825, 1.66567e-06, 0.0274714, 0.0341868, -0.979471, -0.198668, 0.596869, 0, 0, 0, 1),
            Qt.matrix4x4(8.54562e-07, -0.995004, 0.0998342, 0.580089, -1, -6.9963e-07, 2.31847e-06, 0.00683215, -2.24817e-06, -0.0998343, -0.995004, 0.146439, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.97517, 0.0978437, 0.453624, -0.980066, -0.197677, 0.0198363, 0.0989252, -2.24821e-06, -0.0998343, -0.995004, 0.146439, 0, 0, 0, 1),
            Qt.matrix4x4(0.0214638, -0.999429, 0.0260847, 0.396144, 0.999766, 0.0215246, 0.00205083, -0.00474608, -0.00261115, 0.0260345, 0.999658, 0.0291575, 0, 0, 0, 1),
            Qt.matrix4x4(0.0244425, -0.999551, -0.0173538, 0.395777, 0.999697, 0.02449, -0.00252609, -0.00591158, 0.00294992, -0.0172868, 0.999846, -0.027945, 0, 0, 0, 1),
            Qt.matrix4x4(0.266517, -0.958139, -0.104582, 0.342908, -0.000765785, -0.108717, 0.994072, 0.156571, -0.96383, -0.264858, -0.0297086, 0.123077, 0, 0, 0, 1),
            Qt.matrix4x4(0.644004, -0.746415, 0.167701, 0.26142, -0.189614, 0.0566341, 0.980224, 0.0990173, -0.741152, -0.663066, -0.105058, 0.266783, 0, 0, 0, 1),
            Qt.matrix4x4(0.644004, -0.746415, 0.167701, 0.242853, -0.189614, 0.0566341, 0.980224, 0.0990173, -0.741152, -0.663066, -0.105058, 0.266783, 0, 0, 0, 1),
            Qt.matrix4x4(0.224244, -0.968779, -0.105743, 0.318242, 1.58697e-06, -0.108506, 0.994096, 0.160335, -0.974533, -0.22292, -0.0243301, 0.109876, 0, 0, 0, 1),
            Qt.matrix4x4(0.204877, -0.92922, 0.307533, 0.328021, -0.0911632, 0.294716, 0.951226, 0.0245097, -0.974533, -0.22292, -0.0243301, 0.109876, 0, 0, 0, 1),
            Qt.matrix4x4(0.266518, -0.959015, 0.0962226, 0.344599, -0.00100885, -0.100111, -0.994976, 0.146568, 0.963829, 0.265082, -0.0276489, -0.123098, 0, 0, 0, 1),
            Qt.matrix4x4(0.607741, -0.728641, -0.315805, 0.264271, -0.292003, 0.164776, -0.942116, 0.0560861, 0.738502, 0.664779, -0.112624, -0.266694, 0, 0, 0, 1),
            Qt.matrix4x4(0.607741, -0.728641, -0.315805, 0.254988, -0.292003, 0.164776, -0.942116, 0.0560861, 0.738502, 0.664779, -0.112624, -0.266694, 0, 0, 0, 1),
            Qt.matrix4x4(0.224245, -0.969664, 0.0972908, 0.322852, -2.72132e-06, -0.0998339, -0.995004, 0.150712, 0.974533, 0.223124, -0.0223899, -0.109726, 0, 0, 0, 1),
            Qt.matrix4x4(0.212039, -0.949375, -0.231788, 0.325865, -0.0729739, 0.221138, -0.972509, 0.042132, 0.974533, 0.223124, -0.0223898, -0.109726, 0, 0, 0, 1),
            Qt.matrix4x4(0.2755, 0.961301, -1.99877e-06, -0.630942, 0.961301, -0.2755, 1.57489e-06, 0.165623, 9.93084e-07, -2.3553e-06, -1, -0.00233733, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.57629e-07, 3.67185e-08, 0.0233808, -3.57626e-07, 1, -1.3553e-06, -0.660394, -6.91611e-09, -1.3553e-06, -1, -0.00115941, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.57629e-07, 3.67185e-08, -0.000350814, -3.57626e-07, 1, -1.3553e-06, -0.673061, -6.91611e-09, -1.3553e-06, -1, -0.00134582, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.57629e-07, 3.67185e-08, 0.055394, -3.57626e-07, 1, -1.3553e-06, -0.656631, -6.91611e-09, -1.3553e-06, -1, -0.00124864, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.57629e-07, 3.67185e-08, 0.0620605, -3.57626e-07, 1, -1.3553e-06, -0.669894, -6.91611e-09, -1.3553e-06, -1, -0.00143721, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.57629e-07, 3.67185e-08, 0.066548, -3.57626e-07, 1, -1.3553e-06, -0.68693, -6.91611e-09, -1.3553e-06, -1, -0.00158236, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: player_Helm_Top__material
        objectName: "PLAYER_Helm(Top)"
        colorMap: images_PLAYER_Helm_Top__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Helm_Fnt_1_material
        objectName: "PLAYER_Helm(Fnt)1"
        colorMap: images_PLAYER_Helm_Fnt_1_png_texture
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
        id: player_Helm_Sde1_material
        objectName: "PLAYER_Helm(Sde1"
        colorMap: images_PLAYER_Helm_Sde1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: player_Helm_Rim_1_material
        objectName: "PLAYER_Helm(Rim)1"
        colorMap: images_PLAYER_Helm_Rim_1_png_texture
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
        id: player_Helm_Rim2__material
        objectName: "PLAYER_Helm(Rim2)"
        colorMap: images_PLAYER_Helm_Rim2__png_texture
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
    StudioMaterial {
        id: player_Hand_Top1_material
        objectName: "PLAYER_Hand-Top1"
        colorMap: images_PLAYER_Hand_Top1_png_texture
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
        id: player_Calf1_material
        objectName: "PLAYER_Calf1"
        colorMap: images_PLAYER_Calf1_png_texture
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
        id: player_Bicep1_material
        objectName: "PLAYER_Bicep1"
        colorMap: images_PLAYER_Bicep1_png_texture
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
        id: player_Hand_Btm1_material
        objectName: "PLAYER_Hand-Btm1"
        colorMap: images_PLAYER_Hand_Btm1_png_texture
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
        id: player_LegBck1_material
        objectName: "PLAYER_LegBck1"
        colorMap: images_PLAYER_LegBck1_png_texture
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
        id: player_Chest1_material
        objectName: "PLAYER_Chest1"
        colorMap: images_PLAYER_Chest1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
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
        id: player_FaceSide1_material
        objectName: "PLAYER_FaceSide1"
        colorMap: images_PLAYER_FaceSide1_png_texture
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
        id: player_FaceTop1_material
        objectName: "PLAYER_FaceTop1"
        colorMap: images_PLAYER_FaceTop1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: player
        objectName: "player"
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
                    player_Shldr_Joint_material
                ]
            }
            Model {
                id: head_0
                castsShadows: modelGroup.castsShadows
                objectName: "head_0"
                source: "meshes/head_0_mesh.mesh"
                skin: skin
                materials: [
                    player_FaceSide1_material,
                    player_Face1_material,
                    player_FaceTop1_material,
                    player_Inmouth1_material,
                    player_Teeth1_material
                ]
            }
            Model {
                id: head_1
                castsShadows: modelGroup.castsShadows
                objectName: "head_1"
                source: "meshes/head_1_mesh.mesh"
                skin: skin
                materials: [
                    player_Helm_Top__material,
                    player_Chrome1_material,
                    player_Helm_Fnt_1_material,
                    player_Helm_Sde1_material,
                    player_Helm_Rim_1_material,
                    player_Helm_Rim2__material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.00235347, 0.0288438, 0.00367732)
                rotation: Qt.quaternion(0.500019, -0.500019, 0.499981, 0.499981)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(0.00679708, -0.000156255, 0)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-5.02914e-08, 7.0082e-08, 0.0371326)
                        rotation: Qt.quaternion(-0.014459, 0.105257, 0.993908, 0.0293014)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.180457, -9.31323e-10, 3.72529e-09)
                            rotation: Qt.quaternion(0.993115, 1.87556e-09, 2.6375e-10, -0.117141)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.175976, 0, -3.72529e-09)
                                rotation: Qt.quaternion(0.998733, -0.0476428, -0.0118405, 0.0110428)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.0379309, 0.0640722, 0)
                                    rotation: Qt.quaternion(0.707107, -5.26803e-09, 6.43424e-13, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_L_Toe01
                                        objectName: "Bip01 L Toe01"
                                        Node {
                                            id: bip01_L_Toe02
                                            objectName: "Bip01 L Toe02"
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(5.02914e-08, -2.98023e-08, -0.0371325)
                        rotation: Qt.quaternion(0.0301066, -0.0366932, 0.990711, -0.127431)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.180457, -9.31323e-10, 3.72529e-09)
                            rotation: Qt.quaternion(0.997967, 3.73288e-09, -4.6661e-10, -0.0637323)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.175976, 1.86265e-09, 0)
                                rotation: Qt.quaternion(0.994694, -0.0123485, 0.0335301, 0.096477)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_R_Toe0
                                    objectName: "Bip01 R Toe0"
                                    position: Qt.vector3d(0.0379309, 0.0640722, 3.72529e-09)
                                    rotation: Qt.quaternion(0.707107, 4.01944e-13, -6.4311e-13, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Toe01
                                        objectName: "Bip01 R Toe01"
                                        Node {
                                            id: bip01_R_Toe02
                                            objectName: "Bip01 R Toe02"
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0129367, 0.00684478, -1.00117e-08)
                        rotation: Qt.quaternion(0.99938, -0.0348815, 0.00016313, 0.00476034)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0530968, -3.83416e-05, 2.32831e-10)
                            rotation: Qt.quaternion(0.999391, -3.72756e-09, -1.16486e-10, -0.0348819)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0482679, -4.59086e-05, 0)
                                rotation: Qt.quaternion(0.99923, -0.0392338, 3.01152e-05, -3.32925e-06)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0579277, -5.30407e-05, 4.65661e-10)
                                    rotation: Qt.quaternion(0.999962, 2.16849e-19, 3.49259e-10, 0.00872189)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0666232, -1.45305e-05, 4.65661e-10)
                                        rotation: Qt.quaternion(0.972398, 1.18762e-07, -4.88337e-07, 0.233329)
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-0.0311202, 0.0151725, 0.0434191)
                                            rotation: Qt.quaternion(0.180935, 0.615451, -0.147939, 0.752726)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0482723, -1.86265e-09, 1.49012e-08)
                                                rotation: Qt.quaternion(0.802904, -0.0108739, 0.568607, 0.178641)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.111398, 0, 1.49012e-08)
                                                    rotation: Qt.quaternion(0.989709, -1.88201e-09, 2.94065e-09, -0.143097)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.103146, 9.31323e-09, 0)
                                                        rotation: Qt.quaternion(0.706958, -0.706395, 0.0246554, -0.0246751)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0164674, 0.0044955, -0.0170225)
                                                            rotation: Qt.quaternion(0.965758, 0.0441144, 0.226963, 0.117699)
                                                            scale: Qt.vector3d(1, 1, 1)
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
                                                            position: Qt.vector3d(0.0297583, -0.00386307, -0.000441429)
                                                            rotation: Qt.quaternion(0.999762, -0.000398023, -0.0218038, 8.80635e-06)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0143889, 0, 0)
                                                                rotation: Qt.quaternion(0.922283, -1.5147e-09, 2.0196e-09, 0.386516)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.014853, 1.49012e-08, 9.31323e-10)
                                                                    rotation: Qt.quaternion(0.743404, 5.32432e-09, -2.34897e-09, 0.668843)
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
                                            rotation: Qt.quaternion(0.180937, -0.615451, 0.147937, 0.752727)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0497205, 0, 2.98023e-08)
                                                rotation: Qt.quaternion(0.810076, -0.0266782, -0.584786, -0.0330194)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.115854, 0, 0)
                                                    rotation: Qt.quaternion(0.740681, 2.43619e-09, 2.98629e-09, -0.671857)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.101271, -7.45058e-09, 1.49012e-08)
                                                        rotation: Qt.quaternion(0.66591, 0.745216, -0.0260104, -0.0232424)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.0153367, 0.00109714, 0.0166449)
                                                            rotation: Qt.quaternion(0.916224, -0.099457, -0.211055, 0.325728)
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
                                                            position: Qt.vector3d(0.0268375, -0.00427338, 0.000442065)
                                                            rotation: Qt.quaternion(0.999762, 0.000521874, 0.0218038, 1.16033e-05)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0143889, -7.45058e-09, -7.45058e-09)
                                                                rotation: Qt.quaternion(0.868338, -3.68684e-10, 3.1964e-17, 0.495973)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.0148531, 1.49012e-08, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.841201, 2.76784e-10, 2.76784e-10, 0.540722)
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
                                            position: Qt.vector3d(0.0204699, -1.49012e-08, 4.65661e-10)
                                            rotation: Qt.quaternion(0.993857, 0.0772478, -0.0285073, -0.0739488)
                                            Node {
                                                id: dummy08
                                                objectName: "Dummy08"
                                                position: Qt.vector3d(0.0103863, 0.00548044, -0.00144017)
                                                rotation: Qt.quaternion(0.601872, 9.78813e-08, 6.9864e-07, -0.798593)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone02
                                                    objectName: "Bone02"
                                                }
                                            }
                                            Node {
                                                id: dummy05
                                                objectName: "Dummy05"
                                                position: Qt.vector3d(0.0144737, 0.0371827, -0.00082106)
                                                rotation: Qt.quaternion(0.601872, 9.78813e-08, 6.9864e-07, -0.798593)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone09
                                                    objectName: "Bone09"
                                                }
                                            }
                                            Node {
                                                id: dummy04
                                                objectName: "Dummy04"
                                                position: Qt.vector3d(0.0301393, 0.0398463, -0.00088975)
                                                rotation: Qt.quaternion(0.601872, 9.78813e-08, 6.9864e-07, -0.798593)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone05
                                                    objectName: "Bone05"
                                                }
                                            }
                                            Node {
                                                id: dummy03
                                                objectName: "Dummy03"
                                                position: Qt.vector3d(0.0477819, 0.0397249, -0.00079803)
                                                rotation: Qt.quaternion(0.601872, 9.78813e-08, 6.9864e-07, -0.798593)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone07
                                                    objectName: "Bone07"
                                                }
                                            }
                                            Node {
                                                id: dummy10
                                                objectName: "Dummy10"
                                                position: Qt.vector3d(0.016406, -0.0196878, -0.00099219)
                                                rotation: Qt.quaternion(0.601872, 9.78813e-08, 6.9864e-07, -0.798593)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone13
                                                    objectName: "Bone13"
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
        id: look_idle_timeline
        objectName: "look_idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2143
        currentFrame: 0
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
            target: dummy10
            property: "position"
            keyframeSource: "animations/dummy10_position_0.qad"
        }
        KeyframeGroup {
            target: dummy10
            property: "rotation"
            keyframeSource: "animations/dummy10_rotation_0.qad"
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
            target: bip01_L_Toe02
            property: "position"
            keyframeSource: "animations/bip01_L_Toe02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe02
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe02_rotation_0.qad"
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
            target: bip01_R_Toe02
            property: "position"
            keyframeSource: "animations/bip01_R_Toe02_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe02
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe02_rotation_0.qad"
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
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "look_idle": look_idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        look_idle_timeline,
    ]
}
