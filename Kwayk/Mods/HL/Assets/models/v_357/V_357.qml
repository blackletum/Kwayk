import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup
    readonly property alias muzzle: attachment0
    readonly property alias lightPoint: lightPoint
    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_bluesteelchrome_png_texture
        objectName: "images/bluesteelchrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bluesteelchrome.png"
    }
    Texture {
        id: images_RubbergloveCHROME_png_texture
        objectName: "images/RubbergloveCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/RubbergloveCHROME.png"
    }
    Texture {
        id: images_GLOVED_sleeve_png_texture
        objectName: "images/GLOVED_sleeve.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_sleeve.png"
    }
    Texture {
        id: images_GLOVED_knuckle_png_texture
        objectName: "images/GLOVED_knuckle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_knuckle.png"
    }
    Texture {
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_bulletCHROME_png_texture
        objectName: "images/bulletCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bulletCHROME.png"
    }
    Texture {
        id: images_lasersight_png_texture
        objectName: "images/lasersight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lasersight.png"
    }
    Texture {
        id: images_pythoncylrear2_png_texture
        objectName: "images/pythoncylrear2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pythoncylrear2.png"
    }
    Texture {
        id: images_Pythonhandle_png_texture
        objectName: "images/Pythonhandle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Pythonhandle.png"
    }
    StudioMaterial {
        id: lasersight_material
        objectName: "lasersight"
        colorMap: images_lasersight_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            python_master,
            hammer,
            trigger,
            cylinder_spin,
            bulletbone01,
            bulletbone02,
            bulletbone03,
            bulletbone04,
            bulletbone05,
            bulletbone,
            speedload_Master,
            bip01_R_Arm2,
            bip01_L_Arm2,
            bip01_R_Hand,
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
            sight_master
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.36231e-06, -2.05636e-06, -1, 0.0777692, -1, -1.37091e-06, -3.32307e-06, 0.212975, -1.42492e-06, 1, -2.12342e-06, -0.584704, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.43052e-06, -3.6509e-06, 0.2337, -1.42491e-06, 1, -2.71947e-06, -0.624692, 3.77955e-06, -2.71201e-06, -1, 0.0782579, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -1.49012e-06, -3.6509e-06, 0.250864, -1.48452e-06, 1, -1.70619e-06, -0.611489, 3.77954e-06, -1.72853e-06, -1, 0.0782573, 0, 0, 0, 1),
            Qt.matrix4x4(3.36231e-06, -2.05636e-06, -1, 0.0782576, -1, -1.37091e-06, -3.32307e-06, 0.250803, -1.42492e-06, 1, -2.12342e-06, -0.631178, 0, 0, 0, 1),
            Qt.matrix4x4(3.36231e-06, -2.05636e-06, -1, 0.0855498, -1, -1.37091e-06, -3.32307e-06, 0.250771, -1.42492e-06, 1, -2.12342e-06, -0.635388, 0, 0, 0, 1),
            Qt.matrix4x4(3.36231e-06, -2.05636e-06, -1, 0.0855498, -1, -1.37091e-06, -3.32307e-06, 0.250771, -1.42492e-06, 1, -2.12342e-06, -0.626967, 0, 0, 0, 1),
            Qt.matrix4x4(3.36231e-06, -2.05636e-06, -1, 0.0709653, -1, -1.37091e-06, -3.32307e-06, 0.250771, -1.42492e-06, 1, -2.12342e-06, -0.635388, 0, 0, 0, 1),
            Qt.matrix4x4(3.36231e-06, -2.05636e-06, -1, 0.0782576, -1, -1.37091e-06, -3.32307e-06, 0.250771, -1.42492e-06, 1, -2.12342e-06, -0.622757, 0, 0, 0, 1),
            Qt.matrix4x4(3.36231e-06, -2.05636e-06, -1, 0.0709653, -1, -1.37091e-06, -3.32307e-06, 0.250771, -1.42492e-06, 1, -2.12342e-06, -0.626967, 0, 0, 0, 1),
            Qt.matrix4x4(3.36231e-06, -2.05636e-06, -1, 0.0782576, -1, -1.37091e-06, -3.32307e-06, 0.250771, -1.42492e-06, 1, -2.12342e-06, -0.639598, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -1, 0, 0, -0.04625, 0, 1, 0, 0, 0, 0, 0, 1),
            Qt.matrix4x4(0.999822, -0.0187554, 0.00188341, -0.0652566, -0.0188497, -0.994827, 0.0998173, 0.594004, 1.62981e-06, -0.099835, -0.995004, 0.144996, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97517, -0.0978437, 0.47078, -0.980066, -0.197677, -0.0198326, 0.0574317, -1.22189e-06, 0.0998335, -0.995004, -0.109444, 0, 0, 0, 1),
            Qt.matrix4x4(0.999822, -0.0187554, 0.00188341, -0.178941, -1.33795e-05, -0.100627, -0.994924, 0.145469, 0.0188497, 0.994747, -0.10061, -0.593888, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97517, -0.0978437, 0.357095, -0.000779161, -0.0999909, 0.994988, 0.109489, -0.980066, -0.197597, -0.0206249, 0.0573446, 0, 0, 0, 1),
            Qt.matrix4x4(0.633819, -0.773358, -0.013786, 0.27847, -0.745024, -0.605614, -0.27959, 0.199661, 0.207874, 0.18748, -0.960021, -0.137775, 0, 0, 0, 1),
            Qt.matrix4x4(0.545453, -0.836915, -0.045332, 0.275689, -0.811954, -0.514222, -0.276235, 0.169557, 0.207874, 0.18748, -0.960021, -0.137775, 0, 0, 0, 1),
            Qt.matrix4x4(0.531207, -0.845757, -0.0501435, 0.267888, -0.821345, -0.499546, -0.275402, 0.164909, 0.207874, 0.18748, -0.960021, -0.137775, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.312162, -0.0274038, -0.0264184, 0.999275, 0.0852266, -0.936949, -0.347719, -0.0348873, 0.117863, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.300794, -0.0274038, -0.0264184, 0.999275, 0.0852266, -0.936949, -0.347719, -0.0348873, 0.117863, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, -0.0152238, 0.289425, -0.0274038, -0.0264184, 0.999275, 0.0852266, -0.936949, -0.347719, -0.0348873, 0.117863, 0, 0, 0, 1),
            Qt.matrix4x4(0.274067, -0.961548, -0.0176641, 0.321034, -0.021557, -0.0245051, 0.999467, 0.0845287, -0.961469, -0.27354, -0.0274441, 0.0860641, 0, 0, 0, 1),
            Qt.matrix4x4(0.274067, -0.961548, -0.0176641, 0.307771, -0.021557, -0.0245051, 0.999467, 0.0845287, -0.961469, -0.27354, -0.0274441, 0.0860641, 0, 0, 0, 1),
            Qt.matrix4x4(0.273868, -0.961725, -0.00894617, 0.295234, -0.0239466, -0.0161177, 0.999583, 0.0819568, -0.961469, -0.27354, -0.0274441, 0.0860641, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.3268, -0.0155781, -0.0230538, 0.999613, 0.084075, -0.980067, -0.197676, -0.0198324, 0.0536421, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.315432, -0.0155781, -0.0230538, 0.999613, 0.084075, -0.980067, -0.197676, -0.0198324, 0.0536421, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, -0.0195147, 0.304063, -0.0155781, -0.0230538, 0.999613, 0.084075, -0.980067, -0.197676, -0.0198324, 0.0536421, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.330092, -0.00405268, -0.0216033, 0.999758, 0.0838162, -0.998663, -0.0514406, -0.00515976, -0.00159935, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.320619, -0.00405268, -0.0216033, 0.999758, 0.0838162, -0.998663, -0.0514406, -0.00515976, -0.00159936, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515396, -0.998442, -0.0213658, 0.311145, -0.00405268, -0.0216033, 0.999758, 0.0838162, -0.998663, -0.0514406, -0.00515976, -0.00159935, 0, 0, 0, 1),
            Qt.matrix4x4(0.780688, 0.423712, -0.459342, -0.379995, 0.624884, -0.521295, 0.581181, 0.146534, 0.0068007, -0.740756, -0.67174, 0.510088, 0, 0, 0, 1),
            Qt.matrix4x4(0.999963, 0.00145634, 0.00851753, -0.221668, -0.00533126, -0.671773, 0.740738, 0.367878, 0.0068007, -0.740756, -0.67174, 0.510088, 0, 0, 0, 1),
            Qt.matrix4x4(0.84997, -0.349599, 0.394122, -0.00604819, -0.526788, -0.573639, 0.627243, 0.435088, 0.00680068, -0.740756, -0.67174, 0.510088, 0, 0, 0, 1),
            Qt.matrix4x4(0.927662, -0.373307, 0.00921007, 0.0162307, 0.0119928, 0.00513246, -0.999915, 0.0783651, 0.373228, 0.927694, 0.0092381, -0.654303, 0, 0, 0, 1),
            Qt.matrix4x4(0.927516, -0.372901, -0.0256745, 0.00759284, -0.0203731, 0.018151, -0.999628, 0.0781478, 0.373228, 0.927694, 0.0092381, -0.654303, 0, 0, 0, 1),
            Qt.matrix4x4(0.664694, -0.260445, -0.70025, 0.0505127, -0.647211, 0.267494, -0.713838, 0.0597478, 0.373228, 0.927694, 0.00923812, -0.654303, 0, 0, 0, 1),
            Qt.matrix4x4(0.231454, -0.271677, -0.934142, 0.191019, -0.881804, 0.346993, -0.319403, 0.0182922, 0.410915, 0.897657, -0.159253, -0.623358, 0, 0, 0, 1),
            Qt.matrix4x4(-0.69076, 0.192555, -0.696974, 0.0944502, -0.594979, 0.396403, 0.699189, -0.151694, 0.410915, 0.897657, -0.159253, -0.623358, 0, 0, 0, 1),
            Qt.matrix4x4(-0.817821, 0.440141, 0.370735, -0.107833, 0.402887, -0.0221001, 0.914983, -0.134068, 0.410915, 0.897657, -0.159253, -0.623358, 0, 0, 0, 1),
            Qt.matrix4x4(0.232654, -0.273256, -0.933383, 0.190316, -0.901024, 0.300705, -0.312622, 0.0524833, 0.366099, 0.913733, -0.17625, -0.614345, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616539, 0.0962976, -0.781413, 0.143636, -0.697031, 0.39474, 0.598606, -0.118935, 0.366099, 0.913733, -0.17625, -0.614345, 0, 0, 0, 1),
            Qt.matrix4x4(-0.905008, 0.393688, 0.161154, -0.0428227, 0.216639, 0.100509, 0.971064, -0.172645, 0.366099, 0.913733, -0.17625, -0.614345, 0, 0, 0, 1),
            Qt.matrix4x4(0.206362, -0.255866, -0.94443, 0.185679, -0.969207, 0.0790839, -0.233201, 0.194281, 0.134358, 0.963472, -0.231668, -0.579037, 0, 0, 0, 1),
            Qt.matrix4x4(-0.616255, -0.101839, -0.780934, 0.261998, -0.776001, 0.247691, 0.580061, -0.0122693, 0.134358, 0.963472, -0.231668, -0.579037, 0, 0, 0, 1),
            Qt.matrix4x4(-0.944743, 0.0539999, -0.323334, 0.202536, -0.299013, 0.262309, 0.917489, -0.15132, 0.134358, 0.963472, -0.231668, -0.579037, 0, 0, 0, 1),
            Qt.matrix4x4(3.36231e-06, -2.05636e-06, -1, 0.0782576, -1, -1.37091e-06, -3.32307e-06, 0.345724, -1.42492e-06, 1, -2.12342e-06, -0.606178, 0, 0, 0, 1)
        ]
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
        id: bluesteelchrome_material
        objectName: "bluesteelchrome"
        colorMap: images_bluesteelchrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: rubbergloveCHROME_material
        objectName: "RubbergloveCHROME"
        colorMap: images_RubbergloveCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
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
        id: bulletCHROME_material
        objectName: "bulletCHROME"
        colorMap: images_bulletCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: pythoncylrear2_material
        objectName: "pythoncylrear2"
        colorMap: images_pythoncylrear2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: pythonhandle_material
        objectName: "Pythonhandle"
        colorMap: images_Pythonhandle_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: v_357
        objectName: "v_357"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
            Model {
                id: gun_0
                castsShadows: modelGroup.castsShadows
                objectName: "gun_0"
                source: "meshes/gun_0_mesh.mesh"
                skin: skin
                materials: [
                    bluesteelchrome_material,
                    pythonhandle_material,
                    pythoncylrear2_material
                ]
            }
            Model {
                id: bullets_0
                castsShadows: modelGroup.castsShadows
                objectName: "bullets_0"
                source: "meshes/bullets_python_bullets_3_mesh.mesh"
                skin: skin
                materials: [
                    bulletCHROME_material
                ]
            }
            Model {
                id: speedload_0
                castsShadows: modelGroup.castsShadows
                objectName: "speedload_0"
                source: "meshes/speedload_python_speedload_4_mesh.mesh"
                skin: skin
                materials: [
                    pythonhandle_material
                ]
            }
            Model {
                id: hands_0
                castsShadows: modelGroup.castsShadows
                objectName: "hands_0"
                source: "meshes/hands_0_mesh.mesh"
                skin: skin
                materials: [
                    gloved_sleeve_material,
                    rubbergloveCHROME_material,
                    gloved_knuckle_material,
                    glove_handpak_bmp_material
                ]
            }
            Model {
                id: scope_1
                castsShadows: modelGroup.castsShadows
                objectName: "scope_1"
                source: "meshes/scope_1_mesh.mesh"
                skin: skin
                materials: [
                    bluesteelchrome_material,
                    lasersight_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: hands_biped
                objectName: "Hands biped"
                position: Qt.vector3d(0.00303207, -0.256024, 0.117238)
                rotation: Qt.quaternion(0.5, -0.5, 0.5, 0.5)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132631, -3.9205e-05, 1.97906e-08)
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
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(-1.11759e-08, 1.51321e-05, -0.0189474)
                                            rotation: Qt.quaternion(-0.000281679, 0.707107, -0.000281679, -0.707107)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0492631, -7.45058e-09, 0)
                                                rotation: Qt.quaternion(0.652526, 0.304789, -0.598772, -0.350409)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.113684, -7.45058e-09, -1.49012e-08)
                                                    rotation: Qt.quaternion(0.927778, 1.56847e-09, 2.99162e-17, -0.373133)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.113684, -2.23517e-08, 0)
                                                        rotation: Qt.quaternion(0.702491, 0.701931, 0.0830309, 0.083097)
                                                        Node {
                                                            id: python_master
                                                            objectName: "python_master"
                                                            position: Qt.vector3d(0.0231753, 0.00925513, -0.016065)
                                                            rotation: Qt.quaternion(0.705848, 0.0289632, -0.0422769, 0.706507)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: attachment0
                                                                objectName: "attachment 0"
                                                                position: Qt.vector3d(0, -0.14, 0.06)
                                                            }
                                                            Node {
                                                                id: python_master01
                                                                objectName: "python_master01"
                                                                position: Qt.vector3d(-1.49012e-08, -0.00326943, 0.0286776)
                                                                rotation: Qt.quaternion(1, 9.31323e-10, -4.36557e-11, 4.65661e-10)
                                                                Node {
                                                                    id: hammer
                                                                    objectName: "hammer"
                                                                    position: Qt.vector3d(-0.000488371, -0.0174553, 0.0113109)
                                                                    rotation: Qt.quaternion(0.5, 0.5, 0.5, 0.5)
                                                                }
                                                                Node {
                                                                    id: trigger
                                                                    objectName: "trigger"
                                                                    position: Qt.vector3d(-0.000488371, -0.0346198, -0.00189264)
                                                                    rotation: Qt.quaternion(0.5, 0.5, 0.5, 0.5)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                                Node {
                                                                    id: cylinder_swing
                                                                    objectName: "cylinder_swing"
                                                                    position: Qt.vector3d(-0.000488363, -0.0344792, 0.00279631)
                                                                    rotation: Qt.quaternion(1, 9.31323e-10, -4.36557e-11, 4.65661e-10)
                                                                    Node {
                                                                        id: cylinder_spin
                                                                        objectName: "cylinder_spin"
                                                                        position: Qt.vector3d(0, -7.94977e-05, 0.015)
                                                                        rotation: Qt.quaternion(1, 9.31323e-10, -4.36557e-11, 4.65661e-10)
                                                                    }
                                                                }
                                                                Node {
                                                                    id: bulletmaster
                                                                    objectName: "bulletmaster"
                                                                    position: Qt.vector3d(-0.000426665, -0.0344699, 0.0177963)
                                                                    rotation: Qt.quaternion(1, 9.31323e-10, -4.36557e-11, 4.65661e-10)
                                                                    Node {
                                                                        id: bullet01
                                                                        objectName: "bullet01"
                                                                        Node {
                                                                            id: bulletbone01
                                                                            objectName: "bulletbone01"
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: bullet02
                                                                        objectName: "bullet02"
                                                                        Node {
                                                                            id: bulletbone02
                                                                            objectName: "bulletbone02"
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: bullet03
                                                                        objectName: "bullet03"
                                                                        Node {
                                                                            id: bulletbone03
                                                                            objectName: "bulletbone03"
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: bullet04
                                                                        objectName: "bullet04"
                                                                        Node {
                                                                            id: bulletbone04
                                                                            objectName: "bulletbone04"
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: bullet05
                                                                        objectName: "bullet05"
                                                                        Node {
                                                                            id: bulletbone05
                                                                            objectName: "bulletbone05"
                                                                        }
                                                                    }
                                                                    Node {
                                                                        id: bullet
                                                                        objectName: "bullet"
                                                                        Node {
                                                                            id: bulletbone
                                                                            objectName: "bulletbone"
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                            Node {
                                                                id: sight_master
                                                                objectName: "sight_master"
                                                                position: Qt.vector3d(-0.000488378, -0.132749, 0.0214738)
                                                                rotation: Qt.quaternion(1, 9.31323e-10, -4.36557e-11, 4.65661e-10)
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104084, 0.0135837)
                                                            rotation: Qt.quaternion(-0.379737, 0.861202, 0.304809, 0.145681)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                                position: Qt.vector3d(0.0237363, 1.49012e-08, -1.86265e-08)
                                                                rotation: Qt.quaternion(0.942699, 1.95117e-08, 1.3831e-08, 0.333644)
                                                                Node {
                                                                    id: bip01_R_Finger02
                                                                    objectName: "Bip01 R Finger02"
                                                                    position: Qt.vector3d(0.010719, 1.49012e-08, 2.70084e-08)
                                                                    rotation: Qt.quaternion(0.962493, 2.93308e-09, 6.7733e-09, 0.271306)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger1
                                                            objectName: "Bip01 R Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.05246e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.98206, 0.0530721, 0.180887, 0.00467841)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0113685, -7.45058e-09, 1.49012e-08)
                                                                rotation: Qt.quaternion(0.999848, 4.65732e-10, 7.45172e-09, 0.0174436)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.0113684, 0, 0)
                                                                    rotation: Qt.quaternion(0.930487, -1.55139e-08, -1.60144e-08, 0.366324)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger2
                                                            objectName: "Bip01 R Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.01749e-06, 0.00378949)
                                                            rotation: Qt.quaternion(0.780118, 0.0937592, 0.181258, 0.591415)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger21
                                                                objectName: "Bip01 R Finger21"
                                                                position: Qt.vector3d(0.0132631, 0, 1.86265e-08)
                                                                rotation: Qt.quaternion(0.848198, 0, 0, 0.529679)
                                                                Node {
                                                                    id: bip01_R_Finger22
                                                                    objectName: "Bip01 R Finger22"
                                                                    position: Qt.vector3d(0.0132632, 0, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.834049, 4.46651e-09, 0, 0.55169)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger3
                                                            objectName: "Bip01 R Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.01003e-06, -0.00378945)
                                                            rotation: Qt.quaternion(0.782677, 0.0735267, 0.166765, 0.595147)
                                                            Node {
                                                                id: bip01_R_Finger31
                                                                objectName: "Bip01 R Finger31"
                                                                position: Qt.vector3d(0.0113684, 0, -3.72529e-09)
                                                                rotation: Qt.quaternion(0.883064, 8.43719e-09, -4.2186e-09, 0.469253)
                                                                Node {
                                                                    id: bip01_R_Finger32
                                                                    objectName: "Bip01 R Finger32"
                                                                    position: Qt.vector3d(0.0113684, 0, 1.86265e-08)
                                                                    rotation: Qt.quaternion(0.857308, -1.08633e-08, 5.18004e-16, 0.514803)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger4
                                                            objectName: "Bip01 R Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.05246e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.777443, -0.0159745, 0.0872865, 0.622662)
                                                            Node {
                                                                id: bip01_R_Finger41
                                                                objectName: "Bip01 R Finger41"
                                                                position: Qt.vector3d(0.00947369, 0, 7.45058e-09)
                                                                rotation: Qt.quaternion(0.904551, -3.06844e-17, -1.0296e-09, 0.426367)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_R_Finger42
                                                                    objectName: "Bip01 R Finger42"
                                                                    position: Qt.vector3d(0.00947367, 0, 0)
                                                                    rotation: Qt.quaternion(0.956349, -9.73832e-10, -1.1686e-08, 0.292228)
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-1.11759e-08, 1.50353e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.000307378, 0.632982, -0.000253118, 0.774167)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0492632, 7.45058e-09, 1.86265e-08)
                                                rotation: Qt.quaternion(0.804836, -7.94558e-14, 0.593498, 2.20711e-15)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.113684, 7.45058e-09, 3.72529e-09)
                                                    rotation: Qt.quaternion(0.995004, 1.25112e-11, 3.33157e-09, -0.0998334)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.113684, -1.49012e-08, 7.45058e-09)
                                                        rotation: Qt.quaternion(0.707388, -0.706825, 2.0024e-09, 7.86853e-10)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104084, -0.0135837)
                                                            rotation: Qt.quaternion(0.600707, 0.761488, 0.174999, -0.169301)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0237362, 0, 2.79397e-09)
                                                                rotation: Qt.quaternion(0.998393, 7.46257e-09, 7.46257e-09, 0.0566641)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.0107191, 1.49012e-08, 5.58794e-09)
                                                                    rotation: Qt.quaternion(0.999962, 3.72543e-09, -1.86272e-09, 0.00872188)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.04873e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.996154, 0.00268067, 0.0783748, 0.0390878)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0113684, 7.45058e-09, -1.49012e-08)
                                                                rotation: Qt.quaternion(1, 9.31323e-10, 0, -4.65661e-10)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0113684, 0, 0)
                                                                    rotation: Qt.quaternion(1, 9.31323e-10, 0, -4.65661e-10)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.02494e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.998461, 0.00114212, 0.0392251, 0.039194)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0132632, -7.45058e-09, 0)
                                                                rotation: Qt.quaternion(1, 9.31323e-10, -7.45058e-09, -5.82077e-10)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0132631, 0, 0)
                                                                    rotation: Qt.quaternion(0.99999, 4.65666e-10, -7.45065e-09, 0.00436099)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.01749e-06, 0.00378947)
                                                            rotation: Qt.quaternion(0.99923, -0.00039791, 1.53973e-05, 0.0392399)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0113684, 7.45058e-09, 0)
                                                                rotation: Qt.quaternion(1, -2.32831e-10, 0, 6.98492e-10)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0113684, -1.49012e-08, 0)
                                                                    rotation: Qt.quaternion(1, -2.32831e-10, 0, 6.98492e-10)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.05246e-06, 0.0113684)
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
                                    }
                                }
                            }
                        }
                    }
                }
            }
            Node {
                id: speedload_Master
                objectName: "Speedload Master"
                position: Qt.vector3d(-3.76511e-05, -0.649981, 0.126215)
                rotation: Qt.quaternion(1.55733e-05, -1.55733e-05, 0.707107, 0.707107)
                scale: Qt.vector3d(1, 1, 1)
            }
        }
    }

    // Animations:
    Timeline {
        id: idle1_timeline
        objectName: "idle1"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2334
        currentFrame: 0
        KeyframeGroup {
            target: sight_master
            property: "position"
            keyframeSource: "animations/sight_master_position_0.qad"
        }
        KeyframeGroup {
            target: sight_master
            property: "rotation"
            keyframeSource: "animations/sight_master_rotation_0.qad"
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
            target: bullet
            property: "position"
            keyframeSource: "animations/bullet_position_0.qad"
        }
        KeyframeGroup {
            target: bullet
            property: "rotation"
            keyframeSource: "animations/bullet_rotation_0.qad"
        }
        KeyframeGroup {
            target: bulletbone05
            property: "position"
            keyframeSource: "animations/bulletbone05_position_0.qad"
        }
        KeyframeGroup {
            target: bulletbone05
            property: "rotation"
            keyframeSource: "animations/bulletbone05_rotation_0.qad"
        }
        KeyframeGroup {
            target: bullet05
            property: "position"
            keyframeSource: "animations/bullet05_position_0.qad"
        }
        KeyframeGroup {
            target: bullet05
            property: "rotation"
            keyframeSource: "animations/bullet05_rotation_0.qad"
        }
        KeyframeGroup {
            target: bulletbone04
            property: "position"
            keyframeSource: "animations/bulletbone04_position_0.qad"
        }
        KeyframeGroup {
            target: bulletbone04
            property: "rotation"
            keyframeSource: "animations/bulletbone04_rotation_0.qad"
        }
        KeyframeGroup {
            target: bullet04
            property: "position"
            keyframeSource: "animations/bullet04_position_0.qad"
        }
        KeyframeGroup {
            target: bullet04
            property: "rotation"
            keyframeSource: "animations/bullet04_rotation_0.qad"
        }
        KeyframeGroup {
            target: bulletmaster
            property: "position"
            keyframeSource: "animations/bulletmaster_position_0.qad"
        }
        KeyframeGroup {
            target: bulletmaster
            property: "rotation"
            keyframeSource: "animations/bulletmaster_rotation_0.qad"
        }
        KeyframeGroup {
            target: bullet03
            property: "position"
            keyframeSource: "animations/bullet03_position_0.qad"
        }
        KeyframeGroup {
            target: bullet03
            property: "rotation"
            keyframeSource: "animations/bullet03_rotation_0.qad"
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
            target: bullet01
            property: "position"
            keyframeSource: "animations/bullet01_position_0.qad"
        }
        KeyframeGroup {
            target: bullet01
            property: "rotation"
            keyframeSource: "animations/bullet01_rotation_0.qad"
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
            target: bulletbone01
            property: "position"
            keyframeSource: "animations/bulletbone01_position_0.qad"
        }
        KeyframeGroup {
            target: bulletbone01
            property: "rotation"
            keyframeSource: "animations/bulletbone01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bulletbone03
            property: "position"
            keyframeSource: "animations/bulletbone03_position_0.qad"
        }
        KeyframeGroup {
            target: bulletbone03
            property: "rotation"
            keyframeSource: "animations/bulletbone03_rotation_0.qad"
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
            target: cylinder_swing
            property: "position"
            keyframeSource: "animations/cylinder_swing_position_0.qad"
        }
        KeyframeGroup {
            target: cylinder_swing
            property: "rotation"
            keyframeSource: "animations/cylinder_swing_rotation_0.qad"
        }
        KeyframeGroup {
            target: bullet02
            property: "position"
            keyframeSource: "animations/bullet02_position_0.qad"
        }
        KeyframeGroup {
            target: bullet02
            property: "rotation"
            keyframeSource: "animations/bullet02_rotation_0.qad"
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
            target: cylinder_spin
            property: "position"
            keyframeSource: "animations/cylinder_spin_position_0.qad"
        }
        KeyframeGroup {
            target: cylinder_spin
            property: "rotation"
            keyframeSource: "animations/cylinder_spin_rotation_0.qad"
        }
        KeyframeGroup {
            target: bulletbone02
            property: "position"
            keyframeSource: "animations/bulletbone02_position_0.qad"
        }
        KeyframeGroup {
            target: bulletbone02
            property: "rotation"
            keyframeSource: "animations/bulletbone02_rotation_0.qad"
        }
        KeyframeGroup {
            target: speedload_Master
            property: "position"
            keyframeSource: "animations/speedload_Master_position_0.qad"
        }
        KeyframeGroup {
            target: speedload_Master
            property: "rotation"
            keyframeSource: "animations/speedload_Master_rotation_0.qad"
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
            target: trigger
            property: "position"
            keyframeSource: "animations/trigger_position_0.qad"
        }
        KeyframeGroup {
            target: trigger
            property: "rotation"
            keyframeSource: "animations/trigger_rotation_0.qad"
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
            target: hammer
            property: "position"
            keyframeSource: "animations/hammer_position_0.qad"
        }
        KeyframeGroup {
            target: hammer
            property: "rotation"
            keyframeSource: "animations/hammer_rotation_0.qad"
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
            target: python_master
            property: "position"
            keyframeSource: "animations/python_master_position_0.qad"
        }
        KeyframeGroup {
            target: python_master
            property: "rotation"
            keyframeSource: "animations/python_master_rotation_0.qad"
        }
        KeyframeGroup {
            target: python_master01
            property: "position"
            keyframeSource: "animations/python_master01_position_0.qad"
        }
        KeyframeGroup {
            target: python_master01
            property: "rotation"
            keyframeSource: "animations/python_master01_rotation_0.qad"
        }
        KeyframeGroup {
            target: bulletbone
            property: "position"
            keyframeSource: "animations/bulletbone_position_0.qad"
        }
        KeyframeGroup {
            target: bulletbone
            property: "rotation"
            keyframeSource: "animations/bulletbone_rotation_0.qad"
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
