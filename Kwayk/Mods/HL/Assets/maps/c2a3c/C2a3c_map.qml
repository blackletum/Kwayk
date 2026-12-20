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
    property alias model_86: _86
    property alias model_87: _87
    property alias model_88: _88
    property alias model_89: _89
    property alias model_90: _90
    property alias model_91: _91
    property alias model_92: _92
    property alias model_93: _93
    property alias model_94: _94
    // Resources
    Texture {
        id: images_grate_rust_png_texture
        objectName: "images/grate_rust.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/grate_rust.png"
    }
    Texture {
        id: images__spotred_png_texture
        objectName: "images/~spotred.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotred.png"
    }
    Texture {
        id: images__spotgreen_png_texture
        objectName: "images/~spotgreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotgreen.png"
    }
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images__generic88_png_texture
        objectName: "images/~generic88.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~generic88.png"
    }
    Texture {
        id: images__generic87_png_texture
        objectName: "images/~generic87.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~generic87.png"
    }
    Texture {
        id: images_silo2_wall2a_png_texture
        objectName: "images/silo2_wall2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wall2a.png"
    }
    Texture {
        id: images_silo2_brd1b_png_texture
        objectName: "images/silo2_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_brd1b.png"
    }
    Texture {
        id: images_poster18_png_texture
        objectName: "images/poster18.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster18.png"
    }
    Texture {
        id: images_lab5_c2b_png_texture
        objectName: "images/lab5_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2b.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_generic009_png_texture
        objectName: "images/generic009.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic009.png"
    }
    Texture {
        id: images_frostvat2_png_texture
        objectName: "images/frostvat2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostvat2.png"
    }
    Texture {
        id: images_frostsewceil_png_texture
        objectName: "images/frostsewceil.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostsewceil.png"
    }
    Texture {
        id: images_frostpanel_png_texture
        objectName: "images/frostpanel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostpanel.png"
    }
    Texture {
        id: images_frostgrate_png_texture
        objectName: "images/frostgrate.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostgrate.png"
    }
    Texture {
        id: images_frostfloor_png_texture
        objectName: "images/frostfloor.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostfloor.png"
    }
    Texture {
        id: images_frostdoor_png_texture
        objectName: "images/frostdoor.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostdoor.png"
    }
    Texture {
        id: images_frostceiling_png_texture
        objectName: "images/frostceiling.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostceiling.png"
    }
    Texture {
        id: images_freezer_flr1_png_texture
        objectName: "images/freezer_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezer_flr1.png"
    }
    Texture {
        id: images_freezerpan3_png_texture
        objectName: "images/freezerpan3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerpan3.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_generic034_png_texture
        objectName: "images/generic034.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic034.png"
    }
    Texture {
        id: images_generic034a_png_texture
        objectName: "images/generic034a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic034a.png"
    }
    Texture {
        id: images__grate3a_png_texture
        objectName: "images/_grate3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3a.png"
    }
    Texture {
        id: images__0_drkmtls2c_png_texture
        objectName: "images/+0~drkmtls2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls2c.png"
    }
    Texture {
        id: images_fill3_png_texture
        objectName: "images/fill3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fill3.png"
    }
    Texture {
        id: images__0silo2_p2_png_texture
        objectName: "images/-0silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2.png"
    }
    Texture {
        id: images__0_metalstch2_png_texture
        objectName: "images/+0~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~metalstch2.png"
    }
    Texture {
        id: images_crate03_png_texture
        objectName: "images/crate03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate03.png"
    }
    Texture {
        id: images_crate06_png_texture
        objectName: "images/crate06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate06.png"
    }
    Texture {
        id: images__rustyrungs_png_texture
        objectName: "images/_rustyrungs.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rustyrungs.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images_pfab_dskdrwr_png_texture
        objectName: "images/pfab_dskdrwr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_dskdrwr.png"
    }
    Texture {
        id: images_frostslick_png_texture
        objectName: "images/frostslick.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostslick.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images__0freezer_pan1_png_texture
        objectName: "images/-0freezer_pan1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0freezer_pan1.png"
    }
    Texture {
        id: images__icicle1_png_texture
        objectName: "images/_icicle1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_icicle1.png"
    }
    Texture {
        id: images_generic028c_png_texture
        objectName: "images/generic028c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028c.png"
    }
    Texture {
        id: images__0_lab1_cmp2_png_texture
        objectName: "images/+0~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_cmp2.png"
    }
    Texture {
        id: images_lab1_comp7_png_texture
        objectName: "images/lab1_comp7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp7.png"
    }
    Texture {
        id: images__0_gymlight_png_texture
        objectName: "images/+0~gymlight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~gymlight.png"
    }
    Texture {
        id: images_fill2_png_texture
        objectName: "images/fill2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fill2.png"
    }
    Texture {
        id: images_tech_pan5_png_texture
        objectName: "images/tech_pan5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_pan5.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_c3a2a_w1k_png_texture
        objectName: "images/c3a2a_w1k.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1k.png"
    }
    Texture {
        id: images_c3a2a_pipe2_png_texture
        objectName: "images/c3a2a_pipe2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_pipe2.png"
    }
    Texture {
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images_c3a2a_pipe1_png_texture
        objectName: "images/c3a2a_pipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_pipe1.png"
    }
    Texture {
        id: images_c3a1_w5b_png_texture
        objectName: "images/c3a1_w5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5b.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images_c2a5c_pipe1_png_texture
        objectName: "images/c2a5c_pipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5c_pipe1.png"
    }
    Texture {
        id: images_c2a4_w1h_png_texture
        objectName: "images/c2a4_w1h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_w1h.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images__a_lab1_sw1_png_texture
        objectName: "images/+a~lab1_sw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~lab1_sw1.png"
    }
    Texture {
        id: images_c1a4_fuel3_png_texture
        objectName: "images/c1a4_fuel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_fuel3.png"
    }
    Texture {
        id: images_freezerd1_png_texture
        objectName: "images/freezerd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerd1.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_basetrim01_png_texture
        objectName: "images/basetrim01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim01.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images_babtech_dr1c_png_texture
        objectName: "images/babtech_dr1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr1c.png"
    }
    Texture {
        id: images__0silo2_wall2_png_texture
        objectName: "images/-0silo2_wall2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_wall2.png"
    }
    Texture {
        id: images__0_lab_crt2_png_texture
        objectName: "images/+0~lab_crt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt2.png"
    }
    Texture {
        id: images__0silo2_wall1_png_texture
        objectName: "images/-0silo2_wall1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_wall1.png"
    }
    Texture {
        id: images__0genpipe1_png_texture
        objectName: "images/-0genpipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0genpipe1.png"
    }
    Texture {
        id: images__0c2a4e_w1_png_texture
        objectName: "images/-0c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4e_w1.png"
    }
    Texture {
        id: images__0_light2a_png_texture
        objectName: "images/+0~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light2a.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images_crete4_flr03_png_texture
        objectName: "images/crete4_flr03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr03.png"
    }
    Texture {
        id: images_freezerc3_png_texture
        objectName: "images/freezerc3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerc3.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_ca1x_w1c_png_texture
        objectName: "images/ca1x_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_w1c.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
    }
    Texture {
        id: images__arecharge_png_texture
        objectName: "images/+arecharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+arecharge.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_gymlight_png_texture
        objectName: "images/+a~gymlight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~gymlight.png"
    }
    Texture {
        id: images__a_lab1_cmp2_png_texture
        objectName: "images/+a~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~lab1_cmp2.png"
    }
    Texture {
        id: images__0_lab1_sw1_png_texture
        objectName: "images/+0~lab1_sw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_sw1.png"
    }
    Texture {
        id: images__a_light2a_png_texture
        objectName: "images/+a~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light2a.png"
    }
    Texture {
        id: images__a_metalstch2_png_texture
        objectName: "images/+a~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~metalstch2.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model7_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model8_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model9__icicle1_material
        objectName: "_icicle1"
        frameMaps: [{ colorMap: images__icicle1_png_texture }]
    }
    BrushMaterial {
        id: model10__icicle1_material
        objectName: "_icicle1"
        frameMaps: [{ colorMap: images__icicle1_png_texture }]
    }
    BrushMaterial {
        id: model12__icicle1_material
        objectName: "_icicle1"
        frameMaps: [{ colorMap: images__icicle1_png_texture }]
    }
    BrushMaterial {
        id: model18_c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: model18__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model23_fill3_material
        objectName: "fill3"
        frameMaps: [{ colorMap: images_fill3_png_texture }]
    }
    BrushMaterial {
        id: model24_fill3_material
        objectName: "fill3"
        frameMaps: [{ colorMap: images_fill3_png_texture }]
    }
    BrushMaterial {
        id: model25_fill3_material
        objectName: "fill3"
        frameMaps: [{ colorMap: images_fill3_png_texture }]
    }
    BrushMaterial {
        id: model26_fill3_material
        objectName: "fill3"
        frameMaps: [{ colorMap: images_fill3_png_texture }]
    }
    BrushMaterial {
        id: model27_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model28_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model29_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model30_c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: model30__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model33__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model42__0_drkmtls2c_material
        objectName: "+0~drkmtls2c"
        frameMaps: [{ colorMap: images__0_drkmtls2c_png_texture }]
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: _0_lab_crt2_material
        objectName: "+0~lab_crt2"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0_lab_crt2_png_texture }]
        frameCount: 4
        frameDuration: 100
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: generic034a_material
        objectName: "generic034a"
        frameMaps: [{ colorMap: images_generic034a_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: crate06_material
        objectName: "crate06"
        frameMaps: [{ colorMap: images_crate06_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls2c_material
        objectName: "+0~drkmtls2c"
        frameMaps: [{ colorMap: images__0_drkmtls2c_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2_material
        objectName: "-0silo2_p2"
        frameMaps: [{ colorMap: images__0silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: crate03_material
        objectName: "crate03"
        frameMaps: [{ colorMap: images_crate03_png_texture }]
    }
    BrushMaterial {
        id: _ageneric_113_material
        objectName: "+ageneric_113"
        frameMaps: [{ colorMap: images__ageneric_113_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0generic_113_png_texture }]
        alternateFrameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
    }
    BrushMaterial {
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: _0_lab1_cmp2_material
        objectName: "+0~lab1_cmp2"
        frameMaps: [{ colorMap: images__0_lab1_cmp2_png_texture }]
        frameCount: 3
        alternateFrameMaps: [{ colorMap: images__a_lab1_cmp2_png_texture }]
        frameDuration: 100
    }
    BrushMaterial {
        id: lab1_comp7_material
        objectName: "lab1_comp7"
        frameMaps: [{ colorMap: images_lab1_comp7_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _a_lab1_sw1_material
        objectName: "+a~lab1_sw1"
        frameMaps: [{ colorMap: images__a_lab1_sw1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_lab1_sw1_png_texture }]
    }
    BrushMaterial {
        id: grate_rust_material
        objectName: "grate_rust"
        frameMaps: [{ colorMap: images_grate_rust_png_texture }]
    }
    BrushMaterial {
        id: freezerpan3_material
        objectName: "freezerpan3"
        frameMaps: [{ colorMap: images_freezerpan3_png_texture }]
    }
    BrushMaterial {
        id: freezer_flr1_material
        objectName: "freezer_flr1"
        frameMaps: [{ colorMap: images_freezer_flr1_png_texture }]
    }
    BrushMaterial {
        id: frostceiling_material
        objectName: "frostceiling"
        frameMaps: [{ colorMap: images_frostceiling_png_texture }]
    }
    BrushMaterial {
        id: frostdoor_material
        objectName: "frostdoor"
        frameMaps: [{ colorMap: images_frostdoor_png_texture }]
    }
    BrushMaterial {
        id: frostfloor_material
        objectName: "frostfloor"
        frameMaps: [{ colorMap: images_frostfloor_png_texture }]
    }
    BrushMaterial {
        id: frostgrate_material
        objectName: "frostgrate"
        frameMaps: [{ colorMap: images_frostgrate_png_texture }]
    }
    BrushMaterial {
        id: frostpanel_material
        objectName: "frostpanel"
        frameMaps: [{ colorMap: images_frostpanel_png_texture }]
    }
    BrushMaterial {
        id: frostsewceil_material
        objectName: "frostsewceil"
        frameMaps: [{ colorMap: images_frostsewceil_png_texture }]
    }
    BrushMaterial {
        id: frostvat2_material
        objectName: "frostvat2"
        frameMaps: [{ colorMap: images_frostvat2_png_texture }]
    }
    BrushMaterial {
        id: generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: freezerd1_material
        objectName: "freezerd1"
        frameMaps: [{ colorMap: images_freezerd1_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2b_material
        objectName: "lab5_c2b"
        frameMaps: [{ colorMap: images_lab5_c2b_png_texture }]
    }
    BrushMaterial {
        id: pfab_dskdrwr_material
        objectName: "pfab_dskdrwr"
        frameMaps: [{ colorMap: images_pfab_dskdrwr_png_texture }]
    }
    BrushMaterial {
        id: poster18_material
        objectName: "poster18"
        frameMaps: [{ colorMap: images_poster18_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1b_material
        objectName: "silo2_brd1b"
        frameMaps: [{ colorMap: images_silo2_brd1b_png_texture }]
    }
    BrushMaterial {
        id: silo2_wall2a_material
        objectName: "silo2_wall2a"
        frameMaps: [{ colorMap: images_silo2_wall2a_png_texture }]
    }
    BrushMaterial {
        id: _generic87_material
        objectName: "~generic87"
        frameMaps: [{ colorMap: images__generic87_png_texture }]
    }
    BrushMaterial {
        id: _generic88_material
        objectName: "~generic88"
        frameMaps: [{ colorMap: images__generic88_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: c2a4_w1h_material
        objectName: "c2a4_w1h"
        frameMaps: [{ colorMap: images_c2a4_w1h_png_texture }]
    }
    BrushMaterial {
        id: _0_light2a_material
        objectName: "+0~light2a"
        frameMaps: [{ colorMap: images__0_light2a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light2a_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4e_w1_material
        objectName: "-0c2a4e_w1"
        frameMaps: [{ colorMap: images__0c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: _0genpipe1_material
        objectName: "-0genpipe1"
        frameMaps: [{ colorMap: images__0genpipe1_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_wall1_material
        objectName: "-0silo2_wall1"
        frameMaps: [{ colorMap: images__0silo2_wall1_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_wall2_material
        objectName: "-0silo2_wall2"
        frameMaps: [{ colorMap: images__0silo2_wall2_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr1c_material
        objectName: "babtech_dr1c"
        frameMaps: [{ colorMap: images_babtech_dr1c_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: basetrim01_material
        objectName: "basetrim01"
        frameMaps: [{ colorMap: images_basetrim01_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: c1a4_fuel3_material
        objectName: "c1a4_fuel3"
        frameMaps: [{ colorMap: images_c1a4_fuel3_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: _spotgreen_material
        objectName: "~spotgreen"
        frameMaps: [{ colorMap: images__spotgreen_png_texture }]
    }
    BrushMaterial {
        id: c2a5c_pipe1_material
        objectName: "c2a5c_pipe1"
        frameMaps: [{ colorMap: images_c2a5c_pipe1_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5b_material
        objectName: "c3a1_w5b"
        frameMaps: [{ colorMap: images_c3a1_w5b_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_pipe1_material
        objectName: "c3a2a_pipe1"
        frameMaps: [{ colorMap: images_c3a2a_pipe1_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_pipe2_material
        objectName: "c3a2a_pipe2"
        frameMaps: [{ colorMap: images_c3a2a_pipe2_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1k_material
        objectName: "c3a2a_w1k"
        frameMaps: [{ colorMap: images_c3a2a_w1k_png_texture }]
    }
    BrushMaterial {
        id: ca1x_w1c_material
        objectName: "ca1x_w1c"
        frameMaps: [{ colorMap: images_ca1x_w1c_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr03_material
        objectName: "crete4_flr03"
        frameMaps: [{ colorMap: images_crete4_flr03_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: freezerc3_material
        objectName: "freezerc3"
        frameMaps: [{ colorMap: images_freezerc3_png_texture }]
    }
    BrushMaterial {
        id: _rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: _0_metalstch2_material
        objectName: "+0~metalstch2"
        frameMaps: [{ colorMap: images__0_metalstch2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_metalstch2_png_texture }]
    }
    BrushMaterial {
        id: fill3_material
        objectName: "fill3"
        frameMaps: [{ colorMap: images_fill3_png_texture }]
    }
    BrushMaterial {
        id: frostslick_material
        objectName: "frostslick"
        frameMaps: [{ colorMap: images_frostslick_png_texture }]
    }
    BrushMaterial {
        id: _grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: _spotred_material
        objectName: "~spotred"
        frameMaps: [{ colorMap: images__spotred_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: tech_pan5_material
        objectName: "tech_pan5"
        frameMaps: [{ colorMap: images_tech_pan5_png_texture }]
    }
    BrushMaterial {
        id: fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: _0_gymlight_material
        objectName: "+0~gymlight"
        frameMaps: [{ colorMap: images__0_gymlight_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_gymlight_png_texture }]
    }
    BrushMaterial {
        id: generic034_material
        objectName: "generic034"
        frameMaps: [{ colorMap: images_generic034_png_texture }]
    }
    BrushMaterial {
        id: generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: _icicle1_material
        objectName: "_icicle1"
        frameMaps: [{ colorMap: images__icicle1_png_texture }]
    }
    BrushMaterial {
        id: _0freezer_pan1_material
        objectName: "-0freezer_pan1"
        frameMaps: [{ colorMap: images__0freezer_pan1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a3c_root
        objectName: "c2a3c_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a3c_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a3c
                castsShadows: false
                objectName: "c2a3c"
                source: "meshes/c2a3c_mesh.mesh"
                materials: [
                    _0_generic86r_material,
                    _0_light2a_material,
                    _0c2a4e_w1_material,
                    _0genpipe1_material,
                    _0silo2_wall1_material,
                    _0silo2_wall2_material,
                    babtech_dr1c_material,
                    babtech_dr4c_material,
                    basetrim01_material,
                    basetrim02_material,
                    c1a4_fuel3_material,
                    c2a3turbine2_material,
                    c2a4_w1h_material,
                    c2a5c_pipe1_material,
                    c3a1_w5b_material,
                    c3a2a_pipe1_material,
                    c3a2a_pipe2_material,
                    c3a2a_w1k_material,
                    ca1x_w1c_material,
                    crete3_wall02_material,
                    crete4_flr03_material,
                    drkmtlt_bord11_material,
                    freezerc3_material,
                    freezerd1_material,
                    freezerpan3_material,
                    freezer_flr1_material,
                    frostceiling_material,
                    frostdoor_material,
                    frostfloor_material,
                    frostgrate_material,
                    frostpanel_material,
                    frostsewceil_material,
                    frostvat2_material,
                    generic009_material,
                    generic012_material,
                    grate_rust_material,
                    lab1_stair2b_material,
                    lab5_c2b_material,
                    pfab_dskdrwr_material,
                    poster18_material,
                    silo2_brd1b_material,
                    silo2_wall2a_material,
                    _generic87_material,
                    _generic88_material,
                    _light3c_material,
                    _spotblue_material,
                    _spotgreen_material,
                    _spotred_material,
                    _spotyellow_material,
                    tech_pan5_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_fill2_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_2_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_gymlight_material,
                    generic012_material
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
                    basetrim01_material,
                    basetrim02_material,
                    freezerd1_material,
                    frostdoor_material,
                    frostpanel_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_light2a_material,
                    generic012_material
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
                    _0_light2a_material,
                    generic012_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_light2a_material,
                    generic012_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh.mesh"
                castsShadows: false
                materials: [
                    model7_generic028c_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh125.mesh"
                castsShadows: false
                materials: [
                    model8_generic028c_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/_icicle1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_icicle1_mesh.mesh"
                castsShadows: false
                materials: [
                    model9__icicle1_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_icicle1_mesh131.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_icicle1_mesh131.mesh"
                castsShadows: false
                materials: [
                    model10__icicle1_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/_11_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    _0freezer_pan1_material,
                    generic012_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/_icicle1_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_icicle1_mesh137.mesh"
                castsShadows: false
                materials: [
                    model12__icicle1_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: ConvexHullShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/frostslick_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/frostslick_mesh.mesh"
                castsShadows: false
                materials: [
                    frostslick_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/frostslick_mesh147.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/frostslick_mesh147.mesh"
                castsShadows: false
                materials: [
                    frostslick_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/frostslick_mesh149.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/frostslick_mesh149.mesh"
                castsShadows: false
                materials: [
                    frostslick_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/frostslick_mesh151.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/frostslick_mesh151.mesh"
                castsShadows: false
                materials: [
                    frostslick_material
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
                    model18_c2a3turbine2_material,
                    model18__rustyrungs_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: ConvexHullShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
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
                    generic012_material,
                    _spotblue_material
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
                    _0_metalstch2_material,
                    _0freezer_pan1_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/fill3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill3_mesh.mesh"
                castsShadows: false
                materials: [
                    model23_fill3_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/fill3_mesh171.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill3_mesh171.mesh"
                castsShadows: false
                materials: [
                    model24_fill3_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/fill3_mesh173.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill3_mesh173.mesh"
                castsShadows: false
                materials: [
                    model25_fill3_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/fill3_mesh175.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill3_mesh175.mesh"
                castsShadows: false
                materials: [
                    model26_fill3_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh177.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh177.mesh"
                castsShadows: false
                materials: [
                    model27_fill2_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh179.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh179.mesh"
                castsShadows: false
                materials: [
                    model28_fill2_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh181.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh181.mesh"
                castsShadows: false
                materials: [
                    model29_fill2_material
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
                    model30_c2a3turbine2_material,
                    model30__rustyrungs_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: ConvexHullShape { source: "meshes/_31_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh187.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh187.mesh"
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
            shape: MeshShape { source: "meshes/_grate3a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3a_mesh.mesh"
                castsShadows: false
                materials: [
                    model33__grate3a_material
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
                    aaatrigger_material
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
                    _0_gymlight_material,
                    generic012_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            position: Qt.vector3d(-3.65, 1.97, -27.01)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(3.65, -1.97, 27.01)
                shape: ConvexHullShape { source: "meshes/_36_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(3.65, -1.97, 27.01)
                source: "meshes/_36_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            position: Qt.vector3d(-2.75, 1.97, -27.63)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.75, -1.97, 27.63)
                shape: ConvexHullShape { source: "meshes/_37_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.75, -1.97, 27.63)
                source: "meshes/_37_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            position: Qt.vector3d(-4.51, 1.97, -27.79)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(4.51, -1.97, 27.79)
                shape: ConvexHullShape { source: "meshes/_38_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(4.51, -1.97, 27.79)
                source: "meshes/_38_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            position: Qt.vector3d(-5.01, 1.97, -28.91)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(5.01, -1.97, 28.91)
                shape: ConvexHullShape { source: "meshes/_39_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(5.01, -1.97, 28.91)
                source: "meshes/_39_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            position: Qt.vector3d(-2.11, 1.97, -28.27)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.11, -1.97, 28.27)
                shape: ConvexHullShape { source: "meshes/_40_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.11, -1.97, 28.27)
                source: "meshes/_40_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            position: Qt.vector3d(-2.11, 1.97, -27.23)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.11, -1.97, 27.23)
                shape: ConvexHullShape { source: "meshes/_41_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.11, -1.97, 27.23)
                source: "meshes/_41_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            position: Qt.vector3d(-3.86, 3.98, -17.05)
            shape: MeshShape { source: "meshes/_0_drkmtls2c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_drkmtls2c_mesh.mesh"
                castsShadows: false
                materials: [
                    model42__0_drkmtls2c_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            position: Qt.vector3d(-3.86, 3.98, -17.05)
            shape: MeshShape { source: "meshes/_0silo2_p2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2_mesh.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/_44_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_44_mesh.mesh"
                castsShadows: false
                materials: [
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/_45_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_45_mesh.mesh"
                castsShadows: false
                materials: [
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            position: Qt.vector3d(-4.71, 1.97, -14.17)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(4.71, -1.97, 14.17)
                shape: ConvexHullShape { source: "meshes/_46_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(4.71, -1.97, 14.17)
                source: "meshes/_46_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            position: Qt.vector3d(-4.83, 1.97, -14.91)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(4.83, -1.97, 14.91)
                shape: ConvexHullShape { source: "meshes/_47_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(4.83, -1.97, 14.91)
                source: "meshes/_47_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            position: Qt.vector3d(-3.45, 1.97, -17.67)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(3.45, -1.97, 17.67)
                shape: ConvexHullShape { source: "meshes/_48_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(3.45, -1.97, 17.67)
                source: "meshes/_48_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            position: Qt.vector3d(-3.43, 1.97, -18.45)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(3.43, -1.97, 18.45)
                shape: ConvexHullShape { source: "meshes/_49_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(3.43, -1.97, 18.45)
                source: "meshes/_49_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: ConvexHullShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: ConvexHullShape { source: "meshes/_51_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_51_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            shape: ConvexHullShape { source: "meshes/_52_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_52_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh255.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh255.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh257.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh257.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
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
                    _0_lab1_cmp2_material,
                    lab1_comp7_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh263.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh263.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/tech_pan5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_pan5_mesh.mesh"
                castsShadows: false
                materials: [
                    tech_pan5_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/tech_pan5_mesh267.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_pan5_mesh267.mesh"
                castsShadows: false
                materials: [
                    tech_pan5_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh269.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh269.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh271.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh271.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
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
                    _0_lab1_cmp2_material,
                    lab1_comp7_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh275.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh275.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh277.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh277.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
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
                    _0_lab1_cmp2_material,
                    lab1_comp7_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh281.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh283.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh283.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh285.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh285.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh287.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh287.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh289.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh289.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh291.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh291.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh293.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh293.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh295.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh295.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh297.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh297.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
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
                    _0_lab1_cmp2_material,
                    lab1_comp7_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh301.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh301.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: MeshShape { source: "meshes/tech_pan5_mesh303.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_pan5_mesh303.mesh"
                castsShadows: false
                materials: [
                    tech_pan5_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            shape: MeshShape { source: "meshes/tech_pan5_mesh305.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_pan5_mesh305.mesh"
                castsShadows: false
                materials: [
                    tech_pan5_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh307.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh307.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh309.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh309.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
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
                    _0_lab1_cmp2_material,
                    lab1_comp7_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh313.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh313.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh315.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh315.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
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
                    _0_lab1_cmp2_material,
                    lab1_comp7_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: ConvexHullShape { source: "meshes/_85_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_85_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: MeshShape { source: "meshes/_86_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_86_mesh.mesh"
                castsShadows: false
                materials: [
                    _ageneric_113_material,
                    lab1_trim3_material,
                    black_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: MeshShape { source: "meshes/_87_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_87_mesh.mesh"
                castsShadows: false
                materials: [
                    _0recharge_material,
                    rechargeedge1_material,
                    black_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: ConvexHullShape { source: "meshes/_88_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_88_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/_89_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_89_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_lab1_sw1_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: MeshShape { source: "meshes/_90_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_90_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_lab1_sw1_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: MeshShape { source: "meshes/_91_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_91_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_lab_crt2_material,
                    fifties_cmp3b_material,
                    freezerpan3_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: MeshShape { source: "meshes/_92_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_92_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_lab1_sw1_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            shape: MeshShape { source: "meshes/_93_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_93_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_lab_crt2_material,
                    fifties_cmp3b_material,
                    freezerd1_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            shape: MeshShape { source: "meshes/_94_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_94_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_lab1_sw1_material,
                    fifties_cmp3b_material
                ]
            }
        }
    }

    // Animations:
}
