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
        id: images_bottommap_png_texture
        objectName: "images/bottommap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bottommap.png"
    }
    Texture {
        id: images_teeth_png_texture
        objectName: "images/teeth.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/teeth.png"
    }
    Texture {
        id: images_mouth_png_texture
        objectName: "images/mouth.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/mouth.png"
    }
    Texture {
        id: images_tentside_png_texture
        objectName: "images/tentside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tentside.png"
    }
    Texture {
        id: images_legside_png_texture
        objectName: "images/legside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/legside.png"
    }
    Texture {
        id: images_eye_png_texture
        objectName: "images/eye.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/eye.png"
    }
    Texture {
        id: images_tentacletop_png_texture
        objectName: "images/tentacletop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tentacletop.png"
    }
    Texture {
        id: images_bodytop_png_texture
        objectName: "images/bodytop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bodytop.png"
    }
    Texture {
        id: images_toptail_png_texture
        objectName: "images/toptail.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/toptail.png"
    }
    Texture {
        id: images_tailside_png_texture
        objectName: "images/tailside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tailside.png"
    }
    StudioMaterial {
        id: tentacletop_material
        objectName: "tentacletop"
        colorMap: images_tentacletop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bodytop_material
        objectName: "bodytop"
        colorMap: images_bodytop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: eye_material
        objectName: "eye"
        colorMap: images_eye_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: legside_material
        objectName: "legside"
        colorMap: images_legside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: toptail_material
        objectName: "toptail"
        colorMap: images_toptail_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tentside_material
        objectName: "tentside"
        colorMap: images_tentside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mouth_material
        objectName: "mouth"
        colorMap: images_mouth_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: tailside_material
        objectName: "tailside"
        colorMap: images_tailside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: teeth_material
        objectName: "teeth"
        colorMap: images_teeth_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bottommap_material
        objectName: "bottommap"
        colorMap: images_bottommap_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_R_Leg,
            bip01_Spine1,
            bip01_Tail,
            bip01_Tail1,
            bip01_Tail2,
            bip01_Tail3,
            bip01_Spine,
            bone14,
            bone15,
            bone16,
            bone17,
            bone08,
            bone09,
            bone10,
            bone11,
            bone32,
            bone33,
            bone34,
            bone35,
            bone02,
            bone03,
            bone04,
            bone05,
            bone20,
            bone21,
            bone22,
            bone23,
            bone26,
            bone27,
            bone28,
            bone29,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_L_Toe0,
            bip01_L_Toe01,
            bip01_L_Toe02,
            bip01_L_Toe1,
            bip01_L_Toe11,
            bip01_L_Toe12,
            bip01_R_Leg1,
            bip01_R_Foot,
            bip01_R_Toe0,
            bip01_R_Toe01,
            bip01_R_Toe02,
            bip01_R_Toe1,
            bip01_R_Toe11,
            bip01_R_Toe12
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.342025, 1, -2.98023e-07, -2.47359e-06, 0.0445758, -2.44379e-06, 3.73035e-13, -1, -0.00152221, 0, 0, 0, 1),
            Qt.matrix4x4(-0.642448, -0.65143, -0.403607, 0.13478, -0.693492, 0.718323, -0.0555106, -0.284765, 0.326082, 0.244236, -0.913247, -0.203376, 0, 0, 0, 1),
            Qt.matrix4x4(-0.642448, -0.651429, 0.403611, 0.136008, -0.693491, 0.718323, 0.0555103, -0.284596, -0.326084, -0.244238, -0.913245, 0.200597, 0, 0, 0, 1),
            Qt.matrix4x4(0.887123, -0.461533, -1.9438e-07, 0.0862354, -0.461533, -0.887123, 4.14165e-06, 0.294042, -2.05415e-06, -3.58444e-06, -1, -0.00152094, 0, 0, 0, 1),
            Qt.matrix4x4(-0.999867, 0.0163329, 1.47326e-06, -0.191393, 0.016333, 0.999867, 1.9596e-06, -0.335058, -1.41126e-06, 1.9834e-06, -1, -0.00152303, 0, 0, 0, 1),
            Qt.matrix4x4(-0.999979, 0.00650061, 1.45392e-06, -0.342985, 0.00650064, 0.999979, 1.97399e-06, -0.338324, -1.41126e-06, 1.9834e-06, -1, -0.00152303, 0, 0, 0, 1),
            Qt.matrix4x4(-0.995715, 0.0924793, 1.61831e-06, -0.525142, 0.0924794, 0.995715, 1.84163e-06, -0.294126, -1.41126e-06, 1.9834e-06, -1, -0.00152303, 0, 0, 0, 1),
            Qt.matrix4x4(-0.997247, -0.0741532, 2.29002e-06, -0.621762, -0.0741532, 0.997247, 2.0848e-06, -0.402822, -2.4085e-06, 1.90925e-06, -1, -0.00152365, 0, 0, 0, 1),
            Qt.matrix4x4(0.887123, -0.461533, -1.9438e-07, 0.203129, -0.461533, -0.887123, 4.14165e-06, 0.293949, -2.05415e-06, -3.58444e-06, -1, -0.00152094, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.0227646, -1, 9.25857e-07, -1.91605e-06, 0.224993, 9.55646e-07, 1, -1.2268e-06, -0.278345, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.0144919, -1, 9.25857e-07, -1.91605e-06, 0.301881, 9.55646e-07, 1, -1.2268e-06, -0.249258, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.00281283, -1, 9.25857e-07, -1.91605e-06, 0.376821, 9.55646e-07, 1, -1.2268e-06, -0.25014, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, -0.0122726, -1, 9.25857e-07, -1.91605e-06, 0.444462, 9.55646e-07, 1, -1.2268e-06, -0.211488, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, -0.0351441, -1, 9.25857e-07, -1.91605e-06, 0.232293, 9.55646e-07, 1, -1.2268e-06, -0.260962, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, -0.0453633, -1, 9.25857e-07, -1.91605e-06, 0.297014, 9.55646e-07, 1, -1.2268e-06, -0.255004, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, -0.0550959, -1, 9.25857e-07, -1.91605e-06, 0.370982, 9.55646e-07, 1, -1.2268e-06, -0.22707, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, -0.065315, -1, 9.25857e-07, -1.91605e-06, 0.429377, 9.55646e-07, 1, -1.2268e-06, -0.191492, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.115224, -1, 9.25857e-07, -1.91605e-06, 0.206988, 9.55646e-07, 1, -1.2268e-06, -0.208065, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.139069, -1, 9.25857e-07, -1.91605e-06, 0.270736, 9.55646e-07, 1, -1.2268e-06, -0.187576, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.149288, -1, 9.25857e-07, -1.91605e-06, 0.306747, 9.55646e-07, 1, -1.2268e-06, -0.173184, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.151721, -1, 9.25857e-07, -1.91605e-06, 0.35395, 9.55646e-07, 1, -1.2268e-06, -0.156447, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, -0.0906196, -1, 9.25857e-07, -1.91605e-06, 0.226453, 9.55646e-07, 1, -1.2268e-06, -0.215884, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, -0.110085, -1, 9.25857e-07, -1.91605e-06, 0.298961, 9.55646e-07, 1, -1.2268e-06, -0.193835, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, -0.126143, -1, 9.25857e-07, -1.91605e-06, 0.335458, 9.55646e-07, 1, -1.2268e-06, -0.17561, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, -0.118844, -1, 9.25857e-07, -1.91605e-06, 0.374875, 9.55646e-07, 1, -1.2268e-06, -0.161411, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.0115722, -1, 9.25857e-07, -1.91605e-06, 0.211368, 9.55646e-07, 1, -1.2268e-06, -0.196632, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.0242245, -1, 9.25857e-07, -1.91605e-06, 0.285335, 9.55646e-07, 1, -1.2268e-06, -0.130574, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.0242245, -1, 9.25857e-07, -1.91605e-06, 0.342757, 9.55646e-07, 1, -1.2268e-06, -0.09776, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.0237379, -1, 9.25857e-07, -1.91605e-06, 0.398719, 9.55646e-07, 1, -1.2268e-06, -0.105512, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.0714274, -1, 9.25857e-07, -1.91605e-06, 0.206015, 9.55646e-07, 1, -1.2268e-06, -0.251986, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.0947855, -1, 9.25857e-07, -1.91605e-06, 0.287282, 9.55646e-07, 1, -1.2268e-06, -0.243874, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.0933256, -1, 9.25857e-07, -1.91605e-06, 0.360763, 9.55646e-07, 1, -1.2268e-06, -0.235064, 0, 0, 0, 1),
            Qt.matrix4x4(1.94585e-06, -1.2268e-06, -1, 0.092839, -1, 9.25857e-07, -1.91605e-06, 0.433757, 9.55646e-07, 1, -1.2268e-06, -0.176948, 0, 0, 0, 1),
            Qt.matrix4x4(0.544135, -0.838463, -0.0299482, 0.269616, -0.773038, -0.487164, -0.406305, -0.101033, 0.326082, 0.244236, -0.913247, -0.203376, 0, 0, 0, 1),
            Qt.matrix4x4(-6.11398e-07, -1, 1.47939e-06, 0.0421596, 0.993578, -6.48753e-07, -0.113147, 0.0131114, 0.113147, 1.35088e-06, 0.993578, 0.228242, 0, 0, 0, 1),
            Qt.matrix4x4(0.959757, 0.25869, -0.109296, -0.0525504, -0.257029, 0.96596, 0.0292688, 0.0151998, 0.113147, 1.35228e-06, 0.993578, 0.248068, 0, 0, 0, 1),
            Qt.matrix4x4(0.985087, 0.13046, -0.112181, -0.0710139, -0.129622, 0.991453, 0.0147598, 0.00598643, 0.113147, 1.35507e-06, 0.993578, 0.248068, 0, 0, 0, 1),
            Qt.matrix4x4(0.933718, -0.341854, -0.10633, -0.0809093, 0.339658, 0.939753, -0.0386812, -0.0353455, 0.113147, 1.35973e-06, 0.993578, 0.248068, 0, 0, 0, 1),
            Qt.matrix4x4(0.94434, 0.244611, 0.219972, 0.0246369, -0.257029, 0.96596, 0.0292688, 0.0140425, -0.205325, -0.084179, 0.975067, 0.2198, 0, 0, 0, 1),
            Qt.matrix4x4(0.969801, 0.116501, 0.214274, 0.004536, -0.131634, 0.989616, 0.0577162, 0.0147604, -0.205325, -0.084179, 0.975067, 0.2198, 0, 0, 0, 1),
            Qt.matrix4x4(0.921086, -0.353389, 0.16345, -0.0189465, 0.330819, 0.931681, 0.150096, 0.00678145, -0.205325, -0.084179, 0.975067, 0.2198, 0, 0, 0, 1),
            Qt.matrix4x4(0.544135, -0.838463, 0.0299491, 0.269707, -0.773037, -0.487163, 0.406308, -0.0997969, -0.326084, -0.244238, -0.913245, 0.200597, 0, 0, 0, 1),
            Qt.matrix4x4(-1.03904e-06, -1, 1.15646e-06, 0.0421597, 0.993579, -7.43702e-07, 0.113145, 0.0134559, -0.113145, 1.2395e-06, 0.993579, -0.225218, 0, 0, 0, 1),
            Qt.matrix4x4(0.949534, 0.258061, 0.178301, -0.0703142, -0.257029, 0.96596, -0.0292707, 0.0154311, -0.179785, -0.018035, 0.983541, -0.239934, 0, 0, 0, 1),
            Qt.matrix4x4(0.97495, 0.129836, 0.180596, -0.0886561, -0.130956, 0.991371, -0.0057594, 0.00389832, -0.179785, -0.018035, 0.983541, -0.239934, 0, 0, 0, 1),
            Qt.matrix4x4(0.925342, -0.34237, 0.162869, -0.0955963, 0.333797, 0.939392, 0.0782416, -0.0453403, -0.179785, -0.018035, 0.983541, -0.239934, 0, 0, 0, 1),
            Qt.matrix4x4(0.936603, 0.241525, -0.253853, 0.0249708, -0.257029, 0.96596, -0.0292707, 0.0157241, 0.238142, 0.0926625, 0.9668, -0.217264, 0, 0, 0, 1),
            Qt.matrix4x4(0.96213, 0.113441, -0.247864, 0.00464769, -0.132643, 0.989214, -0.0621382, 0.0164712, 0.238142, 0.0926625, 0.9668, -0.217264, 0, 0, 0, 1),
            Qt.matrix4x4(0.914747, -0.355918, -0.191208, -0.019637, 0.326384, 0.929912, -0.169522, 0.00835071, 0.238142, 0.0926624, 0.9668, -0.217264, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: bullsquid
        objectName: "bullsquid"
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
                    bottommap_material,
                    tailside_material,
                    toptail_material,
                    bodytop_material,
                    tentacletop_material,
                    eye_material,
                    legside_material,
                    tentside_material,
                    mouth_material,
                    teeth_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.0289111, 0.300398, 0.0350196)
                rotation: Qt.quaternion(0.478845, -0.475216, 0.523388, 0.520521)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(-0.000429697, -0.000351571, 5.96046e-08)
                    rotation: Qt.quaternion(-0.487354, 0.512334, 0.512345, 0.487343)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-2.08616e-07, 2.12342e-07, 0.14562)
                        rotation: Qt.quaternion(-0.117293, 0.150739, 0.169106, 0.966914)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.177317, 0, -1.49012e-08)
                            rotation: Qt.quaternion(0.754928, -7.40195e-09, -7.40195e-09, -0.655808)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.219873, 3.72529e-09, 0)
                                rotation: Qt.quaternion(0.153423, 0.909948, 0.376045, 0.0839432)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.0432476, 0.067805, -0.0198255)
                                    rotation: Qt.quaternion(0.541073, -1.72125e-09, 8.60626e-10, 0.840976)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_L_Toe01
                                        objectName: "Bip01 L Toe01"
                                        position: Qt.vector3d(0.0170756, 0, 0)
                                        rotation: Qt.quaternion(0.996569, -9.34529e-10, 0, 0.0827629)
                                        Node {
                                            id: bip01_L_Toe02
                                            objectName: "Bip01 L Toe02"
                                            position: Qt.vector3d(0.0170756, 0, 0)
                                            rotation: Qt.quaternion(0.99657, -2.80358e-09, -4.67264e-10, 0.0827574)
                                        }
                                    }
                                }
                                Node {
                                    id: bip01_L_Toe1
                                    objectName: "Bip01 L Toe1"
                                    position: Qt.vector3d(0.0432476, 0.0633315, 0.012388)
                                    rotation: Qt.quaternion(0.533664, 0.122113, -0.11092, 0.82945)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_L_Toe11
                                        objectName: "Bip01 L Toe11"
                                        position: Qt.vector3d(0.018214, -1.49012e-08, 0)
                                        rotation: Qt.quaternion(0.996569, 7.47623e-09, 5.60717e-09, 0.0827629)
                                        Node {
                                            id: bip01_L_Toe12
                                            objectName: "Bip01 L Toe12"
                                            position: Qt.vector3d(0.018214, 1.49012e-08, 2.98023e-08)
                                            rotation: Qt.quaternion(0.99657, 0, 7.47623e-09, 0.0827574)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(2.08616e-07, -1.8999e-07, -0.14562)
                        rotation: Qt.quaternion(0.659078, 0.0331917, 0.173992, -0.730918)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.177317, -2.98023e-08, 3.72529e-09)
                            rotation: Qt.quaternion(0.847877, -1.20826e-08, 4.39367e-09, -0.530193)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.219873, 0, 7.45058e-09)
                                rotation: Qt.quaternion(-0.204532, 0.975088, 0.0853421, -0.00930713)
                                Node {
                                    id: bip01_R_Toe0
                                    objectName: "Bip01 R Toe0"
                                    position: Qt.vector3d(0.0432476, 0.0690441, 0.0190342)
                                    rotation: Qt.quaternion(0.608444, 0.0276723, -0.0212366, 0.79283)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Toe01
                                        objectName: "Bip01 R Toe01"
                                        position: Qt.vector3d(0.0170756, -3.72529e-09, -1.49012e-08)
                                        rotation: Qt.quaternion(0.998304, -2.33226e-10, 0, 0.058221)
                                        Node {
                                            id: bip01_R_Toe02
                                            objectName: "Bip01 R Toe02"
                                            position: Qt.vector3d(0.0170757, 0, -1.49012e-08)
                                            rotation: Qt.quaternion(0.998304, -1.16613e-09, -1.11211e-16, 0.0582138)
                                        }
                                    }
                                }
                                Node {
                                    id: bip01_R_Toe1
                                    objectName: "Bip01 R Toe1"
                                    position: Qt.vector3d(0.0432476, 0.0701769, -0.0134262)
                                    rotation: Qt.quaternion(0.59863, -0.144497, 0.110892, 0.780042)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Toe11
                                        objectName: "Bip01 R Toe11"
                                        position: Qt.vector3d(0.018214, 3.72529e-09, -2.23517e-08)
                                        rotation: Qt.quaternion(0.998304, 1.86581e-09, 0, 0.058221)
                                        Node {
                                            id: bip01_R_Toe12
                                            objectName: "Bip01 R Toe12"
                                            position: Qt.vector3d(0.018214, 0, 0)
                                            rotation: Qt.quaternion(0.998305, -4.66452e-10, -7.46323e-09, 0.058204)
                                            scale: Qt.vector3d(1, 1, 1)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0124948, 4.29414e-05, -0.000585938)
                        rotation: Qt.quaternion(0.521254, 0.0231667, 0.0119069, 0.853004)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.116893, -9.31025e-05, 0)
                            rotation: Qt.quaternion(0.999993, 6.35539e-06, 0.00216507, -0.0029349)
                            Node {
                                id: bip01_Neck
                                objectName: "Bip01 Neck"
                                position: Qt.vector3d(0.116893, -1.41263e-05, 3.72529e-09)
                                rotation: Qt.quaternion(1, 9.31323e-10, -1.86265e-09, 7.45058e-09)
                                Node {
                                    id: bip01_Head
                                    objectName: "Bip01 Head"
                                    position: Qt.vector3d(0.0177317, 2.98023e-08, 0)
                                    rotation: Qt.quaternion(0.523731, 0.0130837, -0.0212851, -0.851517)
                                    Node {
                                        id: bone13
                                        objectName: "Bone13"
                                        position: Qt.vector3d(0.0432765, 0.0463495, -0.0242868)
                                        rotation: Qt.quaternion(-5.64434e-07, 0.707107, 5.64445e-07, 0.707107)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone14
                                            objectName: "Bone14"
                                            Node {
                                                id: bone15
                                                objectName: "Bone15"
                                                position: Qt.vector3d(0.00827269, -0.0768872, -0.0290866)
                                                rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                Node {
                                                    id: bone16
                                                    objectName: "Bone16"
                                                    position: Qt.vector3d(0.0116791, -0.0749407, 0.000882238)
                                                    rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    Node {
                                                        id: bone17
                                                        objectName: "Bone17"
                                                        position: Qt.vector3d(0.0150855, -0.0676413, -0.0386524)
                                                        rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: bone07
                                        objectName: "Bone07"
                                        position: Qt.vector3d(0.0224307, 0.0536487, 0.0336219)
                                        rotation: Qt.quaternion(-5.64434e-07, 0.707107, 5.64445e-07, 0.707107)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone08
                                            objectName: "Bone08"
                                            Node {
                                                id: bone09
                                                objectName: "Bone09"
                                                position: Qt.vector3d(0.0102192, -0.0647215, -0.00595723)
                                                rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                Node {
                                                    id: bone10
                                                    objectName: "Bone10"
                                                    position: Qt.vector3d(0.00973256, -0.0739675, -0.0279342)
                                                    rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    Node {
                                                        id: bone11
                                                        objectName: "Bone11"
                                                        position: Qt.vector3d(0.0102192, -0.0583954, -0.0355777)
                                                        rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: bone31
                                        objectName: "Bone31"
                                        position: Qt.vector3d(-0.0377678, 0.0283443, -0.115286)
                                        rotation: Qt.quaternion(-5.64434e-07, 0.707107, 5.64445e-07, 0.707107)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone32
                                            objectName: "Bone32"
                                            Node {
                                                id: bone33
                                                objectName: "Bone33"
                                                position: Qt.vector3d(-0.0238447, -0.0637482, -0.0204888)
                                                rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                Node {
                                                    id: bone34
                                                    objectName: "Bone34"
                                                    position: Qt.vector3d(-0.0102192, -0.0360105, -0.0143922)
                                                    rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    Node {
                                                        id: bone35
                                                        objectName: "Bone35"
                                                        position: Qt.vector3d(-0.00243312, -0.0472029, -0.0167371)
                                                        rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: bone01
                                        objectName: "Bone01"
                                        position: Qt.vector3d(-0.0226471, 0.0478091, 0.0890974)
                                        rotation: Qt.quaternion(-5.64434e-07, 0.707107, 5.64445e-07, 0.707107)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone02
                                            objectName: "Bone02"
                                            Node {
                                                id: bone03
                                                objectName: "Bone03"
                                                position: Qt.vector3d(0.0194651, -0.0725076, -0.0220492)
                                                rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                Node {
                                                    id: bone04
                                                    objectName: "Bone04"
                                                    position: Qt.vector3d(0.0160587, -0.0364971, -0.0182248)
                                                    rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    Node {
                                                        id: bone05
                                                        objectName: "Bone05"
                                                        position: Qt.vector3d(-0.00729939, -0.0394168, -0.0141992)
                                                        rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: bone19
                                        objectName: "Bone19"
                                        position: Qt.vector3d(-0.0418992, 0.0327238, -0.0130944)
                                        rotation: Qt.quaternion(-5.64434e-07, 0.707107, 5.64445e-07, 0.707107)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone20
                                            objectName: "Bone20"
                                            Node {
                                                id: bone21
                                                objectName: "Bone21"
                                                position: Qt.vector3d(-0.0126523, -0.0739674, -0.0660581)
                                                rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                Node {
                                                    id: bone22
                                                    objectName: "Bone22"
                                                    position: Qt.vector3d(1.17579e-08, -0.0574221, -0.0328136)
                                                    rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    Node {
                                                        id: bone23
                                                        objectName: "Bone23"
                                                        position: Qt.vector3d(0.000486624, -0.0559623, 0.00775173)
                                                        rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: bone25
                                        objectName: "Bone25"
                                        position: Qt.vector3d(0.00256294, 0.027371, -0.0729496)
                                        rotation: Qt.quaternion(-5.64434e-07, 0.707107, 5.64445e-07, 0.707107)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone26
                                            objectName: "Bone26"
                                            position: Qt.vector3d(0, -4.47035e-08, 0.0108926)
                                            rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                            Node {
                                                id: bone27
                                                objectName: "Bone27"
                                                position: Qt.vector3d(-0.0233581, -0.0812669, -0.00811253)
                                                rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                Node {
                                                    id: bone28
                                                    objectName: "Bone28"
                                                    position: Qt.vector3d(0.00145989, -0.0734808, -0.00880994)
                                                    rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
                                                    Node {
                                                        id: bone29
                                                        objectName: "Bone29"
                                                        position: Qt.vector3d(0.00048665, -0.0729942, -0.0581159)
                                                        rotation: Qt.quaternion(1, 3.63798e-11, 3.81988e-11, 0)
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
                        id: bip01_Tail
                        objectName: "Bip01 Tail"
                        position: Qt.vector3d(-0.00388545, -0.141319, 0.000156593)
                        rotation: Qt.quaternion(0.698892, 0.0211483, 0.0554108, -0.712764)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Tail1
                            objectName: "Bip01 Tail1"
                            position: Qt.vector3d(0.154903, -0.000123322, 7.45058e-09)
                            rotation: Qt.quaternion(0.999749, 0.00208308, 0.00511905, -0.0217303)
                            Node {
                                id: bip01_Tail2
                                objectName: "Bip01 Tail2"
                                position: Qt.vector3d(0.154915, -0.000122875, 3.72529e-09)
                                rotation: Qt.quaternion(0.999174, -0.016273, -0.0123913, 0.035102)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_Tail3
                                    objectName: "Bip01 Tail3"
                                    position: Qt.vector3d(0.154879, -0.000147164, -1.11759e-08)
                                    rotation: Qt.quaternion(0.995677, -0.0426273, -0.0392581, -0.0725934)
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
        id: walk_timeline
        objectName: "walk"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 4967
        currentFrame: 0
        KeyframeGroup {
            target: bip01_Tail3
            property: "position"
            keyframeSource: "animations/bip01_Tail3_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail3
            property: "rotation"
            keyframeSource: "animations/bip01_Tail3_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail2
            property: "position"
            keyframeSource: "animations/bip01_Tail2_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail2
            property: "rotation"
            keyframeSource: "animations/bip01_Tail2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail1
            property: "position"
            keyframeSource: "animations/bip01_Tail1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail1
            property: "rotation"
            keyframeSource: "animations/bip01_Tail1_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail
            property: "position"
            keyframeSource: "animations/bip01_Tail_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Tail
            property: "rotation"
            keyframeSource: "animations/bip01_Tail_rotation_0.qad"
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
            target: bone22
            property: "position"
            keyframeSource: "animations/bone22_position_0.qad"
        }
        KeyframeGroup {
            target: bone22
            property: "rotation"
            keyframeSource: "animations/bone22_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone21
            property: "position"
            keyframeSource: "animations/bone21_position_0.qad"
        }
        KeyframeGroup {
            target: bone21
            property: "rotation"
            keyframeSource: "animations/bone21_rotation_0.qad"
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
            target: bone19
            property: "position"
            keyframeSource: "animations/bone19_position_0.qad"
        }
        KeyframeGroup {
            target: bone19
            property: "rotation"
            keyframeSource: "animations/bone19_rotation_0.qad"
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
            target: bone35
            property: "position"
            keyframeSource: "animations/bone35_position_0.qad"
        }
        KeyframeGroup {
            target: bone35
            property: "rotation"
            keyframeSource: "animations/bone35_rotation_0.qad"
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
            target: bone31
            property: "position"
            keyframeSource: "animations/bone31_position_0.qad"
        }
        KeyframeGroup {
            target: bone31
            property: "rotation"
            keyframeSource: "animations/bone31_rotation_0.qad"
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
            target: bip01_L_Toe12
            property: "position"
            keyframeSource: "animations/bip01_L_Toe12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe12
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe12_rotation_0.qad"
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
            target: bip01_L_Toe11
            property: "position"
            keyframeSource: "animations/bip01_L_Toe11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_L_Toe11
            property: "rotation"
            keyframeSource: "animations/bip01_L_Toe11_rotation_0.qad"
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
            target: bip01_R_Toe11
            property: "position"
            keyframeSource: "animations/bip01_R_Toe11_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe11
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe11_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe12
            property: "position"
            keyframeSource: "animations/bip01_R_Toe12_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_R_Toe12
            property: "rotation"
            keyframeSource: "animations/bip01_R_Toe12_rotation_0.qad"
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
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "walk": walk_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        walk_timeline,
    ]
}
