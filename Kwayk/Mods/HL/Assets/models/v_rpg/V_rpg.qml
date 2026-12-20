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
        id: images_M17CL_png_texture
        objectName: "images/M17CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M17CL.png"
    }
    Texture {
        id: images_M8CL_png_texture
        objectName: "images/M8CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M8CL.png"
    }
    Texture {
        id: images_M7CL_png_texture
        objectName: "images/M7CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M7CL.png"
    }
    Texture {
        id: images_M4cl_png_texture
        objectName: "images/M4cl.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M4cl.png"
    }
    Texture {
        id: images_M12CL_png_texture
        objectName: "images/M12CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M12CL.png"
    }
    Texture {
        id: images_sboxback_png_texture
        objectName: "images/sboxback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sboxback.png"
    }
    Texture {
        id: images_M13CL_png_texture
        objectName: "images/M13CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M13CL.png"
    }
    Texture {
        id: images_M16CL_png_texture
        objectName: "images/M16CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M16CL.png"
    }
    Texture {
        id: images_M18CL_png_texture
        objectName: "images/M18CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M18CL.png"
    }
    Texture {
        id: images_rocket_png_texture
        objectName: "images/rocket.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocket.png"
    }
    Texture {
        id: images_M2cl_png_texture
        objectName: "images/M2cl.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M2cl.png"
    }
    Texture {
        id: images_M3CL_png_texture
        objectName: "images/M3CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M3CL.png"
    }
    Texture {
        id: images_M1CL_png_texture
        objectName: "images/M1CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M1CL.png"
    }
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
        id: images_join_png_texture
        objectName: "images/join.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/join.png"
    }
    Texture {
        id: images_M11CL_png_texture
        objectName: "images/M11CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M11CL.png"
    }
    Texture {
        id: images_M9CL_png_texture
        objectName: "images/M9CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M9CL.png"
    }
    Texture {
        id: images_M5CL_png_texture
        objectName: "images/M5CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M5CL.png"
    }
    Texture {
        id: images_M10CL_png_texture
        objectName: "images/M10CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M10CL.png"
    }
    Texture {
        id: images_rocketmotor_png_texture
        objectName: "images/rocketmotor.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketmotor.png"
    }
    Texture {
        id: images_M6CL_png_texture
        objectName: "images/M6CL.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M6CL.png"
    }
    StudioMaterial {
        id: join_material
        objectName: "join"
        colorMap: images_join_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m1CL_material
        objectName: "M1CL"
        colorMap: images_M1CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            rocket_master,
            dummy22,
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
            Qt.matrix4x4(0, 0, -1, 0.0718137, -1, 0, 0, 0.271332, 0, 1, 0, -0.579071, 0, 0, 0, 1),
            Qt.matrix4x4(1.071e-07, -1.63913e-06, -1, 0.0717767, -1, 1.3113e-06, -1.58346e-08, 0.162669, 1.3113e-06, 1, -1.6205e-06, -0.591172, 0, 0, 0, 1),
            Qt.matrix4x4(0.842405, 0.0468062, 0.536808, -0.039974, -0.0536204, -0.983994, 0.169944, 0.513243, 0.53617, -0.171945, -0.826412, 0.0666288, 0, 0, 0, 1),
            Qt.matrix4x4(0.772825, -0.0331553, 0.633752, -0.10659, -0.0932601, 0.981859, 0.165092, -0.511086, -0.627729, -0.186691, 0.755713, 0.135621, 0, 0, 0, 1),
            Qt.matrix4x4(0.909098, 0.378068, 0.174944, -0.337417, -0.0351444, -0.348851, 0.936519, 0.147189, 0.415097, -0.857536, -0.303853, 0.410944, 0, 0, 0, 1),
            Qt.matrix4x4(0.899284, 0.336169, 0.279784, -0.337463, -0.13778, -0.389388, 0.910711, 0.18657, 0.415097, -0.857536, -0.303853, 0.410944, 0, 0, 0, 1),
            Qt.matrix4x4(0.896743, 0.329326, 0.295628, -0.343813, -0.153445, -0.395192, 0.905692, 0.192596, 0.415097, -0.857536, -0.303853, 0.410944, 0, 0, 0, 1),
            Qt.matrix4x4(0.459715, 0.733421, 0.500756, -0.488248, -0.685577, 0.651512, -0.324832, -0.214078, -0.564487, -0.193977, 0.802326, 0.140041, 0, 0, 0, 1),
            Qt.matrix4x4(-0.145235, 0.980173, 0.134792, -0.509188, -0.812564, -0.0404372, -0.581467, 0.193842, -0.564487, -0.193977, 0.802326, 0.140041, 0, 0, 0, 1),
            Qt.matrix4x4(-0.748748, 0.529482, -0.39878, -0.139461, -0.347463, -0.825846, -0.444125, 0.536684, -0.564487, -0.193977, 0.802326, 0.140041, 0, 0, 0, 1),
            Qt.matrix4x4(0.462102, 0.734441, 0.49705, -0.489246, -0.683327, 0.652133, -0.328308, -0.214391, -0.565266, -0.187937, 0.803215, 0.127245, 0, 0, 0, 1),
            Qt.matrix4x4(-0.141955, 0.981338, 0.129712, -0.511258, -0.812603, -0.0406984, -0.581395, 0.195406, -0.565266, -0.187937, 0.803215, 0.127245, 0, 0, 0, 1),
            Qt.matrix4x4(-0.749923, 0.522703, -0.405459, -0.137447, -0.343643, -0.831542, -0.436404, 0.544523, -0.565266, -0.187937, 0.803215, 0.127245, 0, 0, 0, 1),
            Qt.matrix4x4(0.431658, 0.724901, 0.536833, -0.482452, -0.647715, 0.663292, -0.374846, -0.222338, -0.627803, -0.18591, 0.755844, 0.131425, 0, 0, 0, 1),
            Qt.matrix4x4(-0.139134, 0.982222, 0.126025, -0.510629, -0.765836, -0.0260446, -0.642508, 0.183755, -0.627803, -0.18591, 0.755844, 0.131425, 0, 0, 0, 1),
            Qt.matrix4x4(-0.764742, 0.328247, -0.554457, -0.0175346, -0.145025, -0.926117, -0.348248, 0.557537, -0.627803, -0.18591, 0.755844, 0.131425, 0, 0, 0, 1),
            Qt.matrix4x4(0.40005, 0.708459, 0.581417, -0.472018, -0.591188, 0.684242, -0.426977, -0.237977, -0.700326, -0.172915, 0.692563, 0.131363, 0, 0, 0, 1),
            Qt.matrix4x4(-0.553733, 0.74387, -0.374215, -0.279531, -0.45047, -0.645568, -0.6167, 0.460403, -0.700326, -0.172915, 0.692563, 0.131363, 0, 0, 0, 1),
            Qt.matrix4x4(-0.686706, -0.101675, -0.719789, 0.210423, 0.194878, -0.979675, -0.047536, 0.501926, -0.700326, -0.172915, 0.692563, 0.131363, 0, 0, 0, 1)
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
        id: m5CL_material
        objectName: "M5CL"
        colorMap: images_M5CL_png_texture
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
        id: gloved_knuckle_material
        objectName: "GLOVED_knuckle"
        colorMap: images_GLOVED_knuckle_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: rocketmotor_material
        objectName: "rocketmotor"
        colorMap: images_rocketmotor_png_texture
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
        id: rocket_material
        objectName: "rocket"
        colorMap: images_rocket_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m3CL_material
        objectName: "M3CL"
        colorMap: images_M3CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m2cl_material
        objectName: "M2cl"
        colorMap: images_M2cl_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m17CL_material
        objectName: "M17CL"
        colorMap: images_M17CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m18CL_material
        objectName: "M18CL"
        colorMap: images_M18CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m6CL_material
        objectName: "M6CL"
        colorMap: images_M6CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m16CL_material
        objectName: "M16CL"
        colorMap: images_M16CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m13CL_material
        objectName: "M13CL"
        colorMap: images_M13CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m10CL_material
        objectName: "M10CL"
        colorMap: images_M10CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sboxback_material
        objectName: "sboxback"
        colorMap: images_sboxback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m12CL_material
        objectName: "M12CL"
        colorMap: images_M12CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m11CL_material
        objectName: "M11CL"
        colorMap: images_M11CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m4cl_material
        objectName: "M4cl"
        colorMap: images_M4cl_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m7CL_material
        objectName: "M7CL"
        colorMap: images_M7CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m9CL_material
        objectName: "M9CL"
        colorMap: images_M9CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: m8CL_material
        objectName: "M8CL"
        colorMap: images_M8CL_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: v_rpg
        objectName: "v_rpg"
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
                    rocket_material,
                    rocketmotor_material
                ]
            }
            Model {
                id: body_0_node
                castsShadows: modelGroup.castsShadows
                objectName: "body_0_node"
                source: "meshes/body_0_node_mesh.mesh"
                skin: skin
                materials: [
                    join_material,
                    m5CL_material,
                    m6CL_material,
                    m10CL_material,
                    m11CL_material,
                    m9CL_material,
                    m8CL_material,
                    m7CL_material,
                    m4cl_material,
                    m12CL_material,
                    sboxback_material,
                    m13CL_material,
                    m16CL_material,
                    m18CL_material,
                    m17CL_material,
                    m2cl_material,
                    m3CL_material,
                    m1CL_material
                ]
            }
            Model {
                id: body_0_node_0
                castsShadows: modelGroup.castsShadows
                objectName: "body_0_node_0"
                source: "meshes/body_0_node_0_mesh.mesh"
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
                id: rocket_master
                objectName: "rocket_master"
                position: Qt.vector3d(0.105897, -0.0392286, -0.265931)
                rotation: Qt.quaternion(0.01853, -0.01853, 0.706864, 0.706864)
                scale: Qt.vector3d(1, 1, 1)
            }
            Node {
                id: hands_biped
                objectName: "Hands biped"
                position: Qt.vector3d(0.0179935, -0.220788, 0.0382043)
                rotation: Qt.quaternion(0.512928, -0.512928, 0.486729, 0.486729)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0132632, -3.92124e-05, 2.04891e-08)
                        rotation: Qt.quaternion(1, -2.00048e-06, -5.00796e-07, 0.000398)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0492631, -3.9231e-05, 0)
                            rotation: Qt.quaternion(1, 9.31323e-10, 0, 0)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0492631, -3.9231e-05, 1.86265e-09)
                                rotation: Qt.quaternion(1, 9.31323e-10, 0, 0)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0492631, -3.9231e-05, 0)
                                    rotation: Qt.quaternion(1, 9.31323e-10, 0, 0)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0492632, -1.50912e-05, 1.86265e-09)
                                        rotation: Qt.quaternion(1, 9.31323e-10, 0, 0)
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(-1.02445e-08, 1.51359e-05, -0.0189474)
                                            rotation: Qt.quaternion(0.000308945, -0.632982, 0.000250805, 0.774167)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0492631, 0, -9.31323e-10)
                                                rotation: Qt.quaternion(0.804835, 2.02503e-09, -0.593498, 1.44645e-10)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.113684, -7.45058e-09, 0)
                                                    rotation: Qt.quaternion(-0.488932, -9.84227e-10, 0, 0.872322)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.112044, -7.45058e-09, -7.45058e-09)
                                                        rotation: Qt.quaternion(0.612637, 0.664219, 0.353457, 0.241986)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: dummy22
                                                            objectName: "Dummy22"
                                                            position: Qt.vector3d(0.082811, 0.0159129, 0.0778011)
                                                            rotation: Qt.quaternion(0.644088, -0.11616, -0.105884, 0.748629)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(1.86265e-08, 1.50315e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.000307379, 0.632982, -0.000253118, 0.774167)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0492632, -3.72529e-09, 1.86265e-09)
                                                rotation: Qt.quaternion(0.565752, -0.0527715, 0.70667, -0.421613)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.113684, 0, -5.58794e-09)
                                                    rotation: Qt.quaternion(0.92203, -1.3131e-08, 1.61613e-08, -0.387118)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.11203, -7.45058e-09, 1.86265e-09)
                                                        rotation: Qt.quaternion(-0.178604, 0.981296, 0.0394643, -0.060008)
                                                        Node {
                                                            id: bip01_L_Finger0
                                                            objectName: "Bip01 L Finger0"
                                                            position: Qt.vector3d(0.0142071, 0.00501063, -0.01749)
                                                            rotation: Qt.quaternion(0.567049, 0.760862, 0.293495, -0.115783)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger01
                                                                objectName: "Bip01 L Finger01"
                                                                position: Qt.vector3d(0.018989, 7.45058e-09, 1.49012e-08)
                                                                rotation: Qt.quaternion(0.998393, -1.86564e-09, 1.49251e-08, 0.0566641)
                                                                Node {
                                                                    id: bip01_L_Finger02
                                                                    objectName: "Bip01 L Finger02"
                                                                    position: Qt.vector3d(0.00965677, 1.49012e-08, 2.98023e-08)
                                                                    rotation: Qt.quaternion(0.999962, -5.58815e-09, 3.46958e-18, 0.00872188)
                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger1
                                                            objectName: "Bip01 L Finger1"
                                                            position: Qt.vector3d(0.0368139, -0.000158012, -0.0134272)
                                                            rotation: Qt.quaternion(0.907635, 0.0188957, 0.034631, 0.417902)
                                                            Node {
                                                                id: bip01_L_Finger11
                                                                objectName: "Bip01 L Finger11"
                                                                position: Qt.vector3d(0.012769, -1.49012e-08, -1.25729e-08)
                                                                rotation: Qt.quaternion(0.927257, 2.41052e-08, -8.03508e-09, 0.374426)
                                                                Node {
                                                                    id: bip01_L_Finger12
                                                                    objectName: "Bip01 L Finger12"
                                                                    position: Qt.vector3d(0.010335, 2.98023e-08, 2.32831e-09)
                                                                    rotation: Qt.quaternion(0.887123, -1.25979e-08, -2.09965e-09, 0.461533)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger2
                                                            objectName: "Bip01 L Finger2"
                                                            position: Qt.vector3d(0.0378948, -3.03239e-06, -0.00378948)
                                                            rotation: Qt.quaternion(0.907542, 0.0160589, 0.0358057, 0.418124)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger21
                                                                objectName: "Bip01 L Finger21"
                                                                position: Qt.vector3d(0.0143454, 0, 4.65661e-09)
                                                                rotation: Qt.quaternion(0.927257, 8.03508e-09, -4.01754e-09, 0.374426)
                                                                Node {
                                                                    id: bip01_L_Finger22
                                                                    objectName: "Bip01 L Finger22"
                                                                    position: Qt.vector3d(0.0152526, -1.49012e-08, -1.76951e-08)
                                                                    rotation: Qt.quaternion(0.885102, -2.52533e-08, 1.05222e-08, 0.465397)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger3
                                                            objectName: "Bip01 L Finger3"
                                                            position: Qt.vector3d(0.0378948, 3.01003e-06, 0.00378949)
                                                            rotation: Qt.quaternion(0.908235, -0.000361377, 0.000166569, 0.418461)
                                                            Node {
                                                                id: bip01_L_Finger31
                                                                objectName: "Bip01 L Finger31"
                                                                position: Qt.vector3d(0.0125966, 1.49012e-08, -1.3737e-08)
                                                                rotation: Qt.quaternion(0.927257, 3.21403e-08, 6.02631e-09, 0.374426)
                                                                Node {
                                                                    id: bip01_L_Finger32
                                                                    objectName: "Bip01 L Finger32"
                                                                    position: Qt.vector3d(0.0160488, -1.49012e-08, 8.84756e-09)
                                                                    rotation: Qt.quaternion(0.824299, -1.3558e-08, 9.03869e-09, 0.566155)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: bip01_L_Finger4
                                                            objectName: "Bip01 L Finger4"
                                                            position: Qt.vector3d(0.0363472, -0.00012096, 0.0124375)
                                                            rotation: Qt.quaternion(0.909107, -0.0245241, -0.0419592, 0.413718)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: bip01_L_Finger41
                                                                objectName: "Bip01 L Finger41"
                                                                position: Qt.vector3d(0.0111748, -1.49012e-08, -9.31323e-09)
                                                                rotation: Qt.quaternion(0.737531, -2.02041e-08, 1.01021e-08, 0.675313)
                                                                Node {
                                                                    id: bip01_L_Finger42
                                                                    objectName: "Bip01 L Finger42"
                                                                    position: Qt.vector3d(0.0107052, 2.23517e-08, -4.65661e-09)
                                                                    rotation: Qt.quaternion(0.887123, 8.39858e-09, -8.39858e-09, 0.461533)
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
        endFrame: 6000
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
            target: rocket_master
            property: "position"
            keyframeSource: "animations/rocket_master_position_0.qad"
        }
        KeyframeGroup {
            target: rocket_master
            property: "rotation"
            keyframeSource: "animations/rocket_master_rotation_0.qad"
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
