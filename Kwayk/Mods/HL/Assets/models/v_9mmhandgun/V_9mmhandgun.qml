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
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_gclip_png_texture
        objectName: "images/gclip.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gclip.png"
    }
    Texture {
        id: images_top_png_texture
        objectName: "images/top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/top.png"
    }
    Texture {
        id: images_bulletCHROME_png_texture
        objectName: "images/bulletCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bulletCHROME.png"
    }
    Texture {
        id: images_chrome_png_texture
        objectName: "images/chrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chrome.png"
    }
    Texture {
        id: images_side_png_texture
        objectName: "images/side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/side.png"
    }
    Texture {
        id: images_gclipinside_png_texture
        objectName: "images/gclipinside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/gclipinside.png"
    }
    Texture {
        id: images_GLOVED_knuckle_png_texture
        objectName: "images/GLOVED_knuckle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_knuckle.png"
    }
    Texture {
        id: images_back_png_texture
        objectName: "images/back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/back.png"
    }
    Texture {
        id: images_rubbergloveCHROME_png_texture
        objectName: "images/rubbergloveCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rubbergloveCHROME.png"
    }
    Texture {
        id: images_GLOVED_sleeve_png_texture
        objectName: "images/GLOVED_sleeve.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_sleeve.png"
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
            bone02,
            box02
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.198669, -0.97517, -0.0978437, 0.469128, -0.980066, -0.197677, -0.0198326, 0.0570969, -1.22189e-06, 0.0998335, -0.995004, -0.126243, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.97517, 0.0978451, 0.469128, -0.980066, -0.197676, 0.0198355, 0.0570966, -1.26846e-06, -0.0998355, -0.995004, 0.126243, 0, 0, 0, 1),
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
            Qt.matrix4x4(0.198669, -0.97517, 0.0978451, 0.355443, -0.000781655, -0.0999929, -0.994988, 0.126289, 0.980066, 0.197597, -0.0206277, -0.056996, 0, 0, 0, 1),
            Qt.matrix4x4(0.633819, -0.773358, 0.0137859, 0.278238, -0.745024, -0.605613, 0.279593, 0.194941, -0.207877, -0.187482, -0.96002, 0.153984, 0, 0, 0, 1),
            Qt.matrix4x4(0.545452, -0.836915, 0.0453323, 0.274924, -0.811954, -0.514221, 0.276238, 0.164893, -0.207877, -0.187482, -0.96002, 0.153984, 0, 0, 0, 1),
            Qt.matrix4x4(0.531206, -0.845757, 0.0501438, 0.267041, -0.821345, -0.499545, 0.275405, 0.160259, -0.207877, -0.187482, -0.96002, 0.153984, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, 0.0152248, 0.311905, -0.0274062, -0.0264204, -0.999275, 0.102098, 0.936949, 0.347719, -0.0348904, -0.117274, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, 0.0152248, 0.300537, -0.0274062, -0.0264204, -0.999275, 0.102098, 0.936949, 0.347719, -0.0348904, -0.117274, 0, 0, 0, 1),
            Qt.matrix4x4(0.348389, -0.937226, 0.0152248, 0.289168, -0.0274062, -0.0264204, -0.999275, 0.102098, 0.936949, 0.347719, -0.0348904, -0.117274, 0, 0, 0, 1),
            Qt.matrix4x4(0.274066, -0.961548, 0.0176653, 0.320736, -0.0215595, -0.0245071, -0.999467, 0.101404, 0.961469, 0.27354, -0.0274471, -0.0856005, 0, 0, 0, 1),
            Qt.matrix4x4(0.274066, -0.961548, 0.0176653, 0.307473, -0.0215595, -0.0245071, -0.999467, 0.101404, 0.961469, 0.27354, -0.0274471, -0.0856004, 0, 0, 0, 1),
            Qt.matrix4x4(0.273868, -0.961725, 0.0089474, 0.295083, -0.023949, -0.0161196, -0.999583, 0.0988337, 0.961469, 0.273539, -0.0274471, -0.0856004, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, 0.0195162, 0.326471, -0.0155806, -0.0230557, -0.999613, 0.100952, 0.980067, 0.197676, -0.0198353, -0.053307, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, 0.0195162, 0.315102, -0.0155806, -0.0230557, -0.999613, 0.100952, 0.980067, 0.197676, -0.0198353, -0.053307, 0, 0, 0, 1),
            Qt.matrix4x4(0.198057, -0.979996, 0.0195162, 0.303734, -0.0155806, -0.0230557, -0.999613, 0.100952, 0.980067, 0.197676, -0.0198353, -0.053307, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515391, -0.998442, 0.0213677, 0.329732, -0.00405515, -0.0216053, -0.999758, 0.100696, 0.998663, 0.0514401, -0.00516238, 0.00168678, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515391, -0.998442, 0.0213677, 0.320258, -0.00405515, -0.0216053, -0.999758, 0.100696, 0.998663, 0.0514401, -0.00516238, 0.00168679, 0, 0, 0, 1),
            Qt.matrix4x4(0.0515391, -0.998442, 0.0213677, 0.310784, -0.00405515, -0.0216053, -0.999758, 0.100696, 0.998663, 0.0514401, -0.00516238, 0.00168678, 0, 0, 0, 1),
            Qt.matrix4x4(1, 1.1921e-07, 4.11644e-07, -0.0164706, -1.3411e-07, 1, -1.01747e-06, -0.347962, -3.78117e-07, 1.02539e-06, 1, -0.0798857, 0, 0, 0, 1),
            Qt.matrix4x4(-0.999961, 0.00885487, -3.24646e-07, -0.00162032, 0.0088549, 0.999961, 3.60517e-07, -0.0181002, 3.60517e-07, 3.24646e-07, -1, 0.00411074, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: gclipinside_material
        objectName: "gclipinside"
        colorMap: images_gclipinside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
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
        id: gclip_material
        objectName: "gclip"
        colorMap: images_gclip_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: top_material
        objectName: "top"
        colorMap: images_top_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chrome_material
        objectName: "chrome"
        colorMap: images_chrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: side_material
        objectName: "side"
        colorMap: images_side_png_texture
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
        id: back_material
        objectName: "back"
        colorMap: images_back_png_texture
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
        id: v_9mmhandgun
        objectName: "v_9mmhandgun"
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
                    gloved_sleeve_material,
                    rubbergloveCHROME_material,
                    back_material,
                    gloved_knuckle_material,
                    glove_handpak_bmp_material,
                    side_material,
                    chrome_material,
                    top_material
                ]
            }
            Model {
                id: studio_0_node
                castsShadows: modelGroup.castsShadows
                objectName: "studio_0_node"
                source: "meshes/studio_0_node_mesh.mesh"
                skin: skin
                materials: [
                    gclip_material,
                    bulletCHROME_material,
                    gclipinside_material
                ]
            }
            Model {
                id: silencer_1
                castsShadows: modelGroup.castsShadows
                objectName: "silencer_1"
                source: "meshes/silencer_glock_reference_silencer__11_mesh.mesh"
                skin: skin
                materials: [
                    chrome_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: hands_biped
                objectName: "Hands biped"
                position: Qt.vector3d(0.0188138, -0.226023, 0.0769164)
                rotation: Qt.quaternion(0.49563, -0.49563, 0.504333, 0.504333)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(0, 0, 1.49012e-08)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132632, -3.9205e-05, 1.86265e-08)
                        rotation: Qt.quaternion(1, -1.99955e-06, -5.00796e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0492631, -3.92199e-05, 0)
                            rotation: Qt.quaternion(1, 0, -2.27374e-13, 1.45519e-11)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0492632, -3.92273e-05, 1.86265e-09)
                                rotation: Qt.quaternion(1, 0, -2.27374e-13, 1.45519e-11)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0492631, -3.92273e-05, 0)
                                    rotation: Qt.quaternion(1, 0, -2.27374e-13, 1.45519e-11)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0492632, -1.50874e-05, 0)
                                        rotation: Qt.quaternion(1, 0, -2.27374e-13, 1.45519e-11)
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-9.31323e-09, 1.50353e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.0909995, 0.392959, 0.205594, 0.891647)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0492632, 7.45058e-09, 2.23517e-08)
                                                rotation: Qt.quaternion(0.823391, -0.219538, 0.338554, -0.399013)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.113684, 7.45058e-09, -9.31323e-10)
                                                    rotation: Qt.quaternion(0.938341, -3.97008e-09, 0, -0.345712)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.113684, -1.49012e-08, -2.79397e-09)
                                                        rotation: Qt.quaternion(-0.272484, 0.953617, 0.127233, 0.0133882)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104083, -0.0135837)
                                                            rotation: Qt.quaternion(0.440513, 0.800323, 0.399947, -0.0739841)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0237362, 1.49012e-08, -7.45058e-09)
                                                                rotation: Qt.quaternion(0.980806, 7.59639e-09, -1.51928e-08, 0.194989)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.010719, -7.45058e-09, 0)
                                                                    rotation: Qt.quaternion(0.999962, 8.81273e-16, -1.49017e-08, 0.0087219)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.05991e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.975164, 0.0159034, 0.0767948, 0.207134)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0113684, 0, 7.45058e-09)
                                                                rotation: Qt.quaternion(0.96818, 8.65738e-09, -2.88579e-08, 0.250255)
                                                                scale: Qt.vector3d(1, 1, 1)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0113684, 0, 0)
                                                                    rotation: Qt.quaternion(0.942699, 3.95173e-09, 7.77997e-09, 0.333644)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.01749e-06, -0.00378948)
                                                            rotation: Qt.quaternion(0.987615, 0.00556934, 0.0388459, 0.151912)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0132632, 0, 3.72529e-09)
                                                                rotation: Qt.quaternion(0.953765, -9.7647e-09, -1.17176e-08, 0.300554)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0132632, 0, 0)
                                                                    rotation: Qt.quaternion(0.876856, 8.49692e-09, -8.49692e-09, 0.480753)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.02494e-06, 0.00378946)
                                                            rotation: Qt.quaternion(0.963669, -0.000385302, 0.000105705, 0.267099)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0113684, -1.49012e-08, 3.72529e-09)
                                                                rotation: Qt.quaternion(0.963668, 7.73148e-09, -7.73148e-09, 0.267104)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0113684, 0, 3.72529e-09)
                                                                    rotation: Qt.quaternion(0.911858, -1.63415e-08, -1.42988e-08, 0.410505)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.03755e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.978105, -0.0148283, -0.0725712, 0.194485)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger41
                                                                objectName: "Bip01 L Finger41"
                                                                position: Qt.vector3d(0.00947371, -1.49012e-08, -7.45058e-09)
                                                                rotation: Qt.quaternion(0.883069, 2.953e-08, -2.74207e-08, 0.469244)
                                                                Node {
                                                                    id: bip01_L_Finger42
                                                                    objectName: "Bip01 L Finger42"
                                                                    position: Qt.vector3d(0.0094737, 0, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.933654, -7.98002e-09, -7.98003e-09, 0.358177)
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
                                            position: Qt.vector3d(-9.31323e-09, 1.5147e-05, -0.0189474)
                                            rotation: Qt.quaternion(0.000308945, -0.632982, 0.000250806, 0.774167)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0492631, 7.45058e-09, 9.31323e-10)
                                                rotation: Qt.quaternion(0.692991, 0.210815, -0.556227, -0.407347)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.113684, 0, 0)
                                                    rotation: Qt.quaternion(0.933757, -4.98696e-09, 3.98957e-09, -0.357907)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.113684, 0, 0)
                                                        rotation: Qt.quaternion(0.693214, 0.706583, 0.140906, -0.0184398)
                                                        Node {
                                                            id: attachment0
                                                            objectName: "attachment 0"
                                                            position: Qt.vector3d(0.1, 0.0225, 0.0425)
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104084, 0.0135837)
                                                            rotation: Qt.quaternion(-0.313378, 0.860254, 0.397264, -0.0627547)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                                position: Qt.vector3d(0.0237362, 1.49012e-08, 3.72529e-09)
                                                                rotation: Qt.quaternion(0.968183, -5.77157e-09, -2.30863e-08, 0.250242)
                                                                Node {
                                                                    id: bip01_R_Finger02
                                                                    objectName: "Bip01 R Finger02"
                                                                    position: Qt.vector3d(0.010719, 1.49012e-08, -3.72529e-09)
                                                                    rotation: Qt.quaternion(0.923956, -4.03189e-09, 8.06379e-09, 0.3825)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger1
                                                            objectName: "Bip01 R Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.05991e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.991004, -0.00813775, -0.0780015, 0.108445)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0113684, -7.45058e-09, 7.45058e-09)
                                                                rotation: Qt.quaternion(0.98701, 1.88716e-09, 1.88716e-09, 0.160661)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.0113684, -1.49012e-08, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.951109, -1.95839e-09, 9.79197e-10, 0.308856)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger2
                                                            objectName: "Bip01 R Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.02121e-06, 0.00378947)
                                                            rotation: Qt.quaternion(0.979194, -0.00742344, -0.0385316, 0.199098)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger21
                                                                objectName: "Bip01 R Finger21"
                                                                position: Qt.vector3d(0.0132632, 0, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.957614, 1.82352e-09, -2.30979e-09, 0.288054)
                                                                Node {
                                                                    id: bip01_R_Finger22
                                                                    objectName: "Bip01 R Finger22"
                                                                    position: Qt.vector3d(0.0132632, 0, 0)
                                                                    rotation: Qt.quaternion(0.782833, -4.46131e-10, 4.3126e-09, 0.622232)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger3
                                                            objectName: "Bip01 R Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.02121e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.981646, 0.000393813, -7.10603e-05, 0.19071)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger31
                                                                objectName: "Bip01 R Finger31"
                                                                position: Qt.vector3d(0.0113685, 0, 7.45058e-09)
                                                                rotation: Qt.quaternion(0.942699, 1.97586e-09, 3.95173e-09, 0.333644)
                                                                Node {
                                                                    id: bip01_R_Finger32
                                                                    objectName: "Bip01 R Finger32"
                                                                    position: Qt.vector3d(0.0113684, 0, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.838839, -1.11025e-09, 2.64705e-16, 0.544379)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger4
                                                            objectName: "Bip01 R Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.03755e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.989504, 0.0191027, 0.0172092, 0.142201)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger41
                                                                objectName: "Bip01 R Finger41"
                                                                position: Qt.vector3d(0.00947371, 0, 7.45058e-09)
                                                                rotation: Qt.quaternion(0.928885, -5.01312e-10, 3.00787e-09, 0.370368)
                                                                Node {
                                                                    id: bip01_R_Finger42
                                                                    objectName: "Bip01 R Finger42"
                                                                    position: Qt.vector3d(0.0094737, 2.98023e-08, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.910057, 0, -6.14021e-09, 0.414484)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bone01
                                                            objectName: "Bone01"
                                                            position: Qt.vector3d(0.0062827, 0.0104522, 0.00151087)
                                                            rotation: Qt.quaternion(0.519146, 0.574302, -0.424843, 0.469227)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bone02
                                                                objectName: "Bone02"
                                                                position: Qt.vector3d(0.0284068, -0.0156727, 0)
                                                                rotation: Qt.quaternion(1, 1.86264e-09, 1.62981e-09, -7.45058e-09)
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
                id: box02
                objectName: "Box02"
                position: Qt.vector3d(0.0867068, -0.232988, -0.11433)
                rotation: Qt.quaternion(0.707148, -0.0914571, -0.694921, 0.0930661)
            }
        }
    }

    // Animations:
    Timeline {
        id: idle1_timeline
        objectName: "idle1"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 3750
        currentFrame: 0
        KeyframeGroup {
            target: box02
            property: "position"
            keyframeSource: "animations/box02_position_0.qad"
        }
        KeyframeGroup {
            target: box02
            property: "rotation"
            keyframeSource: "animations/box02_rotation_0.qad"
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
