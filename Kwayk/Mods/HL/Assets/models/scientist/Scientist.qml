import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias head: bip02_Head
    readonly property alias mouth: bone01
    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_Hair_Side2_png_texture
        objectName: "images/Hair_Side2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Hair_Side2.png"
    }
    Texture {
        id: images_Sci2_Hand1_png_texture
        objectName: "images/Sci2_Hand1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci2_Hand1.png"
    }
    Texture {
        id: images_Sci2_Knuckles_png_texture
        objectName: "images/Sci2_Knuckles.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci2_Knuckles.png"
    }
    Texture {
        id: images_Sci3_L_Arm__png_texture
        objectName: "images/Sci3(L-Arm).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(L-Arm).png"
    }
    Texture {
        id: images_SCI3X_HSide1_png_texture
        objectName: "images/SCI3X_HSide1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCI3X_HSide1.png"
    }
    Texture {
        id: images_SCI3X_Face1_png_texture
        objectName: "images/SCI3X_Face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCI3X_Face1.png"
    }
    Texture {
        id: images_Sci2_Tounge_png_texture
        objectName: "images/Sci2_Tounge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci2_Tounge.png"
    }
    Texture {
        id: images_Sci2_Teeth_png_texture
        objectName: "images/Sci2_Teeth.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci2_Teeth.png"
    }
    Texture {
        id: images_SCI3X_Glasses1_png_texture
        objectName: "images/SCI3X_Glasses1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCI3X_Glasses1.png"
    }
    Texture {
        id: images_SCI3X_GRim1_png_texture
        objectName: "images/SCI3X_GRim1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCI3X_GRim1.png"
    }
    Texture {
        id: images_Sci3_Back2__png_texture
        objectName: "images/Sci3(Back2).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(Back2).png"
    }
    Texture {
        id: images_Face1_png_texture
        objectName: "images/Face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Face1.png"
    }
    Texture {
        id: images_Hair_Side1_png_texture
        objectName: "images/Hair_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Hair_Side1.png"
    }
    Texture {
        id: images_Stache1_png_texture
        objectName: "images/Stache1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Stache1.png"
    }
    Texture {
        id: images_L_Side1_png_texture
        objectName: "images/L_Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/L_Side1.png"
    }
    Texture {
        id: images_L_Face1_png_texture
        objectName: "images/L_Face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/L_Face1.png"
    }
    Texture {
        id: images_Sci2_Hd_Side_png_texture
        objectName: "images/Sci2_Hd-Side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci2_Hd-Side.png"
    }
    Texture {
        id: images_Sci2_Face_png_texture
        objectName: "images/Sci2_Face.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci2_Face.png"
    }
    Texture {
        id: images_SCI2_Needle1_png_texture
        objectName: "images/SCI2_Needle1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCI2_Needle1.png"
    }
    Texture {
        id: images_Sci2_Chrome1_png_texture
        objectName: "images/Sci2_Chrome1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci2_Chrome1.png"
    }
    Texture {
        id: images_Sci3_R_Arm__png_texture
        objectName: "images/Sci3(R-Arm).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(R-Arm).png"
    }
    Texture {
        id: images_Sci3_L_Leg__png_texture
        objectName: "images/Sci3(L-Leg).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(L-Leg).png"
    }
    Texture {
        id: images_Sci3_Shoe__png_texture
        objectName: "images/Sci3(Shoe).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(Shoe).png"
    }
    Texture {
        id: images_Sci3_Chest__png_texture
        objectName: "images/Sci3(Chest).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(Chest).png"
    }
    Texture {
        id: images_Sci3_Pelvis__png_texture
        objectName: "images/Sci3(Pelvis).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(Pelvis).png"
    }
    Texture {
        id: images_Sci3_C_Tail__png_texture
        objectName: "images/Sci3(C-Tail).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(C-Tail).png"
    }
    Texture {
        id: images_SCI3_LegBack1_png_texture
        objectName: "images/SCI3_LegBack1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCI3_LegBack1.png"
    }
    Texture {
        id: images_SCI3_Collar1_png_texture
        objectName: "images/SCI3_Collar1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/SCI3_Collar1.png"
    }
    Texture {
        id: images_Sci3_R_Leg__png_texture
        objectName: "images/Sci3(R-Leg).png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Sci3(R-Leg).png"
    }
    StudioMaterial {
        id: sci3_R_Arm__material
        objectName: "Sci3(R-Arm)"
        colorMap: images_Sci3_R_Arm__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip02_Spine,
            bip02_Spine1,
            bip02_Spine2,
            bip02_L_Arm,
            bip02_L_Arm1,
            bip02_L_Arm2,
            bip02_R_Arm,
            bip02_R_Arm1,
            bip02_R_Arm2,
            bip02_L_Leg,
            bip02_L_Leg1,
            bip02_L_Foot,
            bip02_R_Leg1,
            bip02_R_Foot,
            bip02_Pelvis,
            bip02_R_Leg,
            bip02_L_Hand,
            bip02_R_Hand,
            bip02_Head,
            bone01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.403107, 1, -0.000796298, 1.52641e-06, -0.00597424, 1.55541e-06, -1.00318e-06, -1, 0.00213422, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0253679, 0.999678, -1.04156e-06, -0.455981, 0.999678, 0.025368, 1.49967e-06, -0.0178653, 1.55541e-06, -1.00318e-06, -1, 0.00213422, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0515149, 0.998672, -1.08044e-06, -0.512358, 0.998672, 0.0515149, 1.4719e-06, -0.0312264, 1.55541e-06, -1.00318e-06, -1, 0.00213422, 0, 0, 0, 1),
            Qt.matrix4x4(0.0103911, -0.198399, -0.980066, 0.0978998, -0.998631, -0.0523103, 1.52457e-06, 0.0316894, -0.0512677, 0.978724, -0.198671, -0.573299, 0, 0, 0, 1),
            Qt.matrix4x4(6.04287e-07, -0.975435, -0.220288, 0.544492, -1, -9.48222e-07, 1.25621e-06, 0.00173078, -1.34904e-06, 0.220288, -0.975435, -0.189062, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.955991, -0.215897, 0.425935, -0.980066, -0.19379, -0.0437632, 0.0881072, -1.35228e-06, 0.220288, -0.975435, -0.189062, 0, 0, 0, 1),
            Qt.matrix4x4(0.0103939, -0.198396, 0.980067, 0.0937163, -0.998631, -0.0523108, 1.43796e-06, 0.0316897, 0.0512677, -0.978725, -0.198669, 0.574147, 0, 0, 0, 1),
            Qt.matrix4x4(1.70857e-06, -0.975434, 0.22029, 0.543552, -1, -1.45646e-06, 1.5835e-06, 0.0017311, -1.22389e-06, -0.22029, -0.975434, 0.193225, 0, 0, 0, 1),
            Qt.matrix4x4(0.198671, -0.95599, 0.215899, 0.425013, -0.980066, -0.19379, 0.0437664, 0.0879208, -1.22562e-06, -0.22029, -0.975434, 0.193225, 0, 0, 0, 1),
            Qt.matrix4x4(0.0211483, -0.998941, -0.0408702, 0.366419, 0.999775, 0.021196, -0.000733861, -0.0141636, 0.00159934, -0.0408455, 0.999164, 0.0460649, 0, 0, 0, 1),
            Qt.matrix4x4(-0.136104, -0.989877, -0.040248, 0.197146, 0.990693, -0.135926, -0.00714242, 0.0170043, 0.00159934, -0.0408455, 0.999164, 0.0460649, 0, 0, 0, 1),
            Qt.matrix4x4(-7.01685e-07, -1, 1.13621e-06, 0.0350476, 1, -6.83257e-07, -7.34347e-07, 0.0126773, 7.04663e-07, 1.13994e-06, 1, 0.0446504, 0, 0, 0, 1),
            Qt.matrix4x4(-0.139473, -0.989896, 0.0255658, 0.197709, 0.990223, -0.139358, 0.00623248, 0.0171161, -0.00260673, 0.0261851, 0.999654, -0.0449419, 0, 0, 0, 1),
            Qt.matrix4x4(-3.73837e-07, -1, 1.0524e-06, 0.034975, 1, -3.50965e-07, -1.38907e-06, 0.01264, 1.35973e-06, 1.05239e-06, 1, -0.0440083, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.368213, 1, -2.98023e-07, -2.47359e-06, -0.00633744, -2.44379e-06, 3.73035e-13, -1, 0.00213388, 0, 0, 0, 1),
            Qt.matrix4x4(0.0246767, -0.999351, 0.0262415, 0.36689, 0.999692, 0.0247366, 0.00195885, -0.0155132, -0.00260673, 0.0261851, 0.999654, -0.0449419, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.955991, -0.215897, 0.316391, -0.0019601, -0.220675, 0.975345, 0.189237, -0.980064, -0.193349, -0.0457153, 0.0877287, 0, 0, 0, 1),
            Qt.matrix4x4(0.198671, -0.95599, 0.215899, 0.315469, -0.00196268, -0.220677, -0.975345, 0.193401, 0.980064, 0.193349, -0.0457185, -0.0875339, 0, 0, 0, 1),
            Qt.matrix4x4(0.173559, 0.984823, -1.71563e-06, -0.597663, 0.984823, -0.173559, 1.55397e-06, 0.096867, 1.26242e-06, -1.9593e-06, -1, 0.00213477, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -5.36442e-07, -2.32619e-07, 0.0208538, -4.76835e-07, 1, -1.9593e-06, -0.620268, 2.62423e-07, -1.9593e-06, -1, 9.18548e-07, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: l_Side1_material
        objectName: "L_Side1"
        colorMap: images_L_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_Chest__material
        objectName: "Sci3(Chest)"
        colorMap: images_Sci3_Chest__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: l_Face1_material
        objectName: "L_Face1"
        colorMap: images_L_Face1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci2_Knuckles_material
        objectName: "Sci2_Knuckles"
        colorMap: images_Sci2_Knuckles_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci2_Hd_Side_material
        objectName: "Sci2_Hd-Side"
        colorMap: images_Sci2_Hd_Side_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_Shoe__material
        objectName: "Sci3(Shoe)"
        colorMap: images_Sci3_Shoe__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci2_Face_material
        objectName: "Sci2_Face"
        colorMap: images_Sci2_Face_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci2_Hand1_material
        objectName: "Sci2_Hand1"
        colorMap: images_Sci2_Hand1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci2_Needle1_material
        objectName: "SCI2_Needle1"
        colorMap: images_SCI2_Needle1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_L_Leg__material
        objectName: "Sci3(L-Leg)"
        colorMap: images_Sci3_L_Leg__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci2_Chrome1_material
        objectName: "Sci2_Chrome1"
        colorMap: images_Sci2_Chrome1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: sci3_Back2__material
        objectName: "Sci3(Back2)"
        colorMap: images_Sci3_Back2__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3X_GRim1_material
        objectName: "SCI3X_GRim1"
        colorMap: images_SCI3X_GRim1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_R_Leg__material
        objectName: "Sci3(R-Leg)"
        colorMap: images_Sci3_R_Leg__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3X_Face1_material
        objectName: "SCI3X_Face1"
        colorMap: images_SCI3X_Face1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci2_Tounge_material
        objectName: "Sci2_Tounge"
        colorMap: images_Sci2_Tounge_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_Collar1_material
        objectName: "SCI3_Collar1"
        colorMap: images_SCI3_Collar1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci2_Teeth_material
        objectName: "Sci2_Teeth"
        colorMap: images_Sci2_Teeth_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3X_Glasses1_material
        objectName: "SCI3X_Glasses1"
        colorMap: images_SCI3X_Glasses1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_LegBack1_material
        objectName: "SCI3_LegBack1"
        colorMap: images_SCI3_LegBack1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3X_HSide1_material
        objectName: "SCI3X_HSide1"
        colorMap: images_SCI3X_HSide1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hair_Side2_material
        objectName: "Hair_Side2"
        colorMap: images_Hair_Side2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_C_Tail__material
        objectName: "Sci3(C-Tail)"
        colorMap: images_Sci3_C_Tail__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: face1_material
        objectName: "Face1"
        colorMap: images_Face1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_L_Arm__material
        objectName: "Sci3(L-Arm)"
        colorMap: images_Sci3_L_Arm__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hair_Side1_material
        objectName: "Hair_Side1"
        colorMap: images_Hair_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: sci3_Pelvis__material
        objectName: "Sci3(Pelvis)"
        colorMap: images_Sci3_Pelvis__png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: stache1_material
        objectName: "Stache1"
        colorMap: images_Stache1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: scientist
        objectName: "scientist"
        Model {
            id: studio_0
            objectName: "studio_0"
            source: "meshes/studio_0_mesh.mesh"
            skin: skin
            materials: [
                sci3_Back2__material,
                sci3_L_Leg__material,
                sci3_Shoe__material,
                sci3_Chest__material,
                sci3_Pelvis__material,
                sci3_C_Tail__material,
                sci3_LegBack1_material,
                sci3_Collar1_material,
                sci3_R_Leg__material,
                sci3_R_Arm__material,
                sci2_Hand1_material,
                sci2_Knuckles_material,
                sci3_L_Arm__material
            ]
        }
        Model {
            id: heads_0
            objectName: "heads_0"
            source: "meshes/heads_0_mesh.mesh"
            skin: skin
            materials: [
                sci3X_HSide1_material,
                sci3X_Face1_material,
                sci2_Tounge_material,
                sci2_Teeth_material,
                sci3X_Glasses1_material,
                sci3X_GRim1_material
            ]
        }
        Model {
            id: heads_1
            objectName: "heads_1"
            source: "meshes/heads_1_mesh.mesh"
            skin: skin
            materials: [
                hair_Side2_material,
                face1_material,
                hair_Side1_material,
                stache1_material,
                sci2_Tounge_material,
                sci2_Teeth_material,
                sci3_Shoe__material
            ]
        }
        Model {
            id: heads_2
            objectName: "heads_2"
            source: "meshes/heads_2_mesh.mesh"
            skin: skin
            materials: [
                l_Side1_material,
                l_Face1_material,
                sci2_Tounge_material,
                sci2_Teeth_material
            ]
        }
        Model {
            id: heads_3
            objectName: "heads_3"
            source: "meshes/heads_3_mesh.mesh"
            skin: skin
            materials: [
                sci2_Hd_Side_material,
                sci2_Face_material,
                sci3_R_Arm__material,
                sci3_Pelvis__material
            ]
        }
        Model {
            id: needle_1
            objectName: "needle_1"
            source: "meshes/needle_1_mesh.mesh"
            skin: skin
            materials: [
                sci2_Hand1_material,
                sci2_Knuckles_material,
                sci2_Needle1_material,
                sci2_Chrome1_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip02
                objectName: "Bip02"
                position: Qt.vector3d(0.00200149, 0.353195, -0.0236818)
                rotation: Qt.quaternion(0.50002, -0.50002, 0.49998, 0.49998)
                Node {
                    id: bip02_Pelvis
                    objectName: "Bip02 Pelvis"
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip02_L_Leg
                        objectName: "Bip02 L Leg"
                        position: Qt.vector3d(-2.98023e-08, 6.51926e-08, 0.0331951)
                        rotation: Qt.quaternion(0.0138069, -0.175847, 0.984292, 0.0074627)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip02_L_Leg1
                            objectName: "Bip02 L Leg1"
                            position: Qt.vector3d(0.168971, 0, 0)
                            rotation: Qt.quaternion(1, -4.65662e-10, 2.32831e-10, -0.000932195)
                            Node {
                                id: bip02_L_Foot
                                objectName: "Bip02 L Foot"
                                position: Qt.vector3d(0.165897, -7.45058e-09, 0)
                                rotation: Qt.quaternion(0.985635, 0.00736097, 0.0138877, 0.168157)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                        }
                    }
                    Node {
                        id: bip02_R_Leg
                        objectName: "Bip02 R Leg"
                        position: Qt.vector3d(5.96046e-08, -3.1665e-08, -0.0331951)
                        rotation: Qt.quaternion(-0.0220884, 0.161086, 0.986688, 0.00304953)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip02_R_Leg1
                            objectName: "Bip02 R Leg1"
                            position: Qt.vector3d(0.168971, 1.49012e-08, 0)
                            rotation: Qt.quaternion(1, 2.32831e-10, -1.97906e-09, -0.000928224)
                            Node {
                                id: bip02_R_Foot
                                objectName: "Bip02 R Foot"
                                position: Qt.vector3d(0.165897, 0, 0)
                                rotation: Qt.quaternion(0.98683, 0.00307956, -0.0221035, -0.160215)
                            }
                        }
                    }
                    Node {
                        id: bip02_Spine
                        objectName: "Bip02 Spine"
                        position: Qt.vector3d(0.0348897, -4.23342e-05, 4.33065e-08)
                        rotation: Qt.quaternion(0.99761, 0.0566123, -0.0022421, 0.0395584)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip02_Spine1
                            objectName: "Bip02 Spine1"
                            position: Qt.vector3d(0.0531853, -4.53778e-05, 4.65661e-10)
                            rotation: Qt.quaternion(0.999793, -0.0129633, -0.00853807, 0.0131876)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip02_Spine2
                                objectName: "Bip02 Spine2"
                                position: Qt.vector3d(0.0570183, -5.49182e-05, -9.31323e-10)
                                rotation: Qt.quaternion(0.999753, 0.0217955, -0.000112554, 0.00435671)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip02_Neck
                                    objectName: "Bip02 Neck"
                                    position: Qt.vector3d(0.0689949, -1.81813e-05, -2.79397e-09)
                                    rotation: Qt.quaternion(0.984823, 8.88935e-08, -4.90805e-07, 0.173561)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip02_L_Arm
                                        objectName: "Bip02 L Arm"
                                        position: Qt.vector3d(0, 1.92672e-05, 0.020083)
                                        rotation: Qt.quaternion(0.291319, 0.636944, 0.0908527, 0.707941)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bip02_L_Arm1
                                            objectName: "Bip02 L Arm1"
                                            position: Qt.vector3d(0.047469, -5.58794e-09, 0)
                                            rotation: Qt.quaternion(0.826563, -0.251664, 0.50253, -0.0303812)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip02_L_Arm2
                                                objectName: "Bip02 L Arm2"
                                                position: Qt.vector3d(0.109505, -1.49012e-08, 0)
                                                rotation: Qt.quaternion(0.994561, 5.8526e-10, -8.19364e-10, -0.104159)
                                                Node {
                                                    id: bip02_L_Hand
                                                    objectName: "Bip02 L Hand"
                                                    position: Qt.vector3d(0.109505, -2.98023e-08, 1.49012e-08)
                                                    rotation: Qt.quaternion(0.706092, -0.70468, 0.0493419, 0.0492432)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: bip02_R_Arm
                                        objectName: "Bip02 R Arm"
                                        position: Qt.vector3d(0, 1.93864e-05, -0.020083)
                                        rotation: Qt.quaternion(-0.0853363, -0.544494, 0.360757, 0.752395)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bip02_R_Arm1
                                            objectName: "Bip02 R Arm1"
                                            position: Qt.vector3d(0.047469, 2.56114e-09, 0)
                                            rotation: Qt.quaternion(0.791889, -0.333153, -0.511772, -0.0031874)
                                            Node {
                                                id: bip02_R_Arm2
                                                objectName: "Bip02 R Arm2"
                                                position: Qt.vector3d(0.109505, 0, -1.49012e-08)
                                                rotation: Qt.quaternion(0.995115, 3.5096e-09, -1.16987e-09, -0.09872)
                                                Node {
                                                    id: bip02_R_Hand
                                                    objectName: "Bip02 R Hand"
                                                    position: Qt.vector3d(0.109505, 1.49012e-08, -1.49012e-08)
                                                    rotation: Qt.quaternion(0.706301, 0.704889, -0.046254, 0.0461615)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: bip02_Head
                                        objectName: "Bip02 Head"
                                        position: Qt.vector3d(0.0242822, 0, 1.86265e-09)
                                        rotation: Qt.quaternion(0.989219, -0.0601597, 0.0285788, -0.130424)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone01
                                            objectName: "Bone01"
                                            position: Qt.vector3d(0.0168102, 0.00975106, 0.00213387)
                                            rotation: Qt.quaternion(0.642822, 3.83007e-07, 3.21412e-07, -0.766016)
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
        id: walk_timeline
        objectName: "walk"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 800
        currentFrame: 0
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
            target: bip02_R_Hand
            property: "position"
            keyframeSource: "animations/bip02_R_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Hand
            property: "rotation"
            keyframeSource: "animations/bip02_R_Hand_rotation_0.qad"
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
            target: bip02_L_Hand
            property: "position"
            keyframeSource: "animations/bip02_L_Hand_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Hand
            property: "rotation"
            keyframeSource: "animations/bip02_L_Hand_rotation_0.qad"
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
            target: bip02_L_Foot
            property: "position"
            keyframeSource: "animations/bip02_L_Foot_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Foot
            property: "rotation"
            keyframeSource: "animations/bip02_L_Foot_rotation_0.qad"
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
            target: bip02_Spine1
            property: "position"
            keyframeSource: "animations/bip02_Spine1_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_Spine1
            property: "rotation"
            keyframeSource: "animations/bip02_Spine1_rotation_0.qad"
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
            target: bip02_Spine2
            property: "position"
            keyframeSource: "animations/bip02_Spine2_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_Spine2
            property: "rotation"
            keyframeSource: "animations/bip02_Spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Foot
            property: "position"
            keyframeSource: "animations/bip02_R_Foot_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_R_Foot
            property: "rotation"
            keyframeSource: "animations/bip02_R_Foot_rotation_0.qad"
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
            target: bip02_L_Arm
            property: "position"
            keyframeSource: "animations/bip02_L_Arm_position_0.qad"
        }
        KeyframeGroup {
            target: bip02_L_Arm
            property: "rotation"
            keyframeSource: "animations/bip02_L_Arm_rotation_0.qad"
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
