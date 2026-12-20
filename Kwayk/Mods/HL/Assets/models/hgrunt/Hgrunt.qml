import QtQuick
import QtQuick3D

import Kwayk.Core
import Kwayk.Mods.HL

import QtQuick.Timeline

Node {
    id: root
    objectName: "Root"

    readonly property alias head: bip01_Head
    readonly property alias muzzle: attachment0
    readonly property alias skin: skin

    LightPoint {
        id: lightPoint
        visible: root.visible
    }

    // Resources
    Texture {
        id: images_face2_png_texture
        objectName: "images/face2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/face2.png"
    }
    Texture {
        id: images_handfront_png_texture
        objectName: "images/handfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/handfront.png"
    }
    Texture {
        id: images_filterfront_png_texture
        objectName: "images/filterfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/filterfront.png"
    }
    Texture {
        id: images_filterside_png_texture
        objectName: "images/filterside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/filterside.png"
    }
    Texture {
        id: images_helmet_png_texture
        objectName: "images/helmet.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/helmet.png"
    }
    Texture {
        id: images_MP5sideview_png_texture
        objectName: "images/MP5sideview.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/MP5sideview.png"
    }
    Texture {
        id: images_face_png_texture
        objectName: "images/face.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/face.png"
    }
    Texture {
        id: images_headside_png_texture
        objectName: "images/headside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/headside.png"
    }
    Texture {
        id: images_cigar_png_texture
        objectName: "images/cigar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cigar.png"
    }
    Texture {
        id: images_M203_png_texture
        objectName: "images/M203.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/M203.png"
    }
    Texture {
        id: images_hatright_png_texture
        objectName: "images/hatright.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/hatright.png"
    }
    Texture {
        id: images_headmap_png_texture
        objectName: "images/headmap.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/headmap.png"
    }
    Texture {
        id: images_hatleft_png_texture
        objectName: "images/hatleft.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/hatleft.png"
    }
    Texture {
        id: images_hatfront_png_texture
        objectName: "images/hatfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/hatfront.png"
    }
    Texture {
        id: images_hattop_png_texture
        objectName: "images/hattop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/hattop.png"
    }
    Texture {
        id: images_shotgunheadside_png_texture
        objectName: "images/shotgunheadside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shotgunheadside.png"
    }
    Texture {
        id: images_goggle_chrome_png_texture
        objectName: "images/goggle_chrome.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/goggle_chrome.png"
    }
    Texture {
        id: images_shotgunheadgoggletrim_png_texture
        objectName: "images/shotgunheadgoggletrim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shotgunheadgoggletrim.png"
    }
    Texture {
        id: images_bootfront_png_texture
        objectName: "images/bootfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bootfront.png"
    }
    Texture {
        id: images_bodyarmorfnt_png_texture
        objectName: "images/bodyarmorfnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bodyarmorfnt.png"
    }
    Texture {
        id: images_armortop_png_texture
        objectName: "images/armortop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/armortop.png"
    }
    Texture {
        id: images_pantfront_png_texture
        objectName: "images/pantfront.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pantfront.png"
    }
    Texture {
        id: images_shottop_png_texture
        objectName: "images/shottop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shottop.png"
    }
    Texture {
        id: images_pack_png_texture
        objectName: "images/pack.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pack.png"
    }
    Texture {
        id: images_newarm_png_texture
        objectName: "images/newarm.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/newarm.png"
    }
    Texture {
        id: images_shothole_png_texture
        objectName: "images/shothole.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shothole.png"
    }
    Texture {
        id: images_shotside_png_texture
        objectName: "images/shotside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shotside.png"
    }
    Texture {
        id: images_bootside_png_texture
        objectName: "images/bootside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bootside.png"
    }
    Texture {
        id: images_Handback_png_texture
        objectName: "images/Handback.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/Handback.png"
    }
    Texture {
        id: images_handgrip_png_texture
        objectName: "images/handgrip.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/handgrip.png"
    }
    Texture {
        id: images_shotdark_png_texture
        objectName: "images/shotdark.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/shotdark.png"
    }
    StudioMaterial {
        id: shotdark_material
        objectName: "shotdark"
        colorMap: images_shotdark_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bodyarmorfnt_material
        objectName: "bodyarmorfnt"
        colorMap: images_bodyarmorfnt_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shotgunheadside_material
        objectName: "shotgunheadside"
        colorMap: images_shotgunheadside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shotside_material
        objectName: "shotside"
        colorMap: images_shotside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin
        joints: [
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Spine3,
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Toe0,
            bip01_L_Toe02,
            bip01_R_Toe0,
            bip01_R_Toe02,
            bip01_L_Hand,
            bip01_R_Hand,
            bip01_Head,
            line01,
            shotgun
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.422686, 1, -0.000796298, 1.52641e-06, 0.00276581, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.482084, 1, -0.000796298, 1.52641e-06, 0.00281311, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.541482, 1, -0.000796298, 1.52641e-06, 0.00285286, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-1.23794e-06, -0.283333, -0.959022, 0.149853, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -3.20091e-07, 0.959022, -0.283333, -0.624443, 0, 0, 0, 1),
            Qt.matrix4x4(1.18288e-06, -0.283331, 0.959022, 0.14377, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -5.06549e-07, -0.959022, -0.283331, 0.626241, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.591397, 1, -0.000796298, 1.52641e-06, 0.00289261, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.408846, 1, -2.98023e-07, -2.47359e-06, 0.00238208, -2.44379e-06, 3.73035e-13, -1, 0.00317113, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-6.9062e-07, -0.859589, -0.510986, 0.469423, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -1.0761e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.842454, -0.500801, 0.368982, -0.980067, -0.170774, -0.101516, 0.072366, -1.06543e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(5.23517e-07, -0.859588, 0.510988, 0.466182, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -1.17547e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.842453, 0.500802, 0.365806, -0.980066, -0.170774, 0.101519, 0.071722, -1.17719e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696379, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765366, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696378, 7.07803e-07, 1, -1.47377e-06, 0.000765365, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(0.186691, -0.966407, -0.176646, 0.398303, -0.0691558, -0.192289, 0.978899, 0.298199, -0.979982, -0.170535, -0.102731, 0.0719959, 0, 0, 0, 1),
            Qt.matrix4x4(0.1919, -0.946001, 0.26126, 0.369163, -0.0526371, -0.275746, -0.959788, 0.33785, 0.980002, 0.170431, -0.10271, -0.0713027, 0, 0, 0, 1),
            Qt.matrix4x4(-1.67219e-06, 1, -1.00319e-06, -0.661087, 1, 1.70199e-06, 1.52561e-06, 0.00238081, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-0.159127, 0.952626, -0.259194, -0.226009, 0.987258, 0.153545, -0.0417768, -0.0885183, 3.39001e-07, -0.262539, -0.964921, 0.338674, 0, 0, 0, 1),
            Qt.matrix4x4(0.159393, -0.952168, 0.260711, 0.224996, 0.983468, 0.176138, 0.0420204, -0.127493, -0.0859315, 0.249703, 0.964502, -0.318803, 0, 0, 0, 1)
        ]
    }
    Skin {
        id: skin73
        joints: [
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Spine3,
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Toe0,
            bip01_L_Toe02,
            bip01_R_Toe0,
            bip01_R_Toe02,
            bip01_L_Hand,
            bip01_R_Hand,
            bip01_Head,
            line01,
            shotgun
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.422686, 1, -0.000796298, 1.52641e-06, 0.00276581, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.482084, 1, -0.000796298, 1.52641e-06, 0.00281311, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.541482, 1, -0.000796298, 1.52641e-06, 0.00285286, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-1.23794e-06, -0.283333, -0.959022, 0.149853, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -3.20091e-07, 0.959022, -0.283333, -0.624443, 0, 0, 0, 1),
            Qt.matrix4x4(1.18288e-06, -0.283331, 0.959022, 0.14377, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -5.06549e-07, -0.959022, -0.283331, 0.626241, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.591397, 1, -0.000796298, 1.52641e-06, 0.00289261, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.408846, 1, -2.98023e-07, -2.47359e-06, 0.00238208, -2.44379e-06, 3.73035e-13, -1, 0.00317113, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-6.9062e-07, -0.859589, -0.510986, 0.469423, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -1.0761e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.842454, -0.500801, 0.368982, -0.980067, -0.170774, -0.101516, 0.072366, -1.06543e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(5.23517e-07, -0.859588, 0.510988, 0.466182, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -1.17547e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.842453, 0.500802, 0.365806, -0.980066, -0.170774, 0.101519, 0.071722, -1.17719e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696379, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765366, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696378, 7.07803e-07, 1, -1.47377e-06, 0.000765365, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(0.186691, -0.966407, -0.176646, 0.398303, -0.0691558, -0.192289, 0.978899, 0.298199, -0.979982, -0.170535, -0.102731, 0.0719959, 0, 0, 0, 1),
            Qt.matrix4x4(0.1919, -0.946001, 0.26126, 0.369163, -0.0526371, -0.275746, -0.959788, 0.33785, 0.980002, 0.170431, -0.10271, -0.0713027, 0, 0, 0, 1),
            Qt.matrix4x4(-1.67219e-06, 1, -1.00319e-06, -0.661087, 1, 1.70199e-06, 1.52561e-06, 0.00238081, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-0.159127, 0.952626, -0.259194, -0.226009, 0.987258, 0.153545, -0.0417768, -0.0885183, 3.39001e-07, -0.262539, -0.964921, 0.338674, 0, 0, 0, 1),
            Qt.matrix4x4(0.159393, -0.952168, 0.260711, 0.224996, 0.983468, 0.176138, 0.0420204, -0.127493, -0.0859315, 0.249703, 0.964502, -0.318803, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: headmap_material
        objectName: "headmap"
        colorMap: images_headmap_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shottop_material
        objectName: "shottop"
        colorMap: images_shottop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: cigar_material
        objectName: "cigar"
        colorMap: images_cigar_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin84
        joints: [
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Spine3,
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Toe0,
            bip01_L_Toe02,
            bip01_R_Toe0,
            bip01_R_Toe02,
            bip01_L_Hand,
            bip01_R_Hand,
            bip01_Head,
            line01,
            shotgun
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.422686, 1, -0.000796298, 1.52641e-06, 0.00276581, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.482084, 1, -0.000796298, 1.52641e-06, 0.00281311, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.541482, 1, -0.000796298, 1.52641e-06, 0.00285286, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-1.23794e-06, -0.283333, -0.959022, 0.149853, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -3.20091e-07, 0.959022, -0.283333, -0.624443, 0, 0, 0, 1),
            Qt.matrix4x4(1.18288e-06, -0.283331, 0.959022, 0.14377, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -5.06549e-07, -0.959022, -0.283331, 0.626241, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.591397, 1, -0.000796298, 1.52641e-06, 0.00289261, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.408846, 1, -2.98023e-07, -2.47359e-06, 0.00238208, -2.44379e-06, 3.73035e-13, -1, 0.00317113, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-6.9062e-07, -0.859589, -0.510986, 0.469423, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -1.0761e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.842454, -0.500801, 0.368982, -0.980067, -0.170774, -0.101516, 0.072366, -1.06543e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(5.23517e-07, -0.859588, 0.510988, 0.466182, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -1.17547e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.842453, 0.500802, 0.365806, -0.980066, -0.170774, 0.101519, 0.071722, -1.17719e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696379, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765366, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696378, 7.07803e-07, 1, -1.47377e-06, 0.000765365, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(0.186691, -0.966407, -0.176646, 0.398303, -0.0691558, -0.192289, 0.978899, 0.298199, -0.979982, -0.170535, -0.102731, 0.0719959, 0, 0, 0, 1),
            Qt.matrix4x4(0.1919, -0.946001, 0.26126, 0.369163, -0.0526371, -0.275746, -0.959788, 0.33785, 0.980002, 0.170431, -0.10271, -0.0713027, 0, 0, 0, 1),
            Qt.matrix4x4(-1.67219e-06, 1, -1.00319e-06, -0.661087, 1, 1.70199e-06, 1.52561e-06, 0.00238081, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-0.159127, 0.952626, -0.259194, -0.226009, 0.987258, 0.153545, -0.0417768, -0.0885183, 3.39001e-07, -0.262539, -0.964921, 0.338674, 0, 0, 0, 1),
            Qt.matrix4x4(0.159393, -0.952168, 0.260711, 0.224996, 0.983468, 0.176138, 0.0420204, -0.127493, -0.0859315, 0.249703, 0.964502, -0.318803, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: m203_material
        objectName: "M203"
        colorMap: images_M203_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin66
        joints: [
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Spine3,
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Toe0,
            bip01_L_Toe02,
            bip01_R_Toe0,
            bip01_R_Toe02,
            bip01_L_Hand,
            bip01_R_Hand,
            bip01_Head,
            line01,
            shotgun
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.422686, 1, -0.000796298, 1.52641e-06, 0.00276581, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.482084, 1, -0.000796298, 1.52641e-06, 0.00281311, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.541482, 1, -0.000796298, 1.52641e-06, 0.00285286, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-1.23794e-06, -0.283333, -0.959022, 0.149853, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -3.20091e-07, 0.959022, -0.283333, -0.624443, 0, 0, 0, 1),
            Qt.matrix4x4(1.18288e-06, -0.283331, 0.959022, 0.14377, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -5.06549e-07, -0.959022, -0.283331, 0.626241, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.591397, 1, -0.000796298, 1.52641e-06, 0.00289261, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.408846, 1, -2.98023e-07, -2.47359e-06, 0.00238208, -2.44379e-06, 3.73035e-13, -1, 0.00317113, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-6.9062e-07, -0.859589, -0.510986, 0.469423, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -1.0761e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.842454, -0.500801, 0.368982, -0.980067, -0.170774, -0.101516, 0.072366, -1.06543e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(5.23517e-07, -0.859588, 0.510988, 0.466182, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -1.17547e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.842453, 0.500802, 0.365806, -0.980066, -0.170774, 0.101519, 0.071722, -1.17719e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696379, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765366, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696378, 7.07803e-07, 1, -1.47377e-06, 0.000765365, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(0.186691, -0.966407, -0.176646, 0.398303, -0.0691558, -0.192289, 0.978899, 0.298199, -0.979982, -0.170535, -0.102731, 0.0719959, 0, 0, 0, 1),
            Qt.matrix4x4(0.1919, -0.946001, 0.26126, 0.369163, -0.0526371, -0.275746, -0.959788, 0.33785, 0.980002, 0.170431, -0.10271, -0.0713027, 0, 0, 0, 1),
            Qt.matrix4x4(-1.67219e-06, 1, -1.00319e-06, -0.661087, 1, 1.70199e-06, 1.52561e-06, 0.00238081, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-0.159127, 0.952626, -0.259194, -0.226009, 0.987258, 0.153545, -0.0417768, -0.0885183, 3.39001e-07, -0.262539, -0.964921, 0.338674, 0, 0, 0, 1),
            Qt.matrix4x4(0.159393, -0.952168, 0.260711, 0.224996, 0.983468, 0.176138, 0.0420204, -0.127493, -0.0859315, 0.249703, 0.964502, -0.318803, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: mp5sideview_material
        objectName: "MP5sideview"
        colorMap: images_MP5sideview_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shothole_material
        objectName: "shothole"
        colorMap: images_shothole_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: helmet_material
        objectName: "helmet"
        colorMap: images_helmet_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: armortop_material
        objectName: "armortop"
        colorMap: images_armortop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: pantfront_material
        objectName: "pantfront"
        colorMap: images_pantfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: pack_material
        objectName: "pack"
        colorMap: images_pack_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: newarm_material
        objectName: "newarm"
        colorMap: images_newarm_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bootfront_material
        objectName: "bootfront"
        colorMap: images_bootfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: bootside_material
        objectName: "bootside"
        colorMap: images_bootside_png_texture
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
        id: handback_material
        objectName: "Handback"
        colorMap: images_Handback_png_texture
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
    Skin {
        id: skin24
        joints: [
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Spine3,
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Toe0,
            bip01_L_Toe02,
            bip01_R_Toe0,
            bip01_R_Toe02,
            bip01_L_Hand,
            bip01_R_Hand,
            bip01_Head,
            line01,
            shotgun
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.422686, 1, -0.000796298, 1.52641e-06, 0.00276581, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.482084, 1, -0.000796298, 1.52641e-06, 0.00281311, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.541482, 1, -0.000796298, 1.52641e-06, 0.00285286, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-1.23794e-06, -0.283333, -0.959022, 0.149853, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -3.20091e-07, 0.959022, -0.283333, -0.624443, 0, 0, 0, 1),
            Qt.matrix4x4(1.18288e-06, -0.283331, 0.959022, 0.14377, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -5.06549e-07, -0.959022, -0.283331, 0.626241, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.591397, 1, -0.000796298, 1.52641e-06, 0.00289261, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.408846, 1, -2.98023e-07, -2.47359e-06, 0.00238208, -2.44379e-06, 3.73035e-13, -1, 0.00317113, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-6.9062e-07, -0.859589, -0.510986, 0.469423, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -1.0761e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.842454, -0.500801, 0.368982, -0.980067, -0.170774, -0.101516, 0.072366, -1.06543e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(5.23517e-07, -0.859588, 0.510988, 0.466182, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -1.17547e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.842453, 0.500802, 0.365806, -0.980066, -0.170774, 0.101519, 0.071722, -1.17719e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696379, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765366, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696378, 7.07803e-07, 1, -1.47377e-06, 0.000765365, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(0.186691, -0.966407, -0.176646, 0.398303, -0.0691558, -0.192289, 0.978899, 0.298199, -0.979982, -0.170535, -0.102731, 0.0719959, 0, 0, 0, 1),
            Qt.matrix4x4(0.1919, -0.946001, 0.26126, 0.369163, -0.0526371, -0.275746, -0.959788, 0.33785, 0.980002, 0.170431, -0.10271, -0.0713027, 0, 0, 0, 1),
            Qt.matrix4x4(-1.67219e-06, 1, -1.00319e-06, -0.661087, 1, 1.70199e-06, 1.52561e-06, 0.00238081, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-0.159127, 0.952626, -0.259194, -0.226009, 0.987258, 0.153545, -0.0417768, -0.0885183, 3.39001e-07, -0.262539, -0.964921, 0.338674, 0, 0, 0, 1),
            Qt.matrix4x4(0.159393, -0.952168, 0.260711, 0.224996, 0.983468, 0.176138, 0.0420204, -0.127493, -0.0859315, 0.249703, 0.964502, -0.318803, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: filterfront_material
        objectName: "filterfront"
        colorMap: images_filterfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: filterside_material
        objectName: "filterside"
        colorMap: images_filterside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: shotgunheadgoggletrim_material
        objectName: "shotgunheadgoggletrim"
        colorMap: images_shotgunheadgoggletrim_png_texture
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
    Skin {
        id: skin35
        joints: [
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Spine3,
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Toe0,
            bip01_L_Toe02,
            bip01_R_Toe0,
            bip01_R_Toe02,
            bip01_L_Hand,
            bip01_R_Hand,
            bip01_Head,
            line01,
            shotgun
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.422686, 1, -0.000796298, 1.52641e-06, 0.00276581, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.482084, 1, -0.000796298, 1.52641e-06, 0.00281311, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.541482, 1, -0.000796298, 1.52641e-06, 0.00285286, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-1.23794e-06, -0.283333, -0.959022, 0.149853, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -3.20091e-07, 0.959022, -0.283333, -0.624443, 0, 0, 0, 1),
            Qt.matrix4x4(1.18288e-06, -0.283331, 0.959022, 0.14377, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -5.06549e-07, -0.959022, -0.283331, 0.626241, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.591397, 1, -0.000796298, 1.52641e-06, 0.00289261, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.408846, 1, -2.98023e-07, -2.47359e-06, 0.00238208, -2.44379e-06, 3.73035e-13, -1, 0.00317113, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-6.9062e-07, -0.859589, -0.510986, 0.469423, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -1.0761e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.842454, -0.500801, 0.368982, -0.980067, -0.170774, -0.101516, 0.072366, -1.06543e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(5.23517e-07, -0.859588, 0.510988, 0.466182, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -1.17547e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.842453, 0.500802, 0.365806, -0.980066, -0.170774, 0.101519, 0.071722, -1.17719e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696379, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765366, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696378, 7.07803e-07, 1, -1.47377e-06, 0.000765365, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(0.186691, -0.966407, -0.176646, 0.398303, -0.0691558, -0.192289, 0.978899, 0.298199, -0.979982, -0.170535, -0.102731, 0.0719959, 0, 0, 0, 1),
            Qt.matrix4x4(0.1919, -0.946001, 0.26126, 0.369163, -0.0526371, -0.275746, -0.959788, 0.33785, 0.980002, 0.170431, -0.10271, -0.0713027, 0, 0, 0, 1),
            Qt.matrix4x4(-1.67219e-06, 1, -1.00319e-06, -0.661087, 1, 1.70199e-06, 1.52561e-06, 0.00238081, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-0.159127, 0.952626, -0.259194, -0.226009, 0.987258, 0.153545, -0.0417768, -0.0885183, 3.39001e-07, -0.262539, -0.964921, 0.338674, 0, 0, 0, 1),
            Qt.matrix4x4(0.159393, -0.952168, 0.260711, 0.224996, 0.983468, 0.176138, 0.0420204, -0.127493, -0.0859315, 0.249703, 0.964502, -0.318803, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: headside_material
        objectName: "headside"
        colorMap: images_headside_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: face2_material
        objectName: "face2"
        colorMap: images_face2_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hatright_material
        objectName: "hatright"
        colorMap: images_hatright_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hatleft_material
        objectName: "hatleft"
        colorMap: images_hatleft_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hatfront_material
        objectName: "hatfront"
        colorMap: images_hatfront_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    StudioMaterial {
        id: hattop_material
        objectName: "hattop"
        colorMap: images_hattop_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
    }
    Skin {
        id: skin50
        joints: [
            bip01_Spine,
            bip01_Spine1,
            bip01_Spine2,
            bip01_L_Arm,
            bip01_R_Arm,
            bip01_Spine3,
            bip01_Pelvis,
            bip01_L_Leg,
            bip01_L_Leg1,
            bip01_R_Leg,
            bip01_R_Leg1,
            bip01_L_Arm1,
            bip01_L_Arm2,
            bip01_R_Arm1,
            bip01_R_Arm2,
            bip01_L_Toe0,
            bip01_L_Toe02,
            bip01_R_Toe0,
            bip01_R_Toe02,
            bip01_L_Hand,
            bip01_R_Hand,
            bip01_Head,
            line01,
            shotgun
        ]
        inverseBindPoses: [
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.422686, 1, -0.000796298, 1.52641e-06, 0.00276581, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.482084, 1, -0.000796298, 1.52641e-06, 0.00281311, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.541482, 1, -0.000796298, 1.52641e-06, 0.00285286, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-1.23794e-06, -0.283333, -0.959022, 0.149853, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -3.20091e-07, 0.959022, -0.283333, -0.624443, 0, 0, 0, 1),
            Qt.matrix4x4(1.18288e-06, -0.283331, 0.959022, 0.14377, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -5.06549e-07, -0.959022, -0.283331, 0.626241, 0, 0, 0, 1),
            Qt.matrix4x4(0.000796328, 1, -1.00197e-06, -0.591397, 1, -0.000796298, 1.52641e-06, 0.00289261, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(3.27826e-07, 1, -8.10907e-13, -0.408846, 1, -2.98023e-07, -2.47359e-06, 0.00238208, -2.44379e-06, 3.73035e-13, -1, 0.00317113, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(0.0998331, -0.995004, 1.33456e-06, 0.407042, 0.995004, 0.0998331, -1.46124e-06, -0.0384464, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-0.0998337, -0.995004, 1.59826e-06, 0.25276, 0.995004, -0.0998337, -1.16697e-06, 0.0120086, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(-6.9062e-07, -0.859589, -0.510986, 0.469423, -1, 1.39336e-08, 1.30773e-06, -0.00238195, -1.0761e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(0.198669, -0.842454, -0.500801, 0.368982, -0.980067, -0.170774, -0.101516, 0.072366, -1.06543e-06, 0.510986, -0.859589, -0.416346, 0, 0, 0, 1),
            Qt.matrix4x4(5.23517e-07, -0.859588, 0.510988, 0.466182, -1, 1.20822e-07, 1.30769e-06, -0.00238202, -1.17547e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(0.19867, -0.842453, 0.500802, 0.365806, -0.980066, -0.170774, 0.101519, 0.071722, -1.17719e-06, -0.510988, -0.859588, 0.421799, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696379, 7.07803e-07, 1, -1.47377e-06, 0.000765319, 1.2909e-06, 1.47377e-06, 1, 0.0529858, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0485195, 7.07803e-07, 1, -1.47377e-06, 0.000765366, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(1, -6.63104e-07, -1.3207e-06, -0.0696378, 7.07803e-07, 1, -1.47377e-06, 0.000765365, 1.2909e-06, 1.47377e-06, 1, -0.0593292, 0, 0, 0, 1),
            Qt.matrix4x4(0.186691, -0.966407, -0.176646, 0.398303, -0.0691558, -0.192289, 0.978899, 0.298199, -0.979982, -0.170535, -0.102731, 0.0719959, 0, 0, 0, 1),
            Qt.matrix4x4(0.1919, -0.946001, 0.26126, 0.369163, -0.0526371, -0.275746, -0.959788, 0.33785, 0.980002, 0.170431, -0.10271, -0.0713027, 0, 0, 0, 1),
            Qt.matrix4x4(-1.67219e-06, 1, -1.00319e-06, -0.661087, 1, 1.70199e-06, 1.52561e-06, 0.00238081, 1.55541e-06, -1.00318e-06, -1, 0.00317154, 0, 0, 0, 1),
            Qt.matrix4x4(-0.159127, 0.952626, -0.259194, -0.226009, 0.987258, 0.153545, -0.0417768, -0.0885183, 3.39001e-07, -0.262539, -0.964921, 0.338674, 0, 0, 0, 1),
            Qt.matrix4x4(0.159393, -0.952168, 0.260711, 0.224996, 0.983468, 0.176138, 0.0420204, -0.127493, -0.0859315, 0.249703, 0.964502, -0.318803, 0, 0, 0, 1)
        ]
    }
    StudioMaterial {
        id: goggle_chrome_material
        objectName: "goggle_chrome"
        colorMap: images_goggle_chrome_png_texture
        lightmapUV: lightPoint.uv
        lightStyle: lightPoint.style
        skin: skin
        chrome: true
    }

    // Nodes:
    Node {
        id: hgrunt
        objectName: "hgrunt"
        Model {
            id: body_0
            objectName: "body_0"
            source: "meshes/body_0_mesh.mesh"
            skin: skin24
            materials: [
                bodyarmorfnt_material,
                armortop_material,
                pantfront_material,
                pack_material,
                newarm_material,
                bootfront_material,
                bootside_material,
                handgrip_material,
                handback_material,
                handfront_material
            ]
        }
        Model {
            id: heads_0
            objectName: "heads_0"
            source: "meshes/heads_0_mesh.mesh"
            skin: skin35
            materials: [
                filterfront_material,
                filterside_material,
                helmet_material,
                face_material,
                newarm_material
            ]
        }
        Model {
            id: heads_1
            objectName: "heads_1"
            source: "meshes/heads_1_mesh.mesh"
            skin: skin50
            materials: [
                headside_material,
                face2_material,
                hatright_material,
                hatleft_material,
                hatfront_material,
                hattop_material
            ]
        }
        Model {
            id: heads_2
            objectName: "heads_2"
            source: "meshes/heads_2_mesh.mesh"
            skin: skin
            materials: [
                goggle_chrome_material,
                shotgunheadgoggletrim_material,
                shotgunheadside_material
            ]
        }
        Model {
            id: heads_3
            objectName: "heads_3"
            source: "meshes/heads_3_mesh.mesh"
            skin: skin66
            materials: [
                headmap_material,
                cigar_material
            ]
        }
        Model {
            id: weapons_0
            objectName: "weapons_0"
            source: "meshes/weapons_0_mesh.mesh"
            skin: skin73
            materials: [
                mp5sideview_material,
                m203_material
            ]
        }
        Model {
            id: weapons_1
            objectName: "weapons_1"
            source: "meshes/weapons_1_mesh.mesh"
            skin: skin84
            materials: [
                shotside_material,
                shotdark_material,
                shothole_material,
                shottop_material
            ]
        }
        Node {
            id: armature
            objectName: "Armature"
            Node {
                id: bip01
                objectName: "Bip01"
                position: Qt.vector3d(0.00530779, 0.296583, -0.000914375)
                rotation: Qt.quaternion(0.50214, -0.502188, 0.497802, 0.49785)
                Node {
                    id: bip01_Pelvis
                    objectName: "Bip01 Pelvis"
                    position: Qt.vector3d(-0.0130341, -0.0047267, 0.0974532)
                    rotation: Qt.quaternion(-0.48735, 0.512339, 0.512337, 0.48735)
                    scale: Qt.vector3d(1, 1, 1)
                    Node {
                        id: bip01_L_Leg
                        objectName: "Bip01 L Leg"
                        position: Qt.vector3d(-2.98023e-08, 9.96515e-08, 0.0561575)
                        rotation: Qt.quaternion(-0.0524228, 0.25213, 0.966093, -0.0186077)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_L_Leg1
                            objectName: "Bip01 L Leg1"
                            position: Qt.vector3d(0.156935, -1.49012e-08, 0)
                            rotation: Qt.quaternion(0.984724, 4.72885e-10, 5.31996e-10, -0.174122)
                            scale: Qt.vector3d(1, 1, 1)
                            Node {
                                id: bip01_L_Foot
                                objectName: "Bip01 L Foot"
                                position: Qt.vector3d(0.221466, 0, 0)
                                rotation: Qt.quaternion(0.997998, -0.0167437, -0.00709407, 0.0605684)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_L_Toe0
                                    objectName: "Bip01 L Toe0"
                                    position: Qt.vector3d(0.0331013, 0.0573439, -7.45058e-09)
                                    rotation: Qt.quaternion(0.707107, -1.56404e-09, 4.93908e-10, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_L_Toe01
                                        objectName: "Bip01 L Toe01"
                                        position: Qt.vector3d(0.0105592, 1.86265e-09, 0)
                                        rotation: Qt.quaternion(1, -3.49246e-10, 2.32831e-10, -7.45058e-09)
                                        Node {
                                            id: bip01_L_Toe02
                                            objectName: "Bip01 L Toe02"
                                            position: Qt.vector3d(0.0105592, 1.86265e-09, -1.49012e-08)
                                            rotation: Qt.quaternion(1, -3.49246e-10, 2.32831e-10, -7.45058e-09)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_R_Leg
                        objectName: "Bip01 R Leg"
                        position: Qt.vector3d(8.9407e-08, -6.14673e-08, -0.0561575)
                        rotation: Qt.quaternion(-0.0247804, -0.000758845, 0.999693, 0.000459632)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_R_Leg1
                            objectName: "Bip01 R Leg1"
                            position: Qt.vector3d(0.156935, 0, 0)
                            rotation: Qt.quaternion(0.945247, 0, -1.24602e-10, -0.326357)
                            Node {
                                id: bip01_R_Foot
                                objectName: "Bip01 R Foot"
                                position: Qt.vector3d(0.221466, 1.49012e-08, 0)
                                rotation: Qt.quaternion(0.99487, -0.00290036, -0.00661998, 0.100907)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_R_Toe0
                                    objectName: "Bip01 R Toe0"
                                    position: Qt.vector3d(0.0331013, 0.0573439, 7.45058e-09)
                                    rotation: Qt.quaternion(0.707107, 4.1159e-11, 3.70431e-10, 0.707107)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_R_Toe01
                                        objectName: "Bip01 R Toe01"
                                        position: Qt.vector3d(0.0105592, -3.72529e-09, 0)
                                        rotation: Qt.quaternion(0.998665, 1.74856e-10, 1.16571e-10, 0.0516605)
                                        Node {
                                            id: bip01_R_Toe02
                                            objectName: "Bip01 R Toe02"
                                            position: Qt.vector3d(0.0105592, 0, -7.45058e-09)
                                            rotation: Qt.quaternion(0.998665, -2.33142e-10, -1.16571e-10, 0.0516605)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    Node {
                        id: bip01_Spine
                        objectName: "Bip01 Spine"
                        position: Qt.vector3d(0.0138416, -4.72814e-05, -0.000664063)
                        rotation: Qt.quaternion(0.972384, -0.209327, -0.0806953, 0.064344)
                        scale: Qt.vector3d(1, 1, 1)
                        Node {
                            id: bip01_Spine1
                            objectName: "Bip01 Spine1"
                            position: Qt.vector3d(0.0593981, -4.72851e-05, 7.45058e-09)
                            rotation: Qt.quaternion(0.997138, -0.0465604, -0.0214715, 0.0555556)
                            Node {
                                id: bip01_Spine2
                                objectName: "Bip01 Spine2"
                                position: Qt.vector3d(0.0593981, -3.97563e-05, 1.49012e-08)
                                rotation: Qt.quaternion(0.996167, -0.045301, -0.0371139, 0.0649822)
                                scale: Qt.vector3d(1, 1, 1)
                                Node {
                                    id: bip01_Spine3
                                    objectName: "Bip01 Spine3"
                                    position: Qt.vector3d(0.0499144, -3.97563e-05, 2.98023e-08)
                                    rotation: Qt.quaternion(0.998338, -0.0442145, 0.0291797, 0.0227029)
                                    scale: Qt.vector3d(1, 1, 1)
                                    Node {
                                        id: bip01_Neck
                                        objectName: "Bip01 Neck"
                                        position: Qt.vector3d(0.0499144, -1.57505e-05, -1.49012e-08)
                                        rotation: Qt.quaternion(1, -1.49012e-08, -7.45058e-09, 7.45058e-09)
                                        Node {
                                            id: bip01_L_Arm
                                            objectName: "Bip01 L Arm"
                                            position: Qt.vector3d(1.19209e-07, 1.56462e-05, 0.0363837)
                                            rotation: Qt.quaternion(0.000318089, 0.59861, -0.00023943, 0.80104)
                                            scale: Qt.vector3d(1, 1, 1)
                                            Node {
                                                id: bip01_L_Arm1
                                                objectName: "Bip01 L Arm1"
                                                position: Qt.vector3d(0.0884283, -1.49012e-08, -5.96046e-08)
                                                rotation: Qt.quaternion(0.915022, 0.0498348, -0.218344, -0.335524)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_L_Arm2
                                                    objectName: "Bip01 L Arm2"
                                                    position: Qt.vector3d(0.0934194, 7.45058e-09, 0)
                                                    rotation: Qt.quaternion(0.781755, 1.37002e-08, 7.14794e-09, -0.623586)
                                                    Node {
                                                        id: bip01_L_Hand
                                                        objectName: "Bip01 L Hand"
                                                        position: Qt.vector3d(0.0966409, -2.98023e-08, -5.96046e-08)
                                                        rotation: Qt.quaternion(0.293707, 0.947369, -0.00961832, 0.127026)
                                                        scale: Qt.vector3d(1, 1, 1)
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_R_Arm
                                            objectName: "Bip01 R Arm"
                                            position: Qt.vector3d(5.96046e-08, 1.58846e-05, -0.0363837)
                                            rotation: Qt.quaternion(0.000342649, -0.515389, 0.000203359, 0.856956)
                                            Node {
                                                id: bip01_R_Arm1
                                                objectName: "Bip01 R Arm1"
                                                position: Qt.vector3d(0.0884283, -1.49012e-08, 1.19209e-07)
                                                rotation: Qt.quaternion(0.503845, -0.164685, -0.0939612, -0.842728)
                                                scale: Qt.vector3d(1, 1, 1)
                                                Node {
                                                    id: bip01_R_Arm2
                                                    objectName: "Bip01 R Arm2"
                                                    position: Qt.vector3d(0.0934194, 7.45058e-09, 5.96046e-08)
                                                    rotation: Qt.quaternion(0.924292, -2.01521e-08, 1.61217e-08, -0.381686)
                                                    Node {
                                                        id: bip01_R_Hand
                                                        objectName: "Bip01 R Hand"
                                                        position: Qt.vector3d(0.096641, -5.96046e-08, -5.96046e-08)
                                                        rotation: Qt.quaternion(0.162784, 0.955102, 0.244848, -0.0364737)
                                                        Node {
                                                            id: line01
                                                            objectName: "Line01"
                                                            position: Qt.vector3d(0.147491, -0.00637065, 0.00609124)
                                                            rotation: Qt.quaternion(-0.0133695, 0.0100907, 0.687544, 0.725949)
                                                            scale: Qt.vector3d(1, 1, 1)
                                                        }
                                                        Node {
                                                            id: shotgun
                                                            objectName: "Shotgun"
                                                            position: Qt.vector3d(0.148277, 0.00339927, 0.0173821)
                                                            rotation: Qt.quaternion(0.655375, 0.755122, 0.0122557, -0.011116)
                                                        }
                                                        Node {
                                                            id: attachment0
                                                            objectName: "attachment0"
                                                            position: Qt.vector3d(0.25, 0, 0.05)
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        Node {
                                            id: bip01_Head
                                            objectName: "Bip01 Head"
                                            position: Qt.vector3d(0.0197738, 1.49012e-08, -2.98023e-08)
                                            rotation: Qt.quaternion(0.934779, 0.313792, 0.160272, -0.0451213)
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
        id: walk1_timeline
        objectName: "walk1"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 2800
        currentFrame: 0
        KeyframeGroup {
            target: shotgun
            property: "position"
            keyframeSource: "animations/shotgun_position_0.qad"
        }
        KeyframeGroup {
            target: shotgun
            property: "rotation"
            keyframeSource: "animations/shotgun_rotation_0.qad"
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
            target: line01
            property: "position"
            keyframeSource: "animations/line01_position_0.qad"
        }
        KeyframeGroup {
            target: line01
            property: "rotation"
            keyframeSource: "animations/line01_rotation_0.qad"
        }
    }

    // An exported mapping of Timelines (--manualAnimations)
    property var timelineMap: {
        "walk1": walk1_timeline,
    }
    // A simple list of Timelines (--manualAnimations)
    property var timelineList: [
        walk1_timeline,
    ]
}
