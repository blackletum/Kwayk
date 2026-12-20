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
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_lensCHROME_png_texture
        objectName: "images/lensCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lensCHROME.png"
    }
    Texture {
        id: images_box_png_texture
        objectName: "images/box.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/box.png"
    }
    Texture {
        id: images_face_png_texture
        objectName: "images/face.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/face.png"
    }
    Texture {
        id: images_side_png_texture
        objectName: "images/side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/side.png"
    }
    Texture {
        id: images_light_png_texture
        objectName: "images/light.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/light.png"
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
            dummy22
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.857307, 0.502693, 0.111013, -0.256373, 0.507953, -0.86106, -0.0236291, 0.415575, 0.0837103, 0.0766466, -0.993538, -0.109242, 0, 0, 0, 1),
            Qt.matrix4x4(0.857307, 0.502693, -0.111016, -0.256372, 0.507953, -0.861061, 0.0236295, 0.415575, -0.0837128, -0.0766486, -0.993538, 0.109243, 0, 0, 0, 1),
            Qt.matrix4x4(0.422458, 0.906009, 0.026009, -0.54754, -0.280403, 0.103352, 0.954302, 0.0302591, 0.861919, -0.410446, 0.297709, 0.144437, 0, 0, 0, 1),
            Qt.matrix4x4(-0.449096, 0.132568, 0.883594, 0.0265792, 0.686826, 0.683744, 0.246503, -0.447782, -0.571474, 0.717579, -0.398118, -0.369959, 0, 0, 0, 1),
            Qt.matrix4x4(-0.355654, 0.220636, 0.908201, -0.0555989, 0.739545, 0.660606, 0.129122, -0.444326, -0.571474, 0.717579, -0.398118, -0.369959, 0, 0, 0, 1),
            Qt.matrix4x4(-0.3427, 0.232126, 0.910315, -0.0740582, 0.745636, 0.656657, 0.113261, -0.443101, -0.571474, 0.717579, -0.398118, -0.369959, 0, 0, 0, 1),
            Qt.matrix4x4(0.296527, 0.948006, 0.115567, -0.589585, -0.426537, 0.0231933, 0.904172, 0.0924083, 0.854481, -0.317406, 0.411237, 0.108518, 0, 0, 0, 1),
            Qt.matrix4x4(-0.233105, 0.473179, 0.849567, -0.205851, -0.464246, -0.8218, 0.330333, 0.57211, 0.854481, -0.317406, 0.411237, 0.108518, 0, 0, 0, 1),
            Qt.matrix4x4(-0.499702, -0.285839, 0.817676, 0.274822, -0.141987, -0.904184, -0.402853, 0.546778, 0.854481, -0.317406, 0.411237, 0.108518, 0, 0, 0, 1),
            Qt.matrix4x4(0.208771, 0.896761, 0.390173, -0.531592, -0.431435, -0.27359, 0.859658, 0.26582, 0.877655, -0.347806, 0.329777, 0.111225, 0, 0, 0, 1),
            Qt.matrix4x4(-0.19611, 0.367226, 0.909222, -0.146856, -0.437336, -0.862656, 0.25409, 0.588184, 0.877655, -0.347806, 0.329777, 0.111225, 0, 0, 0, 1),
            Qt.matrix4x4(-0.456165, -0.394995, 0.797429, 0.329747, -0.147091, -0.8503, -0.505326, 0.512704, 0.877655, -0.347806, 0.329777, 0.111225, 0, 0, 0, 1),
            Qt.matrix4x4(0.28648, 0.878923, 0.381344, -0.531562, -0.254862, -0.313776, 0.914653, 0.268642, 0.923566, -0.35922, 0.134114, 0.0933009, 0, 0, 0, 1),
            Qt.matrix4x4(0.0623772, 0.485861, 0.871807, -0.253064, -0.378331, -0.796806, 0.471132, 0.550363, 0.923566, -0.35922, 0.134114, 0.0933009, 0, 0, 0, 1),
            Qt.matrix4x4(-0.236667, -0.258847, 0.936476, 0.226884, -0.301686, -0.896638, -0.324078, 0.566876, 0.923566, -0.35922, 0.134114, 0.0933009, 0, 0, 0, 1),
            Qt.matrix4x4(0.362449, 0.846942, 0.388999, -0.523264, -0.0664718, -0.392825, 0.917207, 0.286813, 0.92963, -0.358298, -0.0860813, 0.0727299, 0, 0, 0, 1),
            Qt.matrix4x4(0.23994, 0.411274, 0.879365, -0.233711, -0.279672, -0.838138, 0.468303, 0.558077, 0.92963, -0.358298, -0.0860813, 0.0727299, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0439406, -0.339722, 0.939499, 0.246931, -0.365865, -0.869604, -0.33156, 0.55643, 0.92963, -0.358298, -0.0860813, 0.0727299, 0, 0, 0, 1),
            Qt.matrix4x4(0.422458, 0.906009, -0.0260119, -0.54754, -0.280405, 0.10335, -0.954302, 0.0302596, -0.861917, 0.410446, 0.297711, -0.144437, 0, 0, 0, 1),
            Qt.matrix4x4(-0.449098, 0.132566, -0.883593, 0.0265797, 0.686826, 0.683743, -0.246506, -0.447781, 0.571473, -0.71758, -0.398118, 0.36996, 0, 0, 0, 1),
            Qt.matrix4x4(-0.355656, 0.220635, -0.908201, -0.0555984, 0.739545, 0.660605, -0.129125, -0.444325, 0.571473, -0.71758, -0.398118, 0.36996, 0, 0, 0, 1),
            Qt.matrix4x4(-0.342702, 0.232124, -0.910315, -0.0740577, 0.745636, 0.656656, -0.113264, -0.443101, 0.571472, -0.71758, -0.398118, 0.36996, 0, 0, 0, 1),
            Qt.matrix4x4(0.296527, 0.948006, -0.11557, -0.589585, -0.426539, 0.0231917, -0.904172, 0.0924088, -0.854479, 0.317407, 0.411239, -0.108518, 0, 0, 0, 1),
            Qt.matrix4x4(-0.233107, 0.473178, -0.849567, -0.205851, -0.464247, -0.8218, -0.330332, 0.57211, -0.854479, 0.317407, 0.411239, -0.108518, 0, 0, 0, 1),
            Qt.matrix4x4(-0.499704, -0.28584, -0.817674, 0.274822, -0.141987, -0.904184, 0.402854, 0.546778, -0.854479, 0.317407, 0.411239, -0.108518, 0, 0, 0, 1),
            Qt.matrix4x4(0.20877, 0.89676, -0.390176, -0.531591, -0.431438, -0.273591, -0.859656, 0.265821, -0.877654, 0.347807, 0.329778, -0.111225, 0, 0, 0, 1),
            Qt.matrix4x4(-0.196112, 0.367225, -0.909223, -0.146856, -0.437337, -0.862657, -0.254087, 0.588184, -0.877654, 0.347807, 0.329778, -0.111225, 0, 0, 0, 1),
            Qt.matrix4x4(-0.456167, -0.394996, -0.797427, 0.329748, -0.14709, -0.850299, 0.505328, 0.512704, -0.877654, 0.347807, 0.329778, -0.111225, 0, 0, 0, 1),
            Qt.matrix4x4(0.286479, 0.878922, -0.381347, -0.531561, -0.254865, -0.313777, -0.914652, 0.268642, -0.923566, 0.359221, 0.134116, -0.0933013, 0, 0, 0, 1),
            Qt.matrix4x4(0.0623753, 0.48586, -0.871808, -0.253064, -0.378333, -0.796807, -0.47113, 0.550364, -0.923566, 0.359221, 0.134116, -0.0933013, 0, 0, 0, 1),
            Qt.matrix4x4(-0.236669, -0.258849, -0.936475, 0.226885, -0.301685, -0.896637, 0.32408, 0.566876, -0.923566, 0.359221, 0.134116, -0.0933013, 0, 0, 0, 1),
            Qt.matrix4x4(0.362448, 0.846941, -0.389002, -0.523264, -0.0664742, -0.392827, -0.917207, 0.286813, -0.92963, 0.358299, -0.0860798, -0.07273, 0, 0, 0, 1),
            Qt.matrix4x4(0.239938, 0.411272, -0.879366, -0.23371, -0.279673, -0.838139, -0.468301, 0.558078, -0.92963, 0.358299, -0.0860797, -0.07273, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0439431, -0.339724, -0.939498, 0.246931, -0.365864, -0.869603, 0.331563, 0.55643, -0.92963, 0.358298, -0.0860797, -0.07273, 0, 0, 0, 1),
            Qt.matrix4x4(0, 0, -1, 0, -0.861766, 0.507306, 0, -0.186685, 0.507306, 0.861766, 0, -0.560998, 0, 0, 0, 1)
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
        id: lensCHROME_material
        objectName: "lensCHROME"
        colorMap: images_lensCHROME_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: face_material
        objectName: "face"
        colorMap: images_face_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: light_material
        objectName: "light"
        colorMap: images_light_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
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
        id: box_material
        objectName: "box"
        colorMap: images_box_png_texture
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
        id: v_tripmine
        objectName: "v_tripmine"
        Node {
            id: modelGroup
            property bool castsShadows: false
            objectName: "modelGroup"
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
                id: mine_0
                castsShadows: modelGroup.castsShadows
                objectName: "mine_0"
                source: "meshes/mine_0_mesh.mesh"
                skin: skin
                materials: [
                    box_material,
                    side_material,
                    light_material,
                    face_material,
                    lensCHROME_material
                ]
            }
            Model {
                id: mine_1
                castsShadows: modelGroup.castsShadows
                objectName: "mine_1"
                source: "meshes/mine_1_mesh.mesh"
                skin: skin
                materials: [
                    side_material,
                    box_material,
                    light_material,
                    face_material,
                    lensCHROME_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: hands_biped
                objectName: "Hands biped"
                position: Qt.vector3d(-1.49035e-05, -0.251024, 0.0247273)
                rotation: Qt.quaternion(0.5, -0.5, 0.5, 0.5)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132632, -3.92105e-05, 1.99998e-08)
                        rotation: Qt.quaternion(1, -1.9998e-06, -5.00796e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0492631, -3.9231e-05, 9.09495e-13)
                            rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0492631, -3.92292e-05, 0)
                                rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0492631, -3.9231e-05, 0)
                                    rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0492632, -1.50893e-05, 0)
                                        rotation: Qt.quaternion(1, 0, -1.07692e-14, 0)
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-1.11759e-08, 1.50297e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.000307378, 0.632982, -0.000253118, 0.774167)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0492632, -1.86265e-09, 1.86265e-08)
                                                rotation: Qt.quaternion(0.765353, -0.118899, 0.591279, -0.224692)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.113684, -1.11759e-08, 0)
                                                    rotation: Qt.quaternion(0.697464, 4.0059e-09, 2.6706e-09, -0.71662)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.113684, -1.49012e-08, -3.72529e-09)
                                                        rotation: Qt.quaternion(0.572591, -0.763147, 0.212492, -0.21117)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104083, -0.0135837)
                                                            rotation: Qt.quaternion(0.200666, 0.660618, 0.718604, 0.0832225)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.0237362, 1.39698e-08, 1.49012e-08)
                                                                rotation: Qt.quaternion(0.997861, -7.46655e-09, -3.73328e-09, 0.0653698)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.010719, 1.86265e-09, -3.72529e-08)
                                                                    rotation: Qt.quaternion(0.999962, 1.49017e-08, -7.45087e-09, 0.00872187)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.05246e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.995142, -0.0572836, 0.0460292, 0.0655136)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.0113684, 0, 1.49012e-08)
                                                                rotation: Qt.quaternion(0.859545, -2.60041e-08, -4.33402e-09, 0.51106)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.0113684, 3.72529e-09, 1.49012e-08)
                                                                    rotation: Qt.quaternion(0.915396, 8.13919e-09, 4.06959e-09, 0.402554)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.01749e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.978015, -0.00292955, 0.00499018, 0.208455)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0132631, 7.45058e-09, 0)
                                                                rotation: Qt.quaternion(0.906401, -1.64399e-08, -4.10998e-09, 0.422418)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0132632, 1.86265e-08, 1.49012e-08)
                                                                    rotation: Qt.quaternion(0.913632, 0, 4.07745e-09, 0.406543)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.02494e-06, 0.00378947)
                                                            rotation: Qt.quaternion(0.976815, 0.100808, -0.0421634, 0.184101)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0113684, 7.45058e-09, 4.47035e-08)
                                                                rotation: Qt.quaternion(0.942699, -7.90346e-09, 7.90346e-09, 0.333644)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0113684, -3.72529e-08, -2.98023e-08)
                                                                    rotation: Qt.quaternion(0.915396, -1.62784e-08, 1.22088e-08, 0.402554)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.05991e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.948091, 0.22525, -0.166702, 0.150322)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger41
                                                                objectName: "Bip01 L Finger41"
                                                                position: Qt.vector3d(0.00947369, 0, 0)
                                                                rotation: Qt.quaternion(0.942699, -7.90346e-09, 7.90346e-09, 0.333644)
                                                                Node {
                                                                    id: bip01_L_Finger42
                                                                    objectName: "Bip01 L Finger42"
                                                                    position: Qt.vector3d(0.0094737, -1.86265e-08, 0)
                                                                    rotation: Qt.quaternion(0.915396, -2.42567e-16, -8.13919e-09, 0.402554)
                                                                    scale: Qt.vector3d(1, 1, 1)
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
                                                position: Qt.vector3d(0.0492631, 0, 0)
                                                rotation: Qt.quaternion(0.765353, 0.118899, -0.591279, -0.224692)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.113684, 0, 0)
                                                    rotation: Qt.quaternion(0.697464, -2.6706e-09, -1.3353e-09, -0.71662)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.113684, 0, 0)
                                                        rotation: Qt.quaternion(0.572591, 0.763147, -0.212492, -0.21117)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: bip01_R_Finger0
                                                            objectName: "Bip01 R Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104082, 0.0135837)
                                                            rotation: Qt.quaternion(-0.200666, 0.660618, 0.718604, -0.0832225)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger01
                                                                objectName: "Bip01 R Finger01"
                                                                position: Qt.vector3d(0.0237362, -9.31323e-09, -2.98023e-08)
                                                                rotation: Qt.quaternion(0.997861, 0, -3.73327e-09, 0.0653699)
                                                                Node {
                                                                    id: bip01_R_Finger02
                                                                    objectName: "Bip01 R Finger02"
                                                                    position: Qt.vector3d(0.010719, -2.42144e-08, 2.98023e-08)
                                                                    rotation: Qt.quaternion(0.999962, 1.38783e-17, 2.6078e-08, 0.00872188)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger1
                                                            objectName: "Bip01 R Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.05991e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.995142, 0.0572836, -0.0460293, 0.0655135)
                                                            Node {
                                                                id: bip01_R_Finger11
                                                                objectName: "Bip01 R Finger11"
                                                                position: Qt.vector3d(0.0113684, -7.45058e-09, 0)
                                                                rotation: Qt.quaternion(0.859546, 8.66805e-09, -2.60041e-08, 0.511059)
                                                                Node {
                                                                    id: bip01_R_Finger12
                                                                    objectName: "Bip01 R Finger12"
                                                                    position: Qt.vector3d(0.0113684, 1.11759e-08, -7.45058e-09)
                                                                    rotation: Qt.quaternion(0.915396, -2.0348e-09, 8.13919e-09, 0.402554)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger2
                                                            objectName: "Bip01 R Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.03239e-06, 0.00378948)
                                                            rotation: Qt.quaternion(0.978015, 0.00292951, -0.0049902, 0.208452)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger21
                                                                objectName: "Bip01 R Finger21"
                                                                position: Qt.vector3d(0.0132632, 7.45058e-09, 0)
                                                                rotation: Qt.quaternion(0.906401, 8.21996e-09, 4.10998e-09, 0.422418)
                                                                Node {
                                                                    id: bip01_R_Finger22
                                                                    objectName: "Bip01 R Finger22"
                                                                    position: Qt.vector3d(0.0132632, 2.6077e-08, 0)
                                                                    rotation: Qt.quaternion(0.913632, -1.22324e-08, 1.22324e-08, 0.406543)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger3
                                                            objectName: "Bip01 R Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.01003e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.976409, -0.102408, 0.0506817, 0.183218)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_R_Finger31
                                                                objectName: "Bip01 R Finger31"
                                                                position: Qt.vector3d(0.0113684, 0, 1.49012e-08)
                                                                rotation: Qt.quaternion(0.942699, -7.90346e-09, 3.95173e-09, 0.333644)
                                                                Node {
                                                                    id: bip01_R_Finger32
                                                                    objectName: "Bip01 R Finger32"
                                                                    position: Qt.vector3d(0.0113684, -3.72529e-08, 1.49012e-08)
                                                                    rotation: Qt.quaternion(0.915396, -2.44176e-08, 4.06959e-09, 0.402554)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_R_Finger4
                                                            objectName: "Bip01 R Finger4"
                                                            position: Qt.vector3d(0.0378948, 9.045e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.941699, -0.230356, 0.199674, 0.142371)
                                                            Node {
                                                                id: bip01_R_Finger41
                                                                objectName: "Bip01 R Finger41"
                                                                position: Qt.vector3d(0.00947369, -3.72529e-09, 0)
                                                                rotation: Qt.quaternion(0.942699, -8.89139e-09, -2.37104e-08, 0.333644)
                                                                Node {
                                                                    id: bip01_R_Finger42
                                                                    objectName: "Bip01 R Finger42"
                                                                    position: Qt.vector3d(0.00947369, -7.45058e-09, 0)
                                                                    rotation: Qt.quaternion(0.915396, -8.13919e-09, 1.0174e-09, 0.402554)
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
                id: dummy22
                objectName: "Dummy22"
                position: Qt.vector3d(4.78745e-06, -0.0668251, -0.136215)
                rotation: Qt.quaternion(1.67355e-05, -9.5607e-06, 0.868132, 0.496334)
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
        endFrame: 3000
        currentFrame: 0
        KeyframeGroup {
            target: dummy22
            property: "position"
            keyframeSource: "animations/dummy22_position_0.qad"
        }
        KeyframeGroup {
            target: dummy22
            property: "rotation"
            keyframeSource: "animations/dummy22_rotation_0.qad"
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
