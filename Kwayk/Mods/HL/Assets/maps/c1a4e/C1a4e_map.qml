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
    property alias model_34: _34
    property alias model_35: _35
    property alias model_36: _36
    property alias model_37: _37
    property alias model_38: _38
    property alias model_39: _39
    property alias model_40: _40
    property alias model_41: _41
    property alias model_42: _42
    property alias model_43: _43
    property alias model_44: _44
    property alias model_45: _45
    property alias model_46: _46
    property alias model_47: _47
    property alias model_48: _48
    // Resources
    Texture {
        id: images_generic86_png_texture
        objectName: "images/generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86.png"
    }
    Texture {
        id: images_stripes3_png_texture
        objectName: "images/stripes3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes3.png"
    }
    Texture {
        id: images_skkylite_png_texture
        objectName: "images/skkylite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/skkylite.png"
    }
    Texture {
        id: images_silo2_c1c_png_texture
        objectName: "images/silo2_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1c.png"
    }
    Texture {
        id: images_silo2_brd1b_png_texture
        objectName: "images/silo2_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_brd1b.png"
    }
    Texture {
        id: images_silo2_brd1a_png_texture
        objectName: "images/silo2_brd1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_brd1a.png"
    }
    Texture {
        id: images_sign73_png_texture
        objectName: "images/sign73.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign73.png"
    }
    Texture {
        id: images_out_snd2c_png_texture
        objectName: "images/out_snd2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snd2c.png"
    }
    Texture {
        id: images_generic86d_png_texture
        objectName: "images/generic86d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86d.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_generic039_png_texture
        objectName: "images/generic039.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic039.png"
    }
    Texture {
        id: images_generic036_png_texture
        objectName: "images/generic036.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic036.png"
    }
    Texture {
        id: images_generic015h_png_texture
        objectName: "images/generic015h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015h.png"
    }
    Texture {
        id: images_lab1_gad3_png_texture
        objectName: "images/lab1_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad3.png"
    }
    Texture {
        id: images_duct_wall03_png_texture
        objectName: "images/duct_wall03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall03.png"
    }
    Texture {
        id: images_drkmtlt_bord12_png_texture
        objectName: "images/drkmtlt_bord12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord12.png"
    }
    Texture {
        id: images_crete4_stp01_png_texture
        objectName: "images/crete4_stp01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_stp01.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_pfab_vent1_png_texture
        objectName: "images/pfab_vent1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent1.png"
    }
    Texture {
        id: images_baseflr02_png_texture
        objectName: "images/baseflr02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/baseflr02.png"
    }
    Texture {
        id: images_pfab_vent2_png_texture
        objectName: "images/pfab_vent2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent2.png"
    }
    Texture {
        id: images_pfab_vent3_png_texture
        objectName: "images/pfab_vent3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent3.png"
    }
    Texture {
        id: images_out_wd_png_texture
        objectName: "images/out_wd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wd.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_baseflr01_png_texture
        objectName: "images/baseflr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/baseflr01.png"
    }
    Texture {
        id: images_c1a4_fan_png_texture
        objectName: "images/c1a4_fan.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_fan.png"
    }
    Texture {
        id: images_grate_rust_png_texture
        objectName: "images/grate_rust.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grate_rust.png"
    }
    Texture {
        id: images_tnnl_w12c2_png_texture
        objectName: "images/tnnl_w12c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c2.png"
    }
    Texture {
        id: images_tnnl_w12b_png_texture
        objectName: "images/tnnl_w12b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12b.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_tnnl_w12_png_texture
        objectName: "images/tnnl_w12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images_tnnl_flr7c_png_texture
        objectName: "images/tnnl_flr7c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7c.png"
    }
    Texture {
        id: images_tnnl_flr7a_png_texture
        objectName: "images/tnnl_flr7a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7a.png"
    }
    Texture {
        id: images_xcrate10c_png_texture
        objectName: "images/xcrate10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10c.png"
    }
    Texture {
        id: images_c2a3turbine1_png_texture
        objectName: "images/c2a3turbine1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine1.png"
    }
    Texture {
        id: images__ladder2_png_texture
        objectName: "images/_ladder2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2.png"
    }
    Texture {
        id: images_c1a4_silo2_png_texture
        objectName: "images/c1a4_silo2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo2.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_babtech_dr4b_png_texture
        objectName: "images/babtech_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4b.png"
    }
    Texture {
        id: images_xcrate10b_png_texture
        objectName: "images/xcrate10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10b.png"
    }
    Texture {
        id: images_babtech9d_png_texture
        objectName: "images/babtech9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech9d.png"
    }
    Texture {
        id: images__0fifties_w13_png_texture
        objectName: "images/-0fifties_w13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_w13.png"
    }
    Texture {
        id: images_crete4w3_png_texture
        objectName: "images/crete4w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4w3.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__0button4_png_texture
        objectName: "images/+0button4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button4.png"
    }
    Texture {
        id: images__0_drkmtls1_png_texture
        objectName: "images/+0~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls1.png"
    }
    Texture {
        id: images__watergreen_png_texture
        objectName: "images/!watergreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!watergreen.png"
    }
    Texture {
        id: images_ca1x_con_png_texture
        objectName: "images/ca1x_con.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_con.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images_babtech_dr4_png_texture
        objectName: "images/babtech_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4.png"
    }
    Texture {
        id: images_c2a3turbine4_png_texture
        objectName: "images/c2a3turbine4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine4.png"
    }
    Texture {
        id: images_ca1x_w1c_png_texture
        objectName: "images/ca1x_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_w1c.png"
    }
    Texture {
        id: images__abutton4_png_texture
        objectName: "images/+abutton4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton4.png"
    }
    Texture {
        id: images__a_drkmtls1_png_texture
        objectName: "images/+a~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~drkmtls1.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_tnnl_lgt1_png_texture
        objectName: "images/+a~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt1.png"
    }
    Texture {
        id: images__a_tnnl_lgt4_png_texture
        objectName: "images/+a~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt4.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model4__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model5__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model22__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model38__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model38_tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: model43_babtech_dr4b_material
        objectName: "babtech_dr4b"
        frameMaps: [{ colorMap: images_babtech_dr4b_png_texture }]
    }
    BrushMaterial {
        id: model43_basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: model43_skkylite_material
        objectName: "skkylite"
        frameMaps: [{ colorMap: images_skkylite_png_texture }]
    }
    BrushMaterial {
        id: model44__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model47__0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: model47_c2a3turbine1_material
        objectName: "c2a3turbine1"
        frameMaps: [{ colorMap: images_c2a3turbine1_png_texture }]
    }
    BrushMaterial {
        id: model47_tnnl_w12b_material
        objectName: "tnnl_w12b"
        frameMaps: [{ colorMap: images_tnnl_w12b_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4_material
        objectName: "babtech_dr4"
        frameMaps: [{ colorMap: images_babtech_dr4_png_texture }]
    }
    BrushMaterial {
        id: _0button4_material
        objectName: "+0button4"
        frameMaps: [{ colorMap: images__0button4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton4_png_texture }]
    }
    BrushMaterial {
        id: out_wd_material
        objectName: "out_wd"
        frameMaps: [{ colorMap: images_out_wd_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent3_material
        objectName: "pfab_vent3"
        frameMaps: [{ colorMap: images_pfab_vent3_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent2_material
        objectName: "pfab_vent2"
        frameMaps: [{ colorMap: images_pfab_vent2_png_texture }]
    }
    WaterMaterial {
        id: _watergreen_material
        objectName: "!watergreen"
        colorMap: images__watergreen_png_texture
        waterColor: "#212910"
    }
    BrushMaterial {
        id: _ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: xcrate10b_material
        objectName: "xcrate10b"
        frameMaps: [{ colorMap: images_xcrate10b_png_texture }]
    }
    BrushMaterial {
        id: xcrate10c_material
        objectName: "xcrate10c"
        frameMaps: [{ colorMap: images_xcrate10c_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad3_material
        objectName: "lab1_gad3"
        frameMaps: [{ colorMap: images_lab1_gad3_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con_material
        objectName: "ca1x_con"
        frameMaps: [{ colorMap: images_ca1x_con_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1a_material
        objectName: "silo2_brd1a"
        frameMaps: [{ colorMap: images_silo2_brd1a_png_texture }]
    }
    BrushMaterial {
        id: sign73_material
        objectName: "sign73"
        frameMaps: [{ colorMap: images_sign73_png_texture }]
    }
    BrushMaterial {
        id: out_snd2c_material
        objectName: "out_snd2c"
        frameMaps: [{ colorMap: images_out_snd2c_png_texture }]
    }
    BrushMaterial {
        id: grate_rust_material
        objectName: "grate_rust"
        frameMaps: [{ colorMap: images_grate_rust_png_texture }]
    }
    BrushMaterial {
        id: generic86d_material
        objectName: "generic86d"
        frameMaps: [{ colorMap: images_generic86d_png_texture }]
    }
    BrushMaterial {
        id: generic86_material
        objectName: "generic86"
        frameMaps: [{ colorMap: images_generic86_png_texture }]
    }
    BrushMaterial {
        id: generic039_material
        objectName: "generic039"
        frameMaps: [{ colorMap: images_generic039_png_texture }]
    }
    BrushMaterial {
        id: generic036_material
        objectName: "generic036"
        frameMaps: [{ colorMap: images_generic036_png_texture }]
    }
    BrushMaterial {
        id: generic015h_material
        objectName: "generic015h"
        frameMaps: [{ colorMap: images_generic015h_png_texture }]
    }
    BrushMaterial {
        id: duct_wall03_material
        objectName: "duct_wall03"
        frameMaps: [{ colorMap: images_duct_wall03_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord12_material
        objectName: "drkmtlt_bord12"
        frameMaps: [{ colorMap: images_drkmtlt_bord12_png_texture }]
    }
    BrushMaterial {
        id: crete4_stp01_material
        objectName: "crete4_stp01"
        frameMaps: [{ colorMap: images_crete4_stp01_png_texture }]
    }
    BrushMaterial {
        id: crete4w3_material
        objectName: "crete4w3"
        frameMaps: [{ colorMap: images_crete4w3_png_texture }]
    }
    BrushMaterial {
        id: ca1x_w1c_material
        objectName: "ca1x_w1c"
        frameMaps: [{ colorMap: images_ca1x_w1c_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1b_material
        objectName: "silo2_brd1b"
        frameMaps: [{ colorMap: images_silo2_brd1b_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine4_material
        objectName: "c2a3turbine4"
        frameMaps: [{ colorMap: images_c2a3turbine4_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine1_material
        objectName: "c2a3turbine1"
        frameMaps: [{ colorMap: images_c2a3turbine1_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo2_material
        objectName: "c1a4_silo2"
        frameMaps: [{ colorMap: images_c1a4_silo2_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4b_material
        objectName: "babtech_dr4b"
        frameMaps: [{ colorMap: images_babtech_dr4b_png_texture }]
    }
    BrushMaterial {
        id: babtech9d_material
        objectName: "babtech9d"
        frameMaps: [{ colorMap: images_babtech9d_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_w13_material
        objectName: "-0fifties_w13"
        frameMaps: [{ colorMap: images__0fifties_w13_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
    }
    BrushMaterial {
        id: c1a4_fan_material
        objectName: "c1a4_fan"
        frameMaps: [{ colorMap: images_c1a4_fan_png_texture }]
    }
    BrushMaterial {
        id: baseflr02_material
        objectName: "baseflr02"
        frameMaps: [{ colorMap: images_baseflr02_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: baseflr01_material
        objectName: "baseflr01"
        frameMaps: [{ colorMap: images_baseflr01_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent1_material
        objectName: "pfab_vent1"
        frameMaps: [{ colorMap: images_pfab_vent1_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c2_material
        objectName: "tnnl_w12c2"
        frameMaps: [{ colorMap: images_tnnl_w12c2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12b_material
        objectName: "tnnl_w12b"
        frameMaps: [{ colorMap: images_tnnl_w12b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12_material
        objectName: "tnnl_w12"
        frameMaps: [{ colorMap: images_tnnl_w12_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7c_material
        objectName: "tnnl_flr7c"
        frameMaps: [{ colorMap: images_tnnl_flr7c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7a_material
        objectName: "tnnl_flr7a"
        frameMaps: [{ colorMap: images_tnnl_flr7a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: stripes3_material
        objectName: "stripes3"
        frameMaps: [{ colorMap: images_stripes3_png_texture }]
    }
    BrushMaterial {
        id: skkylite_material
        objectName: "skkylite"
        frameMaps: [{ colorMap: images_skkylite_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a4e_root
        objectName: "c1a4e_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a4e_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a4e
                castsShadows: false
                objectName: "c1a4e"
                source: "meshes/c1a4e_mesh.mesh"
                materials: [
                    _watergreen_material,
                    _0_drkmtls1_material,
                    _0_fifties_lgt2_material,
                    _0_generic86r_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt4_material,
                    _0fifties_w13_material,
                    babtech9d_material,
                    babtech_dr4b_material,
                    basetrim02_material,
                    c1a4_silo2_material,
                    c2a3turbine1_material,
                    c2a3turbine2_material,
                    c2a3turbine4_material,
                    ca1x_con_material,
                    ca1x_w1c_material,
                    crete4w3_material,
                    crete4_stp01_material,
                    drkmtlt_bord12_material,
                    duct_wall03_material,
                    generic015h_material,
                    generic036_material,
                    generic039_material,
                    generic86_material,
                    generic86d_material,
                    grate_rust_material,
                    out_snd2c_material,
                    sign73_material,
                    silo2_brd1a_material,
                    silo2_brd1b_material,
                    silo2_c1c_material,
                    skkylite_material,
                    stripes3_material,
                    tnnl_flr4_material,
                    tnnl_flr7a_material,
                    tnnl_flr7c_material,
                    tnnl_swrc1_material,
                    tnnl_w12_material,
                    tnnl_w12b_material,
                    tnnl_w12c2_material,
                    black_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(-3.36, -18.15, -15.03)
            shape: MeshShape { source: "meshes/c1a4_fan_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_fan_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_fan_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a3turbine4_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a3turbine4_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine4_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: ConvexHullShape { source: "meshes/baseflr01_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/baseflr01_mesh.mesh"
                castsShadows: false
                materials: [
                    baseflr01_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    model4__ladder1_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh101.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh101.mesh"
                castsShadows: false
                materials: [
                    model5__ladder1_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a3turbine4_mesh103.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a3turbine4_mesh103.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine4_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a3turbine4_mesh105.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a3turbine4_mesh105.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine4_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: ConvexHullShape { source: "meshes/_8_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_8_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr7c_material,
                    black_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine4_mesh109.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine4_mesh109.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine4_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: ConvexHullShape { source: "meshes/baseflr02_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/baseflr02_mesh.mesh"
                castsShadows: false
                materials: [
                    baseflr02_material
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
                    pfab_vent1_material,
                    pfab_vent2_material,
                    pfab_vent3_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh129.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh129.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh131.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh131.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh133.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh133.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh135.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh135.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh137.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh139.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh141.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh141.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: ConvexHullShape { source: "meshes/baseflr02_mesh143.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/baseflr02_mesh143.mesh"
                castsShadows: false
                materials: [
                    baseflr02_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model22__grate4a_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: ConvexHullShape { source: "meshes/baseflr01_mesh149.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/baseflr01_mesh149.mesh"
                castsShadows: false
                materials: [
                    baseflr01_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/_24_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    pfab_vent1_material,
                    pfab_vent2_material,
                    pfab_vent3_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh153.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh155.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh157.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh157.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh159.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh159.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh161.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh163.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh165.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh165.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh167.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh167.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh169.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh171.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh171.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh173.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh173.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh175.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh175.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh177.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh177.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/_38_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_38_mesh.mesh"
                castsShadows: false
                materials: [
                    model38__0_fifties_lgt2_material,
                    model38_tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/_39_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_39_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gad3_material,
                    tnnl_w12b_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/_40_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_40_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gad3_material,
                    tnnl_w12b_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/_41_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_41_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4_material,
                    basetrim02_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: ConvexHullShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/_43_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_43_mesh.mesh"
                castsShadows: false
                materials: [
                    model43_babtech_dr4b_material,
                    model43_basetrim02_material,
                    model43_skkylite_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/_ladder2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder2_mesh.mesh"
                castsShadows: false
                materials: [
                    model44__ladder2_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh201.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh201.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: MeshShape { source: "meshes/_46_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_46_mesh.mesh"
                castsShadows: false
                materials: [
                    xcrate10b_material,
                    xcrate10c_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/_47_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_47_mesh.mesh"
                castsShadows: false
                materials: [
                    model47__0_tnnl_lgt4_material,
                    model47_c2a3turbine1_material,
                    model47_tnnl_w12b_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/_48_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_48_mesh.mesh"
                castsShadows: false
                materials: [
                    _0button4_material,
                    c2a3turbine2_material
                ]
            }
        }
    }

    // Animations:
}
