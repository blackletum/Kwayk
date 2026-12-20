import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias head: bip01_Head
    readonly property alias mouth: bone05
    readonly property alias muzzle: attachment0
    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_BX_Knuckles_png_texture
        objectName: "images/BX_Knuckles.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Knuckles.png"
    }
    Texture {
        id: images_BX_F_Side1_png_texture
        objectName: "images/BX_F-Side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_F-Side1.png"
    }
    Texture {
        id: images_BX_Face1_png_texture
        objectName: "images/BX_Face1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Face1.png"
    }
    Texture {
        id: images_BX_Tounge_png_texture
        objectName: "images/BX_Tounge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Tounge.png"
    }
    Texture {
        id: images_BX_Teeth_png_texture
        objectName: "images/BX_Teeth.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Teeth.png"
    }
    Texture {
        id: images_BX_Hlm_Sde1_png_texture
        objectName: "images/BX_Hlm-Sde1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Hlm-Sde1.png"
    }
    Texture {
        id: images_BX_Chrome1_png_texture
        objectName: "images/BX_Chrome1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Chrome1.png"
    }
    Texture {
        id: images_BX_Hlm_Btm1_png_texture
        objectName: "images/BX_Hlm-Btm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Hlm-Btm1.png"
    }
    Texture {
        id: images_BX_Arm1_png_texture
        objectName: "images/BX_Arm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Arm1.png"
    }
    Texture {
        id: images_BX_Front_Mid1_png_texture
        objectName: "images/BX_Front_Mid1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Front_Mid1.png"
    }
    Texture {
        id: images_BX_Hand1_png_texture
        objectName: "images/BX_Hand1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Hand1.png"
    }
    Texture {
        id: images_BX_Pstl_png_texture
        objectName: "images/BX_Pstl.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Pstl.png"
    }
    Texture {
        id: images_BX_GunTip1_png_texture
        objectName: "images/BX_GunTip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_GunTip1.png"
    }
    Texture {
        id: images_BX_Palm1_png_texture
        objectName: "images/BX_Palm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Palm1.png"
    }
    Texture {
        id: images_BX_Hsd1_png_texture
        objectName: "images/BX_Hsd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Hsd1.png"
    }
    Texture {
        id: images_BX_Knuc_png_texture
        objectName: "images/BX_Knuc.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Knuc.png"
    }
    Texture {
        id: images_BX_GTip1_png_texture
        objectName: "images/BX_GTip1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_GTip1.png"
    }
    Texture {
        id: images_BX_Gxttra1_png_texture
        objectName: "images/BX_Gxttra1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Gxttra1.png"
    }
    Texture {
        id: images_BX_Holster1_png_texture
        objectName: "images/BX_Holster1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Holster1.png"
    }
    Texture {
        id: images_BX_Back_Bot1_png_texture
        objectName: "images/BX_Back_Bot1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Back_Bot1.png"
    }
    Texture {
        id: images_BX_Back_Top1_png_texture
        objectName: "images/BX_Back_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Back_Top1.png"
    }
    Texture {
        id: images_BX_Foot_Btm1_png_texture
        objectName: "images/BX_Foot_Btm1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Foot_Btm1.png"
    }
    Texture {
        id: images_BX_Front_Top1_png_texture
        objectName: "images/BX_Front_Top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Front_Top1.png"
    }
    Texture {
        id: images_BX_Front_Bot1_png_texture
        objectName: "images/BX_Front_Bot1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Front_Bot1.png"
    }
    Texture {
        id: images_BX_Back_Mid1_png_texture
        objectName: "images/BX_Back_Mid1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Back_Mid1.png"
    }
    Texture {
        id: images_BX_Pits1_png_texture
        objectName: "images/BX_Pits1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/BX_Pits1.png"
    }
    StudioMaterial {
        id: bx_GunTip1_material
        objectName: "BX_GunTip1"
        colorMap: images_BX_GunTip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_L_Foot,
            bip01_R_Foot,
            bip01_Spine2,
            bip01_Spine3,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Spine,
            bone03,
            bip01_Head,
            bone05,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Hand,
            bip01_R_Hand
        ]
        inverseBindPoses: [
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.414446, 1, -2.98023e-07, -2.47359e-06, 0.010596, -2.44379e-06, 3.73035e-13, -1, -0.00420094, 0, 0, 0, 1),
            Qt.matrix4x4(0.0996965, -0.993642, 0.0523106, 0.415403, 0.995004, 0.0998332, -1.46311e-06, -0.0308325, -0.0052209, 0.0520494, 0.998631, 0.0267815, 0, 0, 0, 1),
            Qt.matrix4x4(-0.151877, -0.987101, 0.0506544, 0.232731, 0.988386, -0.151405, 0.0130586, 0.0281638, -0.0052209, 0.0520494, 0.998631, 0.0267815, 0, 0, 0, 1),
            Qt.matrix4x4(0.0997723, -0.994399, -0.0348809, 0.414579, 0.995004, 0.0998331, -1.46264e-06, -0.0308324, 0.00348369, -0.0347065, 0.999391, -0.0256278, 0, 0, 0, 1),
            Qt.matrix4x4(-0.13454, -0.990327, -0.0339227, 0.234018, 0.990902, -0.13434, -0.00811942, 0.0242991, 0.00348369, -0.0347065, 0.999391, -0.0256278, 0, 0, 0, 1),
            Qt.matrix4x4(-7.33699e-08, -1, 9.08971e-07, 0.0637378, 1, -2.87555e-08, -1.01281e-06, 0.0183316, 9.83011e-07, 9.05246e-07, 1, 0.0302361, 0, 0, 0, 1),
            Qt.matrix4x4(-8.64994e-07, -1, 1.57207e-06, 0.0620509, 1, -8.29453e-07, -8.55884e-07, 0.0158816, 8.24222e-07, 1.56835e-06, 1, -0.0278537, 0, 0, 0, 1),
            Qt.matrix4x4(0.0965895, 0.995324, -8.51137e-07, -0.520613, 0.995324, -0.0965895, 1.61537e-06, 0.0612088, 1.55541e-06, -1.00318e-06, -1, -0.00420048, 0, 0, 0, 1),
            Qt.matrix4x4(0.0792132, 0.996858, -8.79184e-07, -0.57332, 0.996858, -0.0792132, 1.60028e-06, 0.0512581, 1.55541e-06, -1.00318e-06, -1, -0.00420048, 0, 0, 0, 1),
            Qt.matrix4x4(-0.168348, -0.186041, -0.968012, 0.0817724, -0.984659, 0.077455, 0.156357, -0.0455225, 0.0458886, 0.979484, -0.196226, -0.590013, 0, 0, 0, 1),
            Qt.matrix4x4(-0.168346, -0.18604, 0.968013, 0.091105, -0.984659, 0.0774552, -0.156355, -0.0469961, -0.0458894, -0.979485, -0.196225, 0.589202, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.436989, 1, -0.000796298, 1.52641e-06, 0.0109707, 1.55541e-06, -1.00318e-06, -1, -0.00420049, 0, 0, 0, 1),
            Qt.matrix4x4(-2.563e-06, 3.27826e-07, -1, 0.0722352, 6.55652e-07, 1, 4.17231e-07, -0.432716, 1, -7.15256e-07, -2.5332e-06, -0.000929142, 0, 0, 0, 1),
            Qt.matrix4x4(0.156355, 0.987701, -7.5231e-07, -0.644653, 0.987701, -0.156355, 1.6637e-06, 0.0983227, 1.55541e-06, -1.00318e-06, -1, -0.00420048, 0, 0, 0, 1),
            Qt.matrix4x4(1, -1.04308e-06, -4.7439e-07, -0.0369034, 1.01328e-06, 1, -3.7535e-07, -0.656418, 4.44588e-07, 3.75349e-07, 1, -7.74599e-08, 0, 0, 0, 1),
            Qt.matrix4x4(0.17356, -0.268233, -0.947591, 0.0758988, -0.984824, -0.0472725, -0.166998, -0.00103401, -5.66245e-07, 0.962194, -0.272367, -0.587259, 0, 0, 0, 1),
            Qt.matrix4x4(0.365754, -0.253495, -0.895525, -0.000728939, -0.930712, -0.0996199, -0.351926, -0.0012028, -5.66245e-07, 0.962194, -0.272367, -0.587259, 0, 0, 0, 1),
            Qt.matrix4x4(0.156357, -0.285553, 0.945522, 0.0932382, -0.987701, -0.0452035, 0.14968, 0.000125131, -7.45058e-07, -0.957296, -0.289109, 0.584364, 0, 0, 0, 1),
            Qt.matrix4x4(0.349466, -0.27088, 0.896938, 0.00732577, -0.936949, -0.101033, 0.334543, 0.00161268, -7.45058e-07, -0.957296, -0.289108, 0.584364, 0, 0, 0, 1),
            Qt.matrix4x4(0.365754, -0.253495, -0.895525, -0.103192, -0.00157164, -0.962361, 0.271772, 0.587256, -0.93071, -0.0979944, -0.352386, -0.00219484, 0, 0, 0, 1),
            Qt.matrix4x4(0.344678, -0.109249, 0.932342, -0.18695, 0.0559346, -0.98905, -0.136572, 0.561215, 0.937053, 0.0992238, -0.334793, -0.000586007, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: bx_Back_Bot1_material
        objectName: "BX_Back_Bot1"
        colorMap: images_BX_Back_Bot1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Palm1_material
        objectName: "BX_Palm1"
        colorMap: images_BX_Palm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Hsd1_material
        objectName: "BX_Hsd1"
        colorMap: images_BX_Hsd1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Back_Mid1_material
        objectName: "BX_Back_Mid1"
        colorMap: images_BX_Back_Mid1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Knuc_material
        objectName: "BX_Knuc"
        colorMap: images_BX_Knuc_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_GTip1_material
        objectName: "BX_GTip1"
        colorMap: images_BX_GTip1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Front_Bot1_material
        objectName: "BX_Front_Bot1"
        colorMap: images_BX_Front_Bot1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Gxttra1_material
        objectName: "BX_Gxttra1"
        colorMap: images_BX_Gxttra1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Front_Mid1_material
        objectName: "BX_Front_Mid1"
        colorMap: images_BX_Front_Mid1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_F_Side1_material
        objectName: "BX_F-Side1"
        colorMap: images_BX_F_Side1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Hlm_Btm1_material
        objectName: "BX_Hlm-Btm1"
        colorMap: images_BX_Hlm_Btm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Face1_material
        objectName: "BX_Face1"
        colorMap: images_BX_Face1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Holster1_material
        objectName: "BX_Holster1"
        colorMap: images_BX_Holster1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Tounge_material
        objectName: "BX_Tounge"
        colorMap: images_BX_Tounge_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Teeth_material
        objectName: "BX_Teeth"
        colorMap: images_BX_Teeth_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Back_Top1_material
        objectName: "BX_Back_Top1"
        colorMap: images_BX_Back_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Hlm_Sde1_material
        objectName: "BX_Hlm-Sde1"
        colorMap: images_BX_Hlm_Sde1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Chrome1_material
        objectName: "BX_Chrome1"
        colorMap: images_BX_Chrome1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: bx_Front_Top1_material
        objectName: "BX_Front_Top1"
        colorMap: images_BX_Front_Top1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Arm1_material
        objectName: "BX_Arm1"
        colorMap: images_BX_Arm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Pits1_material
        objectName: "BX_Pits1"
        colorMap: images_BX_Pits1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Knuckles_material
        objectName: "BX_Knuckles"
        colorMap: images_BX_Knuckles_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Hand1_material
        objectName: "BX_Hand1"
        colorMap: images_BX_Hand1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Foot_Btm1_material
        objectName: "BX_Foot_Btm1"
        colorMap: images_BX_Foot_Btm1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bx_Pstl_material
        objectName: "BX_Pstl"
        colorMap: images_BX_Pstl_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }

    // Nodes:
    Node {
        id: barney
        objectName: "barney"
        Model {
            id: studio_0
            objectName: "studio_0"
            source: "meshes/studio_0_mesh.mesh"
            skin: skin
            materials: [
                bx_Front_Mid1_material,
                bx_Front_Bot1_material,
                bx_Back_Mid1_material,
                bx_Back_Bot1_material,
                bx_Foot_Btm1_material,
                bx_Pits1_material,
                bx_Front_Top1_material,
                bx_Back_Top1_material,
                bx_Holster1_material,
                bx_F_Side1_material,
                bx_Face1_material,
                bx_Tounge_material,
                bx_Teeth_material,
                bx_Hlm_Sde1_material,
                bx_Chrome1_material,
                bx_Hlm_Btm1_material,
                bx_Arm1_material,
                bx_Knuckles_material,
                bx_Hand1_material,
                bx_Pstl_material
            ]
        }
        Model {
            id: gun_0
            objectName: "gun_0"
            source: "meshes/gun_0_mesh.mesh"
            skin: skin
            materials: [
                bx_Pstl_material,
                bx_Holster1_material,
                bx_GunTip1_material,
                bx_Knuckles_material,
                bx_Hand1_material
            ]
        }
        Model {
            id: gun_1
            objectName: "gun_1"
            source: "meshes/gun_1_mesh.mesh"
            skin: skin
            materials: [
                bx_Hand1_material,
                bx_Palm1_material,
                bx_Hsd1_material,
                bx_Knuc_material,
                bx_Pstl_material,
                bx_GTip1_material,
                bx_Gxttra1_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.0172758, 0.407241, 0.0678399)
                rotation: Qt.quaternion(0.531636, -0.531636, 0.466223, 0.466223)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(0, 0, 2.98023e-08)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-5.96046e-08, 8.19564e-08, 0.0442739)
                        rotation: Qt.quaternion(0.00504447, 0.00630906, 0.99632, 0.0853336)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.183011, -3.72529e-09, 0)
                            rotation: Qt.quaternion(0.97862, 9.5167e-10, -9.6654e-11, -0.205678)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.171068, 0, -3.72529e-09)
                                rotation: Qt.quaternion(0.981436, 0.00738076, 0.0103458, 0.191368)
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(5.96046e-08, -4.47035e-08, -0.0442739)
                        rotation: Qt.quaternion(0.010842, 0.144464, 0.987825, -0.0566932)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.181332, 1.11759e-08, 3.72529e-09)
                            rotation: Qt.quaternion(0.994302, 7.49327e-09, -4.6833e-10, -0.106596)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.17376, -4.65661e-10, 3.72529e-09)
                                rotation: Qt.quaternion(0.999253, -0.00091317, 0.00258631, -0.0385555)
                                scale: Qt.vector3d(1, 1, 1)
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.022552, -2.68519e-05, 3.07336e-08)
                        rotation: Qt.quaternion(0.997567, 0.0697063, -2.65208e-05, 0.000400824)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0337377, -4.24832e-05, 0)
                            rotation: Qt.quaternion(0.999924, -0.00872581, -0.00871367, 7.47085e-05)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0533551, -4.10005e-05, 0)
                                rotation: Qt.quaternion(0.999877, 0.00870538, 0.000101902, -0.0130762)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0517258, -4.19654e-05, -2.79397e-09)
                                    rotation: Qt.quaternion(0.999876, -0.0130793, -0.000101632, -0.00872396)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0527198, -1.93492e-05, 9.31323e-10)
                                        rotation: Qt.quaternion(0.985749, -0.00362507, 0.0214947, 0.166803)
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(-0.0308998, 0.0104173, 0.0240116)
                                            rotation: Qt.quaternion(0.0706468, 0.635947, -0.167765, 0.749957)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0606395, 0, -5.96046e-08)
                                                rotation: Qt.quaternion(0.821151, 0.184659, 0.539808, -0.0147972)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.0768523, 1.49012e-08, 0)
                                                    rotation: Qt.quaternion(0.972465, -3.83077e-09, 2.87308e-09, -0.23305)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.102463, 5.87897e-09, -2.98023e-08)
                                                        rotation: Qt.quaternion(0.725607, -0.687433, 0.0210202, 0.022109)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(-0.0277409, 0.010079, -0.0254897)
                                            rotation: Qt.quaternion(0.0757648, -0.664131, 0.167434, 0.724676)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0626951, 0, 0)
                                                rotation: Qt.quaternion(0.807842, -0.158834, -0.564071, -0.0631424)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.085738, 1.49012e-08, -4.47035e-08)
                                                    rotation: Qt.quaternion(0.993151, 7.50196e-09, -3.98542e-09, -0.116835)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.0991345, -1.11759e-08, 2.98023e-08)
                                                        rotation: Qt.quaternion(0.704716, 0.696432, -0.0540454, -0.124243)
                                                        Node {
                                                            id: attachment0
                                                            objectName: "attachment0"
                                                            position: Qt.vector3d(0.15, 0.035, 0.05)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_Head
                                            objectName: "Bip01 Head"
                                            position: Qt.vector3d(0.0245225, -1.49012e-08, 0)
                                            rotation: Qt.quaternion(0.99871, 0.000192825, -0.00420679, -0.0505976)
                                            Node {
                                                id: bone05
                                                objectName: "Bone05"
                                                position: Qt.vector3d(0.00946164, 0.0321387, -0.0042009)
                                                rotation: Qt.quaternion(-8.88047e-07, 0.76038, 0.649479, 5.58208e-07)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bone03
                        objectName: "Bone03"
                        position: Qt.vector3d(0.0182706, 0.0115253, -0.0764362)
                        rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                        scale: Qt.vector3d(1, 1, 1)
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
            target: bip01_Spine1
            property: "position"
            keyframeSource: "animations/bip01_Spine1_position_0.qad"
        }
        KeyframeGroup {
            target: bip01_Spine1
            property: "rotation"
            keyframeSource: "animations/bip01_Spine1_rotation_0.qad"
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
