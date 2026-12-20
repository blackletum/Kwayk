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
        id: images_GLOVED_sleeve_png_texture
        objectName: "images/GLOVED_sleeve.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_sleeve.png"
    }
    Texture {
        id: images_rubbergloveCHROME_png_texture
        objectName: "images/rubbergloveCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rubbergloveCHROME.png"
    }
    Texture {
        id: images_GLOVED_knuckle_png_texture
        objectName: "images/GLOVED_knuckle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_knuckle.png"
    }
    Texture {
        id: images_SQK_Mouth1_png_texture
        objectName: "images/SQK_Mouth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SQK_Mouth1.png"
    }
    Texture {
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_Chrome1_png_texture
        objectName: "images/Chrome1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Chrome1.png"
    }
    Texture {
        id: images_SQK_Side1_png_texture
        objectName: "images/SQK_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SQK_Side1.png"
    }
    Texture {
        id: images_SQK_Eye1_png_texture
        objectName: "images/SQK_Eye1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SQK_Eye1.png"
    }
    Skin {
        id: skin
        joints: [
            bip01_L_Arm2,
            bip01_R_Arm2,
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
            bip01_R_Finger4,
            bip01_R_Finger41,
            bip01_R_Finger42,
            bip02_L_Leg,
            bip02_L_Leg1,
            bip02_R_Leg,
            bip02_R_Leg1,
            bip02_Spine,
            bip02_Neck,
            bip02_L_Arm1,
            bip02_L_Arm2,
            bip02_R_Arm2,
            bip02_Neck1,
            bip02_Head,
            dummy15,
            bone12,
            bone14,
            bone01,
            bone03,
            bone05,
            bone09
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.198669, -0.97517, -0.0978437, 0.469128, -0.980066, -0.197677, -0.0198326, 0.0570969, -1.22189e-06, 0.0998335, -0.995004, -0.126243, 0, 0, 0, 1),
            Qt.matrix4x4(0.782632, 0.611212, -0.117927, -0.304103, 0.622448, -0.770467, 0.137621, 0.360461, -0.00674345, -0.18111, -0.98344, 0.173531, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97517, -0.0978437, 0.355444, -0.000779161, -0.0999909, 0.994988, 0.126288, -0.980066, -0.197597, -0.0206249, 0.0569964, 0, 0, 0, 1),
            Qt.matrix4x4(0.633819, -0.773358, -0.013786, 0.278238, -0.745024, -0.605614, -0.27959, 0.194941, 0.207874, 0.18748, -0.960021, -0.153983, 0, 0, 0, 1),
            Qt.matrix4x4(0.545453, -0.836915, -0.045332, 0.274924, -0.811954, -0.514222, -0.276235, 0.164893, 0.207874, 0.18748, -0.960021, -0.153983, 0, 0, 0, 1),
            Qt.matrix4x4(0.531207, -0.845757, -0.0501435, 0.267041, -0.821345, -0.499546, -0.275402, 0.16026, 0.207874, 0.18748, -0.960021, -0.153983, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.311905, -0.0274038, -0.0264184, 0.999275, 0.102098, -0.936949, -0.347719, -0.0348873, 0.117274, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.300537, -0.0274038, -0.0264184, 0.999275, 0.102098, -0.936949, -0.347719, -0.0348873, 0.117274, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.289168, -0.0274038, -0.0264184, 0.999275, 0.102098, -0.936949, -0.347719, -0.0348873, 0.117274, 0, 0, 0, 1),
            Qt.matrix4x4(0.274067, -0.961548, -0.0176641, 0.320736, -0.021557, -0.0245051, 0.999467, 0.101403, -0.961469, -0.27354, -0.0274441, 0.0856008, 0, 0, 0, 1),
            Qt.matrix4x4(0.274067, -0.961548, -0.0176641, 0.307473, -0.021557, -0.0245051, 0.999467, 0.101403, -0.961469, -0.27354, -0.0274441, 0.0856008, 0, 0, 0, 1),
            Qt.matrix4x4(0.273868, -0.961725, -0.00894617, 0.295083, -0.0239466, -0.0161177, 0.999583, 0.098833, -0.961469, -0.27354, -0.0274441, 0.0856007, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.326471, -0.0155781, -0.0230538, 0.999613, 0.100952, -0.980067, -0.197676, -0.0198324, 0.0533073, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.315102, -0.0155781, -0.0230538, 0.999613, 0.100952, -0.980067, -0.197676, -0.0198324, 0.0533073, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.303734, -0.0155781, -0.0230538, 0.999613, 0.100952, -0.980067, -0.197676, -0.0198324, 0.0533073, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.329732, -0.00405268, -0.0216033, 0.999758, 0.100695, -0.998663, -0.0514406, -0.00515976, -0.00168646, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.320258, -0.00405268, -0.0216033, 0.999758, 0.100695, -0.998663, -0.0514406, -0.00515976, -0.00168647, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.310784, -0.00405268, -0.0216033, 0.999758, 0.100695, -0.998663, -0.0514406, -0.00515976, -0.00168647, 0, 0, 0, 1),
            Qt.matrix4x4(0.909044, 0.386227, -0.156422, -0.301136, -0.183494, 0.0339957, -0.982433, 0.0703724, -0.374124, 0.921777, 0.101774, -0.488831, 0, 0, 0, 1),
            Qt.matrix4x4(-0.38717, 0.483721, -0.784929, -0.183898, 0.897062, 0.000936047, -0.441903, -0.0669897, -0.213023, -0.875222, -0.43429, 0.562597, 0, 0, 0, 1),
            Qt.matrix4x4(-0.00608084, 0.445671, -0.895176, -0.217307, 0.977028, -0.188052, -0.10026, 0.0194204, -0.213023, -0.875222, -0.43429, 0.562597, 0, 0, 0, 1),
            Qt.matrix4x4(0.0109625, 0.442323, -0.896789, -0.227652, 0.976986, -0.195798, -0.0846301, 0.0233949, -0.213023, -0.875222, -0.43429, 0.562597, 0, 0, 0, 1),
            Qt.matrix4x4(0.617816, 0.722143, -0.311147, -0.487709, -0.367814, -0.0843342, -0.926068, 0.161067, -0.694994, 0.686583, 0.213511, -0.326025, 0, 0, 0, 1),
            Qt.matrix4x4(0.556698, 0.70176, -0.444545, -0.469806, -0.455051, -0.190095, -0.869938, 0.233031, -0.694994, 0.686583, 0.213511, -0.326025, 0, 0, 0, 1),
            Qt.matrix4x4(0.483362, 0.665976, -0.568188, -0.441467, -0.532302, -0.291684, -0.794717, 0.301561, -0.694994, 0.686583, 0.213511, -0.326025, 0, 0, 0, 1),
            Qt.matrix4x4(0.826748, 0.519476, -0.215948, -0.401465, -0.251993, -0.00124006, -0.967728, 0.0993021, -0.502979, 0.854484, 0.129879, -0.437647, 0, 0, 0, 1),
            Qt.matrix4x4(0.712783, 0.495084, -0.496822, -0.365706, -0.488828, -0.157315, -0.858079, 0.219361, -0.502979, 0.854484, 0.129879, -0.437647, 0, 0, 0, 1),
            Qt.matrix4x4(0.52695, 0.422288, -0.737561, -0.292687, -0.685081, -0.302538, -0.662673, 0.325686, -0.502979, 0.854484, 0.129879, -0.437647, 0, 0, 0, 1),
            Qt.matrix4x4(0.907288, 0.347206, -0.237225, -0.311034, -0.254513, 0.00433528, -0.96706, 0.0963541, -0.334741, 0.937779, 0.0923018, -0.499133, 0, 0, 0, 1),
            Qt.matrix4x4(0.765621, 0.32777, -0.553527, -0.270039, -0.549339, -0.11462, -0.827701, 0.200763, -0.334741, 0.937779, 0.0923019, -0.499133, 0, 0, 0, 1),
            Qt.matrix4x4(0.418313, 0.235657, -0.8772, -0.154292, -0.844371, -0.255024, -0.471169, 0.309338, -0.334741, 0.937779, 0.0923019, -0.499133, 0, 0, 0, 1),
            Qt.matrix4x4(0.780573, 0.13692, -0.609884, -0.149621, -0.613528, -0.0187614, -0.78945, 0.14915, -0.119534, 0.990404, 0.0693598, -0.550665, 0, 0, 0, 1),
            Qt.matrix4x4(0.478974, 0.11872, -0.869764, -0.0882109, -0.869653, -0.0707448, -0.488569, 0.199438, -0.119534, 0.990405, 0.0693598, -0.550665, 0, 0, 0, 1),
            Qt.matrix4x4(0.101299, 0.0816624, -0.991499, -0.0120375, -0.987649, -0.111492, -0.110088, 0.22175, -0.119534, 0.990405, 0.0693598, -0.550665, 0, 0, 0, 1),
            Qt.matrix4x4(-0.177827, -0.754061, 0.632274, 0.431087, 0.260375, 0.583561, 0.769195, -0.405758, -0.94899, 0.301412, 0.0925659, -0.0665336, 0, 0, 0, 1),
            Qt.matrix4x4(-0.300957, -0.953445, 0.0191677, 0.572239, 0.0940338, -0.00966828, 0.995522, -0.0649549, -0.94899, 0.301412, 0.0925659, -0.0665336, 0, 0, 0, 1),
            Qt.matrix4x4(0.207322, -0.938617, -0.275712, 0.526376, 0.429486, 0.340552, -0.836401, -0.225384, 0.878954, 0.0549895, 0.473726, -0.158237, 0, 0, 0, 1),
            Qt.matrix4x4(-0.207683, -0.85006, 0.48401, 0.489759, 0.429311, -0.523807, -0.735743, 0.254835, 0.878954, 0.0549895, 0.473726, -0.158237, 0, 0, 0, 1),
            Qt.matrix4x4(-0.173578, 0.951568, -0.253749, -0.521346, -0.866513, -0.270014, -0.419819, 0.283198, -0.468002, 0.147006, 0.871415, -0.061493, 0, 0, 0, 1),
            Qt.matrix4x4(-0.638362, 0.612509, -0.466182, -0.286321, -0.602379, -0.774568, -0.19283, 0.555302, -0.4792, 0.157723, 0.863418, -0.0665047, 0, 0, 0, 1),
            Qt.matrix4x4(-0.93794, 0.212969, 0.273703, -0.0411586, 0.31054, 0.867103, 0.389483, -0.572484, -0.154381, 0.450307, -0.879426, -0.218548, 0, 0, 0, 1),
            Qt.matrix4x4(-0.756585, -0.626321, -0.187888, 0.458415, -0.63541, 0.636354, 0.437388, -0.34731, -0.154381, 0.450307, -0.879426, -0.218548, 0, 0, 0, 1),
            Qt.matrix4x4(-0.502479, -0.802752, -0.321098, 0.535692, -0.0529244, 0.39925, -0.915314, -0.223898, 0.862968, -0.442932, -0.2431, 0.168508, 0, 0, 0, 1),
            Qt.matrix4x4(-0.829329, 0.34186, -0.441978, -0.10648, -0.365745, -0.930125, -0.0331458, 0.620874, -0.422426, 0.134163, 0.896413, -0.05919, 0, 0, 0, 1),
            Qt.matrix4x4(-0.903064, 0.27208, -0.332336, -0.068671, -0.285927, -0.958222, -0.0075302, 0.629558, -0.320501, 0.0882238, 0.943131, -0.0421097, 0, 0, 0, 1),
            Qt.matrix4x4(0.432727, -0.821644, 0.37101, 0.418623, 0.770535, 0.550717, 0.320915, -0.420776, -0.467999, 0.147007, 0.871416, -0.0616706, 0, 0, 0, 1),
            Qt.matrix4x4(-0.468002, 0.147006, 0.871415, -0.0815975, 0.770534, 0.550718, 0.320918, -0.441251, -0.432727, 0.821644, -0.37101, -0.416365, 0, 0, 0, 1),
            Qt.matrix4x4(-0.468002, 0.147006, 0.871415, -0.044771, 0.432726, -0.821645, 0.37101, 0.416332, 0.770534, 0.550717, 0.320918, -0.44146, 0, 0, 0, 1),
            Qt.matrix4x4(0.709517, -0.50947, 0.486852, 0.211382, 0.516675, 0.845909, 0.132228, -0.58449, -0.479199, 0.157726, 0.863418, -0.0667628, 0, 0, 0, 1),
            Qt.matrix4x4(0.709517, -0.50947, 0.486852, 0.224051, 0.516675, 0.845909, 0.132228, -0.574961, -0.479199, 0.157726, 0.863418, -0.0667628, 0, 0, 0, 1),
            Qt.matrix4x4(0.709517, -0.50947, 0.486852, 0.228382, 0.516675, 0.845909, 0.132228, -0.57821, -0.479199, 0.157726, 0.863418, -0.0667628, 0, 0, 0, 1),
            Qt.matrix4x4(0.709517, -0.50947, 0.486852, 0.223943, 0.516675, 0.845909, 0.132228, -0.571388, -0.479199, 0.157726, 0.863418, -0.0667628, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: gloved_sleeve_material
        objectName: "GLOVED_sleeve"
        colorMap: images_GLOVED_sleeve_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sqk_Mouth1_material
        objectName: "SQK_Mouth1"
        colorMap: images_SQK_Mouth1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chrome1_material
        objectName: "Chrome1"
        colorMap: images_Chrome1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: sqk_Eye1_material
        objectName: "SQK_Eye1"
        colorMap: images_SQK_Eye1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sqk_Side1_material
        objectName: "SQK_Side1"
        colorMap: images_SQK_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: glove_handpak_bmp_material
        objectName: "GLOVE_handpak.bmp"
        colorMap: images_GLOVE_handpak_bmp_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: gloved_knuckle_material
        objectName: "GLOVED_knuckle"
        colorMap: images_GLOVED_knuckle_png_texture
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
        id: v_squeak
        objectName: "v_squeak"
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
                    gloved_sleeve_material,
                    rubbergloveCHROME_material,
                    gloved_knuckle_material,
                    glove_handpak_bmp_material
                ]
            }
            Model {
                id: body_0_node
                castsShadows: modelGroup.castsShadows
                objectName: "body_0_node"
                source: "meshes/body_0_node_mesh.mesh"
                skin: skin
                materials: [
                    sqk_Side1_material,
                    sqk_Eye1_material,
                    chrome1_material,
                    sqk_Mouth1_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: hands_biped
                objectName: "Hands biped"
                position: Qt.vector3d(-1.49035e-05, -0.246023, 0.0372277)
                rotation: Qt.quaternion(0.5, -0.5, 0.5, 0.5)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132632, -3.92087e-05, 2.00007e-08)
                        rotation: Qt.quaternion(1, -1.9998e-06, -5.00796e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0492631, -3.92348e-05, 0)
                            rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0492631, -3.92273e-05, 0)
                                rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0492631, -3.92273e-05, 0)
                                    rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0492632, -1.50874e-05, 0)
                                        rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-1.11759e-08, 1.50315e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.000307378, 0.632982, -0.000253118, 0.774167)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0492632, 3.72529e-09, 1.67638e-08)
                                                rotation: Qt.quaternion(0.804836, -7.94558e-14, 0.593498, 2.20711e-15)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.113684, 3.72529e-09, -3.72529e-09)
                                                    rotation: Qt.quaternion(0.995004, 1.25112e-11, 3.33157e-09, -0.0998334)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.113684, 0, -3.72529e-09)
                                                        rotation: Qt.quaternion(0.707388, -0.706825, 2.0024e-09, 7.86853e-10)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104082, -0.0135837)
                                                            rotation: Qt.quaternion(0.600707, 0.761488, 0.174999, -0.169301)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0237362, 0, -3.72529e-09)
                                                                rotation: Qt.quaternion(0.998393, 7.46257e-09, 7.46257e-09, 0.0566641)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.010719, 1.49012e-08, -7.45058e-09)
                                                                    rotation: Qt.quaternion(0.999962, 3.72543e-09, -1.86272e-09, 0.00872188)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.05991e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.996154, 0.00268067, 0.0783748, 0.0390878)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0113685, 7.45058e-09, 1.49012e-08)
                                                                rotation: Qt.quaternion(1, 9.31323e-10, 0, -4.65661e-10)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0113684, -1.49012e-08, 7.45058e-09)
                                                                    rotation: Qt.quaternion(1, 9.31323e-10, 0, -4.65661e-10)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.02121e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.998461, 0.00114212, 0.0392251, 0.039194)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0132632, -7.45058e-09, -1.49012e-08)
                                                                rotation: Qt.quaternion(1, 9.31323e-10, -7.45058e-09, -5.82077e-10)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0132632, 0, -1.49012e-08)
                                                                    rotation: Qt.quaternion(0.99999, 4.65666e-10, -7.45065e-09, 0.00436099)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.01749e-06, 0.00378948)
                                                            rotation: Qt.quaternion(0.99923, -0.00039791, 1.53973e-05, 0.0392399)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0113684, -1.49012e-08, 0)
                                                                rotation: Qt.quaternion(1, -2.32831e-10, 0, 6.98492e-10)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0113684, -7.45058e-09, 7.45058e-09)
                                                                    rotation: Qt.quaternion(1, -2.32831e-10, 0, 6.98492e-10)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0378948, 9.03755e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.996484, -0.00330339, -0.0739985, 0.0391614)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger41
                                                                objectName: "Bip01 L Finger41"
                                                                Node {
                                                                    id: bip01_L_Finger42
                                                                    objectName: "Bip01 L Finger42"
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
                                            position: Qt.vector3d(-1.11759e-08, 1.51396e-05, -0.0189474)
                                            rotation: Qt.quaternion(0.000308945, -0.632982, 0.000250806, 0.774167)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0492631, 0, -7.45058e-09)
                                                rotation: Qt.quaternion(0.80476, 0.129174, -0.544863, -0.196977)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.113684, -3.72529e-09, 7.45058e-09)
                                                    rotation: Qt.quaternion(0.634392, 1.83507e-10, 5.13819e-09, -0.773011)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.113684, -1.49012e-08, -7.45058e-09)
                                                        rotation: Qt.quaternion(0.597043, 0.79153, 0.0757257, 0.106234)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104082, 0.0135837)
                                                            rotation: Qt.quaternion(-0.337623, 0.604017, 0.721661, 0.0194936)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                                position: Qt.vector3d(0.0237362, -7.45058e-09, 2.28174e-08)
                                                                rotation: Qt.quaternion(0.979945, -3.80153e-09, -1.66317e-09, 0.199268)
                                                                Node {
                                                                    id: bip01_R_Finger02
                                                                    objectName: "Bip01 R Finger02"
                                                                    position: Qt.vector3d(0.010719, 0, -2.93367e-08)
                                                                    rotation: Qt.quaternion(0.999962, -8.67395e-19, -2.41571e-09, 0.00872189)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger1
                                                            objectName: "Bip01 R Finger1"
                                                            position: Qt.vector3d(0.0378948, -9.05246e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.971886, 0.00630587, -0.206518, 0.112909)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0113684, 1.49012e-08, 1.49012e-08)
                                                                rotation: Qt.quaternion(0.997253, 7.4711e-09, 0, 0.0740711)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.0113684, 7.45058e-09, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.997253, -1.49422e-08, 0, 0.0740711)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger2
                                                            objectName: "Bip01 R Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.01749e-06, 0.00378947)
                                                            rotation: Qt.quaternion(0.996485, 0.000225648, -0.0740295, 0.0392101)
                                                            Node {
                                                                id: bip01_R_Finger21
                                                                objectName: "Bip01 R Finger21"
                                                                position: Qt.vector3d(0.0132632, 0, 2.98023e-08)
                                                                rotation: Qt.quaternion(0.988373, 0, -2.26147e-08, 0.152047)
                                                                Node {
                                                                    id: bip01_R_Finger22
                                                                    objectName: "Bip01 R Finger22"
                                                                    position: Qt.vector3d(0.0132632, 2.23517e-08, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.987701, 3.77168e-09, 7.54336e-09, 0.156356)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger3
                                                            objectName: "Bip01 R Finger3"
                                                            position: Qt.vector3d(0.0378948, 3.01749e-06, -0.0037895)
                                                            rotation: Qt.quaternion(0.998993, -0.000457643, 0.0217716, 0.0392395)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger31
                                                                objectName: "Bip01 R Finger31"
                                                                position: Qt.vector3d(0.0113684, 0, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.984823, 5.67405e-09, 7.5654e-09, 0.173561)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_R_Finger32
                                                                    objectName: "Bip01 R Finger32"
                                                                    position: Qt.vector3d(0.0113684, 0, -1.49012e-08)
                                                                    rotation: Qt.quaternion(0.970326, -1.91961e-08, -7.67843e-09, 0.241802)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger4
                                                            objectName: "Bip01 R Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.05246e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.96308, 0.037493, 0.12743, 0.234165)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger41
                                                                objectName: "Bip01 R Finger41"
                                                                position: Qt.vector3d(0.00947367, 1.49012e-08, -2.98023e-08)
                                                                rotation: Qt.quaternion(0.979945, 5.70229e-09, -1.90076e-09, 0.199268)
                                                                Node {
                                                                    id: bip01_R_Finger42
                                                                    objectName: "Bip01 R Finger42"
                                                                    position: Qt.vector3d(0.00947369, -4.47035e-08, 2.23517e-08)
                                                                    rotation: Qt.quaternion(0.979945, 0, 7.12787e-10, 0.199268)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip02
                                                            objectName: "Bip02"
                                                            position: Qt.vector3d(0.0288832, 0.0295912, 0.00438625)
                                                            rotation: Qt.quaternion(0.335109, 0.723312, -0.0712996, 0.599531)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip02_Pelvis
                                                                objectName: "Bip02 Pelvis"
                                                                position: Qt.vector3d(7.45058e-09, 0, 0)
                                                                rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip02_L_Leg
                                                                    objectName: "Bip02 L Leg"
                                                                    position: Qt.vector3d(2.23517e-08, 2.23517e-08, 0.00810343)
                                                                    rotation: Qt.quaternion(0.676816, 0.0829942, -0.456687, -0.571374)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                    Node {
                                                                        id: bip02_L_Leg1
                                                                        objectName: "Bip02 L Leg1"
                                                                        position: Qt.vector3d(0.0223852, -2.6077e-08, 0)
                                                                        rotation: Qt.quaternion(0.944614, 7.88743e-09, 1.17532e-16, -0.328182)
                                                                        scale: Qt.vector3d(1, 1, 1)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: bip02_R_Leg
                                                                    objectName: "Bip02 R Leg"
                                                                    position: Qt.vector3d(3.72529e-08, -7.45058e-09, -0.00810346)
                                                                    rotation: Qt.quaternion(0.571642, -0.299547, 0.636786, -0.421901)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                    Node {
                                                                        id: bip02_R_Leg1
                                                                        objectName: "Bip02 R Leg1"
                                                                        position: Qt.vector3d(0.0223852, 1.02445e-08, 7.45058e-09)
                                                                        rotation: Qt.quaternion(0.900382, 8.27491e-09, -4.13745e-09, -0.4351)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: bip02_Spine
                                                                    objectName: "Bip02 Spine"
                                                                    position: Qt.vector3d(0.00363077, 7.6741e-07, -1.11759e-08)
                                                                    rotation: Qt.quaternion(0.697795, -2.08742e-06, -1.44411e-06, 0.716298)
                                                                    Node {
                                                                        id: bip02_Neck
                                                                        objectName: "Bip02 Neck"
                                                                        position: Qt.vector3d(0.0361275, -6.17653e-06, 0)
                                                                        rotation: Qt.quaternion(0.951822, -0.00266664, 0.00830321, 0.306528)
                                                                        Node {
                                                                            id: bip02_L_Arm
                                                                            objectName: "Bip02 L Arm"
                                                                            position: Qt.vector3d(-0.00424214, 0.0168143, 0.00397813)
                                                                            rotation: Qt.quaternion(0.203311, 0.701874, -0.229921, 0.642786)
                                                                            Node {
                                                                                id: bip02_L_Arm1
                                                                                objectName: "Bip02 L Arm1"
                                                                                position: Qt.vector3d(0.0105345, -7.45058e-09, 1.11759e-08)
                                                                                rotation: Qt.quaternion(0.88635, 0.286939, -0.2179, -0.290809)
                                                                                Node {
                                                                                    id: bip02_L_Arm2
                                                                                    objectName: "Bip02 L Arm2"
                                                                                    position: Qt.vector3d(0.0138916, 0, -1.49012e-08)
                                                                                    rotation: Qt.quaternion(0.873161, -1.17327e-08, -2.13322e-09, -0.487433)
                                                                                }
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: bip02_R_Arm
                                                                            objectName: "Bip02 R Arm"
                                                                            position: Qt.vector3d(-0.00388415, 0.0167265, -0.000795089)
                                                                            rotation: Qt.quaternion(0.221637, -0.670245, 0.212313, 0.675701)
                                                                            scale: Qt.vector3d(1, 1, 1)
                                                                            Node {
                                                                                id: bip02_R_Arm1
                                                                                objectName: "Bip02 R Arm1"
                                                                                position: Qt.vector3d(0.0105345, 1.49012e-08, 3.72529e-08)
                                                                                rotation: Qt.quaternion(0.769484, -0.453927, 0.21943, -0.392041)
                                                                                scale: Qt.vector3d(1, 1, 1)
                                                                                Node {
                                                                                    id: bip02_R_Arm2
                                                                                    objectName: "Bip02 R Arm2"
                                                                                    position: Qt.vector3d(0.0138916, -3.44589e-08, 0)
                                                                                    rotation: Qt.quaternion(0.934883, 2.98858e-09, -3.18781e-08, -0.354956)
                                                                                }
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: bip02_Neck1
                                                                            objectName: "Bip02 Neck1"
                                                                            position: Qt.vector3d(0.00954035, -8.43033e-06, 0)
                                                                            rotation: Qt.quaternion(0.986099, 0.00564267, -0.034423, 0.162454)
                                                                            scale: Qt.vector3d(1, 1, 1)
                                                                            Node {
                                                                                id: bip02_Head
                                                                                objectName: "Bip02 Head"
                                                                                position: Qt.vector3d(0.0111828, 1.11759e-08, -1.86265e-09)
                                                                                rotation: Qt.quaternion(0.997194, -0.00461955, -0.0604074, 0.0439636)
                                                                                scale: Qt.vector3d(1, 1, 1)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: dummy17
                                                                            objectName: "Dummy17"
                                                                            position: Qt.vector3d(-0.00365877, 0.00111425, 0.00025617)
                                                                            rotation: Qt.quaternion(-0.0634572, 5.9725e-07, -1.46326e-06, 0.997985)
                                                                            scale: Qt.vector3d(1, 1, 1)
                                                                            Node {
                                                                                id: bone01
                                                                                objectName: "Bone01"
                                                                                Node {
                                                                                    id: bone02
                                                                                    objectName: "Bone02"
                                                                                    Node {
                                                                                        id: bone03
                                                                                        objectName: "Bone03"
                                                                                        Node {
                                                                                            id: dummy18
                                                                                            objectName: "Dummy18"
                                                                                            Node {
                                                                                                id: bone04
                                                                                                objectName: "Bone04"
                                                                                                Node {
                                                                                                    id: bone05
                                                                                                    objectName: "Bone05"
                                                                                                }
                                                                                            }
                                                                                            Node {
                                                                                                id: bone08
                                                                                                objectName: "Bone08"
                                                                                                Node {
                                                                                                    id: bone09
                                                                                                    objectName: "Bone09"
                                                                                                }
                                                                                            }
                                                                                        }
                                                                                    }
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: dummy15
                                                                        objectName: "Dummy15"
                                                                        position: Qt.vector3d(0.00677212, 0.0122935, 0.000176385)
                                                                        rotation: Qt.quaternion(-0.156356, 2.47045e-07, -1.48604e-06, 0.987701)
                                                                        scale: Qt.vector3d(1, 1, 1)
                                                                    }
                                                                    Node {
                                                                        id: dummy13
                                                                        objectName: "Dummy13"
                                                                        position: Qt.vector3d(0.0105641, -0.00863683, 0.0182865)
                                                                        rotation: Qt.quaternion(-0.11056, 0.69841, 0.11056, 0.69841)
                                                                        Node {
                                                                            id: bone12
                                                                            objectName: "Bone12"
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: dummy14
                                                                        objectName: "Dummy14"
                                                                        position: Qt.vector3d(0.0105872, -0.00870807, -0.0153593)
                                                                        rotation: Qt.quaternion(-0.11056, 0.69841, 0.11056, 0.69841)
                                                                        Node {
                                                                            id: bone14
                                                                            objectName: "Bone14"
                                                                            position: Qt.vector3d(-0.00136287, -0.000469275, 0.000566751)
                                                                            rotation: Qt.quaternion(0.707107, -0.707107, -5.26836e-09, -5.26836e-09)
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
        endFrame: 1875
        currentFrame: 0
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
            target: dummy13
            property: "position"
            keyframeSource: "animations/dummy13_position_0.qad"
        }
        KeyframeGroup {
            target: dummy13
            property: "rotation"
            keyframeSource: "animations/dummy13_rotation_0.qad"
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
            target: dummy18
            property: "position"
            keyframeSource: "animations/dummy18_position_0.qad"
        }
        KeyframeGroup {
            target: dummy18
            property: "rotation"
            keyframeSource: "animations/dummy18_rotation_0.qad"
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
            target: dummy17
            property: "position"
            keyframeSource: "animations/dummy17_position_0.qad"
        }
        KeyframeGroup {
            target: dummy17
            property: "rotation"
            keyframeSource: "animations/dummy17_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_Head
            property: "position"
            keyframeSource: "animations/bip02_Head_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_Head
            property: "rotation"
            keyframeSource: "animations/bip02_Head_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_Neck1
            property: "position"
            keyframeSource: "animations/bip02_Neck1_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_Neck1
            property: "rotation"
            keyframeSource: "animations/bip02_Neck1_rotation_0.qad"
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
            target: bip02_Pelvis
            property: "position"
            keyframeSource: "animations/bip02_Pelvis_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_Pelvis
            property: "rotation"
            keyframeSource: "animations/bip02_Pelvis_rotation_0.qad"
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
            target: bip02
            property: "position"
            keyframeSource: "animations/bip02_position_0.qad"
        }
        KeyframeGroup {
            target: bip02
            property: "rotation"
            keyframeSource: "animations/bip02_rotation_0.qad"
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
            target: hands_biped
            property: "position"
            keyframeSource: "animations/hands_biped_position_0.qad"
        }
        KeyframeGroup {
            target: hands_biped
            property: "rotation"
            keyframeSource: "animations/hands_biped_rotation_0.qad"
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
            target: bip02_Spine
            property: "position"
            keyframeSource: "animations/bip02_Spine_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_Spine
            property: "rotation"
            keyframeSource: "animations/bip02_Spine_rotation_0.qad"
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
            target: bip01_R_Finger4
            property: "position"
            keyframeSource: "animations/bip01_R_Finger4_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger4
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger4_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger41
            property: "position"
            keyframeSource: "animations/bip01_R_Finger41_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger41
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger41_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger42
            property: "position"
            keyframeSource: "animations/bip01_R_Finger42_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Finger42
            property: "rotation"
            keyframeSource: "animations/bip01_R_Finger42_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Leg
            property: "position"
            keyframeSource: "animations/bip02_L_Leg_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Leg
            property: "rotation"
            keyframeSource: "animations/bip02_L_Leg_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Leg1
            property: "position"
            keyframeSource: "animations/bip02_L_Leg1_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Leg1
            property: "rotation"
            keyframeSource: "animations/bip02_L_Leg1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Leg
            property: "position"
            keyframeSource: "animations/bip02_R_Leg_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Leg
            property: "rotation"
            keyframeSource: "animations/bip02_R_Leg_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Leg1
            property: "position"
            keyframeSource: "animations/bip02_R_Leg1_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Leg1
            property: "rotation"
            keyframeSource: "animations/bip02_R_Leg1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_Neck
            property: "position"
            keyframeSource: "animations/bip02_Neck_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_Neck
            property: "rotation"
            keyframeSource: "animations/bip02_Neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Arm
            property: "position"
            keyframeSource: "animations/bip02_L_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Arm
            property: "rotation"
            keyframeSource: "animations/bip02_L_Arm_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Arm1
            property: "position"
            keyframeSource: "animations/bip02_L_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Arm1
            property: "rotation"
            keyframeSource: "animations/bip02_L_Arm1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Arm2
            property: "position"
            keyframeSource: "animations/bip02_L_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Arm2
            property: "rotation"
            keyframeSource: "animations/bip02_L_Arm2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Arm
            property: "position"
            keyframeSource: "animations/bip02_R_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Arm
            property: "rotation"
            keyframeSource: "animations/bip02_R_Arm_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Arm1
            property: "position"
            keyframeSource: "animations/bip02_R_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Arm1
            property: "rotation"
            keyframeSource: "animations/bip02_R_Arm1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Arm2
            property: "position"
            keyframeSource: "animations/bip02_R_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Arm2
            property: "rotation"
            keyframeSource: "animations/bip02_R_Arm2_rotation_0.qad"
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
