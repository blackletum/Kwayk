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
    readonly property alias leftHand: bip01_L_Hand
    readonly property alias rightHand: bip01_R_Hand

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_back_png_texture
        objectName: "images/back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/back.png"
    }
    Texture {
        id: images_C_InHead_Base1_png_texture
        objectName: "images/C_InHead_Base1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/C_InHead_Base1.png"
    }
    Texture {
        id: images_face2_png_texture
        objectName: "images/face2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/face2.png"
    }
    Texture {
        id: images_headside_png_texture
        objectName: "images/headside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/headside.png"
    }
    Texture {
        id: images_centerarm_png_texture
        objectName: "images/centerarm.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/centerarm.png"
    }
    Texture {
        id: images_forehead_png_texture
        objectName: "images/forehead.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/forehead.png"
    }
    Texture {
        id: images_handback_png_texture
        objectName: "images/handback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/handback.png"
    }
    Texture {
        id: images_arm_png_texture
        objectName: "images/arm.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/arm.png"
    }
    Texture {
        id: images_chrome_nihilanth_png_texture
        objectName: "images/chrome_nihilanth.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chrome_nihilanth.png"
    }
    Texture {
        id: images_leg_png_texture
        objectName: "images/leg.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/leg.png"
    }
    Texture {
        id: images_front_torso_png_texture
        objectName: "images/front_torso.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/front_torso.png"
    }
    Texture {
        id: images_torso_side__png_texture
        objectName: "images/torso(side).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/torso(side).png"
    }
    StudioMaterial {
        id: front_torso_material
        objectName: "front_torso"
        colorMap: images_front_torso_png_texture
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
            bip01_L_Arm,
            bip01_L_Arm1,
            bip01_R_Arm,
            bip01_R_Arm1,
            bip01_Head,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_L_Arm2,
            bip01_R_Arm2,
            bone26,
            bip01_L_Hand,
            bip01_L_Finger0,
            bip01_L_Finger01,
            bip01_L_Finger02,
            bip01_L_Finger1,
            bip01_L_Finger11,
            bip01_L_Finger12,
            bone43,
            bone44,
            bip01_R_Hand,
            bip01_R_Finger0,
            bip01_R_Finger01,
            bip01_R_Finger02,
            bip01_R_Finger1,
            bip01_R_Finger11,
            bip01_R_Finger12,
            bone48,
            bone49,
            bone50,
            bone01,
            bone02,
            bone03,
            bone04,
            bone05,
            bone25,
            bone27,
            bone28,
            bone29,
            bone30,
            bone34,
            bone37,
            bone38,
            bone39,
            bone13,
            bone14,
            bone15,
            bone16,
            bone17,
            bone07,
            bone08,
            bone09,
            bone10,
            bone11
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -7.40681, 1, -2.98023e-07, -2.47359e-06, 0.0323924, -2.44379e-06, 3.73035e-13, -1, 0.0422569, 0, 0, 0, 1),
            Qt.matrix4x4(0.174346, 0.984685, -1.43126e-06, -7.82681, 0.984685, -0.174346, 2.56429e-06, 1.41927, 2.30529e-06, -1.85641e-06, -1, 0.042271, 0, 0, 0, 1),
            Qt.matrix4x4(0.0269601, 0.999637, -7.94391e-07, -8.67731, 0.999637, -0.02696, 1.32471e-06, 0.139667, 1.33261e-06, -8.29816e-07, -1, 0.0422622, 0, 0, 0, 1),
            Qt.matrix4x4(-0.12967, 0.991557, -9.91746e-07, -9.60118, 0.991557, 0.129671, 1.18421e-06, -1.37792, 1.33261e-06, -8.29816e-07, -1, 0.0422622, 0, 0, 0, 1),
            Qt.matrix4x4(-0.223033, -0.0902767, -0.970622, 0.546615, -0.964087, -0.126859, 0.23333, 1.44385, -0.144197, 0.987804, -0.0587407, -10.2992, 0, 0, 0, 1),
            Qt.matrix4x4(0.0334222, -0.759656, -0.649466, 6.8977, -0.629103, 0.488951, -0.604282, -6.04839, 0.776603, 0.428777, -0.46156, -4.92652, 0, 0, 0, 1),
            Qt.matrix4x4(-0.22303, -0.0902749, 0.970622, 0.464571, -0.964087, -0.126859, -0.233327, 1.46356, 0.144196, -0.987804, -0.0587398, 10.3042, 0, 0, 0, 1),
            Qt.matrix4x4(0.0404254, -0.77008, 0.636664, 6.97139, -0.623637, 0.478391, 0.618238, -6.01085, -0.780668, -0.42204, -0.460912, 4.89423, 0, 0, 0, 1),
            Qt.matrix4x4(0.655784, 0.754948, -1.88883e-06, -7.97088, 0.754948, -0.655784, 2.24847e-06, 6.78945, 4.88612e-07, -2.90048e-06, -1, 0.0422838, 0, 0, 0, 1),
            Qt.matrix4x4(0.0480403, -0.811834, -0.581908, 5.79258, 0.217216, 0.577129, -0.787235, -4.5681, 0.974941, -0.0885805, 0.204068, 0.76556, 0, 0, 0, 1),
            Qt.matrix4x4(-0.205883, -0.706777, 0.676815, 5.2072, 0.0842784, -0.701869, -0.707303, 3.3123, 0.974941, -0.0885805, 0.204068, 0.76556, 0, 0, 0, 1),
            Qt.matrix4x4(0.0486779, -0.800595, 0.597226, 5.65303, 0.218521, 0.591985, 0.775759, -4.73928, -0.974618, 0.0927442, 0.203764, -0.813493, 0, 0, 0, 1),
            Qt.matrix4x4(-0.206747, -0.722024, -0.660255, 5.36365, 0.0858873, -0.685624, 0.722872, 3.12603, -0.974617, 0.0927442, 0.203764, -0.813493, 0, 0, 0, 1),
            Qt.matrix4x4(0.629867, -0.542924, 0.555428, 6.38525, -0.0124374, -0.722069, -0.691709, 4.39734, 0.776603, 0.428777, -0.46156, -4.92652, 0, 0, 0, 1),
            Qt.matrix4x4(0.624376, -0.558209, -0.546404, 6.50419, -0.0266807, -0.714342, 0.699288, 4.251, -0.780668, -0.42204, -0.460912, 4.89423, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 2.40788, 6.40751e-07, 1, -8.29816e-07, -8.7962, -6.67391e-07, -8.29815e-07, -1, 0.0268992, 0, 0, 0, 1),
            Qt.matrix4x4(0.348457, -0.930574, 0.112293, 6.4522, 0.014374, 0.125093, 0.992041, 0.378288, -0.937214, -0.34407, 0.0569656, 4.0092, 0, 0, 0, 1),
            Qt.matrix4x4(0.55043, -0.827115, 0.11361, 4.45249, 0.00482199, 0.139226, 0.990249, 0.363964, -0.834867, -0.544515, 0.0806227, 5.28512, 0, 0, 0, 1),
            Qt.matrix4x4(0.339108, -0.393404, 0.85454, 2.61671, -0.433592, 0.740767, 0.51309, -2.80936, -0.834867, -0.544515, 0.0806228, 5.28512, 0, 0, 0, 1),
            Qt.matrix4x4(-0.109237, 0.307446, 0.945274, -0.815285, -0.539503, 0.780372, -0.316158, -3.36983, -0.834867, -0.544515, 0.0806228, 5.28512, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0853229, -0.948624, 0.304683, 6.61916, 0.0218084, 0.303947, 0.952439, -0.690096, -0.996114, 0.0879096, -0.00524568, 1.10416, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0568196, -0.596037, 0.800944, 4.56224, 0.067284, 0.79813, 0.598716, -4.09953, -0.996114, 0.0879096, -0.00524569, 1.10416, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0501126, -0.516837, 0.854616, 3.66328, 0.0724178, 0.851558, 0.519234, -4.47102, -0.996114, 0.0879096, -0.00524569, 1.10416, 0, 0, 0, 1),
            Qt.matrix4x4(1.51561e-06, -3.57532e-07, -1, -0.990321, 0.580447, 0.814297, 4.9372e-07, -6.90063, 0.814298, -0.580447, 1.52376e-06, 2.79507, 0, 0, 0, 1),
            Qt.matrix4x4(1.51561e-06, -3.57532e-07, -1, -0.593331, 0.580447, 0.814297, 4.9372e-07, -7.1328, 0.814298, -0.580447, 1.52376e-06, 2.79008, 0, 0, 0, 1),
            Qt.matrix4x4(0.335477, -0.933511, -0.126537, 6.46536, 0.0132298, 0.138976, -0.990207, 0.365301, 0.941955, 0.330518, 0.0589736, -3.90416, 0, 0, 0, 1),
            Qt.matrix4x4(0.560528, -0.821132, -0.107477, 4.36359, 0.0142759, 0.139343, -0.990141, 0.465499, 0.828012, 0.553467, 0.0898281, -5.3155, 0, 0, 0, 1),
            Qt.matrix4x4(0.284496, -0.276645, -0.917894, 2.21859, -0.483174, 0.785583, -0.386524, -3.03811, 0.828012, 0.553467, 0.0898281, -5.3155, 0, 0, 0, 1),
            Qt.matrix4x4(-0.126018, 0.339796, -0.932018, -0.905043, -0.546365, 0.760403, 0.351103, -3.32861, 0.828012, 0.553467, 0.0898281, -5.3155, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0729957, -0.945284, -0.317977, 6.57626, 0.0232043, 0.317132, -0.948097, -0.716313, 0.997062, -0.0765853, -0.00121458, -1.17401, 0, 0, 0, 1),
            Qt.matrix4x4(-0.049624, -0.63381, -0.771895, 4.75361, 0.0583461, 0.769687, -0.635749, -3.81303, 0.997062, -0.0765853, -0.00121457, -1.17401, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0480804, -0.613455, -0.788264, 4.28304, 0.0596245, 0.786007, -0.615335, -3.92643, 0.997062, -0.0765853, -0.00121457, -1.17401, 0, 0, 0, 1),
            Qt.matrix4x4(1.45286e-07, -1.28336e-06, -1, 1.27873, 2.68221e-07, 1, -1.03749e-06, -7.19827, 1, -8.94067e-08, 1.52737e-07, -1.70424, 0, 0, 0, 1),
            Qt.matrix4x4(1.45286e-07, -1.28336e-06, -1, 1.14911, 2.68221e-07, 1, -1.03749e-06, -7.24275, 1, -8.94067e-08, 1.52737e-07, -1.72976, 0, 0, 0, 1),
            Qt.matrix4x4(1.45286e-07, -1.28336e-06, -1, 0.745765, 2.68221e-07, 1, -1.03749e-06, -7.42599, 1, -8.94067e-08, 1.52737e-07, -1.87152, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45057e-07, 5.41187e-07, 2.80797, 7.74862e-07, 1, -9.00484e-07, -12.4435, -5.11386e-07, -9.00484e-07, -1, 0.16936, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45057e-07, 5.41187e-07, 2.66891, 7.74862e-07, 1, -9.00484e-07, -13.7576, -5.11386e-07, -9.00484e-07, -1, 0.16936, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45057e-07, 5.41187e-07, 1.77197, 7.74862e-07, 1, -9.00484e-07, -14.7032, -5.11386e-07, -9.00484e-07, -1, 0.16936, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45057e-07, 5.41187e-07, 1.18792, 7.74862e-07, 1, -9.00484e-07, -14.9257, -5.11386e-07, -9.00484e-07, -1, 0.16936, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 7.45057e-07, 5.41187e-07, 0.513481, 7.74862e-07, 1, -9.00484e-07, -15.03, -5.11386e-07, -9.00484e-07, -1, 0.169361, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 0.985499, 6.40751e-07, 1, -8.29816e-07, -9.24621, -6.67391e-07, -8.29815e-07, -1, 0.0268992, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 3.44454, 6.40751e-07, 1, -8.29816e-07, -9.03728, -6.67391e-07, -8.29815e-07, -1, 0.0268992, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 3.9267, 6.40751e-07, 1, -8.29816e-07, -9.29443, -6.67391e-07, -8.29815e-07, -1, -0.0739439, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 4.29636, 6.40751e-07, 1, -8.29816e-07, -9.44712, -6.67391e-07, -8.29815e-07, -1, -0.220773, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 4.60173, 6.40751e-07, 1, -8.29816e-07, -9.27836, -6.67391e-07, -8.29815e-07, -1, -0.379034, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 3.73383, 6.40751e-07, 1, -8.29816e-07, -8.57922, -6.67391e-07, -8.29815e-07, -1, 0.0269055, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 3.91843, 6.40751e-07, 1, -8.29816e-07, -9.29937, -6.67391e-07, -8.29815e-07, -1, 0.118984, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 4.28005, 6.40751e-07, 1, -8.29816e-07, -9.45206, -6.67391e-07, -8.29815e-07, -1, 0.248289, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 6.10948e-07, 6.97192e-07, 4.64971, 6.40751e-07, 1, -8.29816e-07, -9.25115, -6.67391e-07, -8.29815e-07, -1, 0.446583, 0, 0, 0, 1),
            Qt.matrix4x4(0.600917, 4.29225e-07, 0.799311, 1.93371, 9.02878e-07, 1, -1.28588e-06, -12.4095, -0.799311, 1.47852e-06, 0.600917, 0.24043, 0, 0, 0, 1),
            Qt.matrix4x4(0.600917, 4.29225e-07, 0.799311, 1.70837, 9.02878e-07, 1, -1.28588e-06, -13.6257, -0.799311, 1.47852e-06, 0.600917, 0.227879, 0, 0, 0, 1),
            Qt.matrix4x4(0.600917, 4.29225e-07, 0.799311, 0.907867, 9.02878e-07, 1, -1.28588e-06, -14.6839, -0.799311, 1.47852e-06, 0.600917, 0.203634, 0, 0, 0, 1),
            Qt.matrix4x4(0.600917, 4.29225e-07, 0.799311, 0.503316, 9.02878e-07, 1, -1.28588e-06, -14.8393, -0.799311, 1.47852e-06, 0.600917, 0.218118, 0, 0, 0, 1),
            Qt.matrix4x4(0.600917, 4.29225e-07, 0.799311, -0.134457, 9.02878e-07, 1, -1.28588e-06, -14.9839, -0.799311, 1.47852e-06, 0.600917, 0.218118, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616651, 1.16543e-06, 0.787237, -2.15494, 7.57478e-08, 1, -1.39893e-06, -12.4509, -0.787237, -7.99322e-07, -0.616651, 0.472242, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616651, 1.16543e-06, 0.787237, -1.96299, 7.57478e-08, 1, -1.39893e-06, -13.7177, -0.787237, -7.99322e-07, -0.616651, 0.472242, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616651, 1.16543e-06, 0.787237, -1.23134, 7.57478e-08, 1, -1.39893e-06, -14.6438, -0.787237, -7.99322e-07, -0.616651, 0.47355, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616651, 1.16543e-06, 0.787237, -0.673896, 7.57478e-08, 1, -1.39893e-06, -14.873, -0.787237, -7.99322e-07, -0.616651, 0.475276, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616651, 1.16543e-06, 0.787237, -0.194907, 7.57478e-08, 1, -1.39893e-06, -14.9862, -0.787237, -7.99322e-07, -0.616651, 0.475557, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: back_material
        objectName: "back"
        colorMap: images_back_png_texture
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
        id: torso_side__material
        objectName: "torso(side)"
        colorMap: images_torso_side__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: face2_material
        objectName: "face2"
        colorMap: images_face2_png_texture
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
        id: chrome_nihilanth_material
        objectName: "chrome_nihilanth"
        colorMap: images_chrome_nihilanth_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: centerarm_material
        objectName: "centerarm"
        colorMap: images_centerarm_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: forehead_material
        objectName: "forehead"
        colorMap: images_forehead_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: leg_material
        objectName: "leg"
        colorMap: images_leg_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: handback_material
        objectName: "handback"
        colorMap: images_handback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: arm_material
        objectName: "arm"
        colorMap: images_arm_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: nihilanth
        objectName: "nihilanth"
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
                    back_material,
                    torso_side__material,
                    front_torso_material,
                    leg_material,
                    chrome_nihilanth_material,
                    arm_material,
                    handback_material,
                    forehead_material,
                    centerarm_material,
                    headside_material,
                    face2_material,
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
                position: Qt.vector3d(-0.0209835, -3.33873, 0.204918)
                rotation: Qt.quaternion(-0.418186, 0.570225, -0.570193, -0.418143)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(0.180396, 1.86265e-09, 0)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-4.76837e-07, 9.53674e-07, 0.423903)
                        rotation: Qt.quaternion(-0.202939, 0.105182, 0.888198, 0.398568)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(1.64304, 2.08616e-07, 1.19209e-07)
                            rotation: Qt.quaternion(0.843888, 5.51805e-09, 8.82888e-09, -0.53652)
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(4.76837e-07, -2.38419e-07, -0.423903)
                        rotation: Qt.quaternion(0.188986, 0.0997261, 0.888924, -0.405158)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(1.64303, -1.3411e-07, 1.19209e-07)
                            rotation: Qt.quaternion(0.83404, 0, -8.93312e-09, -0.551704)
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.547534, -0.0005759, 7.50646e-07)
                        rotation: Qt.quaternion(0.999647, -2.48584e-06, -5.66235e-07, 0.0265651)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.734606, -0.000804305, -1.86265e-09)
                            rotation: Qt.quaternion(0.994974, 5.47552e-07, 4.47421e-07, -0.100132)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(1.02123, -0.000561118, 0)
                                rotation: Qt.quaternion(0.994974, 1.82818e-12, 5.71306e-14, -0.100135)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_Neck
                                    objectName: "Bip01 Neck"
                                    position: Qt.vector3d(0.713427, -4.30942e-05, -1.86265e-09)
                                    rotation: Qt.quaternion(0.882163, 2.98656e-08, -1.11764e-06, 0.470944)
                                    Node {
                                        id: bip01_L_Arm
                                        objectName: "Bip01 L Arm"
                                        position: Qt.vector3d(7.7486e-07, 7.55191e-05, 0.453576)
                                        rotation: Qt.quaternion(0.314478, 0.476749, -0.361838, 0.736809)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bip01_L_Arm1
                                            objectName: "Bip01 L Arm1"
                                            position: Qt.vector3d(1.06908, 0, -2.38419e-07)
                                            rotation: Qt.quaternion(0.764965, 0.590003, 0.224752, -0.127324)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm2
                                                objectName: "Bip01 L Arm2"
                                                position: Qt.vector3d(2.04745, 1.04308e-07, -2.98023e-07)
                                                rotation: Qt.quaternion(0.732378, 0, 5.08657e-09, -0.680898)
                                                Node {
                                                    id: bip01_L_Hand
                                                    objectName: "Bip01 L Hand"
                                                    position: Qt.vector3d(2.61158, -4.76837e-07, -3.57628e-07)
                                                    rotation: Qt.quaternion(-0.164855, 0.930787, 0.290635, -0.148289)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_L_Finger0
                                                        objectName: "Bip01 L Finger0"
                                                        position: Qt.vector3d(0.93207, -0.0612795, -0.141053)
                                                        rotation: Qt.quaternion(0.993541, 0.00103706, 0.113147, 0.0085134)
                                                        Node {
                                                            id: bip01_L_Finger01
                                                            objectName: "Bip01 L Finger01"
                                                            position: Qt.vector3d(0.630556, 0, 6.85453e-07)
                                                            rotation: Qt.quaternion(0.896976, -7.26805e-09, 0, 0.44208)
                                                            Node {
                                                                id: bip01_L_Finger02
                                                                objectName: "Bip01 L Finger02"
                                                                position: Qt.vector3d(0.584986, -4.76837e-07, -6.03497e-07)
                                                                rotation: Qt.quaternion(0.908235, 8.20336e-09, -2.81991e-09, 0.418461)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: bip01_L_Finger1
                                                        objectName: "Bip01 L Finger1"
                                                        position: Qt.vector3d(0.937465, -0.14091, 0.158643)
                                                        rotation: Qt.quaternion(0.971271, -0.0160194, -0.219613, 0.090258)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger11
                                                            objectName: "Bip01 L Finger11"
                                                            position: Qt.vector3d(0.52458, -2.38419e-07, -4.76837e-07)
                                                            rotation: Qt.quaternion(0.952444, -7.82259e-09, -7.82259e-09, 0.304715)
                                                            Node {
                                                                id: bip01_L_Finger12
                                                                objectName: "Bip01 L Finger12"
                                                                position: Qt.vector3d(0.487489, 0, 2.38419e-07)
                                                                rotation: Qt.quaternion(0.99885, -1.49183e-08, -3.72958e-09, 0.0479541)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: bone42
                                                        objectName: "Bone42"
                                                        position: Qt.vector3d(0.217039, 0.138886, -0.121509)
                                                        rotation: Qt.quaternion(0.329567, -0.578999, 0.668198, -0.331145)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bone43
                                                            objectName: "Bone43"
                                                            position: Qt.vector3d(-0.182649, 0.0589186, 4.76837e-07)
                                                            rotation: Qt.quaternion(1, 0, 9.09495e-13, 1.0842e-19)
                                                            Node {
                                                                id: bone44
                                                                objectName: "Bone44"
                                                                position: Qt.vector3d(-0.39699, 0.23217, 0.00499868)
                                                                rotation: Qt.quaternion(1, 0, 9.09495e-13, 1.0842e-19)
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
                                        position: Qt.vector3d(7.45058e-07, 7.80821e-05, -0.453576)
                                        rotation: Qt.quaternion(0.322285, -0.460584, 0.354885, 0.747029)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bip01_R_Arm1
                                            objectName: "Bip01 R Arm1"
                                            position: Qt.vector3d(1.06908, 5.96046e-08, 3.27826e-07)
                                            rotation: Qt.quaternion(0.766312, -0.593492, -0.214648, -0.120247)
                                            Node {
                                                id: bip01_R_Arm2
                                                objectName: "Bip01 R Arm2"
                                                position: Qt.vector3d(2.04745, 2.23517e-07, -1.19209e-07)
                                                rotation: Qt.quaternion(0.744053, -5.00675e-09, -4.50608e-08, -0.66812)
                                                Node {
                                                    id: bip01_R_Hand
                                                    objectName: "Bip01 R Hand"
                                                    position: Qt.vector3d(2.61158, -2.38419e-07, 2.38419e-07)
                                                    rotation: Qt.quaternion(0.162482, 0.934585, 0.278505, 0.150286)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_R_Finger0
                                                        objectName: "Bip01 R Finger0"
                                                        position: Qt.vector3d(0.910389, -0.1047, 0.149662)
                                                        rotation: Qt.quaternion(0.992013, 0.000550818, -0.126135, -7.00104e-05)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_R_Finger01
                                                            objectName: "Bip01 R Finger01"
                                                            position: Qt.vector3d(0.630556, 1.19209e-07, 4.02331e-07)
                                                            rotation: Qt.quaternion(0.861766, 6.48428e-09, -8.64571e-09, 0.507306)
                                                            Node {
                                                                id: bip01_R_Finger02
                                                                objectName: "Bip01 R Finger02"
                                                                position: Qt.vector3d(0.584987, -4.76837e-07, 2.08616e-07)
                                                                rotation: Qt.quaternion(0.928881, 0, 1.10289e-08, 0.370379)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: bip01_R_Finger1
                                                        objectName: "Bip01 R Finger1"
                                                        position: Qt.vector3d(0.914944, -0.126359, -0.150523)
                                                        rotation: Qt.quaternion(0.974061, 0.0171992, 0.206887, 0.0900401)
                                                        Node {
                                                            id: bip01_R_Finger11
                                                            objectName: "Bip01 R Finger11"
                                                            position: Qt.vector3d(0.52458, -2.38419e-07, 0)
                                                            rotation: Qt.quaternion(0.961301, 1.93763e-09, 7.75052e-09, 0.275501)
                                                            Node {
                                                                id: bip01_R_Finger12
                                                                objectName: "Bip01 R Finger12"
                                                                position: Qt.vector3d(0.369309, 0, 2.38419e-07)
                                                                rotation: Qt.quaternion(0.999914, 7.45122e-09, -7.45122e-09, 0.0130831)
                                                            }
                                                        }
                                                    }
                                                    Node {
                                                        id: bone48
                                                        objectName: "Bone48"
                                                        position: Qt.vector3d(0.15562, 0.122036, 0.155721)
                                                        rotation: Qt.quaternion(0.742878, 0.106777, 0.132744, 0.647387)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bone49
                                                            objectName: "Bone49"
                                                            position: Qt.vector3d(0.129621, 0.0444779, 0.0255189)
                                                            rotation: Qt.quaternion(1, 1.49012e-08, -1.81899e-12, -9.09495e-13)
                                                            Node {
                                                                id: bone50
                                                                objectName: "Bone50"
                                                                position: Qt.vector3d(0.403342, 0.183248, 0.14176)
                                                                rotation: Qt.quaternion(1, 1.49012e-08, -1.81899e-12, -9.09495e-13)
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
                                        position: Qt.vector3d(0.0967821, -5.96046e-08, 1.86265e-09)
                                        rotation: Qt.quaternion(0.997403, 9.11863e-13, 9.11863e-13, -0.0720284)
                                        Node {
                                            id: dummy05
                                            objectName: "Dummy05"
                                            position: Qt.vector3d(0.81063, -2.07779, 1.73086)
                                            rotation: Qt.quaternion(-0.398804, -0.250675, -0.114295, 0.874674)
                                            Node {
                                                id: bone13
                                                objectName: "Bone13"
                                                position: Qt.vector3d(0.0282795, -0.0351266, 0.019449)
                                                rotation: Qt.quaternion(0.6759, -1.64258e-16, 0.736993, -2.7558e-09)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone14
                                                    objectName: "Bone14"
                                                    position: Qt.vector3d(0.225346, 1.21624, 0.0125509)
                                                    rotation: Qt.quaternion(1, 0, 1.49012e-08, 1.86265e-09)
                                                    Node {
                                                        id: bone15
                                                        objectName: "Bone15"
                                                        position: Qt.vector3d(0.800499, 1.05818, 0.0242451)
                                                        rotation: Qt.quaternion(1, 0, 1.49012e-08, 1.86265e-09)
                                                        Node {
                                                            id: bone16
                                                            objectName: "Bone16"
                                                            position: Qt.vector3d(0.404551, 0.155443, -0.0144835)
                                                            rotation: Qt.quaternion(1, 0, 1.49012e-08, 1.86265e-09)
                                                            Node {
                                                                id: bone17
                                                                objectName: "Bone17"
                                                                position: Qt.vector3d(0.637774, 0.144563, 5.96046e-08)
                                                                rotation: Qt.quaternion(1, 0, 1.49012e-08, 1.86265e-09)
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: dummy04
                                            objectName: "Dummy04"
                                            position: Qt.vector3d(0.822008, -2.10025, -1.94849)
                                            rotation: Qt.quaternion(-0.186788, 0.812443, 0.37043, 0.409669)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone07
                                                objectName: "Bone07"
                                                position: Qt.vector3d(-0.00467408, -0.0170406, -0.0115401)
                                                rotation: Qt.quaternion(0.0138794, 9.31413e-10, 0.999904, 2.79424e-09)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bone08
                                                    objectName: "Bone08"
                                                    position: Qt.vector3d(-0.191947, 1.26685, 5.96046e-08)
                                                    rotation: Qt.quaternion(1, 2.79397e-09, -7.45058e-09, -1.86265e-09)
                                                    Node {
                                                        id: bone09
                                                        objectName: "Bone09"
                                                        position: Qt.vector3d(-0.731657, 0.926063, -0.00130743)
                                                        rotation: Qt.quaternion(1, 2.79397e-09, -7.45058e-09, -1.86265e-09)
                                                        Node {
                                                            id: bone10
                                                            objectName: "Bone10"
                                                            position: Qt.vector3d(-0.55744, 0.229194, -0.00172657)
                                                            rotation: Qt.quaternion(1, 2.79397e-09, -7.45058e-09, -1.86265e-09)
                                                            Node {
                                                                id: bone11
                                                                objectName: "Bone11"
                                                                position: Qt.vector3d(-0.478989, 0.113226, -0.000280201)
                                                                rotation: Qt.quaternion(1, 2.79397e-09, -7.45058e-09, -1.86265e-09)
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: dummy03
                                            objectName: "Dummy03"
                                            position: Qt.vector3d(3.19591, 0.725001, -0.115561)
                                            rotation: Qt.quaternion(-0.414859, -4.00827e-08, -1.11732e-06, 0.909886)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone01
                                                objectName: "Bone01"
                                                position: Qt.vector3d(-0.063314, 0.0361813, -0.0115371)
                                                rotation: Qt.quaternion(1, 0, 1.81899e-12, -3.72529e-09)
                                                Node {
                                                    id: bone02
                                                    objectName: "Bone02"
                                                    position: Qt.vector3d(0.13906, 1.31411, -1.49012e-07)
                                                    rotation: Qt.quaternion(1, 0, 1.81899e-12, -3.72529e-09)
                                                    Node {
                                                        id: bone03
                                                        objectName: "Bone03"
                                                        position: Qt.vector3d(0.896935, 0.945606, -1.41561e-07)
                                                        rotation: Qt.quaternion(1, 0, 1.81899e-12, -3.72529e-09)
                                                        Node {
                                                            id: bone04
                                                            objectName: "Bone04"
                                                            position: Qt.vector3d(0.584051, 0.222496, -1.49012e-07)
                                                            rotation: Qt.quaternion(1, 0, 1.81899e-12, -3.72529e-09)
                                                            Node {
                                                                id: bone05
                                                                objectName: "Bone05"
                                                                position: Qt.vector3d(0.67444, 0.104295, -1.56462e-07)
                                                                rotation: Qt.quaternion(1, 0, 1.81899e-12, -3.72529e-09)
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
                                id: dummy08
                                objectName: "Dummy08"
                                position: Qt.vector3d(0.482819, 0.764358, -0.0244961)
                                rotation: Qt.quaternion(0.69751, 7.16576e-07, 6.97516e-07, -0.716575)
                                Node {
                                    id: bone25
                                    objectName: "Bone25"
                                    position: Qt.vector3d(-0.114083, 0.106257, 0.0398608)
                                    rotation: Qt.quaternion(0.945573, 2.40461e-13, 0, 0.325409)
                                    Node {
                                        id: bone26
                                        objectName: "Bone26"
                                        position: Qt.vector3d(-1.42238, -0.45002, 0)
                                        rotation: Qt.quaternion(0.999762, 9.09711e-13, 9.09711e-13, -0.0217943)
                                        Node {
                                            id: bone27
                                            objectName: "Bone27"
                                            position: Qt.vector3d(-1.03665, 0.241082, 3.72529e-09)
                                            rotation: Qt.quaternion(1, 9.09495e-13, 0, 0)
                                            Node {
                                                id: bone28
                                                objectName: "Bone28"
                                                position: Qt.vector3d(-0.482164, 0.257154, 0.100843)
                                                rotation: Qt.quaternion(0.982468, 4.62862e-13, 2.77717e-12, -0.18643)
                                                Node {
                                                    id: bone29
                                                    objectName: "Bone29"
                                                    position: Qt.vector3d(-0.369659, 0.152685, 0.146829)
                                                    rotation: Qt.quaternion(0.957615, 4.74875e-13, 0, -0.288051)
                                                    Node {
                                                        id: bone30
                                                        objectName: "Bone30"
                                                        position: Qt.vector3d(-0.305371, -0.168757, 0.158261)
                                                        rotation: Qt.quaternion(1, -4.54747e-13, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: bone33
                                                objectName: "Bone33"
                                                position: Qt.vector3d(-0.168758, -0.0803607, -6.29947e-06)
                                                rotation: Qt.quaternion(0.979946, 0, -1.10639e-19, 0.199264)
                                                Node {
                                                    id: bone34
                                                    objectName: "Bone34"
                                                    position: Qt.vector3d(-0.120541, -0.377695, 0)
                                                    rotation: Qt.quaternion(0.992014, -1.83363e-12, 4.58408e-13, 0.126131)
                                                }
                                            }
                                            Node {
                                                id: bone37
                                                objectName: "Bone37"
                                                position: Qt.vector3d(-0.473889, 0.262093, -0.0920848)
                                                rotation: Qt.quaternion(0.97817, 4.64896e-13, 9.29792e-13, -0.207804)
                                                Node {
                                                    id: bone38
                                                    objectName: "Bone38"
                                                    position: Qt.vector3d(-0.361624, 0.152686, -0.129304)
                                                    rotation: Qt.quaternion(0.965962, 0, 0, -0.258684)
                                                    Node {
                                                        id: bone39
                                                        objectName: "Bone39"
                                                        position: Qt.vector3d(-0.369659, -0.200902, -0.198295)
                                                        rotation: Qt.quaternion(1, -2.27374e-13, 0, 7.45058e-09)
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
        id: float_timeline
        objectName: "float"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 3750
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
            target: bone05
            property: "position"
            keyframeSource: "animations/bone05_position_0.qad"
        }
        KeyframeGroup {
            target: bone05
            property: "rotation"
            keyframeSource: "animations/bone05_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "float": float_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        float_timeline,
    ]
}
