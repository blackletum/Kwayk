import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup
    readonly property alias muzzle: bone01

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_butt_work_png_texture
        objectName: "images/butt_work.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/butt_work.png"
    }
    Texture {
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_GLOVED_knuckle_png_texture
        objectName: "images/GLOVED_knuckle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVED_knuckle.png"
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
    Texture {
        id: images_ring_work_png_texture
        objectName: "images/ring_work.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ring_work.png"
    }
    Texture {
        id: images_ring_attach_work_png_texture
        objectName: "images/ring_attach_work.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ring_attach_work.png"
    }
    Texture {
        id: images_VF_back_png_texture
        objectName: "images/VF_back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/VF_back.png"
    }
    Texture {
        id: images_VF_blanksides_png_texture
        objectName: "images/VF_blanksides.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/VF_blanksides.png"
    }
    Texture {
        id: images_controls_work_png_texture
        objectName: "images/controls_work.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/controls_work.png"
    }
    Texture {
        id: images_nose_work_png_texture
        objectName: "images/nose_work.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/nose_work.png"
    }
    Texture {
        id: images_ringCHROME_png_texture
        objectName: "images/ringCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ringCHROME.png"
    }
    Texture {
        id: images_collarsides_work_png_texture
        objectName: "images/collarsides_work.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/collarsides_work.png"
    }
    Texture {
        id: images_collartops_work_png_texture
        objectName: "images/collartops_work.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/collartops_work.png"
    }
    Texture {
        id: images_collarwork_png_texture
        objectName: "images/collarwork.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/collarwork.png"
    }
    Texture {
        id: images_egonchrome2_png_texture
        objectName: "images/egonchrome2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/egonchrome2.png"
    }
    Texture {
        id: images_handle_png_texture
        objectName: "images/handle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/handle.png"
    }
    Texture {
        id: images_ringend_png_texture
        objectName: "images/ringend.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ringend.png"
    }
    Texture {
        id: images_blueChrome_png_texture
        objectName: "images/blueChrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/blueChrome.png"
    }
    Texture {
        id: images_bracket_png_texture
        objectName: "images/bracket.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bracket.png"
    }
    Texture {
        id: images_collarbutt_work_png_texture
        objectName: "images/collarbutt_work.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/collarbutt_work.png"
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
        id: butt_work_material
        objectName: "butt_work"
        colorMap: images_butt_work_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: egonchrome2_material
        objectName: "egonchrome2"
        colorMap: images_egonchrome2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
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
        id: ring_attach_work_material
        objectName: "ring_attach_work"
        colorMap: images_ring_attach_work_png_texture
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
        id: handle_material
        objectName: "handle"
        colorMap: images_handle_png_texture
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
    Skin {
        id: skin
        joints: [
            gauss,
            bone01,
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
            Qt.matrix4x4(-1, -2.23517e-07, 2.06754e-07, 0.10128, -2.08616e-07, 1, -1.17719e-06, -0.527601, -1.36904e-07, -1.08033e-06, -1, 0.0528217, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -2.23517e-07, 2.06754e-07, 0.146649, -2.08616e-07, 1, -1.17719e-06, -0.530526, -1.36904e-07, -1.08033e-06, -1, 0.0528217, 0, 0, 0, 1),
            Qt.matrix4x4(0.914897, 0.0849784, 0.394642, -0.0623469, 0.205806, -0.939193, -0.274884, 0.442163, 0.347285, 0.33271, -0.876754, -0.251387, 0, 0, 0, 1),
            Qt.matrix4x4(0.786885, 0.615396, 0.0458211, -0.438708, 0.615889, -0.787822, 0.0041268, 0.308051, 0.0386385, 0.0249734, -0.998941, -0.0482734, 0, 0, 0, 1),
            Qt.matrix4x4(0.943728, -0.266331, 0.196073, -0.0155737, 0.268955, 0.963056, 0.0136263, -0.544975, -0.192458, 0.0398752, 0.980494, 0.0262943, 0, 0, 0, 1),
            Qt.matrix4x4(0.942928, 0.284209, 0.173526, -0.322004, -0.271746, 0.957933, -0.0922978, -0.441425, -0.192458, 0.0398752, 0.980494, 0.0262943, 0, 0, 0, 1),
            Qt.matrix4x4(0.826995, 0.54445, 0.140187, -0.444345, -0.528241, 0.837845, -0.137761, -0.328814, -0.192458, 0.0398752, 0.980494, 0.0262943, 0, 0, 0, 1),
            Qt.matrix4x4(0.740631, 0.455911, 0.493568, -0.375038, 0.531927, -0.846636, -0.0161508, 0.354985, 0.410509, 0.274504, -0.869557, -0.238212, 0, 0, 0, 1),
            Qt.matrix4x4(0.78341, -0.594177, 0.182269, 0.171172, -0.466637, -0.756043, -0.458965, 0.496009, 0.410509, 0.274504, -0.869557, -0.238212, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0754716, -0.940111, -0.332407, 0.515821, -0.908727, 0.202083, -0.365207, 0.074098, 0.410509, 0.274504, -0.869557, -0.238212, 0, 0, 0, 1),
            Qt.matrix4x4(0.841459, 0.525934, 0.123852, -0.436897, 0.530851, -0.847427, -0.00806165, 0.355681, 0.100715, 0.0725303, -0.992268, -0.0814774, 0, 0, 0, 1),
            Qt.matrix4x4(0.822682, -0.566944, 0.0420614, 0.146354, -0.559509, -0.820557, -0.116769, 0.554737, 0.100715, 0.0725303, -0.992268, -0.0814774, 0, 0, 0, 1),
            Qt.matrix4x4(-0.15027, -0.984789, -0.087236, 0.557927, -0.983501, 0.157894, -0.0882842, 0.119013, 0.100715, 0.0725303, -0.992268, -0.0814774, 0, 0, 0, 1),
            Qt.matrix4x4(0.846374, 0.529362, -0.0585318, -0.444802, 0.530277, -0.847824, 0.00010783, 0.356196, -0.0495676, -0.0311293, -0.998285, -0.00537626, 0, 0, 0, 1),
            Qt.matrix4x4(0.824119, -0.565939, -0.0232722, 0.144426, -0.564244, -0.823859, 0.0537066, 0.560454, -0.0495676, -0.0311293, -0.998286, -0.00537627, 0, 0, 0, 1),
            Qt.matrix4x4(-0.145309, -0.988654, 0.0380441, 0.56199, -0.988144, 0.146946, 0.0444819, 0.126414, -0.0495676, -0.0311293, -0.998286, -0.00537626, 0, 0, 0, 1),
            Qt.matrix4x4(0.829888, 0.515635, -0.213087, -0.441153, 0.530575, -0.847495, 0.0155788, 0.356567, -0.172557, -0.125987, -0.976909, 0.0619786, 0, 0, 0, 1),
            Qt.matrix4x4(0.817809, -0.571118, -0.0708002, 0.14698, -0.54901, -0.811142, 0.201584, 0.555519, -0.172557, -0.125987, -0.976909, 0.0619786, 0, 0, 0, 1),
            Qt.matrix4x4(-0.134391, -0.9795, 0.15006, 0.559508, -0.975788, 0.157182, 0.152088, 0.120251, -0.172557, -0.125987, -0.976909, 0.0619786, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: ring_work_material
        objectName: "ring_work"
        colorMap: images_ring_work_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: ringend_material
        objectName: "ringend"
        colorMap: images_ringend_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: collarwork_material
        objectName: "collarwork"
        colorMap: images_collarwork_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: vf_back_material
        objectName: "VF_back"
        colorMap: images_VF_back_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: blueChrome_material
        objectName: "blueChrome"
        colorMap: images_blueChrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: vf_blanksides_material
        objectName: "VF_blanksides"
        colorMap: images_VF_blanksides_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: controls_work_material
        objectName: "controls_work"
        colorMap: images_controls_work_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bracket_material
        objectName: "bracket"
        colorMap: images_bracket_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: nose_work_material
        objectName: "nose_work"
        colorMap: images_nose_work_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: ringCHROME_material
        objectName: "ringCHROME"
        colorMap: images_ringCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: collarbutt_work_material
        objectName: "collarbutt_work"
        colorMap: images_collarbutt_work_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: collarsides_work_material
        objectName: "collarsides_work"
        colorMap: images_collarsides_work_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: collartops_work_material
        objectName: "collartops_work"
        colorMap: images_collartops_work_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: v_egon
        objectName: "v_egon"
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
                    butt_work_material,
                    egonchrome2_material,
                    handle_material,
                    ringend_material,
                    blueChrome_material,
                    bracket_material,
                    collarbutt_work_material,
                    collarwork_material,
                    collartops_work_material,
                    collarsides_work_material,
                    ringCHROME_material,
                    nose_work_material,
                    controls_work_material,
                    vf_blanksides_material,
                    vf_back_material,
                    ring_attach_work_material,
                    ring_work_material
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
                position: Qt.vector3d(-7.93576e-06, -0.246023, 0.0153911)
                rotation: Qt.quaternion(0.5, -0.5, 0.5, 0.5)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132632, -3.92096e-05, 1.99998e-08)
                        rotation: Qt.quaternion(1, -1.9998e-06, -5.00796e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0492631, -3.92301e-05, 9.09495e-13)
                            rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0492631, -3.92301e-05, 9.09495e-13)
                                rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0492631, -3.92292e-05, 9.09495e-13)
                                    rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0492632, -1.50902e-05, 0)
                                        rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(-1.11759e-08, 1.51396e-05, -0.0189474)
                                            rotation: Qt.quaternion(0.000308945, -0.632982, 0.000250806, 0.774167)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0492631, 0, -1.49012e-08)
                                                rotation: Qt.quaternion(0.759732, -0.183654, -0.597836, 0.177961)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.113684, 2.79397e-09, 1.49012e-08)
                                                    rotation: Qt.quaternion(0.577976, 4.02837e-10, -1.61135e-09, -0.816054)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.113684, 2.98023e-08, 0)
                                                        rotation: Qt.quaternion(0.707388, 0.706825, 2.63313e-09, 0)
                                                        Node {
                                                            id: gauss
                                                            objectName: "Gauss"
                                                            position: Qt.vector3d(0.0513115, 0.00792374, 0.0621349)
                                                            rotation: Qt.quaternion(0.0847484, -0.0392268, 0.694593, 0.713316)
                                                            Node {
                                                                id: bone01
                                                                objectName: "Bone01"
                                                                position: Qt.vector3d(-0.045369, 0.00292515, 0)
                                                                rotation: Qt.quaternion(1, 5.19792e-14, 0, 3.55271e-15)
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-1.11759e-08, 1.50297e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.000307378, 0.632982, -0.000253118, 0.774167)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0492632, 9.31323e-10, 1.49012e-08)
                                                rotation: Qt.quaternion(0.780282, -0.0181055, 0.499541, -0.375886)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.113684, 2.23517e-08, 7.45058e-09)
                                                    rotation: Qt.quaternion(0.854796, 8.71621e-09, -8.71621e-09, -0.518965)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.113684, -1.49012e-08, 1.86265e-08)
                                                        rotation: Qt.quaternion(0.942521, -0.0824744, -0.210764, -0.245825)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104083, -0.0135837)
                                                            rotation: Qt.quaternion(0.0468482, 0.889748, 0.448662, -0.0696907)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0237362, 1.49012e-08, -3.72529e-09)
                                                                rotation: Qt.quaternion(0.961301, -9.68815e-10, -1.16258e-08, 0.275501)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.010719, -1.49012e-08, 0)
                                                                    rotation: Qt.quaternion(0.989662, 2.82315e-09, -3.7642e-09, 0.14342)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0378948, -9.045e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.971065, -0.00448881, 0.233031, 0.0520555)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0113684, -1.49012e-08, -7.45058e-09)
                                                                rotation: Qt.quaternion(0.836447, 0, 8.90741e-09, 0.548047)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0113684, 5.58794e-09, -1.49012e-08)
                                                                    rotation: Qt.quaternion(0.848198, 4.392e-09, 1.2078e-08, 0.529679)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0378948, -3.02494e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.997863, 0.00165546, 0.039207, 0.0522537)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0132632, 1.49012e-08, 0)
                                                                rotation: Qt.quaternion(0.836447, 1.11343e-09, 0, 0.548047)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0132631, 4.09782e-08, 0)
                                                                    rotation: Qt.quaternion(0.84588, 2.62501e-16, 1.37626e-09, 0.533373)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.02494e-06, 0.00378948)
                                                            rotation: Qt.quaternion(0.997265, 0.00233936, -0.0522168, 0.0522587)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0113684, 1.49012e-08, -1.86265e-09)
                                                                rotation: Qt.quaternion(0.836447, 5.56713e-10, 1.11343e-09, 0.548047)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0113684, -7.45058e-09, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.848198, -1.647e-09, 2.196e-09, 0.529679)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0378948, 9.05991e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.990096, -0.00130661, -0.130261, 0.0523534)
                                                            Node {
                                                                id: bip01_L_Finger41
                                                                objectName: "Bip01 L Finger41"
                                                                position: Qt.vector3d(0.00947369, 4.47035e-08, 3.72529e-09)
                                                                rotation: Qt.quaternion(0.836447, -2.22685e-09, 4.45371e-09, 0.548047)
                                                                Node {
                                                                    id: bip01_L_Finger42
                                                                    objectName: "Bip01 L Finger42"
                                                                    position: Qt.vector3d(0.00947368, -1.11759e-08, 0)
                                                                    rotation: Qt.quaternion(0.848198, 2.196e-09, -3.294e-09, 0.529679)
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

    // Animations:
    Timeline {
        id: idle1_timeline
        objectName: "idle1"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2000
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
            target: gauss
            property: "position"
            keyframeSource: "animations/gauss_position_0.qad"
        }
        KeyframeGroup {
            target: gauss
            property: "rotation"
            keyframeSource: "animations/gauss_rotation_0.qad"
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
        "idle1": idle1_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        idle1_timeline,
    ]
}
