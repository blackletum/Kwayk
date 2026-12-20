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
    // Resources
    Texture {
        id: images_generic015n_png_texture
        objectName: "images/generic015n.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015n.png"
    }
    Texture {
        id: images_out_w4b_png_texture
        objectName: "images/out_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w4b.png"
    }
    Texture {
        id: images_trrm_pan8_png_texture
        objectName: "images/trrm_pan8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan8.png"
    }
    Texture {
        id: images_generic86d_png_texture
        objectName: "images/generic86d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86d.png"
    }
    Texture {
        id: images_generic86_png_texture
        objectName: "images/generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86.png"
    }
    Texture {
        id: images_generic104b_png_texture
        objectName: "images/generic104b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104b.png"
    }
    Texture {
        id: images_generic036_png_texture
        objectName: "images/generic036.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic036.png"
    }
    Texture {
        id: images_generic034a_png_texture
        objectName: "images/generic034a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic034a.png"
    }
    Texture {
        id: images__0tnnl_flr1_png_texture
        objectName: "images/-0tnnl_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0tnnl_flr1.png"
    }
    Texture {
        id: images_generic025_png_texture
        objectName: "images/generic025.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic025.png"
    }
    Texture {
        id: images_generic015u_png_texture
        objectName: "images/generic015u.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015u.png"
    }
    Texture {
        id: images_generic015s_png_texture
        objectName: "images/generic015s.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015s.png"
    }
    Texture {
        id: images_generic015r_png_texture
        objectName: "images/generic015r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015r.png"
    }
    Texture {
        id: images_skkylite_png_texture
        objectName: "images/skkylite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/skkylite.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_fifties_dr4b_png_texture
        objectName: "images/fifties_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr4b.png"
    }
    Texture {
        id: images_elev1_flr_png_texture
        objectName: "images/elev1_flr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_flr.png"
    }
    Texture {
        id: images_duct_wall03_png_texture
        objectName: "images/duct_wall03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall03.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
    }
    Texture {
        id: images_c1a4_silo4c_png_texture
        objectName: "images/c1a4_silo4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo4c.png"
    }
    Texture {
        id: images_c1a4_silo4b_png_texture
        objectName: "images/c1a4_silo4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo4b.png"
    }
    Texture {
        id: images_c1a4_silo4a_png_texture
        objectName: "images/c1a4_silo4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo4a.png"
    }
    Texture {
        id: images_c1a4_silo3_png_texture
        objectName: "images/c1a4_silo3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo3.png"
    }
    Texture {
        id: images_c1a4_silo2_png_texture
        objectName: "images/c1a4_silo2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo2.png"
    }
    Texture {
        id: images_c1a4_sign1c_png_texture
        objectName: "images/c1a4_sign1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_sign1c.png"
    }
    Texture {
        id: images_c1a4_sign1b_png_texture
        objectName: "images/c1a4_sign1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_sign1b.png"
    }
    Texture {
        id: images__light3a_png_texture
        objectName: "images/~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3a.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_c1a4_dr4b_png_texture
        objectName: "images/c1a4_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_dr4b.png"
    }
    Texture {
        id: images_c1a4_dr4c_png_texture
        objectName: "images/c1a4_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_dr4c.png"
    }
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images__light3d_png_texture
        objectName: "images/~light3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3d.png"
    }
    Texture {
        id: images_pfab_vent1_png_texture
        objectName: "images/pfab_vent1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent1.png"
    }
    Texture {
        id: images_lab1_brd3c_png_texture
        objectName: "images/lab1_brd3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3c.png"
    }
    Texture {
        id: images_babtech_bordl52_png_texture
        objectName: "images/babtech_bordl52.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_bordl52.png"
    }
    Texture {
        id: images_fifties_dsk5b_png_texture
        objectName: "images/fifties_dsk5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5b.png"
    }
    Texture {
        id: images__rail1b_png_texture
        objectName: "images/_rail1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1b.png"
    }
    Texture {
        id: images__light3e_png_texture
        objectName: "images/~light3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3e.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_c1a4_canis_png_texture
        objectName: "images/c1a4_canis.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_canis.png"
    }
    Texture {
        id: images_tnnl_w2c_png_texture
        objectName: "images/tnnl_w2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w2c.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images_generic039_png_texture
        objectName: "images/generic039.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic039.png"
    }
    Texture {
        id: images_tnnl_gad3_png_texture
        objectName: "images/tnnl_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_gad3.png"
    }
    Texture {
        id: images_tnnl_flr7c_png_texture
        objectName: "images/tnnl_flr7c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7c.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_tnnl_flr12a_png_texture
        objectName: "images/tnnl_flr12a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr12a.png"
    }
    Texture {
        id: images_tnnl_c1_png_texture
        objectName: "images/tnnl_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c1.png"
    }
    Texture {
        id: images_stripes3_png_texture
        objectName: "images/stripes3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes3.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_trrm_pan7_png_texture
        objectName: "images/trrm_pan7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan7.png"
    }
    Texture {
        id: images_bcrate02_png_texture
        objectName: "images/bcrate02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate02.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_bcrate09b_png_texture
        objectName: "images/bcrate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09b.png"
    }
    Texture {
        id: images_baseflr01_png_texture
        objectName: "images/baseflr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/baseflr01.png"
    }
    Texture {
        id: images_babtech_dr4b_png_texture
        objectName: "images/babtech_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4b.png"
    }
    Texture {
        id: images_bcrate09c_png_texture
        objectName: "images/bcrate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09c.png"
    }
    Texture {
        id: images_babtech_dr4_png_texture
        objectName: "images/babtech_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images__0fifties_case2_png_texture
        objectName: "images/-0fifties_case2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_case2.png"
    }
    Texture {
        id: images__0fifties_case_png_texture
        objectName: "images/-0fifties_case.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_case.png"
    }
    Texture {
        id: images__0c1a4_pow_png_texture
        objectName: "images/-0c1a4_pow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c1a4_pow.png"
    }
    Texture {
        id: images_c1a4_sign1a_png_texture
        objectName: "images/c1a4_sign1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_sign1a.png"
    }
    Texture {
        id: images__0c1a4_oxy_png_texture
        objectName: "images/-0c1a4_oxy.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c1a4_oxy.png"
    }
    Texture {
        id: images__0c1a4_fuel_png_texture
        objectName: "images/-0c1a4_fuel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c1a4_fuel.png"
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
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images__0_generic85_png_texture
        objectName: "images/+0~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic85.png"
    }
    Texture {
        id: images_water4b_png_texture
        objectName: "images/water4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water4b.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__0_drkmtls1_png_texture
        objectName: "images/+0~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls1.png"
    }
    Texture {
        id: images__0tnnl_gad2_png_texture
        objectName: "images/+0tnnl_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0tnnl_gad2.png"
    }
    Texture {
        id: images__toxicgrn2_png_texture
        objectName: "images/!toxicgrn2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!toxicgrn2.png"
    }
    Texture {
        id: images_c1a4_dr4a_png_texture
        objectName: "images/c1a4_dr4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_dr4a.png"
    }
    Texture {
        id: images_c1a4_c1c_png_texture
        objectName: "images/c1a4_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_c1c.png"
    }
    Texture {
        id: images_c1a4b_w2_png_texture
        objectName: "images/c1a4b_w2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w2.png"
    }
    Texture {
        id: images_bcrate09a_png_texture
        objectName: "images/bcrate09a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09a.png"
    }
    Texture {
        id: images_c1a4i_w1a_png_texture
        objectName: "images/c1a4i_w1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4i_w1a.png"
    }
    Texture {
        id: images_c1a4b_w3b_png_texture
        objectName: "images/c1a4b_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3b.png"
    }
    Texture {
        id: images_c1a4i_w1c_png_texture
        objectName: "images/c1a4i_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4i_w1c.png"
    }
    Texture {
        id: images__atnnl_gad2_png_texture
        objectName: "images/+atnnl_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+atnnl_gad2.png"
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
        id: images__a_generic85_png_texture
        objectName: "images/+a~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic85.png"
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
        id: model1__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model2__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model3__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model4__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model5__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model10__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model11__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model17__light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: model17__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: model18__0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: model18__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: model34__light3a_material
        objectName: "~light3a"
        frameMaps: [{ colorMap: images__light3a_png_texture }]
    }
    BrushMaterial {
        id: model34__light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: model34__light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: model34__light3d_material
        objectName: "~light3d"
        frameMaps: [{ colorMap: images__light3d_png_texture }]
    }
    BrushMaterial {
        id: model34__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: model41__light3a_material
        objectName: "~light3a"
        frameMaps: [{ colorMap: images__light3a_png_texture }]
    }
    BrushMaterial {
        id: model41__light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: model41__light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: model41__light3d_material
        objectName: "~light3d"
        frameMaps: [{ colorMap: images__light3d_png_texture }]
    }
    BrushMaterial {
        id: model41__light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: model57__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model58__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model59__0tnnl_flr1_material
        objectName: "-0tnnl_flr1"
        frameMaps: [{ colorMap: images__0tnnl_flr1_png_texture }]
    }
    BrushMaterial {
        id: model59_c1a4_silo2_material
        objectName: "c1a4_silo2"
        frameMaps: [{ colorMap: images_c1a4_silo2_png_texture }]
    }
    BrushMaterial {
        id: model59_crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: model59_tnnl_c1_material
        objectName: "tnnl_c1"
        frameMaps: [{ colorMap: images_tnnl_c1_png_texture }]
    }
    BrushMaterial {
        id: model59_tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    WaterMaterial {
        id: model86_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: babtech_bordl52_material
        objectName: "babtech_bordl52"
        frameMaps: [{ colorMap: images_babtech_bordl52_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3c_material
        objectName: "lab1_brd3c"
        frameMaps: [{ colorMap: images_lab1_brd3c_png_texture }]
    }
    BrushMaterial {
        id: water4b_material
        objectName: "water4b"
        frameMaps: [{ colorMap: images_water4b_png_texture }]
    }
    WaterMaterial {
        id: _toxicgrn2_material
        objectName: "!toxicgrn2"
        colorMap: images__toxicgrn2_png_texture
        waterColor: "#7ba56b"
    }
    BrushMaterial {
        id: _light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: _light3d_material
        objectName: "~light3d"
        frameMaps: [{ colorMap: images__light3d_png_texture }]
    }
    BrushMaterial {
        id: bcrate09a_material
        objectName: "bcrate09a"
        frameMaps: [{ colorMap: images_bcrate09a_png_texture }]
    }
    BrushMaterial {
        id: _0tnnl_flr1_material
        objectName: "-0tnnl_flr1"
        frameMaps: [{ colorMap: images__0tnnl_flr1_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan8_material
        objectName: "trrm_pan8"
        frameMaps: [{ colorMap: images_trrm_pan8_png_texture }]
    }
    BrushMaterial {
        id: bcrate09c_material
        objectName: "bcrate09c"
        frameMaps: [{ colorMap: images_bcrate09c_png_texture }]
    }
    BrushMaterial {
        id: c1a4_canis_material
        objectName: "c1a4_canis"
        frameMaps: [{ colorMap: images_c1a4_canis_png_texture }]
    }
    BrushMaterial {
        id: bcrate09b_material
        objectName: "bcrate09b"
        frameMaps: [{ colorMap: images_bcrate09b_png_texture }]
    }
    BrushMaterial {
        id: generic039_material
        objectName: "generic039"
        frameMaps: [{ colorMap: images_generic039_png_texture }]
    }
    BrushMaterial {
        id: bcrate02_material
        objectName: "bcrate02"
        frameMaps: [{ colorMap: images_bcrate02_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan7_material
        objectName: "trrm_pan7"
        frameMaps: [{ colorMap: images_trrm_pan7_png_texture }]
    }
    BrushMaterial {
        id: elev1_flr_material
        objectName: "elev1_flr"
        frameMaps: [{ colorMap: images_elev1_flr_png_texture }]
    }
    BrushMaterial {
        id: c1a4_dr4a_material
        objectName: "c1a4_dr4a"
        frameMaps: [{ colorMap: images_c1a4_dr4a_png_texture }]
    }
    BrushMaterial {
        id: c1a4_sign1a_material
        objectName: "c1a4_sign1a"
        frameMaps: [{ colorMap: images_c1a4_sign1a_png_texture }]
    }
    BrushMaterial {
        id: c1a4_sign1b_material
        objectName: "c1a4_sign1b"
        frameMaps: [{ colorMap: images_c1a4_sign1b_png_texture }]
    }
    BrushMaterial {
        id: c1a4_sign1c_material
        objectName: "c1a4_sign1c"
        frameMaps: [{ colorMap: images_c1a4_sign1c_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo2_material
        objectName: "c1a4_silo2"
        frameMaps: [{ colorMap: images_c1a4_silo2_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo3_material
        objectName: "c1a4_silo3"
        frameMaps: [{ colorMap: images_c1a4_silo3_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo4a_material
        objectName: "c1a4_silo4a"
        frameMaps: [{ colorMap: images_c1a4_silo4a_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo4b_material
        objectName: "c1a4_silo4b"
        frameMaps: [{ colorMap: images_c1a4_silo4b_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo4c_material
        objectName: "c1a4_silo4c"
        frameMaps: [{ colorMap: images_c1a4_silo4c_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: duct_wall03_material
        objectName: "duct_wall03"
        frameMaps: [{ colorMap: images_duct_wall03_png_texture }]
    }
    BrushMaterial {
        id: c1a4_c1c_material
        objectName: "c1a4_c1c"
        frameMaps: [{ colorMap: images_c1a4_c1c_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr4b_material
        objectName: "fifties_dr4b"
        frameMaps: [{ colorMap: images_fifties_dr4b_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: generic015n_material
        objectName: "generic015n"
        frameMaps: [{ colorMap: images_generic015n_png_texture }]
    }
    BrushMaterial {
        id: generic015r_material
        objectName: "generic015r"
        frameMaps: [{ colorMap: images_generic015r_png_texture }]
    }
    BrushMaterial {
        id: generic015s_material
        objectName: "generic015s"
        frameMaps: [{ colorMap: images_generic015s_png_texture }]
    }
    BrushMaterial {
        id: generic015u_material
        objectName: "generic015u"
        frameMaps: [{ colorMap: images_generic015u_png_texture }]
    }
    BrushMaterial {
        id: generic025_material
        objectName: "generic025"
        frameMaps: [{ colorMap: images_generic025_png_texture }]
    }
    BrushMaterial {
        id: generic034a_material
        objectName: "generic034a"
        frameMaps: [{ colorMap: images_generic034a_png_texture }]
    }
    BrushMaterial {
        id: generic036_material
        objectName: "generic036"
        frameMaps: [{ colorMap: images_generic036_png_texture }]
    }
    BrushMaterial {
        id: generic104b_material
        objectName: "generic104b"
        frameMaps: [{ colorMap: images_generic104b_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_case_material
        objectName: "-0fifties_case"
        frameMaps: [{ colorMap: images__0fifties_case_png_texture }]
    }
    BrushMaterial {
        id: _0tnnl_gad2_material
        objectName: "+0tnnl_gad2"
        frameMaps: [{ colorMap: images__0tnnl_gad2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__atnnl_gad2_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _0_generic85_material
        objectName: "+0~generic85"
        frameMaps: [{ colorMap: images__0_generic85_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic85_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_fuel_material
        objectName: "-0c1a4_fuel"
        frameMaps: [{ colorMap: images__0c1a4_fuel_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_oxy_material
        objectName: "-0c1a4_oxy"
        frameMaps: [{ colorMap: images__0c1a4_oxy_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_pow_material
        objectName: "-0c1a4_pow"
        frameMaps: [{ colorMap: images__0c1a4_pow_png_texture }]
    }
    BrushMaterial {
        id: generic86_material
        objectName: "generic86"
        frameMaps: [{ colorMap: images_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_case2_material
        objectName: "-0fifties_case2"
        frameMaps: [{ colorMap: images__0fifties_case2_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4_material
        objectName: "babtech_dr4"
        frameMaps: [{ colorMap: images_babtech_dr4_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4b_material
        objectName: "babtech_dr4b"
        frameMaps: [{ colorMap: images_babtech_dr4b_png_texture }]
    }
    BrushMaterial {
        id: baseflr01_material
        objectName: "baseflr01"
        frameMaps: [{ colorMap: images_baseflr01_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w2_material
        objectName: "c1a4b_w2"
        frameMaps: [{ colorMap: images_c1a4b_w2_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3b_material
        objectName: "c1a4b_w3b"
        frameMaps: [{ colorMap: images_c1a4b_w3b_png_texture }]
    }
    BrushMaterial {
        id: c1a4i_w1a_material
        objectName: "c1a4i_w1a"
        frameMaps: [{ colorMap: images_c1a4i_w1a_png_texture }]
    }
    BrushMaterial {
        id: c1a4i_w1c_material
        objectName: "c1a4i_w1c"
        frameMaps: [{ colorMap: images_c1a4i_w1c_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent1_material
        objectName: "pfab_vent1"
        frameMaps: [{ colorMap: images_pfab_vent1_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5b_material
        objectName: "fifties_dsk5b"
        frameMaps: [{ colorMap: images_fifties_dsk5b_png_texture }]
    }
    BrushMaterial {
        id: c1a4_dr4c_material
        objectName: "c1a4_dr4c"
        frameMaps: [{ colorMap: images_c1a4_dr4c_png_texture }]
    }
    BrushMaterial {
        id: c1a4_dr4b_material
        objectName: "c1a4_dr4b"
        frameMaps: [{ colorMap: images_c1a4_dr4b_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w2c_material
        objectName: "tnnl_w2c"
        frameMaps: [{ colorMap: images_tnnl_w2c_png_texture }]
    }
    BrushMaterial {
        id: generic86d_material
        objectName: "generic86d"
        frameMaps: [{ colorMap: images_generic86d_png_texture }]
    }
    BrushMaterial {
        id: out_w4b_material
        objectName: "out_w4b"
        frameMaps: [{ colorMap: images_out_w4b_png_texture }]
    }
    BrushMaterial {
        id: skkylite_material
        objectName: "skkylite"
        frameMaps: [{ colorMap: images_skkylite_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: stripes3_material
        objectName: "stripes3"
        frameMaps: [{ colorMap: images_stripes3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c1_material
        objectName: "tnnl_c1"
        frameMaps: [{ colorMap: images_tnnl_c1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr12a_material
        objectName: "tnnl_flr12a"
        frameMaps: [{ colorMap: images_tnnl_flr12a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7c_material
        objectName: "tnnl_flr7c"
        frameMaps: [{ colorMap: images_tnnl_flr7c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_gad3_material
        objectName: "tnnl_gad3"
        frameMaps: [{ colorMap: images_tnnl_gad3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    BrushMaterial {
        id: _light3a_material
        objectName: "~light3a"
        frameMaps: [{ colorMap: images__light3a_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: _light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: _rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a4b_root
        objectName: "c1a4b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a4b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a4b
                castsShadows: false
                objectName: "c1a4b"
                source: "meshes/c1a4b_mesh.mesh"
                materials: [
                    _toxicgrn2_material,
                    _0tnnl_gad2_material,
                    _0_drkmtls1_material,
                    _0_fifties_lgt2_material,
                    _0_fifts_lght01_material,
                    _0_generic85_material,
                    _0_light5a_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt4_material,
                    _0c1a4_fuel_material,
                    _0c1a4_oxy_material,
                    _0c1a4_pow_material,
                    _0fifties_case_material,
                    _0fifties_case2_material,
                    babtech_ceil01_material,
                    babtech_dr4_material,
                    babtech_dr4b_material,
                    baseflr01_material,
                    black_material,
                    c1a4b_w2_material,
                    c1a4b_w3b_material,
                    c1a4i_w1a_material,
                    c1a4i_w1c_material,
                    c1a4_c1c_material,
                    c1a4_dr4a_material,
                    c1a4_sign1a_material,
                    c1a4_sign1b_material,
                    c1a4_sign1c_material,
                    c1a4_silo2_material,
                    c1a4_silo3_material,
                    c1a4_silo4a_material,
                    c1a4_silo4b_material,
                    c1a4_silo4c_material,
                    crete3_wall02_material,
                    duct_wall03_material,
                    elev1_flr_material,
                    fifties_dr4b_material,
                    generic012_material,
                    generic015n_material,
                    generic015r_material,
                    generic015s_material,
                    generic015u_material,
                    generic025_material,
                    generic034a_material,
                    generic036_material,
                    generic104b_material,
                    generic86_material,
                    generic86d_material,
                    out_w4b_material,
                    skkylite_material,
                    stripes2_material,
                    stripes3_material,
                    tnnl_c1_material,
                    tnnl_flr12a_material,
                    tnnl_flr4_material,
                    tnnl_flr7c_material,
                    tnnl_gad3_material,
                    tnnl_swrc1_material,
                    tnnl_w2c_material,
                    _light3a_material,
                    _light3c_material,
                    _light3e_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__rail1b_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh133.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh133.mesh"
                castsShadows: false
                materials: [
                    model2__rail1b_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh135.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh135.mesh"
                castsShadows: false
                materials: [
                    model3__rail1b_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh137.mesh"
                castsShadows: false
                materials: [
                    model4__rail1b_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh139.mesh"
                castsShadows: false
                materials: [
                    model5__rail1b_material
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
                    babtech_dr4_material,
                    fifties_dsk5b_material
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
                    _0c1a4_fuel_material,
                    _0c1a4_oxy_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh149.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh149.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh151.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh151.mesh"
                castsShadows: false
                materials: [
                    model10__rail1b_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh153.mesh"
                castsShadows: false
                materials: [
                    model11__rail1b_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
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
            id: _13
            objectName: "_13"
            userData: world
            shape: ConvexHullShape { source: "meshes/tnnl_gad3_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/tnnl_gad3_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_gad3_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh161.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh163.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh165.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh165.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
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
                    model17__light3c_material,
                    model17__light3e_material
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
                    model18__0_tnnl_lgt4_material,
                    model18__light3e_material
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
                    _0c1a4_fuel_material,
                    _0c1a4_oxy_material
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
                    babtech_dr4_material,
                    c1a4_dr4c_material,
                    fifties_dsk5b_material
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
                    babtech_dr4_material,
                    c1a4_dr4b_material,
                    fifties_dsk5b_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: ConvexHullShape { source: "meshes/stripes2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/stripes2_mesh.mesh"
                castsShadows: false
                materials: [
                    stripes2_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(11.79, -11.57, 11.91)
            shape: MeshShape { source: "meshes/generic46_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic46_mesh.mesh"
                castsShadows: false
                materials: [
                    generic46_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: ConvexHullShape { source: "meshes/stripes2_mesh187.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/stripes2_mesh187.mesh"
                castsShadows: false
                materials: [
                    stripes2_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(5.83, -13.65, 4.18)
            shape: MeshShape { source: "meshes/generic46_mesh189.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic46_mesh189.mesh"
                castsShadows: false
                materials: [
                    generic46_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: ConvexHullShape { source: "meshes/stripes2_mesh191.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/stripes2_mesh191.mesh"
                castsShadows: false
                materials: [
                    stripes2_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            position: Qt.vector3d(10.99, -9.7, 0.58)
            shape: MeshShape { source: "meshes/generic46_mesh193.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic46_mesh193.mesh"
                castsShadows: false
                materials: [
                    generic46_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh195.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh195.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh197.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh197.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh199.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh199.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh201.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh201.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh203.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh203.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh205.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh205.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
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
                    model34__light3a_material,
                    model34__light3b_material,
                    model34__light3c_material,
                    model34__light3d_material,
                    model34__light3e_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3c_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_brd3c_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh217.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh217.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            position: Qt.vector3d(-9.29, -13.4, 2.49)
            shape: MeshShape { source: "meshes/babtech_bordl52_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_bordl52_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_bordl52_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            position: Qt.vector3d(-9.29, -13.1, 2.49)
            shape: MeshShape { source: "meshes/generic104b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic104b_mesh.mesh"
                castsShadows: false
                materials: [
                    generic104b_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            position: Qt.vector3d(-9.29, -13.09, 2.79)
            shape: MeshShape { source: "meshes/babtech_bordl52_mesh225.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_bordl52_mesh225.mesh"
                castsShadows: false
                materials: [
                    babtech_bordl52_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            position: Qt.vector3d(-9.29, -13.4, 2.79)
            shape: MeshShape { source: "meshes/generic104b_mesh227.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic104b_mesh227.mesh"
                castsShadows: false
                materials: [
                    generic104b_material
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
                    model41__light3a_material,
                    model41__light3b_material,
                    model41__light3c_material,
                    model41__light3d_material,
                    model41__light3e_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3c_mesh231.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3c_mesh231.mesh"
                castsShadows: false
                materials: [
                    lab1_brd3c_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh233.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh233.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            position: Qt.vector3d(-9.29, -13.4, -4.26)
            shape: MeshShape { source: "meshes/babtech_bordl52_mesh235.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_bordl52_mesh235.mesh"
                castsShadows: false
                materials: [
                    babtech_bordl52_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            position: Qt.vector3d(-9.29, -13.1, -4.26)
            shape: MeshShape { source: "meshes/generic104b_mesh237.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic104b_mesh237.mesh"
                castsShadows: false
                materials: [
                    generic104b_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            position: Qt.vector3d(-9.29, -13.09, -3.96)
            shape: MeshShape { source: "meshes/babtech_bordl52_mesh239.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_bordl52_mesh239.mesh"
                castsShadows: false
                materials: [
                    babtech_bordl52_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            position: Qt.vector3d(-9.29, -13.4, -3.96)
            shape: MeshShape { source: "meshes/generic104b_mesh241.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic104b_mesh241.mesh"
                castsShadows: false
                materials: [
                    generic104b_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/_0fifties_case_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0fifties_case_mesh.mesh"
                castsShadows: false
                materials: [
                    _0fifties_case_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/generic039_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic039_mesh.mesh"
                castsShadows: false
                materials: [
                    generic039_material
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
                    babtech_dr4_material,
                    c1a4_dr4a_material,
                    fifties_dsk5b_material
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
                    generic015n_material,
                    stripes2_material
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
                    c1a4_c1c_material,
                    generic015n_material,
                    generic86d_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: ConvexHullShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_c1c_material,
                    generic015n_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: ConvexHullShape { source: "meshes/_54_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_c1c_material,
                    generic015n_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            shape: ConvexHullShape { source: "meshes/_55_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    stripes3_material,
                    trrm_pan7_material,
                    trrm_pan8_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh269.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh269.mesh"
                castsShadows: false
                materials: [
                    model57__rail1b_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh271.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh271.mesh"
                castsShadows: false
                materials: [
                    model58__rail1b_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/_59_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    model59__0tnnl_flr1_material,
                    model59_c1a4_silo2_material,
                    model59_crete3_wall02_material,
                    model59_tnnl_c1_material,
                    model59_tnnl_flr4_material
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
                    c1a4_canis_material,
                    generic46_material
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
                    c1a4_canis_material,
                    generic46_material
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
                    _0_fifties_lgt2_material,
                    generic015s_material,
                    stripes2_material,
                    tnnl_flr12a_material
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
                    generic015s_material,
                    generic015u_material,
                    stripes2_material,
                    tnnl_flr12a_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: MeshShape { source: "meshes/_64_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_64_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fifties_lgt2_material,
                    generic015u_material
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
                    _0_fifties_lgt2_material,
                    generic015u_material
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
                    c1a4_canis_material,
                    generic46_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/_67_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_67_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_canis_material,
                    generic46_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: ConvexHullShape { source: "meshes/_68_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_68_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    c1a4_canis_material,
                    generic46_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/_70_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_70_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_canis_material,
                    generic46_material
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
                    generic015s_material,
                    stripes2_material,
                    tnnl_flr12a_material,
                    _light3e_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/_72_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_72_mesh.mesh"
                castsShadows: false
                materials: [
                    generic015s_material,
                    generic015u_material,
                    stripes2_material,
                    tnnl_flr12a_material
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
                    c1a4_canis_material,
                    generic46_material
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
                    c1a4_canis_material,
                    generic46_material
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
                    c1a4_canis_material,
                    generic46_material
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
                    c1a4_canis_material,
                    generic46_material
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
                    generic015s_material,
                    stripes2_material,
                    tnnl_flr12a_material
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
                    generic015s_material,
                    stripes2_material,
                    tnnl_flr12a_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            shape: ConvexHullShape { source: "meshes/_79_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_79_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            shape: MeshShape { source: "meshes/bcrate09c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate09c_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate09c_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: MeshShape { source: "meshes/bcrate09c_mesh329.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate09c_mesh329.mesh"
                castsShadows: false
                materials: [
                    bcrate09c_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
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
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh335.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh335.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh337.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh337.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: ConvexHullShape { source: "meshes/water4b_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water4b_mesh.mesh"
                castsShadows: false
                materials: [
                    model86_water4b_material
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
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh345.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh345.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh347.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh347.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh349.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh349.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: MeshShape { source: "meshes/_0c1a4_pow_mesh351.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0c1a4_pow_mesh351.mesh"
                castsShadows: false
                materials: [
                    _0c1a4_pow_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: ConvexHullShape { source: "meshes/_92_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_92_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
    }

    // Animations:
}
