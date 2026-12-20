import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core

Node {
    id: node

    property alias model_1: _1
    property alias model_2: _2
    property alias model_3: _3
    property alias model_4: _4
    property alias model_5: _5
    property alias model_6: _6
    property alias model_7: _7
    property alias model_8: _8
    property alias model_9: _9
    property alias model_10: _10
    property alias model_11: _11
    property alias model_12: _12
    property alias model_13: _13
    property alias model_14: _14
    property alias model_15: _15
    property alias model_16: _16
    property alias model_17: _17
    property alias model_18: _18
    property alias model_19: _19
    property alias model_20: _20
    property alias model_21: _21
    property alias model_22: _22
    property alias model_23: _23
    property alias model_24: _24
    property alias model_25: _25
    property alias model_26: _26
    property alias model_27: _27
    property alias model_28: _28
    property alias model_29: _29
    property alias model_30: _30
    property alias model_31: _31
    property alias model_32: _32
    property alias model_33: _33
    // Resources
    Texture {
        id: images_c3a2_ceil_png_texture
        objectName: "images/c3a2_ceil.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_ceil.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images_lab1_panel1_png_texture
        objectName: "images/lab1_panel1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1.png"
    }
    Texture {
        id: images_lab1_dr5b_png_texture
        objectName: "images/lab1_dr5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_dr5b.png"
    }
    Texture {
        id: images_lab1_comp10f_png_texture
        objectName: "images/lab1_comp10f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10f.png"
    }
    Texture {
        id: images_lab1_bluxc1_png_texture
        objectName: "images/lab1_bluxc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_bluxc1.png"
    }
    Texture {
        id: images_generic115b_png_texture
        objectName: "images/generic115b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic115b.png"
    }
    Texture {
        id: images_generic027_png_texture
        objectName: "images/generic027.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic027.png"
    }
    Texture {
        id: images_fiftsfile2b_png_texture
        objectName: "images/fiftsfile2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile2b.png"
    }
    Texture {
        id: images_drkmtl_scrn4_png_texture
        objectName: "images/drkmtl_scrn4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtl_scrn4.png"
    }
    Texture {
        id: images_ca1x_con1a_png_texture
        objectName: "images/ca1x_con1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_con1a.png"
    }
    Texture {
        id: images_c3a2_light2_png_texture
        objectName: "images/c3a2_light2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_light2.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_c3a2sign46_png_texture
        objectName: "images/c3a2sign46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign46.png"
    }
    Texture {
        id: images_c3a2sign45_png_texture
        objectName: "images/c3a2sign45.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign45.png"
    }
    Texture {
        id: images_c3a2sign44_png_texture
        objectName: "images/c3a2sign44.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign44.png"
    }
    Texture {
        id: images_c3a2sign40_png_texture
        objectName: "images/c3a2sign40.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign40.png"
    }
    Texture {
        id: images_c3a2sign32_png_texture
        objectName: "images/c3a2sign32.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign32.png"
    }
    Texture {
        id: images_c3a2sign31_png_texture
        objectName: "images/c3a2sign31.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign31.png"
    }
    Texture {
        id: images_c3a2b_reac5b_png_texture
        objectName: "images/c3a2b_reac5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac5b.png"
    }
    Texture {
        id: images_c3a2b_reac5_png_texture
        objectName: "images/c3a2b_reac5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac5.png"
    }
    Texture {
        id: images_c3a2b_reac2e4_png_texture
        objectName: "images/c3a2b_reac2e4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac2e4.png"
    }
    Texture {
        id: images_c3a2b_reac2e2_png_texture
        objectName: "images/c3a2b_reac2e2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac2e2.png"
    }
    Texture {
        id: images_c3a2b_reac2c_png_texture
        objectName: "images/c3a2b_reac2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac2c.png"
    }
    Texture {
        id: images_c3a2a_telblu2_png_texture
        objectName: "images/c3a2a_telblu2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_telblu2.png"
    }
    Texture {
        id: images__radio_png_texture
        objectName: "images/!radio.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!radio.png"
    }
    Texture {
        id: images__invisible_png_texture
        objectName: "images/_invisible.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_invisible.png"
    }
    Texture {
        id: images__fence2_png_texture
        objectName: "images/_fence2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_fence2.png"
    }
    Texture {
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images__0drkmtl_scrn_png_texture
        objectName: "images/+0drkmtl_scrn.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0drkmtl_scrn.png"
    }
    Texture {
        id: images_lab1_comp10a_png_texture
        objectName: "images/lab1_comp10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10a.png"
    }
    Texture {
        id: images__0_lab_crt8_png_texture
        objectName: "images/+0~lab_crt8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt8.png"
    }
    Texture {
        id: images__grate2a_png_texture
        objectName: "images/_grate2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2a.png"
    }
    Texture {
        id: images_c3a2a_telblu1_png_texture
        objectName: "images/c3a2a_telblu1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_telblu1.png"
    }
    Texture {
        id: images__0button3_png_texture
        objectName: "images/+0button3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button3.png"
    }
    Texture {
        id: images_c3a2a_telblu3_png_texture
        objectName: "images/c3a2a_telblu3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_telblu3.png"
    }
    Texture {
        id: images__0lab1_comp10b_png_texture
        objectName: "images/+0lab1_comp10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp10b.png"
    }
    Texture {
        id: images_generic015_png_texture
        objectName: "images/generic015.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_xcrate11b_png_texture
        objectName: "images/xcrate11b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate11b.png"
    }
    Texture {
        id: images_xcrate11a_png_texture
        objectName: "images/xcrate11a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate11a.png"
    }
    Texture {
        id: images_white_png_texture
        objectName: "images/white.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/white.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_out_wall3b_png_texture
        objectName: "images/out_wall3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3b.png"
    }
    Texture {
        id: images_out_wall3a_png_texture
        objectName: "images/out_wall3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3a.png"
    }
    Texture {
        id: images_lab1_w8a2_png_texture
        objectName: "images/lab1_w8a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w8a2.png"
    }
    Texture {
        id: images_c3a2a_w1_png_texture
        objectName: "images/c3a2a_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1.png"
    }
    Texture {
        id: images_c3a1_gear1_png_texture
        objectName: "images/c3a1_gear1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_gear1.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images_c3a1_gear1b_png_texture
        objectName: "images/c3a1_gear1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_gear1b.png"
    }
    Texture {
        id: images_c1a0_labw8_png_texture
        objectName: "images/c1a0_labw8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw8.png"
    }
    Texture {
        id: images_c3a2a_brd1_png_texture
        objectName: "images/c3a2a_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_brd1.png"
    }
    Texture {
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images_c3a2a_tnk3_png_texture
        objectName: "images/c3a2a_tnk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_tnk3.png"
    }
    Texture {
        id: images_c1a0_labflrd_png_texture
        objectName: "images/c1a0_labflrd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflrd.png"
    }
    Texture {
        id: images_c3a2a_tnk3b_png_texture
        objectName: "images/c3a2a_tnk3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_tnk3b.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images__1c2a4e_w1_png_texture
        objectName: "images/-1c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1c2a4e_w1.png"
    }
    Texture {
        id: images__0lab1_comp10e_png_texture
        objectName: "images/+0lab1_comp10e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp10e.png"
    }
    Texture {
        id: images_c3a2a_w1h_png_texture
        objectName: "images/c3a2a_w1h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1h.png"
    }
    Texture {
        id: images_ammo04_png_texture
        objectName: "images/ammo04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo04.png"
    }
    Texture {
        id: images_c3a2a_w1j_png_texture
        objectName: "images/c3a2a_w1j.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1j.png"
    }
    Texture {
        id: images_c3a2b_reac1d_png_texture
        objectName: "images/c3a2b_reac1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac1d.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images_c3a2b_reac1c_png_texture
        objectName: "images/c3a2b_reac1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac1c.png"
    }
    Texture {
        id: images_ammo03_png_texture
        objectName: "images/ammo03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo03.png"
    }
    Texture {
        id: images_c3a2b_reac_png_texture
        objectName: "images/c3a2b_reac.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images__abutton3_png_texture
        objectName: "images/+abutton3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton3.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model8__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model15__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model18__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model21__fence2_material
        objectName: "_fence2"
        frameMaps: [{ colorMap: images__fence2_png_texture }]
    }
    BrushMaterial {
        id: model21__invisible_material
        objectName: "_invisible"
        frameMaps: [{ colorMap: images__invisible_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_telblu3_material
        objectName: "c3a2a_telblu3"
        frameMaps: [{ colorMap: images_c3a2a_telblu3_png_texture }]
    }
    BrushMaterial {
        id: _grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: ammo02_material
        objectName: "ammo02"
        frameMaps: [{ colorMap: images_ammo02_png_texture }]
    }
    BrushMaterial {
        id: generic015_material
        objectName: "generic015"
        frameMaps: [{ colorMap: images_generic015_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_telblu1_material
        objectName: "c3a2a_telblu1"
        frameMaps: [{ colorMap: images_c3a2a_telblu1_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_telblu2_material
        objectName: "c3a2a_telblu2"
        frameMaps: [{ colorMap: images_c3a2a_telblu2_png_texture }]
    }
    BrushMaterial {
        id: _1c2a4e_w1_material
        objectName: "-1c2a4e_w1"
        frameMaps: [{ colorMap: images__1c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: _0button3_material
        objectName: "+0button3"
        frameMaps: [{ colorMap: images__0button3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton3_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_comp10b_material
        objectName: "+0lab1_comp10b"
        frameMaps: [{ colorMap: images__0lab1_comp10b_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    WaterMaterial {
        id: _radio_material
        objectName: "!radio"
        colorMap: images__radio_png_texture
        waterColor: "#295100"
    }
    BrushMaterial {
        id: _0lab1_comp10e_material
        objectName: "+0lab1_comp10e"
        frameMaps: [{ colorMap: images__0lab1_comp10e_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: _invisible_material
        objectName: "_invisible"
        frameMaps: [{ colorMap: images__invisible_png_texture }]
    }
    BrushMaterial {
        id: _fence2_material
        objectName: "_fence2"
        frameMaps: [{ colorMap: images__fence2_png_texture }]
    }
    BrushMaterial {
        id: _a_generic65_material
        objectName: "+a~generic65"
        frameMaps: [{ colorMap: images__a_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic65_png_texture }]
    }
    BrushMaterial {
        id: _0_generic65_material
        objectName: "+0~generic65"
        frameMaps: [{ colorMap: images__0_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic65_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: _0drkmtl_scrn_material
        objectName: "+0drkmtl_scrn"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0drkmtl_scrn_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: ammo04_material
        objectName: "ammo04"
        frameMaps: [{ colorMap: images_ammo04_png_texture }]
    }
    BrushMaterial {
        id: _0_light3a_material
        objectName: "+0~light3a"
        frameMaps: [{ colorMap: images__0_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light3a_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10a_material
        objectName: "lab1_comp10a"
        frameMaps: [{ colorMap: images_lab1_comp10a_png_texture }]
    }
    BrushMaterial {
        id: _0_lab_crt8_material
        objectName: "+0~lab_crt8"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0_lab_crt8_png_texture }]
        frameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: c3a2sign40_material
        objectName: "c3a2sign40"
        frameMaps: [{ colorMap: images_c3a2sign40_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile2b_material
        objectName: "fiftsfile2b"
        frameMaps: [{ colorMap: images_fiftsfile2b_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_tnk3_material
        objectName: "c3a2a_tnk3"
        frameMaps: [{ colorMap: images_c3a2a_tnk3_png_texture }]
    }
    BrushMaterial {
        id: drkmtl_scrn4_material
        objectName: "drkmtl_scrn4"
        frameMaps: [{ colorMap: images_drkmtl_scrn4_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con1a_material
        objectName: "ca1x_con1a"
        frameMaps: [{ colorMap: images_ca1x_con1a_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_tnk3b_material
        objectName: "c3a2a_tnk3b"
        frameMaps: [{ colorMap: images_c3a2a_tnk3b_png_texture }]
    }
    BrushMaterial {
        id: c3a2_light2_material
        objectName: "c3a2_light2"
        frameMaps: [{ colorMap: images_c3a2_light2_png_texture }]
    }
    BrushMaterial {
        id: c3a2_ceil_material
        objectName: "c3a2_ceil"
        frameMaps: [{ colorMap: images_c3a2_ceil_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1_material
        objectName: "c3a2a_w1"
        frameMaps: [{ colorMap: images_c3a2a_w1_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign46_material
        objectName: "c3a2sign46"
        frameMaps: [{ colorMap: images_c3a2sign46_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign45_material
        objectName: "c3a2sign45"
        frameMaps: [{ colorMap: images_c3a2sign45_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1h_material
        objectName: "c3a2a_w1h"
        frameMaps: [{ colorMap: images_c3a2a_w1h_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign44_material
        objectName: "c3a2sign44"
        frameMaps: [{ colorMap: images_c3a2sign44_png_texture }]
    }
    BrushMaterial {
        id: generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1j_material
        objectName: "c3a2a_w1j"
        frameMaps: [{ colorMap: images_c3a2a_w1j_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign32_material
        objectName: "c3a2sign32"
        frameMaps: [{ colorMap: images_c3a2sign32_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign31_material
        objectName: "c3a2sign31"
        frameMaps: [{ colorMap: images_c3a2sign31_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac_material
        objectName: "c3a2b_reac"
        frameMaps: [{ colorMap: images_c3a2b_reac_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac5b_material
        objectName: "c3a2b_reac5b"
        frameMaps: [{ colorMap: images_c3a2b_reac5b_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac5_material
        objectName: "c3a2b_reac5"
        frameMaps: [{ colorMap: images_c3a2b_reac5_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac1c_material
        objectName: "c3a2b_reac1c"
        frameMaps: [{ colorMap: images_c3a2b_reac1c_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac2e4_material
        objectName: "c3a2b_reac2e4"
        frameMaps: [{ colorMap: images_c3a2b_reac2e4_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac2e2_material
        objectName: "c3a2b_reac2e2"
        frameMaps: [{ colorMap: images_c3a2b_reac2e2_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac1d_material
        objectName: "c3a2b_reac1d"
        frameMaps: [{ colorMap: images_c3a2b_reac1d_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac2c_material
        objectName: "c3a2b_reac2c"
        frameMaps: [{ colorMap: images_c3a2b_reac2c_png_texture }]
    }
    BrushMaterial {
        id: lab1_w8a2_material
        objectName: "lab1_w8a2"
        frameMaps: [{ colorMap: images_lab1_w8a2_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: ammo03_material
        objectName: "ammo03"
        frameMaps: [{ colorMap: images_ammo03_png_texture }]
    }
    BrushMaterial {
        id: xcrate11b_material
        objectName: "xcrate11b"
        frameMaps: [{ colorMap: images_xcrate11b_png_texture }]
    }
    BrushMaterial {
        id: xcrate11a_material
        objectName: "xcrate11a"
        frameMaps: [{ colorMap: images_xcrate11a_png_texture }]
    }
    BrushMaterial {
        id: white_material
        objectName: "white"
        frameMaps: [{ colorMap: images_white_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: out_wall3b_material
        objectName: "out_wall3b"
        frameMaps: [{ colorMap: images_out_wall3b_png_texture }]
    }
    BrushMaterial {
        id: out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labflrd_material
        objectName: "c1a0_labflrd"
        frameMaps: [{ colorMap: images_c1a0_labflrd_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw8_material
        objectName: "c1a0_labw8"
        frameMaps: [{ colorMap: images_c1a0_labw8_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1_material
        objectName: "lab1_panel1"
        frameMaps: [{ colorMap: images_lab1_panel1_png_texture }]
    }
    BrushMaterial {
        id: c3a1_gear1_material
        objectName: "c3a1_gear1"
        frameMaps: [{ colorMap: images_c3a1_gear1_png_texture }]
    }
    BrushMaterial {
        id: lab1_dr5b_material
        objectName: "lab1_dr5b"
        frameMaps: [{ colorMap: images_lab1_dr5b_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10f_material
        objectName: "lab1_comp10f"
        frameMaps: [{ colorMap: images_lab1_comp10f_png_texture }]
    }
    BrushMaterial {
        id: c3a1_gear1b_material
        objectName: "c3a1_gear1b"
        frameMaps: [{ colorMap: images_c3a1_gear1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: generic115b_material
        objectName: "generic115b"
        frameMaps: [{ colorMap: images_generic115b_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_brd1_material
        objectName: "c3a2a_brd1"
        frameMaps: [{ colorMap: images_c3a2a_brd1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c3a2f_root
        objectName: "c3a2f_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c3a2f_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c3a2f
                castsShadows: false
                objectName: "c3a2f"
                source: "meshes/c3a2f_mesh.mesh"
                materials: [
                    _0lab1_comp10b_material,
                    _0lab1_comp10e_material,
                    _0_generic65_material,
                    _0_light3a_material,
                    _a_generic65_material,
                    _1c2a4e_w1_material,
                    ammo01_material,
                    ammo02_material,
                    ammo03_material,
                    ammo04_material,
                    babtech_ceil01_material,
                    c1a0_labflrd_material,
                    c1a0_labw8_material,
                    c3a1_gear1_material,
                    c3a1_gear1b_material,
                    c3a2a_brd1_material,
                    c3a2a_tnk3_material,
                    c3a2a_tnk3b_material,
                    c3a2a_w1_material,
                    c3a2a_w1h_material,
                    c3a2a_w1j_material,
                    c3a2b_reac_material,
                    c3a2b_reac1c_material,
                    c3a2b_reac1d_material,
                    c3a2b_reac2c_material,
                    c3a2b_reac2e2_material,
                    c3a2b_reac2e4_material,
                    c3a2b_reac5_material,
                    c3a2b_reac5b_material,
                    c3a2sign31_material,
                    c3a2sign32_material,
                    c3a2sign40_material,
                    c3a2sign44_material,
                    c3a2sign45_material,
                    c3a2sign46_material,
                    c3a2_ceil_material,
                    c3a2_light2_material,
                    ca1x_con1a_material,
                    drkmtl_scrn4_material,
                    fiftsfile2b_material,
                    generic027_material,
                    generic115b_material,
                    lab1_bluxc1_material,
                    lab1_comp10f_material,
                    lab1_dr5b_material,
                    lab1_panel1_material,
                    lab1_panel1d_material,
                    lab1_stair2b_material,
                    lab1_w8a2_material,
                    out_wall3a_material,
                    out_wall3b_material,
                    stripes2_material,
                    white_material,
                    xcrate11a_material,
                    xcrate11b_material,
                    black_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__ladder1_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: ConvexHullShape { source: "meshes/_2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_2_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/_3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_3_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a0_labflrd_material,
                    generic015_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(0, -18.56, 0)
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a2a_telblu2_material,
                    c3a2a_telblu3_material,
                    c3a2b_reac_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/_5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    _0button3_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(0, -18.56, 0)
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a2a_telblu1_material,
                    c3a2a_telblu2_material,
                    c3a2b_reac_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/_7_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_7_mesh.mesh"
                castsShadows: false
                materials: [
                    _0button3_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh.mesh"
                castsShadows: false
                materials: [
                    model8__grate2a_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: ConvexHullShape { source: "meshes/_9_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_9_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: ConvexHullShape { source: "meshes/_10_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: ConvexHullShape { source: "meshes/_11_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/_12_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_12_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_lab_crt8_material,
                    fiftsfile2b_material,
                    lab1_comp10a_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_lab_crt8_material,
                    fiftsfile2b_material,
                    lab1_comp10a_material,
                    lab1_comp10f_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/_14_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_14_mesh.mesh"
                castsShadows: false
                materials: [
                    _0drkmtl_scrn_material,
                    fiftsfile2b_material,
                    lab1_comp10a_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_rail1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1_mesh.mesh"
                castsShadows: false
                materials: [
                    model15__rail1_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: ConvexHullShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: ConvexHullShape { source: "meshes/_17_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_17_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh175.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh175.mesh"
                castsShadows: false
                materials: [
                    model18__ladder1_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    _0drkmtl_scrn_material,
                    c3a2a_w1_material,
                    lab1_comp10f_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_lab_crt8_material,
                    c3a2a_w1_material,
                    lab1_comp10f_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/_21_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    model21__fence2_material,
                    model21__invisible_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a0_labflrd_material,
                    c3a2a_w1_material,
                    lab1_dr5b_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: ConvexHullShape { source: "meshes/_23_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: ConvexHullShape { source: "meshes/_24_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: ConvexHullShape { source: "meshes/_25_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: ConvexHullShape { source: "meshes/_26_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_26_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: ConvexHullShape { source: "meshes/_radio_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_radio_mesh.mesh"
                castsShadows: false
                materials: [
                    _radio_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: ConvexHullShape { source: "meshes/_28_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: ConvexHullShape { source: "meshes/_radio_mesh203.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_radio_mesh203.mesh"
                castsShadows: false
                materials: [
                    _radio_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/_30_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    c3a2b_reac_material,
                    c3a2sign45_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/_31_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    c3a2b_reac_material,
                    c3a2sign46_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/_32_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    c3a2b_reac_material,
                    c3a2sign45_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/_33_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    c3a2b_reac_material,
                    c3a2sign46_material,
                    stripes2_material
                ]
            }
        }
    }

    // Animations:
}
