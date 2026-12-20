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
        id: images_ZOM2_CrabSide2_png_texture
        objectName: "images/ZOM2_CrabSide2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ZOM2_CrabSide2.png"
    }
    Texture {
        id: images_SCIZOM3_LegFrnt2_png_texture
        objectName: "images/SCIZOM3_LegFrnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCIZOM3_LegFrnt2.png"
    }
    Texture {
        id: images_SCIZOM3_Arm_L1_png_texture
        objectName: "images/SCIZOM3_Arm_L1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCIZOM3_Arm_L1.png"
    }
    Texture {
        id: images_ZOM3_Claw1_png_texture
        objectName: "images/ZOM3_Claw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ZOM3_Claw1.png"
    }
    Texture {
        id: images_Sci3_Shoe__png_texture
        objectName: "images/Sci3(Shoe).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(Shoe).png"
    }
    Texture {
        id: images_SCIZOM3_Arm_R1_png_texture
        objectName: "images/SCIZOM3_Arm_R1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCIZOM3_Arm_R1.png"
    }
    Texture {
        id: images_ZOM2_CClaws2_png_texture
        objectName: "images/ZOM2_CClaws2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ZOM2_CClaws2.png"
    }
    Texture {
        id: images_SCIZOM3_Pelvis_png_texture
        objectName: "images/SCIZOM3_Pelvis.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCIZOM3_Pelvis.png"
    }
    Texture {
        id: images_ZOM2_CClaws3_png_texture
        objectName: "images/ZOM2_CClaws3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ZOM2_CClaws3.png"
    }
    Texture {
        id: images_ZOM2_Teeth1_png_texture
        objectName: "images/ZOM2_Teeth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ZOM2_Teeth1.png"
    }
    Texture {
        id: images_SCIZOM3_Back2_png_texture
        objectName: "images/SCIZOM3_Back2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCIZOM3_Back2.png"
    }
    Texture {
        id: images_ZOM2_CrabFoot1_png_texture
        objectName: "images/ZOM2_CrabFoot1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ZOM2_CrabFoot1.png"
    }
    Texture {
        id: images_SCIZOM3_LegBack1_png_texture
        objectName: "images/SCIZOM3_LegBack1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCIZOM3_LegBack1.png"
    }
    Texture {
        id: images_ZOM2_CrabSide1_png_texture
        objectName: "images/ZOM2_CrabSide1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ZOM2_CrabSide1.png"
    }
    Texture {
        id: images_ZOM2_Face1_png_texture
        objectName: "images/ZOM2_Face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ZOM2_Face1.png"
    }
    Texture {
        id: images_SCIZOM3_LegFrnt1_png_texture
        objectName: "images/SCIZOM3_LegFrnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCIZOM3_LegFrnt1.png"
    }
    Texture {
        id: images_ZOM2_CrabButt1_png_texture
        objectName: "images/ZOM2_CrabButt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ZOM2_CrabButt1.png"
    }
    Texture {
        id: images_SCIZOM3_Chest1_png_texture
        objectName: "images/SCIZOM3_Chest1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCIZOM3_Chest1.png"
    }
    Texture {
        id: images_SCIZOM3_Back1_png_texture
        objectName: "images/SCIZOM3_Back1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCIZOM3_Back1.png"
    }
    StudioMaterial {
        id: scizom3_LegBack1_material
        objectName: "SCIZOM3_LegBack1"
        colorMap: images_SCIZOM3_LegBack1_png_texture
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
            bip01_Head,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_L_Arm1,
            bip01_R_Arm1,
            bone04,
            bone01,
            bone07,
            bip01_R_Arm2,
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
            bip01_R_Hand,
            bip01_R_Finger0,
            bip01_R_Finger01,
            bip01_R_Finger02,
            bip01_R_Finger1,
            bip01_R_Finger11,
            bip01_R_Finger12,
            bip01_R_Finger2,
            bip01_R_Finger21,
            bip01_R_Finger22,
            bip01_R_Finger3,
            bip01_R_Finger31,
            bip01_R_Finger32,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_R_Leg1,
            bip01_R_Foot,
            bip01_R_Leg
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.334225, 1, -2.98023e-07, -2.47359e-06, 8.52073e-08, -2.44379e-06, 3.73035e-13, -1, -0.00582129, 0, 0, 0, 1),
            Qt.matrix4x4(0.29299, 0.956116, -1.72474e-06, -0.332625, 0.956116, -0.29299, 2.63496e-06, 0.101963, 2.0438e-06, -2.42106e-06, -1, -0.00582047, 0, 0, 0, 1),
            Qt.matrix4x4(0.29299, 0.956116, -1.72474e-06, -0.376101, 0.956116, -0.29299, 2.63496e-06, 0.101997, 2.0438e-06, -2.42106e-06, -1, -0.00582047, 0, 0, 0, 1),
            Qt.matrix4x4(0.326163, 0.945314, -1.63178e-06, -0.414094, 0.945314, -0.326163, 2.69352e-06, 0.116545, 2.0438e-06, -2.42106e-06, -1, -0.00582047, 0, 0, 0, 1),
            Qt.matrix4x4(0.326163, 0.945314, -1.63178e-06, -0.455898, 0.945314, -0.326163, 2.69352e-06, 0.116586, 2.0438e-06, -2.42106e-06, -1, -0.00582047, 0, 0, 0, 1),
            Qt.matrix4x4(0.325409, 0.945573, -1.63392e-06, -0.523049, 0.945573, -0.325409, 2.69222e-06, 0.117023, 2.0438e-06, -2.42106e-06, -1, -0.00582047, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0646497, -0.187858, -0.980066, 0.0659793, -0.945573, 0.32541, 9.31323e-08, -0.116182, 0.318923, 0.926724, -0.198671, -0.503929, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0646486, -0.187855, 0.980067, 0.0773887, -0.945573, 0.32541, 8.19564e-08, -0.116183, -0.318924, -0.926725, -0.198668, 0.501616, 0, 0, 0, 1),
            Qt.matrix4x4(-0.415258, -0.875811, -0.245999, 0.447255, -0.90633, 0.421572, 0.0290387, -0.164795, 0.0782738, 0.235015, -0.968835, -0.201613, 0, 0, 0, 1),
            Qt.matrix4x4(-0.412181, -0.867063, 0.279836, 0.44318, -0.906366, 0.421496, -0.0290286, -0.165094, -0.0927801, -0.265599, -0.959609, 0.206008, 0, 0, 0, 1),
            Qt.matrix4x4(0.999391, -0.0348828, 1.09722e-06, -0.0185394, 0.0348829, 0.999391, -1.7215e-06, -0.445291, -1.06631e-06, 1.75873e-06, 1, 0.0243664, 0, 0, 0, 1),
            Qt.matrix4x4(0.999391, -0.0348828, 1.09722e-06, -0.0195757, 0.0348829, 0.999391, -1.7215e-06, -0.453548, -1.06631e-06, 1.75873e-06, 1, -0.0258051, 0, 0, 0, 1),
            Qt.matrix4x4(1, -8.94067e-07, 1.014e-06, -0.0173534, 9.83481e-07, 1, -1.79323e-06, -0.374117, -1.0438e-06, 1.79323e-06, 1, -0.0272941, 0, 0, 0, 1),
            Qt.matrix4x4(0.0345538, -0.964045, 0.263486, 0.332125, -0.995087, -0.00871191, 0.0986216, -0.0192052, -0.0927801, -0.265599, -0.959609, 0.206008, 0, 0, 0, 1),
            Qt.matrix4x4(0.0355808, -0.971856, -0.232873, 0.335704, -0.996297, -0.0162441, -0.0844329, -0.0158437, 0.0782738, 0.235015, -0.968835, -0.201613, 0, 0, 0, 1),
            Qt.matrix4x4(-0.130504, -0.883102, -0.450666, 0.150355, -0.989718, 0.142877, 0.00662876, -0.0415933, 0.0585359, 0.446897, -0.892668, -0.242816, 0, 0, 0, 1),
            Qt.matrix4x4(-0.539203, -0.547404, 0.640007, 0.219927, -0.409989, -0.493195, -0.767247, 0.0136336, 0.735642, -0.676098, 0.0415022, 0.182845, 0, 0, 0, 1),
            Qt.matrix4x4(-0.566475, -0.580458, 0.584956, 0.199171, -0.371397, -0.453829, -0.810002, -0.000253515, 0.735642, -0.676098, 0.0415022, 0.182844, 0, 0, 0, 1),
            Qt.matrix4x4(-0.675063, -0.736812, -0.0373995, 0.130291, 0.0558651, -0.000503871, -0.998438, -0.102045, 0.735642, -0.676098, 0.0415022, 0.182844, 0, 0, 0, 1),
            Qt.matrix4x4(-0.737145, -0.666848, 0.109232, 0.136308, -0.663545, 0.744893, 0.0695906, -0.144852, -0.127772, -0.0211821, -0.991577, -0.150333, 0, 0, 0, 1),
            Qt.matrix4x4(-0.822279, -0.556747, 0.11785, 0.078104, -0.554554, 0.830412, 0.0537194, -0.157245, -0.127772, -0.0211821, -0.991577, -0.150333, 0, 0, 0, 1),
            Qt.matrix4x4(-0.979641, 0.158785, 0.122842, -0.0761512, 0.154845, 0.987086, -0.0410391, -0.143972, -0.127772, -0.0211821, -0.991577, -0.150333, 0, 0, 0, 1),
            Qt.matrix4x4(-0.354131, -0.876727, -0.325486, 0.115911, -0.93508, 0.337428, 0.108479, -0.0625576, 0.0147213, 0.342771, -0.939303, -0.230446, 0, 0, 0, 1),
            Qt.matrix4x4(-0.845392, -0.497377, -0.194753, 0.0275265, -0.533944, 0.796947, 0.282454, -0.0990398, 0.0147213, 0.342771, -0.939304, -0.230446, 0, 0, 0, 1),
            Qt.matrix4x4(-0.993055, 0.114678, 0.0262846, -0.0880891, 0.116727, 0.932393, 0.342079, -0.0561221, 0.0147213, 0.342771, -0.939303, -0.230446, 0, 0, 0, 1),
            Qt.matrix4x4(-0.606851, -0.587868, -0.534924, 0.014559, -0.784004, 0.553368, 0.281285, -0.0738329, 0.130651, 0.590081, -0.796702, -0.273881, 0, 0, 0, 1),
            Qt.matrix4x4(-0.896537, -0.272752, -0.349038, -0.0521946, -0.423263, 0.759876, 0.493394, -0.0562757, 0.130651, 0.590081, -0.796702, -0.273881, 0, 0, 0, 1),
            Qt.matrix4x4(-0.869626, 0.454114, 0.193732, -0.105657, 0.476111, 0.667522, 0.57248, 0.0495992, 0.130651, 0.590081, -0.796702, -0.273881, 0, 0, 0, 1),
            Qt.matrix4x4(-0.385798, -0.85836, 0.3382, 0.155317, -0.922425, 0.365684, -0.124131, -0.0764406, -0.0171246, -0.359853, -0.932852, 0.225396, 0, 0, 0, 1),
            Qt.matrix4x4(-0.619778, -0.438563, -0.650798, 0.188554, -0.370085, -0.567942, 0.735173, 0.0371677, -0.692035, 0.696494, 0.189692, -0.199692, 0, 0, 0, 1),
            Qt.matrix4x4(-0.687119, -0.55503, -0.468839, 0.155892, -0.221259, -0.454795, 0.862674, 0.00217258, -0.692035, 0.696494, 0.189692, -0.199692, 0, 0, 0, 1),
            Qt.matrix4x4(-0.677761, -0.717363, 0.161339, 0.104697, 0.24845, -0.0169137, 0.968497, -0.0789852, -0.692035, 0.696494, 0.189692, -0.199692, 0, 0, 0, 1),
            Qt.matrix4x4(-0.608621, -0.779119, -0.150183, 0.160226, -0.788644, 0.614817, 0.00645855, -0.14123, 0.0873032, 0.122372, -0.988637, 0.119017, 0, 0, 0, 1),
            Qt.matrix4x4(-0.950809, -0.285866, -0.119347, 0.00719361, -0.297223, 0.950424, 0.0913952, -0.177406, 0.0873032, 0.122372, -0.988637, 0.119017, 0, 0, 0, 1),
            Qt.matrix4x4(-0.968147, 0.244206, -0.0552664, -0.103082, 0.234668, 0.961971, 0.139794, -0.145034, 0.0873032, 0.122372, -0.988637, 0.119017, 0, 0, 0, 1),
            Qt.matrix4x4(-0.320874, -0.899368, 0.296948, 0.125071, -0.947115, 0.30343, -0.104425, -0.0669454, 0.00381361, -0.314751, -0.949167, 0.216488, 0, 0, 0, 1),
            Qt.matrix4x4(-0.854413, -0.494201, 0.160448, 0.0224322, -0.51958, 0.810369, -0.270812, -0.106174, 0.00381361, -0.314751, -0.949167, 0.216488, 0, 0, 0, 1),
            Qt.matrix4x4(-0.996662, 0.0762042, -0.0292743, -0.0792015, 0.0815446, 0.946111, -0.31341, -0.0737038, 0.00381361, -0.314751, -0.949167, 0.216488, 0, 0, 0, 1),
            Qt.matrix4x4(-0.382764, -0.730173, 0.565986, 0.043086, -0.91668, 0.376338, -0.134421, -0.0766126, -0.114851, -0.570279, -0.813382, 0.260013, 0, 0, 0, 1),
            Qt.matrix4x4(-0.966483, -0.125109, 0.224186, -0.0595033, -0.22961, 0.811868, -0.536796, -0.0484384, -0.114851, -0.570279, -0.813382, 0.260013, 0, 0, 0, 1),
            Qt.matrix4x4(-0.941389, 0.323912, -0.0941752, -0.115541, 0.31717, 0.754893, -0.574056, 0.0150451, -0.114851, -0.570279, -0.813382, 0.260013, 0, 0, 0, 1),
            Qt.matrix4x4(0.151744, -0.98842, 1.20615e-06, 0.330355, 0.98842, 0.151744, -1.44495e-06, -0.0507168, 1.21539e-06, 1.41145e-06, 1, 0.0448689, 0, 0, 0, 1),
            Qt.matrix4x4(-0.22029, -0.975435, 1.65108e-06, 0.176369, 0.975434, -0.22029, -9.03672e-07, 0.0148178, 1.21539e-06, 1.41145e-06, 1, 0.0448689, 0, 0, 0, 1),
            Qt.matrix4x4(-3.12923e-07, -1, 1.41145e-06, 0.0184641, 1, -2.83124e-07, -1.24519e-06, 0.0110211, 1.21539e-06, 1.41145e-06, 1, 0.0448689, 0, 0, 0, 1),
            Qt.matrix4x4(-0.22029, -0.975435, 1.65108e-06, 0.176369, 0.975434, -0.22029, -9.03672e-07, 0.0148179, 1.21539e-06, 1.41145e-06, 1, -0.0332273, 0, 0, 0, 1),
            Qt.matrix4x4(-3.12923e-07, -1, 1.41145e-06, 0.0184641, 1, -2.83124e-07, -1.24519e-06, 0.0110211, 1.21539e-06, 1.41145e-06, 1, -0.0332273, 0, 0, 0, 1),
            Qt.matrix4x4(0.151744, -0.98842, 1.20615e-06, 0.330355, 0.98842, 0.151744, -1.44495e-06, -0.0507167, 1.21539e-06, 1.41145e-06, 1, -0.0332273, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: scizom3_Back2_material
        objectName: "SCIZOM3_Back2"
        colorMap: images_SCIZOM3_Back2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: scizom3_LegFrnt1_material
        objectName: "SCIZOM3_LegFrnt1"
        colorMap: images_SCIZOM3_LegFrnt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: scizom3_Pelvis_material
        objectName: "SCIZOM3_Pelvis"
        colorMap: images_SCIZOM3_Pelvis_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_Shoe__material
        objectName: "Sci3(Shoe)"
        colorMap: images_Sci3_Shoe__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: scizom3_Back1_material
        objectName: "SCIZOM3_Back1"
        colorMap: images_SCIZOM3_Back1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: scizom3_LegFrnt2_material
        objectName: "SCIZOM3_LegFrnt2"
        colorMap: images_SCIZOM3_LegFrnt2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: scizom3_Arm_L1_material
        objectName: "SCIZOM3_Arm_L1"
        colorMap: images_SCIZOM3_Arm_L1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: zom3_Claw1_material
        objectName: "ZOM3_Claw1"
        colorMap: images_ZOM3_Claw1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: scizom3_Arm_R1_material
        objectName: "SCIZOM3_Arm_R1"
        colorMap: images_SCIZOM3_Arm_R1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: zom2_CClaws2_material
        objectName: "ZOM2_CClaws2"
        colorMap: images_ZOM2_CClaws2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: zom2_CClaws3_material
        objectName: "ZOM2_CClaws3"
        colorMap: images_ZOM2_CClaws3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: zom2_Teeth1_material
        objectName: "ZOM2_Teeth1"
        colorMap: images_ZOM2_Teeth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: zom2_CrabSide2_material
        objectName: "ZOM2_CrabSide2"
        colorMap: images_ZOM2_CrabSide2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: zom2_CrabFoot1_material
        objectName: "ZOM2_CrabFoot1"
        colorMap: images_ZOM2_CrabFoot1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: zom2_CrabSide1_material
        objectName: "ZOM2_CrabSide1"
        colorMap: images_ZOM2_CrabSide1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: zom2_Face1_material
        objectName: "ZOM2_Face1"
        colorMap: images_ZOM2_Face1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: zom2_CrabButt1_material
        objectName: "ZOM2_CrabButt1"
        colorMap: images_ZOM2_CrabButt1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: scizom3_Chest1_material
        objectName: "SCIZOM3_Chest1"
        colorMap: images_SCIZOM3_Chest1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: zombie
        objectName: "zombie"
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
                    scizom3_Back1_material,
                    scizom3_Chest1_material,
                    zom2_CrabButt1_material,
                    zom2_Face1_material,
                    zom2_CrabSide1_material,
                    zom2_CrabFoot1_material,
                    zom2_CrabSide2_material,
                    zom2_Teeth1_material,
                    zom2_CClaws3_material,
                    zom2_CClaws2_material,
                    scizom3_Arm_R1_material,
                    zom3_Claw1_material,
                    scizom3_Arm_L1_material,
                    scizom3_LegFrnt2_material,
                    sci3_Shoe__material,
                    scizom3_Pelvis_material,
                    scizom3_Back2_material,
                    scizom3_LegBack1_material,
                    scizom3_LegFrnt1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.00678062, 0.369827, -0.00311453)
                rotation: Qt.quaternion(0.500012, -0.500012, 0.499988, 0.499988)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(0, -0.000156255, 0)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-5.96046e-08, 6.98492e-08, 0.044478)
                        rotation: Qt.quaternion(7.04305e-07, 0.154026, 0.988067, -6.15829e-07)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.183287, 0, 0)
                            rotation: Qt.quaternion(0.982525, 0, 4.62835e-13, -0.18613)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.183287, 0, 3.72529e-09)
                                rotation: Qt.quaternion(0.999469, 0, -3.43606e-14, 0.0325757)
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(5.96046e-08, -4.00469e-08, -0.044478)
                        rotation: Qt.quaternion(0.00355448, 0.0577146, 0.994491, -0.087433)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.183287, 3.72529e-09, 3.72529e-09)
                            rotation: Qt.quaternion(0.982525, 0, 1.89577e-09, -0.18613)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.183287, -1.86265e-09, 3.72529e-09)
                                rotation: Qt.quaternion(0.987854, -0.0865918, -0.0127664, 0.128388)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0155911, -3.30901e-05, 2.00234e-08)
                        rotation: Qt.quaternion(0.988968, -2.39835e-06, -8.64806e-07, 0.148129)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0495315, -3.32966e-05, -4.65661e-10)
                            rotation: Qt.quaternion(0.99905, 0.043587, -3.11054e-05, 1.36475e-06)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0476261, -3.32817e-05, 0)
                                rotation: Qt.quaternion(0.998479, 0.0523003, -0.000953764, 0.0174241)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0476249, -4.05908e-05, -1.86265e-09)
                                    rotation: Qt.quaternion(1, 3.72529e-09, 0, 7.45058e-09)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0581104, -1.27852e-05, 0)
                                        rotation: Qt.quaternion(0.999658, 0, -9.31641e-10, -0.0261635)
                                        Node {
                                            id: bip01_Head
                                            objectName: "Bip01 Head"
                                            position: Qt.vector3d(0.0183053, 2.23517e-08, -3.72529e-09)
                                            rotation: Qt.quaternion(0.995072, -0.0957771, 0.000867949, 0.0256579)
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(1.19209e-07, 1.27107e-05, 0.0337714)
                                            rotation: Qt.quaternion(-0.0199477, 0.632771, 0.016308, 0.77391)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0523914, -3.72529e-08, 0)
                                                rotation: Qt.quaternion(0.818511, -0.0284189, 0.564206, 0.104423)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.175957, 0, -1.49012e-08)
                                                    rotation: Qt.quaternion(0.825908, -9.02108e-09, -4.51054e-09, -0.563805)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.147963, 2.98023e-08, 0)
                                                        rotation: Qt.quaternion(0.946822, 0.00986904, -0.0709745, -0.313676)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(-0.00863535, 0.00401244, -0.00941686)
                                                            rotation: Qt.quaternion(0.569965, 0.554812, 0.58331, -0.16454)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0241927, -1.49012e-08, 0)
                                                                rotation: Qt.quaternion(0.991456, 0, 3.00591e-08, 0.130439)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.0383627, 0, 0)
                                                                    rotation: Qt.quaternion(0.945573, -1.08342e-08, 0, 0.325409)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0557302, 2.78354e-05, -0.0215233)
                                                            rotation: Qt.quaternion(0.963181, -0.0808838, 0.243629, -0.0799097)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0422466, -2.98023e-08, 0)
                                                                rotation: Qt.quaternion(0.997567, 2.80078e-09, 1.86719e-09, 0.0697214)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0406299, 2.98023e-08, 0)
                                                                    rotation: Qt.quaternion(0.930487, 2.50224e-09, -2.0018e-09, 0.366324)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0587268, 2.98023e-08, 0)
                                                            rotation: Qt.quaternion(0.931913, 0.00811493, 0.0605709, 0.357496)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0391488, 0, -2.98023e-08)
                                                                rotation: Qt.quaternion(0.848205, -1.31759e-08, 4.39197e-09, 0.529668)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0691769, 7.45058e-09, 0)
                                                                    rotation: Qt.quaternion(0.942699, -1.97586e-09, -3.95173e-09, 0.333644)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0583433, 0.000470459, 0.0227791)
                                                            rotation: Qt.quaternion(0.995503, 0.0266613, -0.0895367, -0.0157198)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0404949, -1.49012e-08, 0)
                                                                rotation: Qt.quaternion(0.866165, 4.3009e-09, -1.50531e-08, 0.499757)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0570548, 2.98023e-08, -1.49012e-08)
                                                                    rotation: Qt.quaternion(0.777371, 4.79217e-09, -2.39608e-09, 0.629043)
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
                                            position: Qt.vector3d(5.96046e-08, 1.28746e-05, -0.0337714)
                                            rotation: Qt.quaternion(-0.0199462, -0.632771, -0.0163104, 0.77391)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0523913, 7.45058e-09, 5.96046e-08)
                                                rotation: Qt.quaternion(0.805181, 0.303086, -0.509396, 0.018404)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.175957, -2.98023e-08, -1.49012e-08)
                                                    rotation: Qt.quaternion(0.817046, -2.27973e-09, 5.55684e-09, -0.576572)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.156506, 2.98023e-08, 0)
                                                        rotation: Qt.quaternion(0.974433, 0.0460265, 0.0413818, 0.215984)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(-0.00587571, 0.00321627, 0.0157195)
                                                            rotation: Qt.quaternion(-0.46463, 0.565433, 0.623034, 0.276105)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                                position: Qt.vector3d(0.0423371, -7.45058e-09, 0)
                                                                rotation: Qt.quaternion(0.999962, 0, 9.31358e-09, -0.00871985)
                                                                Node {
                                                                    id: bip01_R_Finger02
                                                                    objectName: "Bip01 R Finger02"
                                                                    position: Qt.vector3d(0.0281987, 7.45058e-09, 2.98023e-08)
                                                                    rotation: Qt.quaternion(0.945573, -7.87943e-09, 1.96986e-09, 0.325409)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger1
                                                            objectName: "Bip01 R Finger1"
                                                            position: Qt.vector3d(0.0498253, 0.000340879, 0.0248685)
                                                            rotation: Qt.quaternion(0.863292, -0.15076, -0.197256, 0.439418)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0599656, 2.98023e-08, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.953763, -4.88236e-10, -3.66177e-10, 0.300558)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.023793, -1.86265e-08, 0)
                                                                    rotation: Qt.quaternion(0.963667, -7.24827e-10, -4.83218e-10, 0.267106)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger2
                                                            objectName: "Bip01 R Finger2"
                                                            position: Qt.vector3d(0.0532301, -0.000838906, 0.00337312)
                                                            rotation: Qt.quaternion(0.950782, 0.00845491, -0.0247627, -0.308753)
                                                            Node {
                                                                id: bip01_R_Finger21
                                                                objectName: "Bip01 R Finger21"
                                                                position: Qt.vector3d(0.0452105, -2.98023e-08, 1.49012e-08)
                                                                rotation: Qt.quaternion(0.939753, 3.96412e-09, 1.18923e-08, 0.341854)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_R_Finger22
                                                                    objectName: "Bip01 R Finger22"
                                                                    position: Qt.vector3d(0.0492352, 2.98023e-08, -2.98023e-08)
                                                                    rotation: Qt.quaternion(0.87049, 4.27953e-09, 8.55906e-09, 0.492186)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger3
                                                            objectName: "Bip01 R Finger3"
                                                            position: Qt.vector3d(0.0516218, -9.37581e-05, -0.0161369)
                                                            rotation: Qt.quaternion(0.87912, -0.0595958, 0.11608, -0.458391)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger31
                                                                objectName: "Bip01 R Finger31"
                                                                position: Qt.vector3d(0.0443401, 1.49012e-08, -4.47035e-08)
                                                                rotation: Qt.quaternion(0.945571, 9.84931e-09, 7.87945e-09, 0.325415)
                                                                Node {
                                                                    id: bip01_R_Finger32
                                                                    objectName: "Bip01 R Finger32"
                                                                    position: Qt.vector3d(0.0529519, 0, 0)
                                                                    rotation: Qt.quaternion(0.961301, 3.87526e-09, -7.75052e-09, 0.275501)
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
                                    id: bone04
                                    objectName: "Bone04"
                                    position: Qt.vector3d(0.0194711, 0.00431345, 0.0211239)
                                    rotation: Qt.quaternion(-5.50333e-07, 0.804049, 0.594563, 2.18917e-07)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                                Node {
                                    id: bone01
                                    objectName: "Bone01"
                                    position: Qt.vector3d(0.0288016, 0.00268993, -0.0360401)
                                    rotation: Qt.quaternion(-5.50333e-07, 0.804049, 0.594563, 2.18917e-07)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                            }
                        }
                        Node {
                            id: bone07
                            objectName: "Bone07"
                            position: Qt.vector3d(0.0343777, 0.0101932, -0.0377243)
                            rotation: Qt.quaternion(-5.49686e-07, 0.804049, 0.594563, 2.15382e-07)
                            scale: Qt.vector3d(1, 1, 1)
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
            target: bip01_R_Finger32
            property: "position"
            keyframeSource: "animations/bip01_R_Finger32_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger32
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger32_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger31
            property: "position"
            keyframeSource: "animations/bip01_R_Finger31_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger31
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger31_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger3
            property: "position"
            keyframeSource: "animations/bip01_R_Finger3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger3
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger3_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger22
            property: "position"
            keyframeSource: "animations/bip01_R_Finger22_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger22
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger21
            property: "position"
            keyframeSource: "animations/bip01_R_Finger21_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger21
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger21_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger2
            property: "position"
            keyframeSource: "animations/bip01_R_Finger2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger2
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger2_rotation_0.qad"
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
            target: bip01_L_Finger22
            property: "position"
            keyframeSource: "animations/bip01_L_Finger22_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Finger22
            property: "rotation"
            keyframeSource: "animations/bip01_L_Finger22_rotation_0.qad"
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
