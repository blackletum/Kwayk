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
    property alias model_95: _95
    property alias model_96: _96
    // Resources
    Texture {
        id: images_rocketmain_png_texture
        objectName: "images/rocketmain.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketmain.png"
    }
    Texture {
        id: images__trn_lt1_png_texture
        objectName: "images/~trn_lt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~trn_lt1.png"
    }
    Texture {
        id: images_tnnl_flr8_png_texture
        objectName: "images/tnnl_flr8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr8.png"
    }
    Texture {
        id: images_tnnl_flr2_png_texture
        objectName: "images/tnnl_flr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr2.png"
    }
    Texture {
        id: images_tnnl_brd1b_png_texture
        objectName: "images/tnnl_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1b.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_silo2_wetdr_png_texture
        objectName: "images/silo2_wetdr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wetdr.png"
    }
    Texture {
        id: images_sign89_png_texture
        objectName: "images/sign89.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign89.png"
    }
    Texture {
        id: images_sign63_png_texture
        objectName: "images/sign63.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign63.png"
    }
    Texture {
        id: images_sign58_png_texture
        objectName: "images/sign58.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign58.png"
    }
    Texture {
        id: images_sign4_png_texture
        objectName: "images/sign4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign4.png"
    }
    Texture {
        id: images_rocketstage1_png_texture
        objectName: "images/rocketstage1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketstage1.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_rocketbottom_png_texture
        objectName: "images/rocketbottom.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketbottom.png"
    }
    Texture {
        id: images_out_wall7d_png_texture
        objectName: "images/out_wall7d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall7d.png"
    }
    Texture {
        id: images_out_wall7c_png_texture
        objectName: "images/out_wall7c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall7c.png"
    }
    Texture {
        id: images_out_wall7a_png_texture
        objectName: "images/out_wall7a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall7a.png"
    }
    Texture {
        id: images_out_wall4b_png_texture
        objectName: "images/out_wall4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall4b.png"
    }
    Texture {
        id: images_out_wall2c_png_texture
        objectName: "images/out_wall2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall2c.png"
    }
    Texture {
        id: images_out_w8dr1_png_texture
        objectName: "images/out_w8dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w8dr1.png"
    }
    Texture {
        id: images_out_pave1_png_texture
        objectName: "images/out_pave1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pave1.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_lab1_stair1b_png_texture
        objectName: "images/lab1_stair1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair1b.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images_crate13_png_texture
        objectName: "images/crate13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate13.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_crate10_png_texture
        objectName: "images/crate10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate10.png"
    }
    Texture {
        id: images_crate11_png_texture
        objectName: "images/crate11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate11.png"
    }
    Texture {
        id: images__0_cretestch01a_png_texture
        objectName: "images/+0~cretestch01a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~cretestch01a.png"
    }
    Texture {
        id: images__grate3a_png_texture
        objectName: "images/_grate3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3a.png"
    }
    Texture {
        id: images_generic011_png_texture
        objectName: "images/generic011.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic011.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_out_wall3a_png_texture
        objectName: "images/out_wall3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3a.png"
    }
    Texture {
        id: images__0_drkmtls2c_png_texture
        objectName: "images/+0~drkmtls2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls2c.png"
    }
    Texture {
        id: images_generic80_png_texture
        objectName: "images/generic80.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic80.png"
    }
    Texture {
        id: images__a_metalstch2_png_texture
        objectName: "images/+a~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~metalstch2.png"
    }
    Texture {
        id: images_bcrate08_png_texture
        objectName: "images/bcrate08.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate08.png"
    }
    Texture {
        id: images_bcrate04_png_texture
        objectName: "images/bcrate04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate04.png"
    }
    Texture {
        id: images_fifties_cmp3a2_png_texture
        objectName: "images/fifties_cmp3a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3a2.png"
    }
    Texture {
        id: images_sign60_png_texture
        objectName: "images/sign60.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign60.png"
    }
    Texture {
        id: images_fifties_cmp3b2_png_texture
        objectName: "images/fifties_cmp3b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b2.png"
    }
    Texture {
        id: images_barrel3_png_texture
        objectName: "images/barrel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel3.png"
    }
    Texture {
        id: images_bcrate02_png_texture
        objectName: "images/bcrate02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate02.png"
    }
    Texture {
        id: images_barreltop_png_texture
        objectName: "images/barreltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barreltop.png"
    }
    Texture {
        id: images_out_w6b_png_texture
        objectName: "images/out_w6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w6b.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_duct_wall03_png_texture
        objectName: "images/duct_wall03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall03.png"
    }
    Texture {
        id: images_bcrate09a_png_texture
        objectName: "images/bcrate09a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09a.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images_crete4_trd02_png_texture
        objectName: "images/crete4_trd02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_trd02.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images_bcrate09b_png_texture
        objectName: "images/bcrate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09b.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_c2a3turbine1_png_texture
        objectName: "images/c2a3turbine1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine1.png"
    }
    Texture {
        id: images_lab1_brd3g_png_texture
        objectName: "images/lab1_brd3g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3g.png"
    }
    Texture {
        id: images_bcrate09c_png_texture
        objectName: "images/bcrate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09c.png"
    }
    Texture {
        id: images_c1a4_silo2b_png_texture
        objectName: "images/c1a4_silo2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo2b.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images__1crete4_flr01_png_texture
        objectName: "images/-1crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1crete4_flr01.png"
    }
    Texture {
        id: images__0out_wall8_png_texture
        objectName: "images/-0out_wall8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_wall8.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images__0genpipe1_png_texture
        objectName: "images/-0genpipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0genpipe1.png"
    }
    Texture {
        id: images_generic95_png_texture
        objectName: "images/generic95.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic95.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_flatbed_engine_png_texture
        objectName: "images/flatbed_engine.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_engine.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_generic037_png_texture
        objectName: "images/generic037.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic037.png"
    }
    Texture {
        id: images_generic_111c_png_texture
        objectName: "images/generic_111c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_111c.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images__0_metalstch2_png_texture
        objectName: "images/+0~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~metalstch2.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model27_generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: model27__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model38__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model62_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model63_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model64_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model65_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model66_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model67_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model68_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model69_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model70_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model71_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model72_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model73_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model74_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model75_out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: model76__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model77__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model83__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: generic80_material
        objectName: "generic80"
        frameMaps: [{ colorMap: images_generic80_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: out_w6b_material
        objectName: "out_w6b"
        frameMaps: [{ colorMap: images_out_w6b_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: _a_metalstch2_material
        objectName: "+a~metalstch2"
        frameMaps: [{ colorMap: images__a_metalstch2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_metalstch2_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: _0_cretestch01a_material
        objectName: "+0~cretestch01a"
        frameMaps: [{ colorMap: images__0_cretestch01a_png_texture }]
        frameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls2c_material
        objectName: "+0~drkmtls2c"
        frameMaps: [{ colorMap: images__0_drkmtls2c_png_texture }]
    }
    BrushMaterial {
        id: bcrate09b_material
        objectName: "bcrate09b"
        frameMaps: [{ colorMap: images_bcrate09b_png_texture }]
    }
    BrushMaterial {
        id: bcrate09a_material
        objectName: "bcrate09a"
        frameMaps: [{ colorMap: images_bcrate09a_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3a2_material
        objectName: "fifties_cmp3a2"
        frameMaps: [{ colorMap: images_fifties_cmp3a2_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b2_material
        objectName: "fifties_cmp3b2"
        frameMaps: [{ colorMap: images_fifties_cmp3b2_png_texture }]
    }
    BrushMaterial {
        id: barrel3_material
        objectName: "barrel3"
        frameMaps: [{ colorMap: images_barrel3_png_texture }]
    }
    BrushMaterial {
        id: barreltop_material
        objectName: "barreltop"
        frameMaps: [{ colorMap: images_barreltop_png_texture }]
    }
    BrushMaterial {
        id: bcrate09c_material
        objectName: "bcrate09c"
        frameMaps: [{ colorMap: images_bcrate09c_png_texture }]
    }
    BrushMaterial {
        id: rocketstage1_material
        objectName: "rocketstage1"
        frameMaps: [{ colorMap: images_rocketstage1_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair1b_material
        objectName: "lab1_stair1b"
        frameMaps: [{ colorMap: images_lab1_stair1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: out_pave1_material
        objectName: "out_pave1"
        frameMaps: [{ colorMap: images_out_pave1_png_texture }]
    }
    BrushMaterial {
        id: out_w8dr1_material
        objectName: "out_w8dr1"
        frameMaps: [{ colorMap: images_out_w8dr1_png_texture }]
    }
    BrushMaterial {
        id: out_wall2c_material
        objectName: "out_wall2c"
        frameMaps: [{ colorMap: images_out_wall2c_png_texture }]
    }
    BrushMaterial {
        id: out_wall4b_material
        objectName: "out_wall4b"
        frameMaps: [{ colorMap: images_out_wall4b_png_texture }]
    }
    BrushMaterial {
        id: out_wall7a_material
        objectName: "out_wall7a"
        frameMaps: [{ colorMap: images_out_wall7a_png_texture }]
    }
    BrushMaterial {
        id: out_wall7c_material
        objectName: "out_wall7c"
        frameMaps: [{ colorMap: images_out_wall7c_png_texture }]
    }
    BrushMaterial {
        id: out_wall7d_material
        objectName: "out_wall7d"
        frameMaps: [{ colorMap: images_out_wall7d_png_texture }]
    }
    BrushMaterial {
        id: rocketbottom_material
        objectName: "rocketbottom"
        frameMaps: [{ colorMap: images_rocketbottom_png_texture }]
    }
    BrushMaterial {
        id: rocketmain_material
        objectName: "rocketmain"
        frameMaps: [{ colorMap: images_rocketmain_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3g_material
        objectName: "lab1_brd3g"
        frameMaps: [{ colorMap: images_lab1_brd3g_png_texture }]
    }
    BrushMaterial {
        id: sign4_material
        objectName: "sign4"
        frameMaps: [{ colorMap: images_sign4_png_texture }]
    }
    BrushMaterial {
        id: sign58_material
        objectName: "sign58"
        frameMaps: [{ colorMap: images_sign58_png_texture }]
    }
    BrushMaterial {
        id: sign63_material
        objectName: "sign63"
        frameMaps: [{ colorMap: images_sign63_png_texture }]
    }
    BrushMaterial {
        id: sign89_material
        objectName: "sign89"
        frameMaps: [{ colorMap: images_sign89_png_texture }]
    }
    BrushMaterial {
        id: silo2_wetdr_material
        objectName: "silo2_wetdr"
        frameMaps: [{ colorMap: images_silo2_wetdr_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1b_material
        objectName: "tnnl_brd1b"
        frameMaps: [{ colorMap: images_tnnl_brd1b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr2_material
        objectName: "tnnl_flr2"
        frameMaps: [{ colorMap: images_tnnl_flr2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr8_material
        objectName: "tnnl_flr8"
        frameMaps: [{ colorMap: images_tnnl_flr8_png_texture }]
    }
    BrushMaterial {
        id: _trn_lt1_material
        objectName: "~trn_lt1"
        frameMaps: [{ colorMap: images__trn_lt1_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo2b_material
        objectName: "c1a4_silo2b"
        frameMaps: [{ colorMap: images_c1a4_silo2b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: _a_light4a_material
        objectName: "+a~light4a"
        frameMaps: [{ colorMap: images__a_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light4a_png_texture }]
    }
    BrushMaterial {
        id: _0genpipe1_material
        objectName: "-0genpipe1"
        frameMaps: [{ colorMap: images__0genpipe1_png_texture }]
    }
    BrushMaterial {
        id: _0out_wall8_material
        objectName: "-0out_wall8"
        frameMaps: [{ colorMap: images__0out_wall8_png_texture }]
    }
    BrushMaterial {
        id: _1crete4_flr01_material
        objectName: "-1crete4_flr01"
        frameMaps: [{ colorMap: images__1crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: c2a3turbine1_material
        objectName: "c2a3turbine1"
        frameMaps: [{ colorMap: images_c2a3turbine1_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: crete4_trd02_material
        objectName: "crete4_trd02"
        frameMaps: [{ colorMap: images_crete4_trd02_png_texture }]
    }
    BrushMaterial {
        id: duct_wall03_material
        objectName: "duct_wall03"
        frameMaps: [{ colorMap: images_duct_wall03_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: flatbed_engine_material
        objectName: "flatbed_engine"
        frameMaps: [{ colorMap: images_flatbed_engine_png_texture }]
    }
    BrushMaterial {
        id: generic037_material
        objectName: "generic037"
        frameMaps: [{ colorMap: images_generic037_png_texture }]
    }
    BrushMaterial {
        id: generic95_material
        objectName: "generic95"
        frameMaps: [{ colorMap: images_generic95_png_texture }]
    }
    BrushMaterial {
        id: generic_111c_material
        objectName: "generic_111c"
        frameMaps: [{ colorMap: images_generic_111c_png_texture }]
    }
    BrushMaterial {
        id: generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: _grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: crate11_material
        objectName: "crate11"
        frameMaps: [{ colorMap: images_crate11_png_texture }]
    }
    BrushMaterial {
        id: crate10_material
        objectName: "crate10"
        frameMaps: [{ colorMap: images_crate10_png_texture }]
    }
    BrushMaterial {
        id: crate13_material
        objectName: "crate13"
        frameMaps: [{ colorMap: images_crate13_png_texture }]
    }
    BrushMaterial {
        id: bcrate04_material
        objectName: "bcrate04"
        frameMaps: [{ colorMap: images_bcrate04_png_texture }]
    }
    BrushMaterial {
        id: bcrate02_material
        objectName: "bcrate02"
        frameMaps: [{ colorMap: images_bcrate02_png_texture }]
    }
    BrushMaterial {
        id: sign60_material
        objectName: "sign60"
        frameMaps: [{ colorMap: images_sign60_png_texture }]
    }
    BrushMaterial {
        id: bcrate08_material
        objectName: "bcrate08"
        frameMaps: [{ colorMap: images_bcrate08_png_texture }]
    }
    BrushMaterial {
        id: out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a5d_root
        objectName: "c2a5d_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a5d_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a5d
                castsShadows: false
                objectName: "c2a5d"
                source: "meshes/c2a5d_mesh.mesh"
                materials: [
                    _0_drkmtls2c_material,
                    _0_fifties_lgt2_material,
                    _0_generic86_material,
                    _0_light4a_material,
                    _0_light5a_material,
                    _0_light6a_material,
                    _a_light4a_material,
                    _0genpipe1_material,
                    _0out_wall8_material,
                    _1crete4_flr01_material,
                    basetrim02_material,
                    c1a4_silo2b_material,
                    c2a3turbine1_material,
                    crete3_flr04_material,
                    crete4_flr01_material,
                    crete4_trd02_material,
                    duct_wall03_material,
                    fifties_cmp3b_material,
                    flatbed_engine_material,
                    generic037_material,
                    generic95_material,
                    generic_111c_material,
                    lab1_brd3g_material,
                    lab1_stair1b_material,
                    lab1_stair2b_material,
                    out_pave1_material,
                    out_w8dr1_material,
                    out_wall2c_material,
                    out_wall4b_material,
                    out_wall7a_material,
                    out_wall7c_material,
                    out_wall7d_material,
                    rocketbottom_material,
                    rocketmain_material,
                    rocketstage1_material,
                    sign4_material,
                    sign58_material,
                    sign63_material,
                    sign89_material,
                    silo2_wetdr_material,
                    stripes2_material,
                    tnnl_brd1b_material,
                    tnnl_flr2_material,
                    tnnl_flr8_material,
                    _trn_lt1_material,
                    sky_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh101.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh101.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh103.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh103.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh105.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh105.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh107.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh107.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh109.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh109.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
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
                    _0out_wall8_material,
                    sign60_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            position: Qt.vector3d(5.88, -3.08, 1.58)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.88, 3.08, -1.58)
                shape: ConvexHullShape { source: "meshes/_9_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.88, 3.08, -1.58)
                source: "meshes/_9_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            position: Qt.vector3d(6.08, -3.04, 0.81)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.08, 3.04, -0.81)
                shape: ConvexHullShape { source: "meshes/_10_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.08, 3.04, -0.81)
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            position: Qt.vector3d(6.08, -2.8, 0.25)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.08, 2.8, -0.25)
                shape: ConvexHullShape { source: "meshes/_11_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.08, 2.8, -0.25)
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            position: Qt.vector3d(7.51, -3.12, 1.34)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-7.51, 3.12, -1.34)
                shape: ConvexHullShape { source: "meshes/_12_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-7.51, 3.12, -1.34)
                source: "meshes/_12_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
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
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            position: Qt.vector3d(6.72, -3.04, 0.25)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.72, 3.04, -0.25)
                shape: ConvexHullShape { source: "meshes/_14_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.72, 3.04, -0.25)
                source: "meshes/_14_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: ConvexHullShape { source: "meshes/out_wall3a_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/out_wall3a_mesh.mesh"
                castsShadows: false
                materials: [
                    out_wall3a_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            position: Qt.vector3d(4.24, -3.2, 2.24)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-4.24, 3.2, -2.24)
                shape: ConvexHullShape { source: "meshes/_16_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-4.24, 3.2, -2.24)
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            position: Qt.vector3d(2.96, -3.28, 2.64)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-2.96, 3.28, -2.64)
                shape: ConvexHullShape { source: "meshes/_17_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-2.96, 3.28, -2.64)
                source: "meshes/_17_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            position: Qt.vector3d(5.44, -2.88, 1.76)
            shape: MeshShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            position: Qt.vector3d(3.55, -3.04, 3.65)
            shape: MeshShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh147.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh147.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            position: Qt.vector3d(3.62, -2.4, -5.62)
            shape: MeshShape { source: "meshes/_21_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            position: Qt.vector3d(3.2, -2.55, -2.96)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-3.2, 2.55, 2.96)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh151.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-3.2, 2.55, 2.96)
                source: "meshes/bcrate02_mesh151.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(2.8, -2.63, -3.6)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-2.8, 2.63, 3.6)
                shape: ConvexHullShape { source: "meshes/_23_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-2.8, 2.63, 3.6)
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            position: Qt.vector3d(5.08, -3.2, 3.56)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.08, 3.2, -3.56)
                shape: ConvexHullShape { source: "meshes/_24_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.08, 3.2, -3.56)
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(-0.44, -3.12, 1.6)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.44, 3.12, -1.6)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh157.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(0.44, 3.12, -1.6)
                source: "meshes/bcrate02_mesh157.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            position: Qt.vector3d(-1.76, -3.2, -0.64)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(1.76, 3.2, 0.64)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh159.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(1.76, 3.2, 0.64)
                source: "meshes/bcrate02_mesh159.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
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
                    model27_generic011_material,
                    model27__grate3a_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh167.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh167.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh169.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh171.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh171.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/crate11_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate11_mesh.mesh"
                castsShadows: false
                materials: [
                    crate11_material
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
                    bcrate02_material,
                    crate10_material,
                    crate11_material,
                    crate13_material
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
                    bcrate02_material,
                    crate10_material,
                    crate11_material,
                    crate13_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/_34_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_34_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material,
                    crate10_material,
                    crate11_material,
                    crate13_material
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
                    crate10_material,
                    crate11_material,
                    crate13_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/_36_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_36_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material,
                    crate10_material,
                    crate11_material,
                    crate13_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh191.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh191.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model38__grate4a_material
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
                    _0_cretestch01a_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            position: Qt.vector3d(5.04, -3.2, -0.72)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.04, 3.2, 0.72)
                shape: ConvexHullShape { source: "meshes/_40_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.04, 3.2, 0.72)
                source: "meshes/_40_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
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
                    bcrate02_material,
                    crate10_material,
                    crate11_material,
                    crate13_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh205.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh205.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic011_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic011_mesh.mesh"
                castsShadows: false
                materials: [
                    generic011_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            position: Qt.vector3d(-0.08, -3.12, -0.76)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.08, 3.12, 0.76)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh209.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(0.08, 3.12, 0.76)
                source: "meshes/bcrate02_mesh209.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh211.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh211.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh213.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh215.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh215.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh217.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh217.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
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
                    bcrate04_material,
                    bcrate08_material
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
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: MeshShape { source: "meshes/_51_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_51_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    generic80_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            position: Qt.vector3d(-6.08, -1.75, -2.8)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(6.08, 1.75, 2.8)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh237.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(6.08, 1.75, 2.8)
                source: "meshes/bcrate02_mesh237.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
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
                    _a_metalstch2_material,
                    fifties_cmp3b_material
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
                    fifties_cmp3a2_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/_57_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_57_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    fifties_cmp3b2_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            position: Qt.vector3d(-4.56, -3.2, -4.16)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(4.56, 3.2, 4.16)
                shape: ConvexHullShape { source: "meshes/_58_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(4.56, 3.2, 4.16)
                source: "meshes/_58_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            position: Qt.vector3d(-4.56, -3.2, -0.32)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(4.56, 3.2, 0.32)
                shape: ConvexHullShape { source: "meshes/_59_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(4.56, 3.2, 0.32)
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            position: Qt.vector3d(-1.28, -3.2, -3.76)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(1.28, 3.2, 3.76)
                shape: ConvexHullShape { source: "meshes/_60_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(1.28, 3.2, 3.76)
                source: "meshes/_60_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: ConvexHullShape { source: "meshes/_61_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_61_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh263.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh263.mesh"
                castsShadows: false
                materials: [
                    model62_out_wall3a_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh265.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh265.mesh"
                castsShadows: false
                materials: [
                    model63_out_wall3a_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh267.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh267.mesh"
                castsShadows: false
                materials: [
                    model64_out_wall3a_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh269.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh269.mesh"
                castsShadows: false
                materials: [
                    model65_out_wall3a_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh271.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh271.mesh"
                castsShadows: false
                materials: [
                    model66_out_wall3a_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh273.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh273.mesh"
                castsShadows: false
                materials: [
                    model67_out_wall3a_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh275.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh275.mesh"
                castsShadows: false
                materials: [
                    model68_out_wall3a_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh277.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh277.mesh"
                castsShadows: false
                materials: [
                    model69_out_wall3a_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh279.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh279.mesh"
                castsShadows: false
                materials: [
                    model70_out_wall3a_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh281.mesh"
                castsShadows: false
                materials: [
                    model71_out_wall3a_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh283.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh283.mesh"
                castsShadows: false
                materials: [
                    model72_out_wall3a_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh285.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh285.mesh"
                castsShadows: false
                materials: [
                    model73_out_wall3a_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh287.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh287.mesh"
                castsShadows: false
                materials: [
                    model74_out_wall3a_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: MeshShape { source: "meshes/out_wall3a_mesh289.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_wall3a_mesh289.mesh"
                castsShadows: false
                materials: [
                    model75_out_wall3a_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh291.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh291.mesh"
                castsShadows: false
                materials: [
                    model76__grate4a_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh293.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh293.mesh"
                castsShadows: false
                materials: [
                    model77__grate4a_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            position: Qt.vector3d(-2.16, -11.2, 2.48)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.16, 11.2, -2.48)
                shape: ConvexHullShape { source: "meshes/_78_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.16, 11.2, -2.48)
                source: "meshes/_78_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            position: Qt.vector3d(-2.32, -11.2, 2.96)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.32, 11.2, -2.96)
                shape: ConvexHullShape { source: "meshes/_79_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.32, 11.2, -2.96)
                source: "meshes/_79_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            position: Qt.vector3d(-5.84, -11.2, 6.96)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(5.84, 11.2, -6.96)
                shape: ConvexHullShape { source: "meshes/_80_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(5.84, 11.2, -6.96)
                source: "meshes/_80_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            position: Qt.vector3d(-6.32, -11.2, 7.12)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(6.32, 11.2, -7.12)
                shape: ConvexHullShape { source: "meshes/_81_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(6.32, 11.2, -7.12)
                source: "meshes/_81_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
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
                    black_material,
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh309.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh309.mesh"
                castsShadows: false
                materials: [
                    model83__grate4a_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: ConvexHullShape { source: "meshes/_86_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_86_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: ConvexHullShape { source: "meshes/_87_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_87_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: MeshShape { source: "meshes/out_w8dr1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_w8dr1_mesh.mesh"
                castsShadows: false
                materials: [
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/generic_111c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_111c_mesh.mesh"
                castsShadows: false
                materials: [
                    generic_111c_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: MeshShape { source: "meshes/generic_111c_mesh329.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_111c_mesh329.mesh"
                castsShadows: false
                materials: [
                    generic_111c_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: ConvexHullShape { source: "meshes/out_w6b_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/out_w6b_mesh.mesh"
                castsShadows: false
                materials: [
                    out_w6b_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: ConvexHullShape { source: "meshes/out_w6b_mesh335.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/out_w6b_mesh335.mesh"
                castsShadows: false
                materials: [
                    out_w6b_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            shape: ConvexHullShape { source: "meshes/_93_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_93_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh339.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh339.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh341.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh341.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            shape: ConvexHullShape { source: "meshes/_96_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_96_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
    }

    // Animations:
}
