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
    readonly property alias spine: bip01_Spine
    readonly property alias eye: attachment0
    readonly property alias leftHand: attachment2
    readonly property alias rightHand: attachment1

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_GARG_Pelvis1_png_texture
        objectName: "images/GARG_Pelvis1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Pelvis1.png"
    }
    Texture {
        id: images_Tounge1_png_texture
        objectName: "images/Tounge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Tounge1.png"
    }
    Texture {
        id: images_GARG_Chrome2_png_texture
        objectName: "images/GARG_Chrome2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Chrome2.png"
    }
    Texture {
        id: images_GARG_Claw1_png_texture
        objectName: "images/GARG_Claw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Claw1.png"
    }
    Texture {
        id: images_GARG_Arms1_png_texture
        objectName: "images/GARG_Arms1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Arms1.png"
    }
    Texture {
        id: images_GARG_BFoot1_png_texture
        objectName: "images/GARG_BFoot1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_BFoot1.png"
    }
    Texture {
        id: images_GARG_Side2_png_texture
        objectName: "images/GARG_Side2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Side2.png"
    }
    Texture {
        id: images_GARG_Side1_png_texture
        objectName: "images/GARG_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Side1.png"
    }
    Texture {
        id: images_GARG_Jaw2_png_texture
        objectName: "images/GARG_Jaw2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Jaw2.png"
    }
    Texture {
        id: images_GARG_SClaw1_png_texture
        objectName: "images/GARG_SClaw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_SClaw1.png"
    }
    Texture {
        id: images_GARG_Stomach1_png_texture
        objectName: "images/GARG_Stomach1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Stomach1.png"
    }
    Texture {
        id: images_GARG_Leg1_png_texture
        objectName: "images/GARG_Leg1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Leg1.png"
    }
    Texture {
        id: images_GARG_Throat1_png_texture
        objectName: "images/GARG_Throat1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Throat1.png"
    }
    Texture {
        id: images_GARG_Jaw1_png_texture
        objectName: "images/GARG_Jaw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Jaw1.png"
    }
    Texture {
        id: images_GARG_Spine1_png_texture
        objectName: "images/GARG_Spine1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Spine1.png"
    }
    Texture {
        id: images_GARG_Coccyx1_png_texture
        objectName: "images/GARG_Coccyx1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Coccyx1.png"
    }
    Texture {
        id: images_GARG_Spine3_png_texture
        objectName: "images/GARG_Spine3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Spine3.png"
    }
    Texture {
        id: images_GARG_S_Rim1_png_texture
        objectName: "images/GARG_S-Rim1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_S-Rim1.png"
    }
    Texture {
        id: images_GARG_Face1_png_texture
        objectName: "images/GARG_Face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Face1.png"
    }
    Texture {
        id: images_GARG_Temple1_png_texture
        objectName: "images/GARG_Temple1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GARG_Temple1.png"
    }
    Skin {
        id: skin
        joints: [
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_R_Leg,
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_Spine3,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_R_Arm1,
            bip01_Spine4,
            bip01_Head,
            bone07,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_L_Toe0,
            bip01_L_Toe1,
            bip01_L_Toe2,
            bip01_R_Leg1,
            bip01_R_Foot,
            bip01_R_Toe0,
            bip01_R_Toe1,
            bip01_R_Toe2,
            bone39,
            bone15,
            bone16,
            bone17,
            bone10,
            bone11,
            bone12,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bone26,
            bone23,
            bip01_R_Arm2,
            bone20,
            bone29,
            bone36,
            bone33,
            bone01,
            bone02,
            bone03,
            bone04
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.139104, 0.990278, -1.65825e-07, -0.991375, 0.990278, -0.139104, -2.462e-06, 0.171169, -2.4449e-06, 1.62865e-07, -1, 0.0112162, 0, 0, 0, 1),
            Qt.matrix4x4(-0.513387, -0.857305, 0.0382578, 0.856925, -0.858133, 0.512525, -0.0304408, -0.551309, 0.00648898, -0.0484582, -0.998804, -0.240574, 0, 0, 0, 1),
            Qt.matrix4x4(-0.51096, -0.857263, -0.0633963, 0.86567, -0.859484, 0.510732, 0.0209824, -0.547278, 0.0143912, 0.0652093, -0.997768, 0.246473, 0, 0, 0, 1),
            Qt.matrix4x4(0.165751, 0.986168, -1.23214e-06, -1.07747, 0.986168, -0.165751, 2.54336e-06, 0.235539, 2.32018e-06, -1.65206e-06, -1, 0.0112183, 0, 0, 0, 1),
            Qt.matrix4x4(0.334395, 0.942433, -1.77201e-06, -1.21537, 0.942433, -0.334395, 2.71861e-06, 0.453537, 1.98579e-06, -2.59449e-06, -1, 0.0112195, 0, 0, 0, 1),
            Qt.matrix4x4(0.760639, 0.649176, -2.17616e-06, -1.01826, 0.649175, -0.760639, 4.24035e-06, 1.11133, 1.11369e-06, -4.65348e-06, -1, 0.0112226, 0, 0, 0, 1),
            Qt.matrix4x4(0.996199, 0.0871114, -1.31075e-06, -0.36481, 0.0871113, -0.996199, 5.71605e-06, 1.62499, -7.91601e-07, -5.8239e-06, -1, 0.011225, 0, 0, 0, 1),
            Qt.matrix4x4(-0.240518, -0.102687, -0.965198, -0.206899, 0.295251, 0.939529, -0.173529, -1.61102, 0.92465, -0.326713, -0.195655, 0.356506, 0, 0, 0, 1),
            Qt.matrix4x4(-0.240536, -0.102746, 0.965187, -0.213678, 0.295247, 0.939519, 0.173592, -1.60803, -0.924647, 0.326724, -0.195653, -0.361115, 0, 0, 0, 1),
            Qt.matrix4x4(0.0624049, -0.979865, 0.189656, 1.47174, -0.996573, -0.0508414, 0.065242, 0.122624, -0.0542857, -0.193077, -0.97968, 0.784142, 0, 0, 0, 1),
            Qt.matrix4x4(0.953763, -0.300558, -2.46824e-08, 0.0794419, -0.300558, -0.953763, 5.78274e-06, 1.72594, -1.74536e-06, -5.52334e-06, -1, 0.0112249, 0, 0, 0, 1),
            Qt.matrix4x4(0.927555, -0.373686, -2.57573e-06, 0.0144118, -0.373686, -0.927555, -2.92328e-05, 1.7301, 8.55099e-06, 2.80621e-05, -1, 0.0111643, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 5.96348e-07, -1.05347e-05, 0.519706, 5.95775e-07, 1, 3.10775e-05, -1.3631, 1.0551e-05, 3.10621e-05, -1, -5.73731e-05, 0, 0, 0, 1),
            Qt.matrix4x4(0.2298, -0.972022, 0.0486517, 0.675555, -0.973217, -0.229841, 0.00482826, -0.112296, 0.00648898, -0.0484582, -0.998804, -0.240574, 0, 0, 0, 1),
            Qt.matrix4x4(-3.96217e-07, -1, 2.13832e-06, 0.25935, 1, -2.38217e-07, -1.11107e-06, 0.177899, 1.09756e-06, 2.13832e-06, 1, 0.254601, 0, 0, 0, 1),
            Qt.matrix4x4(-1.00872e-06, -0.000774436, -1, -0.415105, 7.23264e-07, 1, -0.000774466, -0.00563293, 1, -6.25648e-07, -1.11077e-06, 0.0717815, 0, 0, 0, 1),
            Qt.matrix4x4(1, -5.95846e-07, -1.11107e-06, -0.170793, 7.53846e-07, 1, -2.13832e-06, -0.0107358, 1.09756e-06, 2.13832e-06, 1, 0.254601, 0, 0, 0, 1),
            Qt.matrix4x4(1.15663e-06, -0.000688143, 1, 0.0940949, 7.84447e-07, 1, 0.000688203, -0.00354473, -1, 6.5545e-07, 1.11135e-06, -0.0721681, 0, 0, 0, 1),
            Qt.matrix4x4(0.226821, -0.972071, -0.0602583, 0.678406, -0.97383, -0.225448, -0.0287801, -0.107259, 0.0143912, 0.0652093, -0.997768, 0.246473, 0, 0, 0, 1),
            Qt.matrix4x4(-7.06173e-07, -1, 1.37836e-06, 0.25935, 1, -7.11009e-07, -1.47708e-06, 0.177908, 1.45752e-06, 1.40071e-06, 1, -0.261408, 0, 0, 0, 1),
            Qt.matrix4x4(1.54613e-06, -0.000770897, 1, -0.421913, 1.03519e-06, 1, 0.000770949, -0.00393507, -1, 1.09844e-06, 1.47738e-06, -0.0721773, 0, 0, 0, 1),
            Qt.matrix4x4(1, -1.06864e-06, -1.47708e-06, -0.170784, 1.0638e-06, 1, -1.37836e-06, -0.0107354, 1.45752e-06, 1.40071e-06, 1, -0.261408, 0, 0, 0, 1),
            Qt.matrix4x4(-1.36891e-06, -0.000773698, -1, 0.100902, 1.03294e-06, 1, -0.000773706, -0.00353131, 1, -1.09844e-06, -1.47678e-06, 0.0721773, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 5.96044e-07, 3.04403e-08, 0.470185, 6.55656e-07, 1, -1.57909e-06, -1.07963, -1.42124e-08, -1.59449e-06, -1, 2.01884e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04659e-07, 4.61134e-07, 0.195835, 8.49366e-07, 1, -1.82174e-06, -0.767853, -4.44907e-07, -1.83714e-06, -1, -0.138412, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04659e-07, 4.61134e-07, 0.246029, 8.49366e-07, 1, -1.82174e-06, -0.633369, -4.44907e-07, -1.83714e-06, -1, -0.138412, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04659e-07, 4.61134e-07, 0.419033, 8.49366e-07, 1, -1.82174e-06, -0.576163, -4.44907e-07, -1.83714e-06, -1, -0.121993, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04659e-07, 4.61134e-07, 0.197749, 8.49366e-07, 1, -1.82174e-06, -0.766014, -4.44907e-07, -1.83714e-06, -1, 0.136259, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04659e-07, 4.61134e-07, 0.246049, 8.49366e-07, 1, -1.82174e-06, -0.63153, -4.44907e-07, -1.83714e-06, -1, 0.136259, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04659e-07, 4.61134e-07, 0.417158, 8.49366e-07, 1, -1.82174e-06, -0.577166, -4.44907e-07, -1.83714e-06, -1, 0.121086, 0, 0, 0, 1),
            Qt.matrix4x4(0.0633228, -0.97636, -0.206666, 1.46051, -0.996676, -0.0512345, -0.0633339, 0.131376, 0.0512481, 0.20999, -0.976359, -0.805054, 0, 0, 0, 1),
            Qt.matrix4x4(0.574027, -0.806207, -0.143264, 0.71573, -0.817231, -0.553114, -0.161856, 0.591722, 0.0512481, 0.20999, -0.976359, -0.805054, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000113783, 2.17366e-05, 0.264685, 0.000113697, 1, 6.13158e-05, -0.602671, -2.18046e-05, 6.12761e-05, -1, -0.669851, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000113783, 2.17366e-05, 0.489378, 0.000113697, 1, 6.13158e-05, -0.789751, -2.18046e-05, 6.12761e-05, -1, -0.627754, 0, 0, 0, 1),
            Qt.matrix4x4(0.57319, -0.809402, 0.127757, 0.729872, -0.817622, -0.554608, 0.154609, 0.590112, -0.0542858, -0.193078, -0.979681, 0.784142, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000111482, -4.26809e-05, 0.481471, 0.000111586, 1, -2.69235e-06, -0.787798, 4.29411e-05, -2.65719e-06, -1, 0.626151, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000111482, -4.26809e-05, 0.256777, 0.000111586, 1, -2.69235e-06, -0.592799, 4.29411e-05, -2.65719e-06, -1, 0.68629, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000113783, 2.17366e-05, 0.387047, 0.000113697, 1, 6.13158e-05, -0.709733, -2.18046e-05, 6.12761e-05, -1, -0.651366, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 0.000111482, -4.26809e-05, 0.381122, 0.000111586, 1, -2.69235e-06, -0.706792, 4.29411e-05, -2.65719e-06, -1, 0.652347, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04661e-07, 4.61134e-07, 0.113804, 8.49366e-07, 1, -8.21741e-07, -2.00338, -4.44906e-07, -8.37137e-07, -1, 3.18181e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04661e-07, 4.61134e-07, 0.162973, 8.49366e-07, 1, -8.21741e-07, -1.97629, -4.44906e-07, -8.37137e-07, -1, 3.18181e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04661e-07, 4.61134e-07, 0.269338, 8.49366e-07, 1, -8.21741e-07, -1.91106, -4.44906e-07, -8.37137e-07, -1, 3.18181e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, 8.04661e-07, 4.61134e-07, 0.375703, 8.49366e-07, 1, -8.21741e-07, -1.84183, -4.44906e-07, -8.37137e-07, -1, 3.18181e-07, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: garg_Jaw1_material
        objectName: "GARG_Jaw1"
        colorMap: images_GARG_Jaw1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Pelvis1_material
        objectName: "GARG_Pelvis1"
        colorMap: images_GARG_Pelvis1_png_texture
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
        id: garg_S_Rim1_material
        objectName: "GARG_S-Rim1"
        colorMap: images_GARG_S_Rim1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Chrome2_material
        objectName: "GARG_Chrome2"
        colorMap: images_GARG_Chrome2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: garg_Claw1_material
        objectName: "GARG_Claw1"
        colorMap: images_GARG_Claw1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Temple1_material
        objectName: "GARG_Temple1"
        colorMap: images_GARG_Temple1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Arms1_material
        objectName: "GARG_Arms1"
        colorMap: images_GARG_Arms1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_BFoot1_material
        objectName: "GARG_BFoot1"
        colorMap: images_GARG_BFoot1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Face1_material
        objectName: "GARG_Face1"
        colorMap: images_GARG_Face1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Side2_material
        objectName: "GARG_Side2"
        colorMap: images_GARG_Side2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Side1_material
        objectName: "GARG_Side1"
        colorMap: images_GARG_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Spine3_material
        objectName: "GARG_Spine3"
        colorMap: images_GARG_Spine3_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Jaw2_material
        objectName: "GARG_Jaw2"
        colorMap: images_GARG_Jaw2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_SClaw1_material
        objectName: "GARG_SClaw1"
        colorMap: images_GARG_SClaw1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Coccyx1_material
        objectName: "GARG_Coccyx1"
        colorMap: images_GARG_Coccyx1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Stomach1_material
        objectName: "GARG_Stomach1"
        colorMap: images_GARG_Stomach1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Leg1_material
        objectName: "GARG_Leg1"
        colorMap: images_GARG_Leg1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Spine1_material
        objectName: "GARG_Spine1"
        colorMap: images_GARG_Spine1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: garg_Throat1_material
        objectName: "GARG_Throat1"
        colorMap: images_GARG_Throat1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: garg
        objectName: "garg"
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
                    garg_Pelvis1_material,
                    garg_S_Rim1_material,
                    garg_Temple1_material,
                    garg_Face1_material,
                    garg_Spine3_material,
                    garg_Coccyx1_material,
                    garg_Spine1_material,
                    garg_Jaw1_material,
                    garg_Throat1_material,
                    garg_Leg1_material,
                    garg_Stomach1_material,
                    garg_SClaw1_material,
                    garg_Jaw2_material,
                    garg_Side1_material,
                    garg_Side2_material,
                    garg_BFoot1_material,
                    garg_Arms1_material,
                    garg_Claw1_material,
                    garg_Chrome2_material,
                    tounge1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.00593894, 0.903769, 0.0570321)
                rotation: Qt.quaternion(-0.463936, 0.533655, -0.533633, -0.46391)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(-0.0604762, 9.31323e-10, 0.0197842)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-5.96046e-07, 4.47035e-07, 0.301069)
                        rotation: Qt.quaternion(-0.243363, -0.0271089, 0.013883, 0.969457)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.45067, 0, -2.98023e-08)
                            rotation: Qt.quaternion(0.822422, 2.83104e-10, -4.24656e-10, -0.568879)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.370193, 9.79344e-09, 1.49012e-08)
                                rotation: Qt.quaternion(-0.00607291, 0.957978, 0.285222, 0.029837)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.254038, 0.106118, -0.160509)
                                    rotation: Qt.quaternion(0.500193, -0.500193, 0.499807, 0.499807)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                                Node {
                                    id: bip01_L_Toe1
                                    objectName: "Bip01 L Toe1"
                                    position: Qt.vector3d(0.248615, 0.348693, 2.98023e-08)
                                    rotation: Qt.quaternion(0.707107, 5.08308e-13, -2.89957e-13, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                                Node {
                                    id: bip01_L_Toe2
                                    objectName: "Bip01 L Toe2"
                                    position: Qt.vector3d(0.255741, 0.105731, 0.160508)
                                    rotation: Qt.quaternion(0.500173, 0.500172, -0.499827, 0.499827)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(2.98023e-07, -3.8743e-07, -0.30107)
                        rotation: Qt.quaternion(-0.24336, 0.0334622, -0.00574641, 0.969342)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.45067, -5.96046e-08, 0)
                            rotation: Qt.quaternion(0.82282, 5.65934e-10, 8.489e-10, -0.568303)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.370193, -1.30385e-08, 1.49012e-08)
                                rotation: Qt.quaternion(0.0163874, 0.958073, 0.284507, -0.029724)
                                Node {
                                    id: bip01_R_Toe0
                                    objectName: "Bip01 R Toe0"
                                    position: Qt.vector3d(0.255741, 0.105731, 0.160508)
                                    rotation: Qt.quaternion(0.500193, 0.500193, -0.499807, 0.499807)
                                }
                                Node {
                                    id: bip01_R_Toe1
                                    objectName: "Bip01 R Toe1"
                                    position: Qt.vector3d(0.248615, 0.348693, 2.98023e-08)
                                    rotation: Qt.quaternion(0.707107, -2.26674e-12, 2.46191e-12, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                }
                                Node {
                                    id: bip01_R_Toe2
                                    objectName: "Bip01 R Toe2"
                                    position: Qt.vector3d(0.255741, 0.105731, -0.160509)
                                    rotation: Qt.quaternion(0.500193, -0.500193, 0.499807, 0.499807)
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0920486, -0.0352362, 1.8999e-07)
                        rotation: Qt.quaternion(0.99689, -2.45282e-06, -6.95474e-07, 0.0788116)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.198176, -0.000173986, -4.65661e-10)
                            rotation: Qt.quaternion(0.992013, 6.30679e-08, -4.96007e-07, 0.126135)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.222011, -0.000153065, 4.65661e-10)
                                rotation: Qt.quaternion(0.963668, -2.14732e-07, -1.09722e-06, 0.267103)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.222026, -0.000144005, 4.65661e-10)
                                    rotation: Qt.quaternion(0.963667, -2.14726e-07, -1.09722e-06, 0.267107)
                                    Node {
                                        id: bip01_Spine4
                                        objectName: "Bip01 Spine4"
                                        position: Qt.vector3d(0.221962, -9.32217e-05, 4.65661e-10)
                                        rotation: Qt.quaternion(0.980805, 9.74964e-08, -4.90402e-07, 0.194993)
                                        Node {
                                            id: bip01_Neck
                                            objectName: "Bip01 Neck"
                                            position: Qt.vector3d(0.126813, -5.76973e-05, 0)
                                            rotation: Qt.quaternion(0.998631, -1.19682e-05, 6.26876e-07, -0.0523068)
                                            Node {
                                                id: bip01_Head
                                                objectName: "Bip01 Head"
                                                position: Qt.vector3d(0.0725579, 0, 0)
                                                rotation: Qt.quaternion(0.999855, 1.7523e-05, -1.20137e-06, 0.0170519)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: attachment0
                                                    objectName: "attachment0"
                                                    position: Qt.vector3d(0.1, 0.17, 0)
                                                }
                                                Node {
                                                    id: dummy03
                                                    objectName: "Dummy03"
                                                    position: Qt.vector3d(-0.0100922, 0.274843, 0.00143183)
                                                    rotation: Qt.quaternion(0.190322, 6.96239e-07, -1.6629e-06, 0.981722)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bone07
                                                        objectName: "Bone07"
                                                    }
                                                }
                                            }
                                            Node {
                                                id: bip01_L_Arm
                                                objectName: "Bip01 L Arm"
                                                position: Qt.vector3d(-0.45369, 0.115869, 0.420722)
                                                rotation: Qt.quaternion(0.0150469, 0.62623, 0.100045, 0.773047)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm1
                                                    objectName: "Bip01 L Arm1"
                                                    position: Qt.vector3d(0.0687502, 2.38419e-07, 5.96046e-08)
                                                    rotation: Qt.quaternion(0.502864, -0.618971, 0.217729, -0.562669)
                                                    Node {
                                                        id: bip01_L_Arm2
                                                        objectName: "Bip01 L Arm2"
                                                        position: Qt.vector3d(0.541194, -3.72529e-09, 0)
                                                        rotation: Qt.quaternion(0.988418, -9.42236e-10, 3.48922e-09, -0.151759)
                                                        Node {
                                                            id: attachment2
                                                            objectName: "attachment2"
                                                            position: Qt.vector3d(0.53, 0.05, 0)
                                                        }
                                                        Node {
                                                            id: dummy08
                                                            objectName: "Dummy08"
                                                            position: Qt.vector3d(0.455473, -0.00415087, -0.000529647)
                                                            rotation: Qt.quaternion(0.460715, 0.0260984, 0.105514, 0.880867)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone36
                                                                objectName: "Bone36"
                                                            }
                                                        }
                                                        Node {
                                                            id: dummy09
                                                            objectName: "Dummy09"
                                                            position: Qt.vector3d(0.476605, 0.148689, -0.0106125)
                                                            rotation: Qt.quaternion(0.460715, 0.0260984, 0.105514, 0.880867)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone26
                                                                objectName: "Bone26"
                                                            }
                                                        }
                                                        Node {
                                                            id: dummy15
                                                            objectName: "Dummy15"
                                                            position: Qt.vector3d(0.446736, -0.14145, -0.000966728)
                                                            rotation: Qt.quaternion(0.460715, 0.0260984, 0.105514, 0.880867)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone23
                                                                objectName: "Bone23"
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: bip01_R_Arm
                                                objectName: "Bip01 R Arm"
                                                position: Qt.vector3d(-0.459942, 0.119222, -0.403512)
                                                rotation: Qt.quaternion(-0.00980296, -0.629472, -0.0699059, 0.77381)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_R_Arm1
                                                    objectName: "Bip01 R Arm1"
                                                    position: Qt.vector3d(0.0687502, 1.19209e-07, 1.19209e-07)
                                                    rotation: Qt.quaternion(0.484549, 0.60041, -0.248938, -0.58545)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_R_Arm2
                                                        objectName: "Bip01 R Arm2"
                                                        position: Qt.vector3d(0.541194, 0, -5.96046e-08)
                                                        rotation: Qt.quaternion(0.988417, 1.12323e-16, 8.12679e-09, -0.151761)
                                                        Node {
                                                            id: attachment1
                                                            objectName: "attachment1"
                                                            position: Qt.vector3d(0.53, 0.05, 0)
                                                        }
                                                        Node {
                                                            id: dummy07
                                                            objectName: "Dummy07"
                                                            position: Qt.vector3d(0.457235, -0.0158046, -0.0138119)
                                                            rotation: Qt.quaternion(0.461436, -0.0208253, -0.098625, 0.881428)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone32
                                                                objectName: "Bone32"
                                                                Node {
                                                                    id: bone33
                                                                    objectName: "Bone33"
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: dummy14
                                                            objectName: "Dummy14"
                                                            position: Qt.vector3d(0.448124, -0.149705, -0.0031383)
                                                            rotation: Qt.quaternion(0.461436, -0.0208253, -0.098625, 0.881428)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone20
                                                                objectName: "Bone20"
                                                            }
                                                        }
                                                        Node {
                                                            id: dummy10
                                                            objectName: "Dummy10"
                                                            position: Qt.vector3d(0.479574, 0.143968, -0.0145019)
                                                            rotation: Qt.quaternion(0.461436, -0.0208253, -0.098625, 0.881428)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone29
                                                                objectName: "Bone29"
                                                                position: Qt.vector3d(0.00784853, -0.0114555, -0.00483906)
                                                                rotation: Qt.quaternion(1, 9.31323e-10, 1.86265e-09, 7.45058e-09)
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
                                id: dummy19
                                objectName: "Dummy19"
                                position: Qt.vector3d(-0.0405437, 0.541007, 0.0112192)
                                rotation: Qt.quaternion(0.57689, 5.28374e-07, 9.85305e-07, -0.816822)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bone39
                                    objectName: "Bone39"
                                }
                            }
                        }
                    }
                    Node {
                        id: dummy05
                        objectName: "Dummy05"
                        position: Qt.vector3d(-0.206521, 0.262169, 0.135468)
                        rotation: Qt.quaternion(0.656086, -9.85998e-08, -1.41077e-06, -0.754686)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bone15
                            objectName: "Bone15"
                            position: Qt.vector3d(0.00345593, 0.00328702, 0.0141619)
                            rotation: Qt.quaternion(1, -2.33251e-14, 9.09495e-13, -2.84217e-14)
                            Node {
                                id: bone16
                                objectName: "Bone16"
                                position: Qt.vector3d(-0.0501946, -0.134484, 0)
                                rotation: Qt.quaternion(1, -2.33251e-14, 9.09495e-13, -2.84217e-14)
                                Node {
                                    id: bone17
                                    objectName: "Bone17"
                                    position: Qt.vector3d(-0.173003, -0.0572057, -0.0164191)
                                    rotation: Qt.quaternion(1, -2.33251e-14, 9.09495e-13, -2.84217e-14)
                                }
                            }
                        }
                    }
                    Node {
                        id: dummy04
                        objectName: "Dummy04"
                        position: Qt.vector3d(-0.206923, 0.261471, -0.117639)
                        rotation: Qt.quaternion(0.656086, -9.85998e-08, -1.41077e-06, -0.754686)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bone10
                            objectName: "Bone10"
                            Node {
                                id: bone11
                                objectName: "Bone11"
                                position: Qt.vector3d(-0.0483005, -0.134484, 0)
                                rotation: Qt.quaternion(1, -2.33251e-14, 9.09495e-13, -2.84217e-14)
                                Node {
                                    id: bone12
                                    objectName: "Bone12"
                                    position: Qt.vector3d(-0.171109, -0.0543646, 0.0151734)
                                    rotation: Qt.quaternion(1, -2.33251e-14, 9.09495e-13, -2.84217e-14)
                                }
                            }
                        }
                    }
                    Node {
                        id: dummy02
                        objectName: "Dummy02"
                        position: Qt.vector3d(1.02135, -0.00202556, 0.00669153)
                        rotation: Qt.quaternion(0.656086, -4.26644e-07, -1.03343e-06, -0.754686)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bone01
                            objectName: "Bone01"
                            position: Qt.vector3d(-0.00533876, -0.0138699, 0.00452617)
                            rotation: Qt.quaternion(1, -9.08908e-15, 9.09495e-13, -2.84217e-14)
                            Node {
                                id: bone02
                                objectName: "Bone02"
                                position: Qt.vector3d(-0.0491688, -0.0270931, 0)
                                rotation: Qt.quaternion(1, -9.08908e-15, 9.09495e-13, -2.84217e-14)
                                Node {
                                    id: bone03
                                    objectName: "Bone03"
                                    position: Qt.vector3d(-0.106365, -0.0652242, 0)
                                    rotation: Qt.quaternion(1, -9.08908e-15, 9.09495e-13, -2.84217e-14)
                                    Node {
                                        id: bone04
                                        objectName: "Bone04"
                                        position: Qt.vector3d(-0.106365, -0.0692377, 0)
                                        rotation: Qt.quaternion(1, -9.08908e-15, 9.09495e-13, -2.84217e-14)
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
        id: idle3_timeline
        objectName: "idle3"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 3000
        currentFrame: 0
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
            target: dummy02
            property: "position"
            keyframeSource: "animations/dummy02_position_0.qad"
        }
        KeyframeGroup {
            target: dummy02
            property: "rotation"
            keyframeSource: "animations/dummy02_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone12
            property: "position"
            keyframeSource: "animations/bone12_position_0.qad"
        }
        KeyframeGroup {
            target: bone12
            property: "rotation"
            keyframeSource: "animations/bone12_rotation_0.qad"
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
            target: dummy19
            property: "position"
            keyframeSource: "animations/dummy19_position_0.qad"
        }
        KeyframeGroup {
            target: dummy19
            property: "rotation"
            keyframeSource: "animations/dummy19_rotation_0.qad"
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
            target: dummy14
            property: "position"
            keyframeSource: "animations/dummy14_position_0.qad"
        }
        KeyframeGroup {
            target: dummy14
            property: "rotation"
            keyframeSource: "animations/dummy14_rotation_0.qad"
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
            target: bone32
            property: "position"
            keyframeSource: "animations/bone32_position_0.qad"
        }
        KeyframeGroup {
            target: bone32
            property: "rotation"
            keyframeSource: "animations/bone32_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy07
            property: "position"
            keyframeSource: "animations/dummy07_position_0.qad"
        }
        KeyframeGroup {
            target: dummy07
            property: "rotation"
            keyframeSource: "animations/dummy07_rotation_0.qad"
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
            target: dummy15
            property: "position"
            keyframeSource: "animations/dummy15_position_0.qad"
        }
        KeyframeGroup {
            target: dummy15
            property: "rotation"
            keyframeSource: "animations/dummy15_rotation_0.qad"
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
            target: bip01_R_Toe1
            property: "position"
            keyframeSource: "animations/bip01_R_Toe1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe1
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe1_rotation_0.qad"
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
            target: bip01_Spine4
            property: "position"
            keyframeSource: "animations/bip01_Spine4_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine4
            property: "rotation"
            keyframeSource: "animations/bip01_Spine4_rotation_0.qad"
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
            target: bip01_L_Toe2
            property: "position"
            keyframeSource: "animations/bip01_L_Toe2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe2
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe1
            property: "position"
            keyframeSource: "animations/bip01_L_Toe1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe1
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe1_rotation_0.qad"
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
            target: bip01_R_Toe2
            property: "position"
            keyframeSource: "animations/bip01_R_Toe2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe2
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe2_rotation_0.qad"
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
            target: bone36
            property: "position"
            keyframeSource: "animations/bone36_position_0.qad"
        }
        KeyframeGroup {
            target: bone36
            property: "rotation"
            keyframeSource: "animations/bone36_rotation_0.qad"
        }
        KeyframeGroup {
            target: dummy09
            property: "position"
            keyframeSource: "animations/dummy09_position_0.qad"
        }
        KeyframeGroup {
            target: dummy09
            property: "rotation"
            keyframeSource: "animations/dummy09_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "idle3": idle3_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle3_timeline,
    ]
}
