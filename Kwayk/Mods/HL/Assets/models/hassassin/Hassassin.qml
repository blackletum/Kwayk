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
    readonly property alias muzzle: bip01_R_Hand

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_quiver_png_texture
        objectName: "images/quiver.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/quiver.png"
    }
    Texture {
        id: images_chrome_png_texture
        objectName: "images/chrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chrome.png"
    }
    Texture {
        id: images_glockfront_png_texture
        objectName: "images/glockfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glockfront.png"
    }
    Texture {
        id: images_glocktop1_png_texture
        objectName: "images/glocktop1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glocktop1.png"
    }
    Texture {
        id: images_glockback_png_texture
        objectName: "images/glockback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glockback.png"
    }
    Texture {
        id: images_glockside_png_texture
        objectName: "images/glockside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glockside.png"
    }
    Texture {
        id: images_grenade_skin_png_texture
        objectName: "images/grenade_skin.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grenade_skin.png"
    }
    Texture {
        id: images_grenade_side_png_texture
        objectName: "images/grenade_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grenade_side.png"
    }
    Texture {
        id: images_handgrip_png_texture
        objectName: "images/handgrip.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/handgrip.png"
    }
    Texture {
        id: images_handfront_png_texture
        objectName: "images/handfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/handfront.png"
    }
    Texture {
        id: images_Handback_png_texture
        objectName: "images/Handback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Handback.png"
    }
    Texture {
        id: images_ammopack_png_texture
        objectName: "images/ammopack.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammopack.png"
    }
    Texture {
        id: images_front_of_large_pouch_png_texture
        objectName: "images/front of large pouch.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/front of large pouch.png"
    }
    Texture {
        id: images_lgpouch_png_texture
        objectName: "images/lgpouch.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lgpouch.png"
    }
    Texture {
        id: images_lens_chrome_png_texture
        objectName: "images/lens_chrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lens_chrome.png"
    }
    Texture {
        id: images_headback_png_texture
        objectName: "images/headback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/headback.png"
    }
    Texture {
        id: images_chrome_scratch_png_texture
        objectName: "images/chrome_scratch.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chrome_scratch.png"
    }
    Texture {
        id: images_Clone_of_bootside_png_texture
        objectName: "images/Clone of bootside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Clone of bootside.png"
    }
    Texture {
        id: images_chrome_latex_png_texture
        objectName: "images/chrome_latex.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chrome_latex.png"
    }
    Texture {
        id: images_chestfront_png_texture
        objectName: "images/chestfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chestfront.png"
    }
    Texture {
        id: images_back_png_texture
        objectName: "images/back.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/back.png"
    }
    Texture {
        id: images_footbottom_png_texture
        objectName: "images/footbottom.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/footbottom.png"
    }
    Texture {
        id: images_face_png_texture
        objectName: "images/face.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/face.png"
    }
    Skin {
        id: skin
        joints: [
            bip01_Spine,
            bip01_L_Leg1,
            bip01_L_Foot,
            bip01_L_Toe01,
            bip01_L_Toe02,
            bip01_R_Leg1,
            bip01_R_Foot,
            bip01_R_Toe01,
            bip01_R_Toe02,
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_R_Leg,
            bip01_Spine2,
            bip01_L_Arm,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_L_Hand,
            bip01_R_Arm,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_R_Hand,
            bone31,
            bip01_Spine1,
            bip01_Neck,
            bone08,
            bone27,
            bip01_Head,
            bone23,
            bone10,
            bone17,
            bone14,
            bone20,
            sides01
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.157099, 0.987583, -1.3886e-06, -0.412086, 0.987583, -0.157099, 1.55712e-06, 0.0693757, 1.34944e-06, -1.61598e-06, -1, -0.000694479, 0, 0, 0, 1),
            Qt.matrix4x4(-0.012777, -0.999919, 1.56866e-06, 0.225233, 0.999918, -0.012777, -1.40633e-06, 0.00114391, 1.39646e-06, 1.55057e-06, 1, 0.0344587, 0, 0, 0, 1),
            Qt.matrix4x4(-3.30617e-07, -1, 1.55057e-06, 0.027436, 1, -3.02682e-07, -1.42626e-06, 0.000793437, 1.39646e-06, 1.55057e-06, 1, 0.0344587, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.6031e-07, -1.42626e-06, -0.039135, 6.88245e-07, 1, -1.55057e-06, 0.00152477, 1.39646e-06, 1.55057e-06, 1, 0.0344587, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.6031e-07, -1.42626e-06, -0.0506823, 6.88245e-07, 1, -1.55057e-06, 0.00152477, 1.39646e-06, 1.55057e-06, 1, 0.0344587, 0, 0, 0, 1),
            Qt.matrix4x4(-0.012777, -0.999919, 1.56866e-06, 0.225233, 0.999918, -0.012777, -1.40633e-06, 0.00114393, 1.39646e-06, 1.55057e-06, 1, -0.0330697, 0, 0, 0, 1),
            Qt.matrix4x4(-3.30617e-07, -1, 1.55057e-06, 0.027436, 1, -3.02682e-07, -1.42626e-06, 0.000793457, 1.39646e-06, 1.55057e-06, 1, -0.0330697, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.6031e-07, -1.42626e-06, -0.0391349, 6.88245e-07, 1, -1.55057e-06, 0.00152476, 1.39646e-06, 1.55057e-06, 1, -0.0330697, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.6031e-07, -1.42626e-06, -0.0506823, 6.88245e-07, 1, -1.55057e-06, 0.00152476, 1.39646e-06, 1.55057e-06, 1, -0.0330697, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.405384, 1, -2.98023e-07, -2.47359e-06, 0.00371258, -2.44379e-06, 3.73035e-13, -1, -0.000695149, 0, 0, 0, 1),
            Qt.matrix4x4(0.0302181, -0.999543, 1.50676e-06, 0.405311, 0.999543, 0.0302181, -1.47246e-06, -0.00853919, 1.39646e-06, 1.55057e-06, 1, 0.0344587, 0, 0, 0, 1),
            Qt.matrix4x4(0.0302181, -0.999543, 1.50676e-06, 0.405311, 0.999543, 0.0302181, -1.47246e-06, -0.00853917, 1.39646e-06, 1.55057e-06, 1, -0.0330697, 0, 0, 0, 1),
            Qt.matrix4x4(-0.215598, 0.976482, -8.62485e-07, -0.513577, 0.976482, 0.215598, 9.40204e-07, -0.124927, 1.13384e-06, -6.39496e-07, -1, -0.000694993, 0, 0, 0, 1),
            Qt.matrix4x4(0.0631026, -0.284736, -0.956527, 0.159915, -0.97631, -0.216375, 2.00048e-06, 0.125414, -0.206969, 0.933867, -0.291644, -0.590938, 0, 0, 0, 1),
            Qt.matrix4x4(0.0603099, -0.883396, -0.46473, 0.517736, -0.303698, 0.427266, -0.851593, -0.310975, 0.950858, 0.192497, -0.242518, -0.124118, 0, 0, 0, 1),
            Qt.matrix4x4(0.132632, -0.960979, -0.242754, 0.476193, -0.279783, 0.198658, -0.939285, -0.20079, 0.950858, 0.192497, -0.242518, -0.124118, 0, 0, 0, 1),
            Qt.matrix4x4(0.379031, -0.854783, -0.354516, 0.309083, -0.919659, -0.305398, -0.246901, 0.108268, 0.102778, 0.419617, -0.901864, -0.293717, 0, 0, 0, 1),
            Qt.matrix4x4(0.0429889, -0.193962, 0.980067, 0.103931, -0.97631, -0.216376, 1.9595e-06, 0.125414, 0.212062, -0.956849, -0.198669, 0.603263, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0883132, -0.871744, 0.481937, 0.51159, -0.915448, 0.26174, 0.305692, -0.185726, -0.392627, -0.414192, -0.821151, 0.296615, 0, 0, 0, 1),
            Qt.matrix4x4(0.312503, -0.899808, 0.304446, 0.446976, -0.864977, -0.137079, 0.482725, 0.00643731, -0.392627, -0.414192, -0.821151, 0.296615, 0, 0, 0, 1),
            Qt.matrix4x4(0.244151, -0.933014, 0.26434, 0.362831, -0.828174, -0.342426, -0.443702, 0.220788, 0.504497, -0.110589, -0.856302, 0.156819, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.12925e-07, -3.1964e-07, 0.0385336, -2.8312e-07, 1, -1.61598e-06, -0.48683, 3.49442e-07, -1.61598e-06, -1, 6.45832e-07, 0, 0, 0, 1),
            Qt.matrix4x4(0.0791694, 0.996861, -1.50643e-06, -0.49683, 0.996861, -0.0791694, 1.44343e-06, 0.0305331, 1.34944e-06, -1.61598e-06, -1, -0.000694479, 0, 0, 0, 1),
            Qt.matrix4x4(0.105223, 0.994449, -1.51978e-06, -0.620013, 0.994449, -0.105223, 1.1652e-06, 0.0756384, 1.02862e-06, -1.63394e-06, -1, -0.000694373, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -4.0233e-07, -1.04042e-07, 0.0455799, -3.72528e-07, 1, -1.6395e-06, -0.562041, 1.33845e-07, -1.6395e-06, -1, 0.0370002, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -4.0233e-07, -1.04042e-07, 0.0461269, -3.72528e-07, 1, -1.6395e-06, -0.559483, 1.33845e-07, -1.6395e-06, -1, -0.0382168, 0, 0, 0, 1),
            Qt.matrix4x4(0.0697197, 0.997567, -1.56033e-06, -0.653857, 0.997567, -0.0697196, 1.11031e-06, 0.0523718, 1.02862e-06, -1.63394e-06, -1, -0.000694373, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.94881e-07, 1.18117e-09, 0.0231604, -3.65077e-07, 1, -1.63395e-06, -0.66163, 2.86216e-08, -1.63394e-06, -1, 7.53467e-07, 0, 0, 0, 1),
            Qt.matrix4x4(-1, -3.94881e-07, 1.18117e-09, 0.0197555, -3.65077e-07, 1, -1.63395e-06, -0.719254, 2.86216e-08, -1.63394e-06, -1, 7.66737e-07, 0, 0, 0, 1),
            Qt.matrix4x4(1.34944e-06, -1.25835e-06, -1, 0.038974, -3.87429e-07, 1, -1.19925e-06, -0.481493, 1, 3.72531e-07, 1.35575e-06, -2.3805e-07, 0, 0, 0, 1),
            Qt.matrix4x4(1.34944e-06, -1.25835e-06, -1, -0.0450639, -3.87429e-07, 1, -1.19925e-06, -0.470726, 1, 3.72531e-07, 1.35575e-06, -1.95956e-07, 0, 0, 0, 1),
            Qt.matrix4x4(1.34944e-06, -1.25835e-06, -1, 0.0311983, -3.87429e-07, 1, -1.19925e-06, -0.470726, 1, 3.72531e-07, 1.35575e-06, -2.38206e-07, 0, 0, 0, 1),
            Qt.matrix4x4(0.258818, -0.836516, 0.482964, 0.249221, -2.16067e-07, -0.500001, -0.866025, 0.32334, 0.965926, 0.224143, -0.12941, -0.103786, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: quiver_material
        objectName: "quiver"
        colorMap: images_quiver_png_texture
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
        id: clone_of_bootside_material
        objectName: "Clone of bootside"
        colorMap: images_Clone_of_bootside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: glockfront_material
        objectName: "glockfront"
        colorMap: images_glockfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: headback_material
        objectName: "headback"
        colorMap: images_headback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: glocktop1_material
        objectName: "glocktop1"
        colorMap: images_glocktop1_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chrome_latex_material
        objectName: "chrome_latex"
        colorMap: images_chrome_latex_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: glockback_material
        objectName: "glockback"
        colorMap: images_glockback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: lens_chrome_material
        objectName: "lens_chrome"
        colorMap: images_lens_chrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: glockside_material
        objectName: "glockside"
        colorMap: images_glockside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: front_of_large_pouch_material
        objectName: "front of large pouch"
        colorMap: images_front_of_large_pouch_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chestfront_material
        objectName: "chestfront"
        colorMap: images_chestfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: grenade_skin_material
        objectName: "grenade_skin"
        colorMap: images_grenade_skin_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: chrome_scratch_material
        objectName: "chrome_scratch"
        colorMap: images_chrome_scratch_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        chrome: true
        skin: skin
    }
    StudioMaterial {
        id: grenade_side_material
        objectName: "grenade_side"
        colorMap: images_grenade_side_png_texture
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
        id: handgrip_material
        objectName: "handgrip"
        colorMap: images_handgrip_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: lgpouch_material
        objectName: "lgpouch"
        colorMap: images_lgpouch_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: handfront_material
        objectName: "handfront"
        colorMap: images_handfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: footbottom_material
        objectName: "footbottom"
        colorMap: images_footbottom_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: handback_material
        objectName: "Handback"
        colorMap: images_Handback_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: ammopack_material
        objectName: "ammopack"
        colorMap: images_ammopack_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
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

    // Nodes:
    Node {
        id: hassassin
        objectName: "hassassin"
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
                    quiver_material,
                    clone_of_bootside_material,
                    chrome_latex_material,
                    chestfront_material,
                    back_material,
                    footbottom_material,
                    face_material,
                    chrome_scratch_material,
                    headback_material,
                    lens_chrome_material,
                    lgpouch_material,
                    front_of_large_pouch_material,
                    ammopack_material,
                    handback_material,
                    handfront_material,
                    handgrip_material,
                    grenade_side_material,
                    grenade_skin_material
                ]
            }
            Model {
                id: weapons_0
                castsShadows: modelGroup.castsShadows
                objectName: "weapons_0"
                source: "meshes/weapons_0_mesh.mesh"
                skin: skin
                materials: [
                    glockside_material,
                    glockback_material,
                    glocktop1_material,
                    glockfront_material,
                    chrome_material
                ]
            }
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(-0.000704556, 0.383157, 0.0102427)
                rotation: Qt.quaternion(-0.482286, 0.517121, -0.517108, -0.482272)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(-0.00417981, 0, -0.000781268)
                    rotation: Qt.quaternion(0.5, -0.5, -0.5, -0.5)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-5.96046e-08, 5.96046e-08, 0.0337642)
                        rotation: Qt.quaternion(-0.0491641, 0.269998, 0.961604, -0.00117452)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.180237, 0, 0)
                            rotation: Qt.quaternion(0.961611, -4.84251e-10, 4.72145e-09, -0.274417)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.207693, -3.72529e-09, 0)
                                rotation: Qt.quaternion(0.998026, 0.0106576, -0.0480147, 0.0390578)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.0173589, 0.028381, 7.45058e-09)
                                    rotation: Qt.quaternion(0.707107, 8.97073e-13, 3.32467e-12, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_L_Toe01
                                        objectName: "Bip01 L Toe01"
                                        position: Qt.vector3d(0.0115474, 1.81899e-12, 0)
                                        rotation: Qt.quaternion(1, 7.11042e-13, -9.09495e-13, 0)
                                        Node {
                                            id: bip01_L_Toe02
                                            objectName: "Bip01 L Toe02"
                                            position: Qt.vector3d(0.0115474, 1.81899e-12, 0)
                                            rotation: Qt.quaternion(1, 7.11042e-13, -9.09495e-13, 0)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(5.96046e-08, -2.98023e-08, -0.0337642)
                        rotation: Qt.quaternion(0.0808529, 0.0788189, 0.993483, 0.0155348)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.180237, -1.86265e-09, 0)
                            rotation: Qt.quaternion(0.968671, -1.44217e-09, -1.38208e-09, -0.248348)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.207693, 1.49012e-08, 7.45058e-09)
                                rotation: Qt.quaternion(0.975383, -0.00215419, 0.0823235, 0.204562)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_R_Toe0
                                    objectName: "Bip01 R Toe0"
                                    position: Qt.vector3d(0.0173589, 0.028381, 7.45058e-09)
                                    rotation: Qt.quaternion(0.707107, -9.84919e-13, 1.79116e-12, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Toe01
                                        objectName: "Bip01 R Toe01"
                                        position: Qt.vector3d(0.0115474, 0, 0)
                                        rotation: Qt.quaternion(1, -9.4702e-14, 1.81899e-12, -7.27596e-12)
                                        Node {
                                            id: bip01_R_Toe02
                                            objectName: "Bip01 R Toe02"
                                            position: Qt.vector3d(0.0115474, 0, -7.45058e-09)
                                            rotation: Qt.quaternion(1, -9.4702e-14, 1.81899e-12, -7.27596e-12)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0124842, -6.35423e-05, 2.00234e-08)
                        rotation: Qt.quaternion(0.996166, -1.94859e-06, -6.73053e-07, 0.0874849)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0808192, -2.44901e-05, 5.82077e-11)
                            rotation: Qt.quaternion(0.999848, -4.54817e-13, 0, 0.0174384)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0308357, -7.49379e-05, -5.82077e-11)
                                rotation: Qt.quaternion(0.988376, 7.60156e-08, 4.94188e-07, -0.15203)
                                Node {
                                    id: bip01_Neck
                                    objectName: "Bip01 Neck"
                                    position: Qt.vector3d(0.0984172, -2.38419e-05, 0)
                                    rotation: Qt.quaternion(0.988372, 7.60283e-08, -4.94186e-07, 0.152055)
                                    Node {
                                        id: bip01_Head
                                        objectName: "Bip01 Head"
                                        position: Qt.vector3d(0.0315628, 0, 0)
                                        rotation: Qt.quaternion(0.999959, 4.54766e-13, -1.13692e-13, -0.00911354)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bone10
                                            objectName: "Bone10"
                                            position: Qt.vector3d(0.0650243, 0.0219328, -0.00069512)
                                            rotation: Qt.quaternion(0.682012, 3.65671e-07, 3.41007e-07, -0.731341)
                                            scale: Qt.vector3d(1, 1, 1)
                                        }
                                        Node {
                                            id: bone22
                                            objectName: "Bone22"
                                            position: Qt.vector3d(0.0125048, 0.0223802, -0.00069511)
                                            rotation: Qt.quaternion(0.682012, 3.65671e-07, 3.41007e-07, -0.731341)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bone23
                                                objectName: "Bone23"
                                            }
                                        }
                                    }
                                    Node {
                                        id: bip01_L_Arm
                                        objectName: "Bip01 L Arm"
                                        position: Qt.vector3d(0, 2.50787e-05, 0.0186851)
                                        rotation: Qt.quaternion(0.118047, 0.625578, -0.0965193, 0.765115)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bip01_L_Arm1
                                            objectName: "Bip01 L Arm1"
                                            position: Qt.vector3d(0.0365245, 0, 0)
                                            rotation: Qt.quaternion(0.890747, 0.0376438, 0.451957, 0.0297786)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm2
                                                objectName: "Bip01 L Arm2"
                                                position: Qt.vector3d(0.104976, -1.86265e-09, 0)
                                                rotation: Qt.quaternion(0.769275, 5.75058e-09, 1.16525e-08, -0.638917)
                                                Node {
                                                    id: bip01_L_Hand
                                                    objectName: "Bip01 L Hand"
                                                    position: Qt.vector3d(0.104976, 0, 0)
                                                    rotation: Qt.quaternion(0.706143, -0.705436, 0.043159, 0.0431179)
                                                    scale: Qt.vector3d(1, 1, 1)
                                                }
                                            }
                                        }
                                    }
                                    Node {
                                        id: bip01_R_Arm
                                        objectName: "Bip01 R Arm"
                                        position: Qt.vector3d(0, 2.51681e-05, -0.0186851)
                                        rotation: Qt.quaternion(0.11805, -0.625579, 0.0965196, 0.765114)
                                        scale: Qt.vector3d(1, 1, 1)
                                        Node {
                                            id: bip01_R_Arm1
                                            objectName: "Bip01 R Arm1"
                                            position: Qt.vector3d(0.0365245, 0, 0)
                                            rotation: Qt.quaternion(0.837669, -0.0436194, -0.54134, 0.0579605)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_R_Arm2
                                                objectName: "Bip01 R Arm2"
                                                position: Qt.vector3d(0.104976, -1.11759e-08, 1.49012e-08)
                                                rotation: Qt.quaternion(0.987055, 7.07652e-10, -2.46204e-09, -0.160379)
                                                Node {
                                                    id: bip01_R_Hand
                                                    objectName: "Bip01 R Hand"
                                                    position: Qt.vector3d(0.104976, 7.45058e-09, -1.49012e-08)
                                                    rotation: Qt.quaternion(0.70572, 0.705053, -0.0493199, 0.0492764)
                                                    Node {
                                                        id: sides01
                                                        objectName: "sides01"
                                                        position: Qt.vector3d(0.0431542, -0.00841051, 0.00613324)
                                                        rotation: Qt.quaternion(0.880361, 0.458948, 0.0519602, -0.107847)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                Node {
                                    id: bone07
                                    objectName: "Bone07"
                                    position: Qt.vector3d(0.0239141, 0.0305638, -0.0376946)
                                    rotation: Qt.quaternion(0.779614, 7.02937e-07, 7.6678e-08, -0.62626)
                                    Node {
                                        id: bone08
                                        objectName: "Bone08"
                                    }
                                }
                                Node {
                                    id: bone25
                                    objectName: "Bone25"
                                    position: Qt.vector3d(0.0219054, 0.0295364, 0.0367218)
                                    rotation: Qt.quaternion(0.779614, 7.02937e-07, 7.6678e-08, -0.62626)
                                    Node {
                                        id: bone26
                                        objectName: "Bone26"
                                        Node {
                                            id: bone27
                                            objectName: "Bone27"
                                            position: Qt.vector3d(-0.0107446, 0.00329274, 0.00080055)
                                            rotation: Qt.quaternion(1, 0, 4.54747e-13, 0)
                                        }
                                    }
                                }
                            }
                        }
                        Node {
                            id: bone29
                            objectName: "Bone29"
                            position: Qt.vector3d(0.0555444, 0.0206831, -0.0006951)
                            rotation: Qt.quaternion(0.649192, 3.80312e-07, 3.24597e-07, -0.760625)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bone30
                                objectName: "Bone30"
                                Node {
                                    id: bone31
                                    objectName: "Bone31"
                                    position: Qt.vector3d(-0.0131573, 0.0173564, 0)
                                    rotation: Qt.quaternion(1, 5.68434e-14, 4.54747e-13, 0)
                                }
                            }
                        }
                        Node {
                            id: bone19
                            objectName: "Bone19"
                            position: Qt.vector3d(0.0587019, -0.00551442, -0.0253134)
                            rotation: Qt.quaternion(-0.459048, 0.537843, 0.459048, 0.537843)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bone20
                                objectName: "Bone20"
                            }
                        }
                        Node {
                            id: bone16
                            objectName: "Bone16"
                            position: Qt.vector3d(0.0669718, -0.00682995, -0.027706)
                            rotation: Qt.quaternion(-0.459048, 0.537843, 0.459048, 0.537843)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bone17
                                objectName: "Bone17"
                                position: Qt.vector3d(-0.0119627, -0.00358877, 0)
                                rotation: Qt.quaternion(1, -1.86265e-09, -4.54747e-13, 0)
                            }
                        }
                        Node {
                            id: bone13
                            objectName: "Bone13"
                            position: Qt.vector3d(0.0610648, -0.00589033, 0.0345)
                            rotation: Qt.quaternion(-0.459048, 0.537843, 0.459048, 0.537843)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bone14
                                objectName: "Bone14"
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
        endFrame: 6000
        currentFrame: 0
        KeyframeGroup {
            target: sides01
            property: "position"
            keyframeSource: "animations/sides01_position_0.qad"
        }
        KeyframeGroup {
            target: sides01
            property: "rotation"
            keyframeSource: "animations/sides01_rotation_0.qad"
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
            target: bone17
            property: "position"
            keyframeSource: "animations/bone17_position_0.qad"
        }
        KeyframeGroup {
            target: bone17
            property: "rotation"
            keyframeSource: "animations/bone17_rotation_0.qad"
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
            target: bone30
            property: "position"
            keyframeSource: "animations/bone30_position_0.qad"
        }
        KeyframeGroup {
            target: bone30
            property: "rotation"
            keyframeSource: "animations/bone30_rotation_0.qad"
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
