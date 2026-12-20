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
    property alias model_49: _49
    property alias model_50: _50
    property alias model_51: _51
    property alias model_52: _52
    property alias model_53: _53
    property alias model_54: _54
    property alias model_55: _55
    property alias model_56: _56
    property alias model_57: _57
    property alias model_58: _58
    property alias model_59: _59
    property alias model_60: _60
    property alias model_61: _61
    property alias model_62: _62
    property alias model_63: _63
    property alias model_64: _64
    property alias model_65: _65
    property alias model_66: _66
    property alias model_67: _67
    property alias model_68: _68
    property alias model_69: _69
    property alias model_70: _70
    property alias model_71: _71
    property alias model_72: _72
    property alias model_73: _73
    property alias model_74: _74
    property alias model_75: _75
    property alias model_76: _76
    property alias model_77: _77
    property alias model_78: _78
    property alias model_79: _79
    property alias model_80: _80
    property alias model_81: _81
    property alias model_82: _82
    property alias model_83: _83
    property alias model_84: _84
    property alias model_85: _85
    // Resources
    Texture {
        id: images_lab1_stair2a_png_texture
        objectName: "images/lab1_stair2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2a.png"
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
        id: images_silo2_p2_png_texture
        objectName: "images/silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_p2.png"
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
        id: images_pfab_vent1_png_texture
        objectName: "images/pfab_vent1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent1.png"
    }
    Texture {
        id: images_out_wall9_png_texture
        objectName: "images/out_wall9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall9.png"
    }
    Texture {
        id: images_out_wall8_png_texture
        objectName: "images/out_wall8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall8.png"
    }
    Texture {
        id: images_out_snd2c_png_texture
        objectName: "images/out_snd2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snd2c.png"
    }
    Texture {
        id: images_out_boxa_png_texture
        objectName: "images/out_boxa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_boxa.png"
    }
    Texture {
        id: images_lab2_w6b_png_texture
        objectName: "images/lab2_w6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab2_w6b.png"
    }
    Texture {
        id: images_tnnl_flr12a_png_texture
        objectName: "images/tnnl_flr12a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr12a.png"
    }
    Texture {
        id: images_grate_rust_png_texture
        objectName: "images/grate_rust.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grate_rust.png"
    }
    Texture {
        id: images_generic86_png_texture
        objectName: "images/generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86.png"
    }
    Texture {
        id: images_generic036_png_texture
        objectName: "images/generic036.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic036.png"
    }
    Texture {
        id: images_generic025_png_texture
        objectName: "images/generic025.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic025.png"
    }
    Texture {
        id: images_generic015h_png_texture
        objectName: "images/generic015h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015h.png"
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
        id: images_crete4w3_png_texture
        objectName: "images/crete4w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4w3.png"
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
        id: images_c1a4_w6_png_texture
        objectName: "images/c1a4_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_w6.png"
    }
    Texture {
        id: images__ladder2_png_texture
        objectName: "images/_ladder2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2.png"
    }
    Texture {
        id: images_xcrate10c_png_texture
        objectName: "images/xcrate10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10c.png"
    }
    Texture {
        id: images_xcrate10b_png_texture
        objectName: "images/xcrate10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10b.png"
    }
    Texture {
        id: images__rail1c_png_texture
        objectName: "images/_rail1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1c.png"
    }
    Texture {
        id: images_elev1_flr_png_texture
        objectName: "images/elev1_flr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_flr.png"
    }
    Texture {
        id: images__ac1a4_swtch2_png_texture
        objectName: "images/+ac1a4_swtch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ac1a4_swtch2.png"
    }
    Texture {
        id: images__ac1a4_swtch3_png_texture
        objectName: "images/+ac1a4_swtch3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ac1a4_swtch3.png"
    }
    Texture {
        id: images_out_wd_png_texture
        objectName: "images/out_wd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wd.png"
    }
    Texture {
        id: images__light3e_png_texture
        objectName: "images/~light3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3e.png"
    }
    Texture {
        id: images_lab1_gad3_png_texture
        objectName: "images/lab1_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad3.png"
    }
    Texture {
        id: images_sign85_png_texture
        objectName: "images/sign85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign85.png"
    }
    Texture {
        id: images_c1a4_sign2_png_texture
        objectName: "images/c1a4_sign2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_sign2.png"
    }
    Texture {
        id: images_babtech_dr4_png_texture
        objectName: "images/babtech_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4.png"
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
        id: images_yellow_png_texture
        objectName: "images/yellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/yellow.png"
    }
    Texture {
        id: images_pfab_vent3_png_texture
        objectName: "images/pfab_vent3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent3.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_tnnl_w12c_png_texture
        objectName: "images/tnnl_w12c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c.png"
    }
    Texture {
        id: images_tnnl_w12b_png_texture
        objectName: "images/tnnl_w12b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12b.png"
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
        id: images_tnnl_flr6b_png_texture
        objectName: "images/tnnl_flr6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr6b.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images__0fifties_w13_png_texture
        objectName: "images/-0fifties_w13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_w13.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images_c1a1_bktb_png_texture
        objectName: "images/c1a1_bktb.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_bktb.png"
    }
    Texture {
        id: images__0c1a4_fuel_png_texture
        objectName: "images/-0c1a4_fuel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c1a4_fuel.png"
    }
    Texture {
        id: images_baseflr01_png_texture
        objectName: "images/baseflr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/baseflr01.png"
    }
    Texture {
        id: images_c1a1_flr1_png_texture
        objectName: "images/c1a1_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr1.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_c1a4b_w2_png_texture
        objectName: "images/c1a4b_w2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w2.png"
    }
    Texture {
        id: images_babtech_dr4b_png_texture
        objectName: "images/babtech_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4b.png"
    }
    Texture {
        id: images__0c1a4_oxy_png_texture
        objectName: "images/-0c1a4_oxy.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c1a4_oxy.png"
    }
    Texture {
        id: images_c1a4b_w3b_png_texture
        objectName: "images/c1a4b_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3b.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_c1a4_c1c_png_texture
        objectName: "images/c1a4_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_c1c.png"
    }
    Texture {
        id: images_babtech9d_png_texture
        objectName: "images/babtech9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech9d.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_c1a4_fuel2_png_texture
        objectName: "images/c1a4_fuel2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_fuel2.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images__0fifties_case2_png_texture
        objectName: "images/-0fifties_case2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_case2.png"
    }
    Texture {
        id: images_babtech7c1_png_texture
        objectName: "images/babtech7c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech7c1.png"
    }
    Texture {
        id: images_c1a4_oxy2_png_texture
        objectName: "images/c1a4_oxy2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_oxy2.png"
    }
    Texture {
        id: images_c1a4_swtch3_png_texture
        objectName: "images/c1a4_swtch3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_swtch3.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images_c1a4_swtch2_png_texture
        objectName: "images/c1a4_swtch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_swtch2.png"
    }
    Texture {
        id: images__0c1a4_swtch2_png_texture
        objectName: "images/+0c1a4_swtch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0c1a4_swtch2.png"
    }
    Texture {
        id: images__0c1a4_swtch3_png_texture
        objectName: "images/+0c1a4_swtch3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0c1a4_swtch3.png"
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
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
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
        id: model3_yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: model6_yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: model10_pfab_vent1_material
        objectName: "pfab_vent1"
        frameMaps: [{ colorMap: images_pfab_vent1_png_texture }]
    }
    BrushMaterial {
        id: model10__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model12_yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: model20__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: model21__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: model35_pfab_vent1_material
        objectName: "pfab_vent1"
        frameMaps: [{ colorMap: images_pfab_vent1_png_texture }]
    }
    BrushMaterial {
        id: model35__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model37_pfab_vent1_material
        objectName: "pfab_vent1"
        frameMaps: [{ colorMap: images_pfab_vent1_png_texture }]
    }
    BrushMaterial {
        id: model37__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model52_out_wall8_material
        objectName: "out_wall8"
        frameMaps: [{ colorMap: images_out_wall8_png_texture }]
    }
    BrushMaterial {
        id: model52__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: model53_out_wall8_material
        objectName: "out_wall8"
        frameMaps: [{ colorMap: images_out_wall8_png_texture }]
    }
    BrushMaterial {
        id: model53__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: model65_babtech_dr4b_material
        objectName: "babtech_dr4b"
        frameMaps: [{ colorMap: images_babtech_dr4b_png_texture }]
    }
    BrushMaterial {
        id: model65_basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: model65_skkylite_material
        objectName: "skkylite"
        frameMaps: [{ colorMap: images_skkylite_png_texture }]
    }
    BrushMaterial {
        id: model66__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model66_tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: model68__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model71_pfab_vent1_material
        objectName: "pfab_vent1"
        frameMaps: [{ colorMap: images_pfab_vent1_png_texture }]
    }
    BrushMaterial {
        id: model71__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model72__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model84__light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: model84__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: model85__0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: model85__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: out_wd_material
        objectName: "out_wd"
        frameMaps: [{ colorMap: images_out_wd_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad3_material
        objectName: "lab1_gad3"
        frameMaps: [{ colorMap: images_lab1_gad3_png_texture }]
    }
    BrushMaterial {
        id: _light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: _rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: xcrate10b_material
        objectName: "xcrate10b"
        frameMaps: [{ colorMap: images_xcrate10b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: xcrate10c_material
        objectName: "xcrate10c"
        frameMaps: [{ colorMap: images_xcrate10c_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
    }
    BrushMaterial {
        id: elev1_flr_material
        objectName: "elev1_flr"
        frameMaps: [{ colorMap: images_elev1_flr_png_texture }]
    }
    BrushMaterial {
        id: _ac1a4_swtch3_material
        objectName: "+ac1a4_swtch3"
        frameMaps: [{ colorMap: images__ac1a4_swtch3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0c1a4_swtch3_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: _ac1a4_swtch2_material
        objectName: "+ac1a4_swtch2"
        frameMaps: [{ colorMap: images__ac1a4_swtch2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0c1a4_swtch2_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1a_material
        objectName: "silo2_brd1a"
        frameMaps: [{ colorMap: images_silo2_brd1a_png_texture }]
    }
    BrushMaterial {
        id: lab2_w6b_material
        objectName: "lab2_w6b"
        frameMaps: [{ colorMap: images_lab2_w6b_png_texture }]
    }
    BrushMaterial {
        id: out_boxa_material
        objectName: "out_boxa"
        frameMaps: [{ colorMap: images_out_boxa_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr1_material
        objectName: "c1a1_flr1"
        frameMaps: [{ colorMap: images_c1a1_flr1_png_texture }]
    }
    BrushMaterial {
        id: out_snd2c_material
        objectName: "out_snd2c"
        frameMaps: [{ colorMap: images_out_snd2c_png_texture }]
    }
    BrushMaterial {
        id: out_wall8_material
        objectName: "out_wall8"
        frameMaps: [{ colorMap: images_out_wall8_png_texture }]
    }
    BrushMaterial {
        id: c1a1_bktb_material
        objectName: "c1a1_bktb"
        frameMaps: [{ colorMap: images_c1a1_bktb_png_texture }]
    }
    BrushMaterial {
        id: out_wall9_material
        objectName: "out_wall9"
        frameMaps: [{ colorMap: images_out_wall9_png_texture }]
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
        id: sign73_material
        objectName: "sign73"
        frameMaps: [{ colorMap: images_sign73_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w2_material
        objectName: "c1a4b_w2"
        frameMaps: [{ colorMap: images_c1a4b_w2_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1b_material
        objectName: "silo2_brd1b"
        frameMaps: [{ colorMap: images_silo2_brd1b_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: baseflr01_material
        objectName: "baseflr01"
        frameMaps: [{ colorMap: images_baseflr01_png_texture }]
    }
    BrushMaterial {
        id: silo2_p2_material
        objectName: "silo2_p2"
        frameMaps: [{ colorMap: images_silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: skkylite_material
        objectName: "skkylite"
        frameMaps: [{ colorMap: images_skkylite_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4b_material
        objectName: "babtech_dr4b"
        frameMaps: [{ colorMap: images_babtech_dr4b_png_texture }]
    }
    BrushMaterial {
        id: stripes3_material
        objectName: "stripes3"
        frameMaps: [{ colorMap: images_stripes3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr12a_material
        objectName: "tnnl_flr12a"
        frameMaps: [{ colorMap: images_tnnl_flr12a_png_texture }]
    }
    BrushMaterial {
        id: duct_wall03_material
        objectName: "duct_wall03"
        frameMaps: [{ colorMap: images_duct_wall03_png_texture }]
    }
    BrushMaterial {
        id: c1a4_w6_material
        objectName: "c1a4_w6"
        frameMaps: [{ colorMap: images_c1a4_w6_png_texture }]
    }
    BrushMaterial {
        id: c1a4_swtch3_material
        objectName: "c1a4_swtch3"
        frameMaps: [{ colorMap: images_c1a4_swtch3_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con_material
        objectName: "ca1x_con"
        frameMaps: [{ colorMap: images_ca1x_con_png_texture }]
    }
    BrushMaterial {
        id: c1a4_swtch2_material
        objectName: "c1a4_swtch2"
        frameMaps: [{ colorMap: images_c1a4_swtch2_png_texture }]
    }
    BrushMaterial {
        id: crete4w3_material
        objectName: "crete4w3"
        frameMaps: [{ colorMap: images_crete4w3_png_texture }]
    }
    BrushMaterial {
        id: crete4_stp01_material
        objectName: "crete4_stp01"
        frameMaps: [{ colorMap: images_crete4_stp01_png_texture }]
    }
    BrushMaterial {
        id: c1a4_oxy2_material
        objectName: "c1a4_oxy2"
        frameMaps: [{ colorMap: images_c1a4_oxy2_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord12_material
        objectName: "drkmtlt_bord12"
        frameMaps: [{ colorMap: images_drkmtlt_bord12_png_texture }]
    }
    BrushMaterial {
        id: babtech9d_material
        objectName: "babtech9d"
        frameMaps: [{ colorMap: images_babtech9d_png_texture }]
    }
    BrushMaterial {
        id: c1a4_fuel2_material
        objectName: "c1a4_fuel2"
        frameMaps: [{ colorMap: images_c1a4_fuel2_png_texture }]
    }
    BrushMaterial {
        id: generic015h_material
        objectName: "generic015h"
        frameMaps: [{ colorMap: images_generic015h_png_texture }]
    }
    BrushMaterial {
        id: generic025_material
        objectName: "generic025"
        frameMaps: [{ colorMap: images_generic025_png_texture }]
    }
    BrushMaterial {
        id: c1a4_c1c_material
        objectName: "c1a4_c1c"
        frameMaps: [{ colorMap: images_c1a4_c1c_png_texture }]
    }
    BrushMaterial {
        id: generic036_material
        objectName: "generic036"
        frameMaps: [{ colorMap: images_generic036_png_texture }]
    }
    BrushMaterial {
        id: generic86_material
        objectName: "generic86"
        frameMaps: [{ colorMap: images_generic86_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3b_material
        objectName: "c1a4b_w3b"
        frameMaps: [{ colorMap: images_c1a4b_w3b_png_texture }]
    }
    BrushMaterial {
        id: grate_rust_material
        objectName: "grate_rust"
        frameMaps: [{ colorMap: images_grate_rust_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2a_material
        objectName: "lab1_stair2a"
        frameMaps: [{ colorMap: images_lab1_stair2a_png_texture }]
    }
    WaterMaterial {
        id: _watergreen_material
        objectName: "!watergreen"
        colorMap: images__watergreen_png_texture
        waterColor: "#212910"
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: _ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4_material
        objectName: "babtech_dr4"
        frameMaps: [{ colorMap: images_babtech_dr4_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: c1a4_sign2_material
        objectName: "c1a4_sign2"
        frameMaps: [{ colorMap: images_c1a4_sign2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12b_material
        objectName: "tnnl_w12b"
        frameMaps: [{ colorMap: images_tnnl_w12b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr6b_material
        objectName: "tnnl_flr6b"
        frameMaps: [{ colorMap: images_tnnl_flr6b_png_texture }]
    }
    BrushMaterial {
        id: babtech7c1_material
        objectName: "babtech7c1"
        frameMaps: [{ colorMap: images_babtech7c1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7a_material
        objectName: "tnnl_flr7a"
        frameMaps: [{ colorMap: images_tnnl_flr7a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7c_material
        objectName: "tnnl_flr7c"
        frameMaps: [{ colorMap: images_tnnl_flr7c_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_w13_material
        objectName: "-0fifties_w13"
        frameMaps: [{ colorMap: images__0fifties_w13_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12_material
        objectName: "tnnl_w12"
        frameMaps: [{ colorMap: images_tnnl_w12_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_case2_material
        objectName: "-0fifties_case2"
        frameMaps: [{ colorMap: images__0fifties_case2_png_texture }]
    }
    BrushMaterial {
        id: sign85_material
        objectName: "sign85"
        frameMaps: [{ colorMap: images_sign85_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c_material
        objectName: "tnnl_w12c"
        frameMaps: [{ colorMap: images_tnnl_w12c_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_oxy_material
        objectName: "-0c1a4_oxy"
        frameMaps: [{ colorMap: images__0c1a4_oxy_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent3_material
        objectName: "pfab_vent3"
        frameMaps: [{ colorMap: images_pfab_vent3_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_fuel_material
        objectName: "-0c1a4_fuel"
        frameMaps: [{ colorMap: images__0c1a4_fuel_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a4d_root
        objectName: "c1a4d_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a4d_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a4d
                castsShadows: false
                objectName: "c1a4d"
                source: "meshes/c1a4d_mesh.mesh"
                materials: [
                    _0_drkmtls1_material,
                    _0_fifties_lgt2_material,
                    _0_fifts_lght01_material,
                    _0_generic86_material,
                    _0_generic86r_material,
                    _0_light5a_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt4_material,
                    _0c1a4_fuel_material,
                    _0c1a4_oxy_material,
                    _0fifties_case2_material,
                    _0fifties_w13_material,
                    babtech7c1_material,
                    babtech9d_material,
                    babtech_dr4b_material,
                    baseflr01_material,
                    basetrim02_material,
                    black_material,
                    c1a1_bktb_material,
                    c1a1_flr1_material,
                    c1a4b_w2_material,
                    c1a4b_w3b_material,
                    c1a4_c1c_material,
                    c1a4_fuel2_material,
                    c1a4_oxy2_material,
                    c1a4_swtch2_material,
                    c1a4_swtch3_material,
                    c1a4_w6_material,
                    c2a3turbine2_material,
                    ca1x_con_material,
                    crete4w3_material,
                    crete4_stp01_material,
                    drkmtlt_bord12_material,
                    duct_wall03_material,
                    generic015h_material,
                    generic025_material,
                    generic036_material,
                    generic86_material,
                    grate_rust_material,
                    lab1_stair2a_material,
                    lab2_w6b_material,
                    out_boxa_material,
                    out_snd2c_material,
                    out_wall8_material,
                    out_wall9_material,
                    pfab_vent1_material,
                    sign73_material,
                    silo2_brd1a_material,
                    silo2_brd1b_material,
                    silo2_c1c_material,
                    silo2_p2_material,
                    skkylite_material,
                    stripes3_material,
                    tnnl_flr12a_material,
                    tnnl_flr4_material,
                    tnnl_flr6b_material,
                    tnnl_flr7a_material,
                    tnnl_flr7c_material,
                    tnnl_swrc1_material,
                    tnnl_w12_material,
                    tnnl_w12b_material,
                    tnnl_w12c_material,
                    _light3c_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    pfab_vent1_material,
                    pfab_vent3_material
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
                    drkmtlt_bord12_material,
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/yellow_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/yellow_mesh.mesh"
                castsShadows: false
                materials: [
                    model3_yellow_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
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
            id: _5
            objectName: "_5"
            userData: world
            shape: ConvexHullShape { source: "meshes/_watergreen_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_watergreen_mesh.mesh"
                castsShadows: false
                materials: [
                    _watergreen_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/yellow_mesh147.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/yellow_mesh147.mesh"
                castsShadows: false
                materials: [
                    model6_yellow_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: ConvexHullShape { source: "meshes/_watergreen_mesh149.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_watergreen_mesh149.mesh"
                castsShadows: false
                materials: [
                    _watergreen_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: ConvexHullShape { source: "meshes/_watergreen_mesh151.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_watergreen_mesh151.mesh"
                castsShadows: false
                materials: [
                    _watergreen_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: ConvexHullShape { source: "meshes/_watergreen_mesh153.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_watergreen_mesh153.mesh"
                castsShadows: false
                materials: [
                    _watergreen_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_10_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    model10_pfab_vent1_material,
                    model10__ladder2_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh159.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh159.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/yellow_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/yellow_mesh161.mesh"
                castsShadows: false
                materials: [
                    model12_yellow_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh163.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/_0fifties_w13_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0fifties_w13_mesh.mesh"
                castsShadows: false
                materials: [
                    _0fifties_w13_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh167.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh167.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh169.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/_17_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_17_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4_material,
                    basetrim02_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_sign2_material,
                    sign85_material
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
                    lab1_gad3_material,
                    tnnl_w12b_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/_light3e_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_light3e_mesh.mesh"
                castsShadows: false
                materials: [
                    model20__light3e_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/_light3e_mesh189.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_light3e_mesh189.mesh"
                castsShadows: false
                materials: [
                    model21__light3e_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/silo2_p2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/silo2_p2_mesh.mesh"
                castsShadows: false
                materials: [
                    silo2_p2_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/_23_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
            shape: MeshShape { source: "meshes/_24_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    generic015h_material,
                    silo2_brd1a_material,
                    tnnl_flr7c_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/_25_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    generic015h_material,
                    silo2_brd1a_material,
                    tnnl_flr7c_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/_26_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_26_mesh.mesh"
                castsShadows: false
                materials: [
                    silo2_brd1a_material,
                    silo2_p2_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    silo2_brd1a_material,
                    silo2_p2_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/silo2_p2_mesh205.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/silo2_p2_mesh205.mesh"
                castsShadows: false
                materials: [
                    silo2_p2_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/silo2_p2_mesh207.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/silo2_p2_mesh207.mesh"
                castsShadows: false
                materials: [
                    silo2_p2_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh209.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh209.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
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
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh213.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh215.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh215.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: ConvexHullShape { source: "meshes/_34_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_34_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord12_material,
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/_35_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_35_mesh.mesh"
                castsShadows: false
                materials: [
                    model35_pfab_vent1_material,
                    model35__ladder2_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: ConvexHullShape { source: "meshes/drkmtlt_bord12_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/drkmtlt_bord12_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord12_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/_37_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_37_mesh.mesh"
                castsShadows: false
                materials: [
                    model37_pfab_vent1_material,
                    model37__ladder2_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: ConvexHullShape { source: "meshes/drkmtlt_bord12_mesh225.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/drkmtlt_bord12_mesh225.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord12_material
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
                    pfab_vent1_material,
                    pfab_vent3_material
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
                    pfab_vent1_material,
                    pfab_vent3_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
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
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh235.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh235.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh237.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh237.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh239.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh239.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh241.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh241.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh243.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh243.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh245.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh245.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/out_wd_mesh247.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wd_mesh247.mesh"
                castsShadows: false
                materials: [
                    out_wd_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/_49_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_49_mesh.mesh"
                castsShadows: false
                materials: [
                    _ac1a4_swtch3_material,
                    baseflr01_material,
                    c1a1_bktb_material,
                    c1a1_flr1_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: MeshShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    _ac1a4_swtch2_material,
                    baseflr01_material,
                    c1a1_bktb_material,
                    c1a1_flr1_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: ConvexHullShape { source: "meshes/pfab_vent1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/pfab_vent1_mesh.mesh"
                castsShadows: false
                materials: [
                    pfab_vent1_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            shape: MeshShape { source: "meshes/_52_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_52_mesh.mesh"
                castsShadows: false
                materials: [
                    model52_out_wall8_material,
                    model52__light3e_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: MeshShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    model53_out_wall8_material,
                    model53__light3e_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: MeshShape { source: "meshes/_54_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    _ac1a4_swtch3_material,
                    baseflr01_material,
                    c1a1_bktb_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            shape: MeshShape { source: "meshes/_55_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    _ac1a4_swtch2_material,
                    baseflr01_material,
                    c1a1_bktb_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/_56_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_56_mesh.mesh"
                castsShadows: false
                materials: [
                    elev1_flr_material,
                    lab1_stair2a_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/c1a4_fuel2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_fuel2_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_fuel2_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/c1a4_fuel2_mesh273.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4_fuel2_mesh273.mesh"
                castsShadows: false
                materials: [
                    c1a4_fuel2_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/c1a1_bktb_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1_bktb_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_bktb_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: MeshShape { source: "meshes/_60_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_60_mesh.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_fuel_material,
                    _0c1a4_oxy_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/_61_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_61_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gad3_material,
                    tnnl_w12b_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/_62_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_62_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gad3_material,
                    tnnl_w12b_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/_63_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_63_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4_material,
                    basetrim02_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: ConvexHullShape { source: "meshes/_64_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_64_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            shape: MeshShape { source: "meshes/_65_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_65_mesh.mesh"
                castsShadows: false
                materials: [
                    model65_babtech_dr4b_material,
                    model65_basetrim02_material,
                    model65_skkylite_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/_66_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_66_mesh.mesh"
                castsShadows: false
                materials: [
                    model66__0_fifties_lgt2_material,
                    model66_tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/_ladder2_mesh293.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder2_mesh293.mesh"
                castsShadows: false
                materials: [
                    model68__ladder2_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/_69_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_69_mesh.mesh"
                castsShadows: false
                materials: [
                    pfab_vent1_material,
                    pfab_vent3_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh297.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh297.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/_71_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_71_mesh.mesh"
                castsShadows: false
                materials: [
                    model71_pfab_vent1_material,
                    model71__ladder2_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh.mesh"
                castsShadows: false
                materials: [
                    model72__rail1c_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/_73_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_73_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fifties_lgt2_material,
                    _0fifties_w13_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/_74_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fifties_lgt2_material,
                    _0fifties_w13_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: MeshShape { source: "meshes/_75_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_75_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fifties_lgt2_material,
                    _0fifties_w13_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/_76_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_76_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fifties_lgt2_material,
                    _0fifties_w13_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: MeshShape { source: "meshes/_77_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_77_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fifties_lgt2_material,
                    _0fifties_w13_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            shape: MeshShape { source: "meshes/_78_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_78_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fifties_lgt2_material,
                    _0fifties_w13_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            shape: MeshShape { source: "meshes/_79_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_79_mesh.mesh"
                castsShadows: false
                materials: [
                    xcrate10b_material,
                    xcrate10c_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            shape: MeshShape { source: "meshes/_80_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_80_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            shape: MeshShape { source: "meshes/_81_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_81_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: ConvexHullShape { source: "meshes/_82_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_82_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: ConvexHullShape { source: "meshes/_83_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_83_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/_84_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_84_mesh.mesh"
                castsShadows: false
                materials: [
                    model84__light3c_material,
                    model84__light3e_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: MeshShape { source: "meshes/_85_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_85_mesh.mesh"
                castsShadows: false
                materials: [
                    model85__0_tnnl_lgt4_material,
                    model85__light3e_material
                ]
            }
        }
    }

    // Animations:
}
