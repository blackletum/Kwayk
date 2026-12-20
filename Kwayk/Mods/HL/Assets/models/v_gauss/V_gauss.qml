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

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_boxtopA_png_texture
        objectName: "images/boxtopA.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxtopA.png"
    }
    Texture {
        id: images_batteryend_png_texture
        objectName: "images/batteryend.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/batteryend.png"
    }
    Texture {
        id: images_battery_png_texture
        objectName: "images/battery.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/battery.png"
    }
    Texture {
        id: images_batterybox_png_texture
        objectName: "images/batterybox.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/batterybox.png"
    }
    Texture {
        id: images_wire_chrome_png_texture
        objectName: "images/wire_chrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/wire_chrome.png"
    }
    Texture {
        id: images_bottle_png_texture
        objectName: "images/bottle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bottle.png"
    }
    Texture {
        id: images_barrelCHROME_png_texture
        objectName: "images/barrelCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrelCHROME.png"
    }
    Texture {
        id: images_boxtopB_png_texture
        objectName: "images/boxtopB.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxtopB.png"
    }
    Texture {
        id: images_GLOVED_sleeve_png_texture
        objectName: "images/GLOVED_sleeve.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_sleeve.png"
    }
    Texture {
        id: images_boxsideA_png_texture
        objectName: "images/boxsideA.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxsideA.png"
    }
    Texture {
        id: images_rubbergloveCHROME_png_texture
        objectName: "images/rubbergloveCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rubbergloveCHROME.png"
    }
    Texture {
        id: images_boxsideB_png_texture
        objectName: "images/boxsideB.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxsideB.png"
    }
    Texture {
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_spinnerBRIGHT_png_texture
        objectName: "images/spinnerBRIGHT.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/spinnerBRIGHT.png"
    }
    Texture {
        id: images_nuspinner_png_texture
        objectName: "images/nuspinner.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/nuspinner.png"
    }
    Texture {
        id: images_nuspinner2_png_texture
        objectName: "images/nuspinner2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/nuspinner2.png"
    }
    Texture {
        id: images_spinner_rear_png_texture
        objectName: "images/spinner_rear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/spinner_rear.png"
    }
    Texture {
        id: images_boxsideC_png_texture
        objectName: "images/boxsideC.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxsideC.png"
    }
    Texture {
        id: images_GLOVED_knuckle_png_texture
        objectName: "images/GLOVED_knuckle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_knuckle.png"
    }
    Texture {
        id: images_boxrear_png_texture
        objectName: "images/boxrear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/boxrear.png"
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
        id: rubbergloveCHROME_material
        objectName: "rubbergloveCHROME"
        colorMap: images_rubbergloveCHROME_png_texture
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
        id: gloved_knuckle_material
        objectName: "GLOVED_knuckle"
        colorMap: images_GLOVED_knuckle_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            spinner,
            gauss_Master,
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
            bip01_L_Finger4,
            bip01_L_Finger41,
            bip01_L_Finger42
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, -1.21258e-06, 3.26198e-07, -0.127993, 1.28895e-06, 1, -2.08616e-06, -0.562404, -3.20023e-07, 2.19047e-06, 1, -0.084571, 0, 0, 0, 1),
            Qt.matrix4x4(1, -1.21258e-06, 3.26198e-07, -0.14728, 1.28895e-06, 1, -2.08616e-06, -0.572165, -3.20023e-07, 2.19047e-06, 1, -0.0845731, 0, 0, 0, 1),
            Qt.matrix4x4(0.696886, -0.0487978, 0.71552, 0.0708037, 0.669002, -0.315277, -0.673081, 0.0580824, 0.258432, 0.947744, -0.187066, -0.566372, 0, 0, 0, 1),
            Qt.matrix4x4(0.928903, 0.20845, 0.306083, -0.231826, 0.142062, -0.963878, 0.225295, 0.521651, 0.34199, -0.165794, -0.924962, 0.0112375, 0, 0, 0, 1),
            Qt.matrix4x4(0.415313, -0.781605, 0.465412, 0.384771, 0.864952, 0.497748, 0.0640648, -0.399764, -0.281731, 0.375952, 0.882773, -0.151273, 0, 0, 0, 1),
            Qt.matrix4x4(0.656079, -0.595864, 0.463148, 0.224189, 0.700134, 0.709652, -0.0787808, -0.489792, -0.281731, 0.375952, 0.882773, -0.151273, 0, 0, 0, 1),
            Qt.matrix4x4(0.922893, -0.145508, 0.356504, -0.0691367, 0.262479, 0.915144, -0.30597, -0.529798, -0.281731, 0.375952, 0.882773, -0.151273, 0, 0, 0, 1),
            Qt.matrix4x4(0.512801, -0.758645, 0.401863, 0.346095, -0.709659, -0.638009, -0.298878, 0.474585, 0.483134, -0.13192, -0.865551, -0.0194343, 0, 0, 0, 1),
            Qt.matrix4x4(0.0742935, -0.978841, 0.190657, 0.531281, -0.872388, -0.156418, -0.463111, 0.234547, 0.483134, -0.13192, -0.865551, -0.0194343, 0, 0, 0, 1),
            Qt.matrix4x4(-0.72244, -0.618558, -0.308977, 0.460337, -0.494633, 0.774586, -0.394151, -0.336766, 0.483134, -0.13192, -0.865551, -0.0194343, 0, 0, 0, 1),
            Qt.matrix4x4(0.528536, -0.763585, 0.370928, 0.34605, -0.741176, -0.628114, -0.236919, 0.474673, 0.413893, -0.149702, -0.897932, -0.00575638, 0, 0, 0, 1),
            Qt.matrix4x4(0.0715592, -0.977983, 0.196033, 0.529664, -0.907508, -0.145392, -0.394068, 0.235621, 0.413893, -0.149702, -0.897932, -0.00575638, 0, 0, 0, 1),
            Qt.matrix4x4(-0.758761, -0.601722, -0.249425, 0.456617, -0.502966, 0.784551, -0.362637, -0.337177, 0.413893, -0.149702, -0.897932, -0.00575641, 0, 0, 0, 1),
            Qt.matrix4x4(0.541798, -0.769132, 0.338953, 0.34622, -0.767737, -0.617003, -0.172879, 0.474332, 0.342102, -0.166561, -0.924783, 0.00786337, 0, 0, 0, 1),
            Qt.matrix4x4(0.0692548, -0.977019, 0.201589, 0.531259, -0.937107, -0.13301, -0.322705, 0.234266, 0.342102, -0.166561, -0.924783, 0.00786336, 0, 0, 0, 1),
            Qt.matrix4x4(-0.781234, -0.597293, -0.181422, 0.460082, -0.522148, 0.784537, -0.334459, -0.336885, 0.342102, -0.166561, -0.924783, 0.00786336, 0, 0, 0, 1),
            Qt.matrix4x4(0.559821, -0.781147, 0.276424, 0.347562, -0.803836, -0.59294, -0.0476404, 0.471647, 0.201117, -0.19553, -0.959854, 0.0401287, 0, 0, 0, 1),
            Qt.matrix4x4(0.0661219, -0.974931, 0.212455, 0.532651, -0.977333, -0.106196, -0.183147, 0.230298, 0.201117, -0.19553, -0.959854, 0.0401287, 0, 0, 0, 1),
            Qt.matrix4x4(-0.817779, -0.572933, -0.0546374, 0.458249, -0.539249, 0.795937, -0.275127, -0.341701, 0.201117, -0.19553, -0.959854, 0.0401287, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: spinnerBRIGHT_material
        objectName: "spinnerBRIGHT"
        colorMap: images_spinnerBRIGHT_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: batterybox_material
        objectName: "batterybox"
        colorMap: images_batterybox_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: batteryend_material
        objectName: "batteryend"
        colorMap: images_batteryend_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: battery_material
        objectName: "battery"
        colorMap: images_battery_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: wire_chrome_material
        objectName: "wire_chrome"
        colorMap: images_wire_chrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: bottle_material
        objectName: "bottle"
        colorMap: images_bottle_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: barrelCHROME_material
        objectName: "barrelCHROME"
        colorMap: images_barrelCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: boxtopB_material
        objectName: "boxtopB"
        colorMap: images_boxtopB_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: boxsideA_material
        objectName: "boxsideA"
        colorMap: images_boxsideA_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: boxtopA_material
        objectName: "boxtopA"
        colorMap: images_boxtopA_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: boxsideB_material
        objectName: "boxsideB"
        colorMap: images_boxsideB_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: boxrear_material
        objectName: "boxrear"
        colorMap: images_boxrear_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: boxsideC_material
        objectName: "boxsideC"
        colorMap: images_boxsideC_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: spinner_rear_material
        objectName: "spinner_rear"
        colorMap: images_spinner_rear_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: nuspinner2_material
        objectName: "nuspinner2"
        colorMap: images_nuspinner2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: nuspinner_material
        objectName: "nuspinner"
        colorMap: images_nuspinner_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: v_gauss
        objectName: "v_gauss"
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
                    spinnerBRIGHT_material,
                    nuspinner_material,
                    nuspinner2_material,
                    spinner_rear_material,
                    boxsideC_material,
                    boxrear_material,
                    boxsideB_material,
                    boxtopA_material,
                    boxsideA_material,
                    boxtopB_material,
                    barrelCHROME_material,
                    bottle_material,
                    wire_chrome_material,
                    battery_material,
                    batteryend_material,
                    batterybox_material
                ]
            }
            Model {
                id: body_0_node
                castsShadows: modelGroup.castsShadows
                objectName: "body_0_node"
                source: "meshes/body_0_node_mesh.mesh"
                skin: skin
                materials: [
                    gloved_sleeve_material,
                    rubbergloveCHROME_material,
                    gloved_knuckle_material,
                    glove_handpak_bmp_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: hands_biped
                objectName: "Hands biped"
                position: Qt.vector3d(-0.0266563, -0.246023, 0.0396887)
                rotation: Qt.quaternion(0.477714, -0.477714, 0.521334, 0.521334)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(0, 0, 1.49012e-08)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132632, -3.92124e-05, 2.04891e-08)
                        rotation: Qt.quaternion(1, -2.00234e-06, -5.00796e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0492631, -3.9231e-05, 0)
                            rotation: Qt.quaternion(1, -3.72529e-09, 1.81899e-12, 1.45519e-11)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0492631, -3.9231e-05, -1.86265e-09)
                                rotation: Qt.quaternion(1, -3.72529e-09, 1.81899e-12, 1.45519e-11)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0492631, -3.9231e-05, 0)
                                    rotation: Qt.quaternion(1, -3.72529e-09, 1.81899e-12, 1.45519e-11)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0492632, -1.50912e-05, 1.86265e-09)
                                        rotation: Qt.quaternion(1, -3.72529e-09, 1.81899e-12, 1.45519e-11)
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(-1.49012e-08, 1.51396e-05, -0.0189474)
                                            rotation: Qt.quaternion(0.000308942, -0.632982, 0.00025081, 0.774167)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0492631, -3.72529e-09, -7.45058e-09)
                                                rotation: Qt.quaternion(0.809157, 0.0854363, -0.576244, -0.0768661)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.113684, -7.45058e-09, 0)
                                                    rotation: Qt.quaternion(0.669352, 1.04353e-09, 5.21767e-09, -0.742945)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.113684, 2.98023e-08, 3.72529e-09)
                                                        rotation: Qt.quaternion(0.686404, 0.702293, 0.170948, 0.0800747)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: gauss_Master
                                                            objectName: "Gauss Master"
                                                            position: Qt.vector3d(0.0507351, 0.00334712, 0.0512307)
                                                            rotation: Qt.quaternion(0.674417, 0.73316, 0.0557623, 0.067295)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: attachment0
                                                                objectName: "attachment 0"
                                                                position: Qt.vector3d(0.17, -0.01, 0)
                                                            }
                                                            Node {
                                                                id: spinner
                                                                objectName: "Spinner"
                                                                position: Qt.vector3d(-0.0192878, -0.00976111, -2.05263e-06)
                                                                rotation: Qt.quaternion(1, 3.19744e-14, 1.86265e-09, -5.68434e-14)
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-1.49012e-08, 1.50315e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.000307381, 0.632982, -0.000253114, 0.774167)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0492632, 0, 2.42144e-08)
                                                rotation: Qt.quaternion(0.625781, 0.588276, 0.325827, -0.395178)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.113684, -7.45058e-09, -2.6077e-08)
                                                    rotation: Qt.quaternion(0.900735, 0, 2.06792e-09, -0.434368)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.113684, 0, 1.11759e-08)
                                                        rotation: Qt.quaternion(0.742924, -0.613313, -0.267783, 0.0142885)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104082, -0.0135837)
                                                            rotation: Qt.quaternion(0.109139, 0.818991, 0.562903, -0.0219788)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0237363, -2.98023e-08, -7.45058e-09)
                                                                rotation: Qt.quaternion(0.988373, 3.76911e-09, -2.82683e-09, 0.152047)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.010719, 7.45058e-09, 1.49012e-08)
                                                                    rotation: Qt.quaternion(0.963667, 3.86574e-09, 4.83218e-10, 0.267106)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.07481e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.847897, 0.0409091, 0.0669043, 0.524329)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0113684, 0, 7.45058e-09)
                                                                rotation: Qt.quaternion(0.963667, -2.89931e-09, -3.86574e-09, 0.267106)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0113684, -4.47035e-08, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.86397, -5.38978e-09, 1.29355e-08, 0.503543)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.02494e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.849853, 0.0203007, 0.0335827, 0.525557)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0132632, -2.98023e-08, 0)
                                                                rotation: Qt.quaternion(0.963667, 1.93287e-09, 1.93287e-09, 0.267106)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0132632, 2.98023e-08, -1.49012e-08)
                                                                    rotation: Qt.quaternion(0.861766, 3.24214e-09, 2.57662e-16, 0.507306)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.01003e-06, 0.00378948)
                                                            rotation: Qt.quaternion(0.8505, -0.000338638, 0.000209153, 0.525975)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0113684, 1.49012e-08, 0)
                                                                rotation: Qt.quaternion(0.963667, 1.44965e-09, 5.79862e-09, 0.267106)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0113684, 4.47035e-08, 0)
                                                                    rotation: Qt.quaternion(0.86397, -7.00672e-09, -3.23387e-09, 0.503543)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.045e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.848148, -0.0392974, -0.0627885, 0.524555)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger41
                                                                objectName: "Bip01 L Finger41"
                                                                position: Qt.vector3d(0.0094737, -1.49012e-08, 0)
                                                                rotation: Qt.quaternion(0.963667, 1.23825e-09, 1.51006e-10, 0.267106)
                                                                Node {
                                                                    id: bip01_L_Finger42
                                                                    objectName: "Bip01 L Finger42"
                                                                    position: Qt.vector3d(0.00947368, 0, 0)
                                                                    rotation: Qt.quaternion(0.86397, -8.00046e-10, -8.42154e-11, 0.503543)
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
        id: idle_timeline
        objectName: "idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 4000
        currentFrame: 0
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
            target: spinner
            property: "position"
            keyframeSource: "animations/spinner_position_0.qad"
        }
        KeyframeGroup {
            target: spinner
            property: "rotation"
            keyframeSource: "animations/spinner_rotation_0.qad"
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
            target: gauss_Master
            property: "position"
            keyframeSource: "animations/gauss_Master_position_0.qad"
        }
        KeyframeGroup {
            target: gauss_Master
            property: "rotation"
            keyframeSource: "animations/gauss_Master_rotation_0.qad"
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
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "idle": idle_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle_timeline,
    ]
}
