import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias model: modelGroup
    readonly property alias muzzle: bolt
    readonly property alias lightPoint: lightPoint
    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_shoulders_png_texture
        objectName: "images/shoulders.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shoulders.png"
    }
    Texture {
        id: images_cliprear_png_texture
        objectName: "images/cliprear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cliprear.png"
    }
    Texture {
        id: images_clipside_png_texture
        objectName: "images/clipside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/clipside.png"
    }
    Texture {
        id: images_ladder_png_texture
        objectName: "images/ladder.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ladder.png"
    }
    Texture {
        id: images_lensCHROME_png_texture
        objectName: "images/lensCHROME.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lensCHROME.png"
    }
    Texture {
        id: images_slide_rear_png_texture
        objectName: "images/slide_rear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/slide_rear.png"
    }
    Texture {
        id: images_lensring_png_texture
        objectName: "images/lensring.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lensring.png"
    }
    Texture {
        id: images_slide_top_png_texture
        objectName: "images/slide_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/slide_top.png"
    }
    Texture {
        id: images_slide_side_png_texture
        objectName: "images/slide_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/slide_side.png"
    }
    Texture {
        id: images_bowtip_png_texture
        objectName: "images/bowtip.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bowtip.png"
    }
    Texture {
        id: images_xbow_sleeve_png_texture
        objectName: "images/xbow_sleeve.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xbow_sleeve.png"
    }
    Texture {
        id: images_mechtop_png_texture
        objectName: "images/mechtop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/mechtop.png"
    }
    Texture {
        id: images_recevierside_png_texture
        objectName: "images/recevierside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/recevierside.png"
    }
    Texture {
        id: images_grip_png_texture
        objectName: "images/grip.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grip.png"
    }
    Texture {
        id: images_stock_png_texture
        objectName: "images/stock.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stock.png"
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
        id: images_receivertop_png_texture
        objectName: "images/receivertop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/receivertop.png"
    }
    Texture {
        id: images_GLOVE_handpak_bmp_png_texture
        objectName: "images/GLOVE_handpak.bmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/GLOVE_handpak.bmp.png"
    }
    Texture {
        id: images_mechside_png_texture
        objectName: "images/mechside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/mechside.png"
    }
    Skin {
        id: skin
        joints: [
            crossbow_parent,
            slide,
            leftArm,
            la1,
            la2,
            la3,
            la4,
            rightArm,
            ra1,
            ra2,
            ra3,
            ra4,
            bone18,
            ammomid01,
            ammomid02,
            ammomid03,
            ammomid,
            bone20,
            xbow_biped_L_Arm2,
            xbow_biped_L_Hand,
            xbow_biped_L_Finger0,
            xbow_biped_L_Finger01,
            xbow_biped_L_Finger02,
            xbow_biped_L_Finger1,
            xbow_biped_L_Finger11,
            xbow_biped_L_Finger12,
            xbow_biped_L_Finger2,
            xbow_biped_L_Finger21,
            xbow_biped_L_Finger22,
            xbow_biped_L_Finger3,
            xbow_biped_L_Finger31,
            xbow_biped_L_Finger32,
            xbow_biped_L_Finger4,
            xbow_biped_L_Finger41,
            xbow_biped_L_Finger42
        ]
        inverseBindPoses: [
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.0619977, -1, -5.66243e-07, 6.37025e-07, 0.0632587, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.0616365, -1, -5.66243e-07, 6.37025e-07, 0.322976, -5.21541e-07, 1, -9.31323e-07, -0.577724, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.0219977, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, -0.00300234, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, -0.0280023, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, -0.0530023, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, -0.0780023, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.101998, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.126998, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.151998, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.176998, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.201998, -1, -5.66243e-07, 6.37025e-07, 0.258259, -5.21541e-07, 1, -9.31323e-07, -0.572866, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.0619977, -1, -5.66243e-07, 6.37025e-07, 0.362402, -5.21541e-07, 1, -9.31323e-07, -0.572454, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.0619977, -1, -1.56462e-06, 6.37026e-07, -0.202762, -1.51992e-06, 1, -9.31322e-07, -0.411373, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.0620005, -1, -5.66243e-07, 6.37025e-07, -0.175617, -5.21541e-07, 1, -9.31323e-07, -0.35381, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.0619977, -1, -5.66243e-07, 6.37025e-07, -0.159523, -5.21541e-07, 1, -9.31323e-07, -0.295599, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.061998, -1, -1.56462e-06, 6.37026e-07, -0.240946, -1.51992e-06, 1, -9.31322e-07, -0.466601, 0, 0, 0, 1),
            Qt.matrix4x4(-5.75557e-07, -1.02818e-06, -1, 0.0619977, -1, -5.66243e-07, 6.37025e-07, 0.138259, -5.21541e-07, 1, -9.31323e-07, -0.457046, 0, 0, 0, 1),
            Qt.matrix4x4(0.889992, 0.203969, 0.407811, -0.14962, 0.0366634, -0.923487, 0.381874, 0.486158, 0.454499, -0.324913, -0.829375, 0.148127, 0, 0, 0, 1),
            Qt.matrix4x4(0.905407, -0.271486, 0.326394, -9.58145e-05, -0.0423204, 0.707265, 0.705681, -0.414704, -0.422429, -0.652742, 0.628873, 0.394514, 0, 0, 0, 1),
            Qt.matrix4x4(0.866578, 0.479911, 0.136852, -0.416065, 0.366728, -0.798391, 0.47758, 0.365118, 0.338457, -0.363672, -0.867865, 0.18192, 0, 0, 0, 1),
            Qt.matrix4x4(0.940938, 0.121942, 0.315856, -0.25784, -0.00903928, -0.923511, 0.383465, 0.510152, 0.338457, -0.363672, -0.867865, 0.18192, 0, 0, 0, 1),
            Qt.matrix4x4(0.834382, -0.310404, 0.455472, -0.00782164, -0.435032, -0.878289, 0.198383, 0.57647, 0.338457, -0.363672, -0.867865, 0.18192, 0, 0, 0, 1),
            Qt.matrix4x4(0.708895, 0.327428, 0.624707, -0.343998, -0.649197, 0.649125, 0.396459, -0.253165, -0.275701, -0.686606, 0.672727, 0.394624, 0, 0, 0, 1),
            Qt.matrix4x4(0.289567, 0.608018, 0.739233, -0.434328, -0.916592, 0.398607, 0.0311869, -0.0416791, -0.275701, -0.686606, 0.672727, 0.394624, 0, 0, 0, 1),
            Qt.matrix4x4(-0.141328, 0.7212, 0.678158, -0.418897, -0.950797, 0.0918935, -0.295872, 0.157823, -0.275701, -0.686606, 0.672727, 0.394624, 0, 0, 0, 1),
            Qt.matrix4x4(0.690062, 0.286561, 0.664603, -0.319591, -0.633405, 0.683392, 0.363007, -0.27363, -0.350161, -0.67146, 0.653092, 0.393769, 0, 0, 0, 1),
            Qt.matrix4x4(0.281146, 0.589746, 0.757071, -0.425057, -0.893501, 0.448711, -0.0177271, -0.070656, -0.350161, -0.67146, 0.653092, 0.393769, 0, 0, 0, 1),
            Qt.matrix4x4(-0.146854, 0.727965, 0.669702, -0.423825, -0.925106, 0.138594, -0.353511, 0.132246, -0.350161, -0.67146, 0.653092, 0.393769, 0, 0, 0, 1),
            Qt.matrix4x4(0.666813, 0.246731, 0.703196, -0.295767, -0.613911, 0.716789, 0.330646, -0.293607, -0.422462, -0.652179, 0.629435, 0.390394, 0, 0, 0, 1),
            Qt.matrix4x4(0.270751, 0.571938, 0.774326, -0.412764, -0.864997, 0.497544, -0.0650441, -0.100813, -0.422462, -0.652179, 0.629435, 0.390394, 0, 0, 0, 1),
            Qt.matrix4x4(-0.135634, 0.732118, 0.667538, -0.425423, -0.896175, 0.196637, -0.39775, 0.0952197, -0.422462, -0.652179, 0.629435, 0.390394, 0, 0, 0, 1),
            Qt.matrix4x4(0.611375, 0.175184, 0.771707, -0.252111, -0.567425, 0.776782, 0.2732, -0.330213, -0.551587, -0.604914, 0.574309, 0.384227, 0, 0, 0, 1),
            Qt.matrix4x4(0.245966, 0.539949, 0.804957, -0.391604, -0.797027, 0.585265, -0.149041, -0.155284, -0.551587, -0.604914, 0.574309, 0.384227, 0, 0, 0, 1),
            Qt.matrix4x4(-0.128132, 0.7418, 0.658267, -0.428567, -0.824217, 0.289505, -0.486676, 0.0361537, -0.551587, -0.604914, 0.574309, 0.384227, 0, 0, 0, 1)
        ]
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
        id: glove_handpak_bmp_material
        objectName: "GLOVE_handpak.bmp"
        colorMap: images_GLOVE_handpak_bmp_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: xbow_sleeve_material
        objectName: "xbow_sleeve"
        colorMap: images_xbow_sleeve_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: lensring_material
        objectName: "lensring"
        colorMap: images_lensring_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: grip_material
        objectName: "grip"
        colorMap: images_grip_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: ladder_material
        objectName: "ladder"
        colorMap: images_ladder_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: cliprear_material
        objectName: "cliprear"
        colorMap: images_cliprear_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: clipside_material
        objectName: "clipside"
        colorMap: images_clipside_png_texture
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
        id: slide_rear_material
        objectName: "slide_rear"
        colorMap: images_slide_rear_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: slide_top_material
        objectName: "slide_top"
        colorMap: images_slide_top_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: slide_side_material
        objectName: "slide_side"
        colorMap: images_slide_side_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bowtip_material
        objectName: "bowtip"
        colorMap: images_bowtip_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shoulders_material
        objectName: "shoulders"
        colorMap: images_shoulders_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mechtop_material
        objectName: "mechtop"
        colorMap: images_mechtop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: mechside_material
        objectName: "mechside"
        colorMap: images_mechside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: receivertop_material
        objectName: "receivertop"
        colorMap: images_receivertop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: recevierside_material
        objectName: "recevierside"
        colorMap: images_recevierside_png_texture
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
        id: stock_material
        objectName: "stock"
        colorMap: images_stock_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: v_crossbow
        objectName: "v_crossbow"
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
                    grip_material,
                    stock_material,
                    rubbergloveCHROME_material,
                    recevierside_material,
                    receivertop_material,
                    mechside_material,
                    mechtop_material,
                    shoulders_material,
                    bowtip_material,
                    slide_side_material,
                    slide_top_material,
                    slide_rear_material,
                    lensCHROME_material,
                    clipside_material,
                    cliprear_material,
                    ladder_material,
                    lensring_material
                ]
            }
            Model {
                id: body_0_node
                castsShadows: modelGroup.castsShadows
                objectName: "body_0_node"
                source: "meshes/body_0_node_mesh.mesh"
                skin: skin
                materials: [
                    xbow_sleeve_material,
                    rubbergloveCHROME_material,
                    glove_handpak_bmp_material,
                    gloved_knuckle_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: xbow_biped
                objectName: "Xbow biped"
                position: Qt.vector3d(0.0264312, -0.256024, -0.0107816)
                rotation: Qt.quaternion(0.470849, -0.470849, 0.527542, 0.527543)
                scale: Qt.vector3d(1, 1, 1)
                Node {
                    id: xbow_biped_Pelvis
                    objectName: "Xbow biped Pelvis"
                    position: Qt.vector3d(-4.65661e-10, 0, 0)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: xbow_biped_Spine
                        objectName: "Xbow biped Spine"
                        position: Qt.vector3d(0.0132632, -3.92096e-05, 2.04891e-08)
                        rotation: Qt.quaternion(1, -1.99862e-06, -5.00796e-07, 0.000398)
                        Node {
                            id: xbow_biped_Spine1
                            objectName: "Xbow biped Spine1"
                            position: Qt.vector3d(0.0492631, -3.78005e-05, 1.04774e-05)
                            rotation: Qt.quaternion(0.990875, -0.134783, 0.000107483, -1.3277e-08)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: xbow_biped_Spine2
                                objectName: "Xbow biped Spine2"
                                position: Qt.vector3d(0.0492631, -3.9231e-05, 0)
                                rotation: Qt.quaternion(1, 3.72529e-09, 3.63798e-12, 0)
                                Node {
                                    id: xbow_biped_Spine3
                                    objectName: "Xbow biped Spine3"
                                    position: Qt.vector3d(0.0492631, -3.92301e-05, -3.72529e-09)
                                    rotation: Qt.quaternion(1, 3.72529e-09, 3.63798e-12, 0)
                                    Node {
                                        id: xbow_biped_Neck
                                        objectName: "Xbow biped Neck"
                                        position: Qt.vector3d(0.0492631, -1.50902e-05, 0)
                                        rotation: Qt.quaternion(0.999888, 0, 0, 0.0149982)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: xbow_biped_R_Arm
                                            objectName: "Xbow biped R Arm"
                                            position: Qt.vector3d(3.72529e-09, 1.51396e-05, -0.0189474)
                                            rotation: Qt.quaternion(0.0119199, -0.632907, 0.00974431, 0.774075)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: xbow_biped_R_Arm1
                                                objectName: "Xbow biped R Arm1"
                                                position: Qt.vector3d(0.0492632, 0, -2.23517e-08)
                                                rotation: Qt.quaternion(0.79739, -0.133259, -0.585536, 0.0596589)
                                                Node {
                                                    id: xbow_biped_R_Arm2
                                                    objectName: "Xbow biped R Arm2"
                                                    position: Qt.vector3d(0.113684, 0, 0)
                                                    rotation: Qt.quaternion(-0.415202, 2.55934e-10, -7.67802e-10, 0.909729)
                                                    Node {
                                                        id: xbow_biped_R_Hand
                                                        objectName: "Xbow biped R Hand"
                                                        position: Qt.vector3d(0.113684, -1.49012e-08, -7.45058e-09)
                                                        rotation: Qt.quaternion(0.675602, 0.675064, 0.2095, 0.209667)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: crossbow_parent
                                                            objectName: "crossbow parent"
                                                            position: Qt.vector3d(0.037915, 0.0194652, 0.0470431)
                                                            rotation: Qt.quaternion(0.655842, -0.0303588, -0.0834724, 0.749654)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: grip
                                                                objectName: "grip"
                                                                position: Qt.vector3d(0, -0.0911186, 0)
                                                                rotation: Qt.quaternion(1, 0, 2.39808e-14, 0)
                                                                Node {
                                                                    id: leftArm
                                                                    objectName: "LeftArm"
                                                                    position: Qt.vector3d(0.04, -0.103881, -7.45058e-09)
                                                                    rotation: Qt.quaternion(0.995808, 7.13534e-15, 1.60545e-14, 0.0914702)
                                                                    Node {
                                                                        id: la1
                                                                        objectName: "LA1"
                                                                        position: Qt.vector3d(0.025, -2.98023e-08, -7.45058e-09)
                                                                        rotation: Qt.quaternion(0.994482, 0, -1.07173e-14, 0.104906)
                                                                        Node {
                                                                            id: la2
                                                                            objectName: "LA2"
                                                                            position: Qt.vector3d(0.025, -2.98023e-08, -7.45058e-09)
                                                                            rotation: Qt.quaternion(0.992519, 0, 0, 0.122087)
                                                                            scale: Qt.vector3d(1, 1, 1)
                                                                            Node {
                                                                                id: la3
                                                                                objectName: "LA3"
                                                                                position: Qt.vector3d(0.025, -4.47035e-08, -7.45058e-09)
                                                                                rotation: Qt.quaternion(0.990008, 1.43543e-14, 2.15314e-14, 0.141013)
                                                                                Node {
                                                                                    id: la4
                                                                                    objectName: "LA4"
                                                                                    position: Qt.vector3d(0.025, -1.49012e-08, 0)
                                                                                    rotation: Qt.quaternion(0.986932, 3.59976e-15, 2.87981e-14, 0.16114)
                                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: rightArm
                                                                    objectName: "RightArm"
                                                                    position: Qt.vector3d(-0.04, -0.103881, -7.45058e-09)
                                                                    rotation: Qt.quaternion(0.995808, 1.42707e-14, 1.87303e-14, -0.0914702)
                                                                    Node {
                                                                        id: ra1
                                                                        objectName: "RA1"
                                                                        position: Qt.vector3d(-0.025, -2.98023e-08, -1.49012e-08)
                                                                        rotation: Qt.quaternion(0.994482, 1.42897e-14, -1.60759e-14, -0.104905)
                                                                        Node {
                                                                            id: ra2
                                                                            objectName: "RA2"
                                                                            position: Qt.vector3d(-0.025, -2.98023e-08, -7.45058e-09)
                                                                            rotation: Qt.quaternion(0.992519, -3.57949e-14, -3.57949e-15, -0.122087)
                                                                            Node {
                                                                                id: ra3
                                                                                objectName: "RA3"
                                                                                position: Qt.vector3d(-0.025, -2.98023e-08, 0)
                                                                                rotation: Qt.quaternion(0.990008, -2.15314e-14, 0, -0.141013)
                                                                                Node {
                                                                                    id: ra4
                                                                                    objectName: "RA4"
                                                                                    position: Qt.vector3d(-0.025, 0, -7.45058e-09)
                                                                                    rotation: Qt.quaternion(0.986932, -3.59976e-15, 8.31429e-22, -0.16114)
                                                                                    scale: Qt.vector3d(1, 1, 1)
                                                                                }
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: slide
                                                                    objectName: "Slide"
                                                                    position: Qt.vector3d(0.000361182, 0.0509787, 0.00485727)
                                                                    rotation: Qt.quaternion(1, 0, 2.39808e-14, 0)
                                                                    Node {
                                                                        id: bolt
                                                                        objectName: "Bolt"
                                                                        position: Qt.vector3d(3.82587e-05, -0.0338929, -0.00526927)
                                                                        rotation: Qt.quaternion(1, 0, 2.39808e-14, 0)
                                                                        Node {
                                                                            id: bone18
                                                                            objectName: "Bone18"
                                                                        }
                                                                    }
                                                                }
                                                                Node {
                                                                    id: clip_Master
                                                                    objectName: "Clip Master"
                                                                    position: Qt.vector3d(-7.45058e-09, 0.00554311, -0.0275603)
                                                                    rotation: Qt.quaternion(1, 0, 2.39808e-14, 0)
                                                                    Node {
                                                                        id: bone20
                                                                        objectName: "Bone20"
                                                                        position: Qt.vector3d(7.45058e-09, 0.0105755, 0.00252415)
                                                                        rotation: Qt.quaternion(1, 0, 2.39808e-14, 0)
                                                                    }
                                                                    Node {
                                                                        id: ammo_Rotator
                                                                        objectName: "Ammo Rotator"
                                                                        position: Qt.vector3d(7.45058e-09, -0.138714, 0.0125241)
                                                                        rotation: Qt.quaternion(0.998631, -0.0523096, 4.66301e-10, 1.8652e-09)
                                                                        scale: Qt.vector3d(1, 1, 1)
                                                                        Node {
                                                                            id: ammobone01
                                                                            objectName: "Ammobone01"
                                                                            position: Qt.vector3d(-1.49012e-08, 0.000415027, 0.000797242)
                                                                            rotation: Qt.quaternion(0.99863, -0.0523345, -2.3315e-10, -3.7304e-09)
                                                                            Node {
                                                                                id: ammomid01
                                                                                objectName: "Ammomid01"
                                                                                position: Qt.vector3d(0, 0.155, 1.49012e-08)
                                                                                rotation: Qt.quaternion(1, -3.72529e-09, 4.65661e-10, -1.86264e-09)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: ammobone02
                                                                            objectName: "Ammobone02"
                                                                            position: Qt.vector3d(-2.85357e-06, 0.000409395, 0.000792503)
                                                                            rotation: Qt.quaternion(0.994522, -0.104527, -1.17057e-09, 0)
                                                                            Node {
                                                                                id: ammomid02
                                                                                objectName: "Ammomid02"
                                                                                position: Qt.vector3d(0, 0.155, 1.49012e-08)
                                                                                rotation: Qt.quaternion(1, 8.88178e-16, 1.86265e-09, -1.86265e-09)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: ammobone03
                                                                            objectName: "Ammobone03"
                                                                            position: Qt.vector3d(-1.49012e-08, 0.000407696, 0.000791267)
                                                                            rotation: Qt.quaternion(0.987688, -0.156434, -2.35733e-10, 0)
                                                                            Node {
                                                                                id: ammomid03
                                                                                objectName: "Ammomid03"
                                                                                position: Qt.vector3d(7.45058e-09, 0.155, 0)
                                                                                rotation: Qt.quaternion(1, 0, -1.86265e-09, -1.86265e-09)
                                                                            }
                                                                        }
                                                                        Node {
                                                                            id: ammobone
                                                                            objectName: "Ammobone"
                                                                            Node {
                                                                                id: ammomid
                                                                                objectName: "Ammomid"
                                                                                position: Qt.vector3d(-7.45058e-09, 0.155, -4.47035e-08)
                                                                                rotation: Qt.quaternion(1, 1.86265e-09, 2.32831e-10, 0)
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
                                            id: xbow_biped_L_Arm
                                            objectName: "Xbow biped L Arm"
                                            position: Qt.vector3d(3.72529e-09, 1.50409e-05, 0.0189474)
                                            rotation: Qt.quaternion(0.0119194, 0.632906, -0.00974744, 0.774075)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: xbow_biped_L_Arm1
                                                objectName: "Xbow biped L Arm1"
                                                position: Qt.vector3d(0.0492632, -9.31323e-10, 2.98023e-08)
                                                rotation: Qt.quaternion(0.476817, -0.286902, 0.798722, -0.228857)
                                                Node {
                                                    id: xbow_biped_L_Arm2
                                                    objectName: "Xbow biped L Arm2"
                                                    position: Qt.vector3d(0.113684, 1.62981e-08, -7.45058e-09)
                                                    rotation: Qt.quaternion(0.902876, 8.25206e-09, 4.12603e-09, -0.429902)
                                                    Node {
                                                        id: xbow_biped_L_Hand
                                                        objectName: "Xbow biped L Hand"
                                                        position: Qt.vector3d(0.113684, 7.45058e-09, 1.49012e-08)
                                                        rotation: Qt.quaternion(0.632946, -0.746306, -0.203727, 0.0300151)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                        Node {
                                                            id: xbow_biped_L_Finger0
                                                            objectName: "Xbow biped L Finger0"
                                                            position: Qt.vector3d(0.0112623, 0.00104083, -0.0135837)
                                                            rotation: Qt.quaternion(0.501109, 0.773551, 0.356794, -0.152335)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: xbow_biped_L_Finger01
                                                                objectName: "Xbow biped L Finger01"
                                                                position: Qt.vector3d(0.0237362, 0, -1.49012e-08)
                                                                rotation: Qt.quaternion(0.979067, -8.2044e-09, 7.60988e-09, 0.20354)
                                                                Node {
                                                                    id: xbow_biped_L_Finger02
                                                                    objectName: "Xbow biped L Finger02"
                                                                    position: Qt.vector3d(0.0107191, 7.45058e-09, 2.98023e-08)
                                                                    rotation: Qt.quaternion(0.972398, 8.97899e-10, 3.83104e-09, 0.233329)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: xbow_biped_L_Finger1
                                                            objectName: "Xbow biped L Finger1"
                                                            position: Qt.vector3d(0.0378947, -9.05246e-06, -0.0113684)
                                                            rotation: Qt.quaternion(0.93687, 0.0264349, 0.0738306, 0.340772)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: xbow_biped_L_Finger11
                                                                objectName: "Xbow biped L Finger11"
                                                                position: Qt.vector3d(0.0113685, -2.98023e-08, -2.23517e-08)
                                                                rotation: Qt.quaternion(0.96596, 1.15697e-08, -1.54263e-08, 0.258691)
                                                                Node {
                                                                    id: xbow_biped_L_Finger12
                                                                    objectName: "Xbow biped L Finger12"
                                                                    position: Qt.vector3d(0.0113684, 5.96046e-08, 3.72529e-09)
                                                                    rotation: Qt.quaternion(0.974396, -1.14695e-08, 5.25687e-09, 0.224839)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: xbow_biped_L_Finger2
                                                            objectName: "Xbow biped L Finger2"
                                                            position: Qt.vector3d(0.0378947, -3.0268e-06, -0.00378947)
                                                            rotation: Qt.quaternion(0.939035, 0.0130405, 0.0370117, 0.341576)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                            Node {
                                                                id: xbow_biped_L_Finger21
                                                                objectName: "Xbow biped L Finger21"
                                                                position: Qt.vector3d(0.0132631, 2.98023e-08, 0)
                                                                rotation: Qt.quaternion(0.96596, 7.71313e-09, -7.71313e-09, 0.258691)
                                                                Node {
                                                                    id: xbow_biped_L_Finger22
                                                                    objectName: "Xbow biped L Finger22"
                                                                    position: Qt.vector3d(0.0132632, 2.98023e-08, 7.45058e-09)
                                                                    rotation: Qt.quaternion(0.973406, 1.53083e-08, 3.58788e-09, 0.229086)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: xbow_biped_L_Finger3
                                                            objectName: "Xbow biped L Finger3"
                                                            position: Qt.vector3d(0.0378947, 3.01376e-06, 0.00378947)
                                                            rotation: Qt.quaternion(0.939753, -0.000374159, 0.000136318, 0.341854)
                                                            Node {
                                                                id: xbow_biped_L_Finger31
                                                                objectName: "Xbow biped L Finger31"
                                                                position: Qt.vector3d(0.0113684, 1.49012e-08, 1.86265e-08)
                                                                rotation: Qt.quaternion(0.96596, 0, -1.54263e-08, 0.258691)
                                                                Node {
                                                                    id: xbow_biped_L_Finger32
                                                                    objectName: "Xbow biped L Finger32"
                                                                    position: Qt.vector3d(0.0113684, 0, 1.86265e-09)
                                                                    rotation: Qt.quaternion(0.974396, 0, 1.00358e-08, 0.224839)
                                                                }
                                                            }
                                                        }
                                                        Node {
                                                            id: xbow_biped_L_Finger4
                                                            objectName: "Xbow biped L Finger4"
                                                            position: Qt.vector3d(0.0378947, 9.05059e-06, 0.0113684)
                                                            rotation: Qt.quaternion(0.937162, -0.0256949, -0.0694726, 0.340942)
                                                            Node {
                                                                id: xbow_biped_L_Finger41
                                                                objectName: "Xbow biped L Finger41"
                                                                position: Qt.vector3d(0.00947367, -1.49012e-08, -1.10595e-08)
                                                                rotation: Qt.quaternion(0.96596, 7.71313e-09, 7.71314e-09, 0.258691)
                                                                Node {
                                                                    id: xbow_biped_L_Finger42
                                                                    objectName: "Xbow biped L Finger42"
                                                                    position: Qt.vector3d(0.00947372, 0, -1.10595e-08)
                                                                    rotation: Qt.quaternion(0.974396, 0, -9.319e-09, 0.224839)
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
        endFrame: 3000
        currentFrame: 0
        KeyframeGroup {
            target: xbow_biped_L_Finger42
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger42_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger42
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger42_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger41
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger41_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger41
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger41_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger4
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger4_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger4
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger4_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger32
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger32_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger32
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger32_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger31
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger31_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger31
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger31_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger3
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger3_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger3
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger3_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger22
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger22_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger22
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger22_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger21
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger21_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger21
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger21_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger2
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger2_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger2
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger2_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger12
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger12_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger12
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger12_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger11
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger11_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger11
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger11_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger1
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger1_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger1
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger1_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger02
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger02_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger02
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger02_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger01
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger01_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger01
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger01_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger0
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Finger0_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Finger0
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Finger0_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Hand
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Hand
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Hand_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Arm2
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Arm2
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Arm2_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Arm1
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Arm1
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Arm1_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Arm
            property: "position"
            keyframeSource: "animations/xbow_biped_L_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_L_Arm
            property: "rotation"
            keyframeSource: "animations/xbow_biped_L_Arm_rotation_0.qad"
        }
        KeyframeGroup {
            target: ammomid
            property: "position"
            keyframeSource: "animations/ammomid_position_0.qad"
        }
        KeyframeGroup {
            target: ammomid
            property: "rotation"
            keyframeSource: "animations/ammomid_rotation_0.qad"
        }
        KeyframeGroup {
            target: ammobone
            property: "position"
            keyframeSource: "animations/ammobone_position_0.qad"
        }
        KeyframeGroup {
            target: ammobone
            property: "rotation"
            keyframeSource: "animations/ammobone_rotation_0.qad"
        }
        KeyframeGroup {
            target: ammomid03
            property: "position"
            keyframeSource: "animations/ammomid03_position_0.qad"
        }
        KeyframeGroup {
            target: ammomid03
            property: "rotation"
            keyframeSource: "animations/ammomid03_rotation_0.qad"
        }
        KeyframeGroup {
            target: ammobone03
            property: "position"
            keyframeSource: "animations/ammobone03_position_0.qad"
        }
        KeyframeGroup {
            target: ammobone03
            property: "rotation"
            keyframeSource: "animations/ammobone03_rotation_0.qad"
        }
        KeyframeGroup {
            target: ammomid02
            property: "position"
            keyframeSource: "animations/ammomid02_position_0.qad"
        }
        KeyframeGroup {
            target: ammomid02
            property: "rotation"
            keyframeSource: "animations/ammomid02_rotation_0.qad"
        }
        KeyframeGroup {
            target: ammobone02
            property: "position"
            keyframeSource: "animations/ammobone02_position_0.qad"
        }
        KeyframeGroup {
            target: ammobone02
            property: "rotation"
            keyframeSource: "animations/ammobone02_rotation_0.qad"
        }
        KeyframeGroup {
            target: ammomid01
            property: "position"
            keyframeSource: "animations/ammomid01_position_0.qad"
        }
        KeyframeGroup {
            target: ammomid01
            property: "rotation"
            keyframeSource: "animations/ammomid01_rotation_0.qad"
        }
        KeyframeGroup {
            target: ammobone01
            property: "position"
            keyframeSource: "animations/ammobone01_position_0.qad"
        }
        KeyframeGroup {
            target: ammobone01
            property: "rotation"
            keyframeSource: "animations/ammobone01_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Neck
            property: "position"
            keyframeSource: "animations/xbow_biped_Neck_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Neck
            property: "rotation"
            keyframeSource: "animations/xbow_biped_Neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: grip
            property: "position"
            keyframeSource: "animations/grip_position_0.qad"
        }
        KeyframeGroup {
            target: grip
            property: "rotation"
            keyframeSource: "animations/grip_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Spine
            property: "position"
            keyframeSource: "animations/xbow_biped_Spine_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Spine
            property: "rotation"
            keyframeSource: "animations/xbow_biped_Spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Spine3
            property: "position"
            keyframeSource: "animations/xbow_biped_Spine3_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Spine3
            property: "rotation"
            keyframeSource: "animations/xbow_biped_Spine3_rotation_0.qad"
        }
        KeyframeGroup {
            target: crossbow_parent
            property: "position"
            keyframeSource: "animations/crossbow_parent_position_0.qad"
        }
        KeyframeGroup {
            target: crossbow_parent
            property: "rotation"
            keyframeSource: "animations/crossbow_parent_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Pelvis
            property: "position"
            keyframeSource: "animations/xbow_biped_Pelvis_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Pelvis
            property: "rotation"
            keyframeSource: "animations/xbow_biped_Pelvis_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Spine2
            property: "position"
            keyframeSource: "animations/xbow_biped_Spine2_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Spine2
            property: "rotation"
            keyframeSource: "animations/xbow_biped_Spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: ammo_Rotator
            property: "position"
            keyframeSource: "animations/ammo_Rotator_position_0.qad"
        }
        KeyframeGroup {
            target: ammo_Rotator
            property: "rotation"
            keyframeSource: "animations/ammo_Rotator_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_R_Hand
            property: "position"
            keyframeSource: "animations/xbow_biped_R_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_R_Hand
            property: "rotation"
            keyframeSource: "animations/xbow_biped_R_Hand_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped
            property: "position"
            keyframeSource: "animations/xbow_biped_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped
            property: "rotation"
            keyframeSource: "animations/xbow_biped_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Spine1
            property: "position"
            keyframeSource: "animations/xbow_biped_Spine1_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_Spine1
            property: "rotation"
            keyframeSource: "animations/xbow_biped_Spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: clip_Master
            property: "position"
            keyframeSource: "animations/clip_Master_position_0.qad"
        }
        KeyframeGroup {
            target: clip_Master
            property: "rotation"
            keyframeSource: "animations/clip_Master_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_R_Arm2
            property: "position"
            keyframeSource: "animations/xbow_biped_R_Arm2_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_R_Arm2
            property: "rotation"
            keyframeSource: "animations/xbow_biped_R_Arm2_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_R_Arm1
            property: "position"
            keyframeSource: "animations/xbow_biped_R_Arm1_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_R_Arm1
            property: "rotation"
            keyframeSource: "animations/xbow_biped_R_Arm1_rotation_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_R_Arm
            property: "position"
            keyframeSource: "animations/xbow_biped_R_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: xbow_biped_R_Arm
            property: "rotation"
            keyframeSource: "animations/xbow_biped_R_Arm_rotation_0.qad"
        }
        KeyframeGroup {
            target: la4
            property: "position"
            keyframeSource: "animations/la4_position_0.qad"
        }
        KeyframeGroup {
            target: la4
            property: "rotation"
            keyframeSource: "animations/la4_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "position"
            keyframeSource: "animations/leftArm_position_0.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: la1
            property: "position"
            keyframeSource: "animations/la1_position_0.qad"
        }
        KeyframeGroup {
            target: la1
            property: "rotation"
            keyframeSource: "animations/la1_rotation_0.qad"
        }
        KeyframeGroup {
            target: la2
            property: "position"
            keyframeSource: "animations/la2_position_0.qad"
        }
        KeyframeGroup {
            target: la2
            property: "rotation"
            keyframeSource: "animations/la2_rotation_0.qad"
        }
        KeyframeGroup {
            target: la3
            property: "position"
            keyframeSource: "animations/la3_position_0.qad"
        }
        KeyframeGroup {
            target: la3
            property: "rotation"
            keyframeSource: "animations/la3_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "position"
            keyframeSource: "animations/rightArm_position_0.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: ra1
            property: "position"
            keyframeSource: "animations/ra1_position_0.qad"
        }
        KeyframeGroup {
            target: ra1
            property: "rotation"
            keyframeSource: "animations/ra1_rotation_0.qad"
        }
        KeyframeGroup {
            target: ra2
            property: "position"
            keyframeSource: "animations/ra2_position_0.qad"
        }
        KeyframeGroup {
            target: ra2
            property: "rotation"
            keyframeSource: "animations/ra2_rotation_0.qad"
        }
        KeyframeGroup {
            target: ra3
            property: "position"
            keyframeSource: "animations/ra3_position_0.qad"
        }
        KeyframeGroup {
            target: ra3
            property: "rotation"
            keyframeSource: "animations/ra3_rotation_0.qad"
        }
        KeyframeGroup {
            target: ra4
            property: "position"
            keyframeSource: "animations/ra4_position_0.qad"
        }
        KeyframeGroup {
            target: ra4
            property: "rotation"
            keyframeSource: "animations/ra4_rotation_0.qad"
        }
        KeyframeGroup {
            target: slide
            property: "position"
            keyframeSource: "animations/slide_position_0.qad"
        }
        KeyframeGroup {
            target: slide
            property: "rotation"
            keyframeSource: "animations/slide_rotation_0.qad"
        }
        KeyframeGroup {
            target: bolt
            property: "position"
            keyframeSource: "animations/bolt_position_0.qad"
        }
        KeyframeGroup {
            target: bolt
            property: "rotation"
            keyframeSource: "animations/bolt_rotation_0.qad"
        }
        KeyframeGroup {
            target: bone18
            property: "position"
            keyframeSource: "animations/bone18_position_0.qad"
        }
        KeyframeGroup {
            target: bone18
            property: "rotation"
            keyframeSource: "animations/bone18_rotation_0.qad"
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
