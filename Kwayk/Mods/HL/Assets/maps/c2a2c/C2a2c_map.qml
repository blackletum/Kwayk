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
    // Resources
    Texture {
        id: images_tnnl_w4_png_texture
        objectName: "images/tnnl_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4.png"
    }
    Texture {
        id: images_tnnl_flr7d_png_texture
        objectName: "images/tnnl_flr7d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7d.png"
    }
    Texture {
        id: images_tnnl_flr8_png_texture
        objectName: "images/tnnl_flr8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr8.png"
    }
    Texture {
        id: images_pfab_bks1b_png_texture
        objectName: "images/pfab_bks1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks1b.png"
    }
    Texture {
        id: images_tnnl_lgtbrd2_png_texture
        objectName: "images/tnnl_lgtbrd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_lgtbrd2.png"
    }
    Texture {
        id: images_tnnl_swr1_png_texture
        objectName: "images/tnnl_swr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swr1.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images_pfab_trsh1d_png_texture
        objectName: "images/pfab_trsh1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1d.png"
    }
    Texture {
        id: images_tnnl_w12a2_png_texture
        objectName: "images/tnnl_w12a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12a2.png"
    }
    Texture {
        id: images_tnnl_w14e_png_texture
        objectName: "images/tnnl_w14e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w14e.png"
    }
    Texture {
        id: images_pfab_trsh1c_png_texture
        objectName: "images/pfab_trsh1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1c.png"
    }
    Texture {
        id: images_pfab_bks3a_png_texture
        objectName: "images/pfab_bks3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks3a.png"
    }
    Texture {
        id: images_tnnl_w4b_png_texture
        objectName: "images/tnnl_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4b.png"
    }
    Texture {
        id: images_pfab_trsh1b_png_texture
        objectName: "images/pfab_trsh1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1b.png"
    }
    Texture {
        id: images_tnnl_w4b4_png_texture
        objectName: "images/tnnl_w4b4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4b4.png"
    }
    Texture {
        id: images_tnnl_w4c_png_texture
        objectName: "images/tnnl_w4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4c.png"
    }
    Texture {
        id: images_pfab_trsh1a_png_texture
        objectName: "images/pfab_trsh1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1a.png"
    }
    Texture {
        id: images_tnnl_w5_png_texture
        objectName: "images/tnnl_w5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5.png"
    }
    Texture {
        id: images_tnnl_w5a_png_texture
        objectName: "images/tnnl_w5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5a.png"
    }
    Texture {
        id: images_fifties_dsk1_png_texture
        objectName: "images/fifties_dsk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk1.png"
    }
    Texture {
        id: images_tnnl_w5c_png_texture
        objectName: "images/tnnl_w5c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5c.png"
    }
    Texture {
        id: images_tnnl_w5d_png_texture
        objectName: "images/tnnl_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5d.png"
    }
    Texture {
        id: images_steel_png_texture
        objectName: "images/steel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/steel.png"
    }
    Texture {
        id: images_out_snbag_png_texture
        objectName: "images/out_snbag.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbag.png"
    }
    Texture {
        id: images_out_snbagc_png_texture
        objectName: "images/out_snbagc.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbagc.png"
    }
    Texture {
        id: images_out_wall4b_png_texture
        objectName: "images/out_wall4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall4b.png"
    }
    Texture {
        id: images_out_wall7_png_texture
        objectName: "images/out_wall7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall7.png"
    }
    Texture {
        id: images_pfab_dskdrwr_png_texture
        objectName: "images/pfab_dskdrwr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_dskdrwr.png"
    }
    Texture {
        id: images_pfab_bks2c_png_texture
        objectName: "images/pfab_bks2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks2c.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images_silo2_p2_png_texture
        objectName: "images/silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_p2.png"
    }
    Texture {
        id: images_pfab_bks2b_png_texture
        objectName: "images/pfab_bks2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks2b.png"
    }
    Texture {
        id: images_silo2_w2b_png_texture
        objectName: "images/silo2_w2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_w2b.png"
    }
    Texture {
        id: images_tnnl_w5e3_png_texture
        objectName: "images/tnnl_w5e3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5e3.png"
    }
    Texture {
        id: images_pfab_bks2a_png_texture
        objectName: "images/pfab_bks2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks2a.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_stripes5_png_texture
        objectName: "images/stripes5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes5.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_pfab_bks3c_png_texture
        objectName: "images/pfab_bks3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks3c.png"
    }
    Texture {
        id: images_tnnl_c4_png_texture
        objectName: "images/tnnl_c4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c4.png"
    }
    Texture {
        id: images_tnnl_flr12a_png_texture
        objectName: "images/tnnl_flr12a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr12a.png"
    }
    Texture {
        id: images_pfab_bks3b_png_texture
        objectName: "images/pfab_bks3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks3b.png"
    }
    Texture {
        id: images_tnnl_flr4b_png_texture
        objectName: "images/tnnl_flr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4b.png"
    }
    Texture {
        id: images_paper4_png_texture
        objectName: "images/paper4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper4.png"
    }
    Texture {
        id: images_cardboxtop1_png_texture
        objectName: "images/cardboxtop1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardboxtop1.png"
    }
    Texture {
        id: images__grate3a_png_texture
        objectName: "images/_grate3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3a.png"
    }
    Texture {
        id: images_cardbox1_png_texture
        objectName: "images/cardbox1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardbox1.png"
    }
    Texture {
        id: images_fifties_dsk5a_png_texture
        objectName: "images/fifties_dsk5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5a.png"
    }
    Texture {
        id: images_generic108a_png_texture
        objectName: "images/generic108a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic108a.png"
    }
    Texture {
        id: images__tension5_png_texture
        objectName: "images/_tension5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension5.png"
    }
    Texture {
        id: images__0_lab_crt1_png_texture
        objectName: "images/+0~lab_crt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt1.png"
    }
    Texture {
        id: images_paper6_png_texture
        objectName: "images/paper6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper6.png"
    }
    Texture {
        id: images_paper5_png_texture
        objectName: "images/paper5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper5.png"
    }
    Texture {
        id: images_crate08_png_texture
        objectName: "images/crate08.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate08.png"
    }
    Texture {
        id: images_emerglight_png_texture
        objectName: "images/emerglight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/emerglight.png"
    }
    Texture {
        id: images_crate08b_png_texture
        objectName: "images/crate08b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate08b.png"
    }
    Texture {
        id: images_paper3_png_texture
        objectName: "images/paper3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper3.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images__tension4_png_texture
        objectName: "images/_tension4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension4.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_generic99c_png_texture
        objectName: "images/generic99c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic99c.png"
    }
    Texture {
        id: images_pfab_vent1_png_texture
        objectName: "images/pfab_vent1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent1.png"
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
        id: images__light3f_png_texture
        objectName: "images/~light3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3f.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_tnnl_w5f_png_texture
        objectName: "images/tnnl_w5f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5f.png"
    }
    Texture {
        id: images_tnnl_w6_png_texture
        objectName: "images/tnnl_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w6.png"
    }
    Texture {
        id: images_tnnl_w7_png_texture
        objectName: "images/tnnl_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w7.png"
    }
    Texture {
        id: images_tnnl_w7b_png_texture
        objectName: "images/tnnl_w7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w7b.png"
    }
    Texture {
        id: images_tnnl_w8_png_texture
        objectName: "images/tnnl_w8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w8.png"
    }
    Texture {
        id: images__rail1b_png_texture
        objectName: "images/_rail1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1b.png"
    }
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images__light3e_png_texture
        objectName: "images/~light3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3e.png"
    }
    Texture {
        id: images_tnnl_flr2_png_texture
        objectName: "images/tnnl_flr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr2.png"
    }
    Texture {
        id: images__tracklite_png_texture
        objectName: "images/~tracklite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~tracklite.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__rail1c_png_texture
        objectName: "images/_rail1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1c.png"
    }
    Texture {
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images__stairrail1_png_texture
        objectName: "images/_stairrail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_stairrail1.png"
    }
    Texture {
        id: images_cardboxbot1_png_texture
        objectName: "images/cardboxbot1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardboxbot1.png"
    }
    Texture {
        id: images_cardbox4_png_texture
        objectName: "images/cardbox4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardbox4.png"
    }
    Texture {
        id: images_ca1x_con1b_png_texture
        objectName: "images/ca1x_con1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_con1b.png"
    }
    Texture {
        id: images_cardboxtop2_png_texture
        objectName: "images/cardboxtop2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardboxtop2.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_c2a2_dr_png_texture
        objectName: "images/c2a2_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_dr.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_crete2_flr03c_png_texture
        objectName: "images/crete2_flr03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03c.png"
    }
    Texture {
        id: images_crete3_ceil03c_png_texture
        objectName: "images/crete3_ceil03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_ceil03c.png"
    }
    Texture {
        id: images_out_roof2b_png_texture
        objectName: "images/out_roof2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof2b.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
    }
    Texture {
        id: images_crete4b1_png_texture
        objectName: "images/crete4b1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4b1.png"
    }
    Texture {
        id: images_crete4_stp01_png_texture
        objectName: "images/crete4_stp01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_stp01.png"
    }
    Texture {
        id: images_prefabbook2_png_texture
        objectName: "images/prefabbook2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/prefabbook2.png"
    }
    Texture {
        id: images_c1a4b_w2_png_texture
        objectName: "images/c1a4b_w2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w2.png"
    }
    Texture {
        id: images_duct_vnt2_png_texture
        objectName: "images/duct_vnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt2.png"
    }
    Texture {
        id: images_duct_wall04_png_texture
        objectName: "images/duct_wall04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall04.png"
    }
    Texture {
        id: images_prefabbook3_png_texture
        objectName: "images/prefabbook3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/prefabbook3.png"
    }
    Texture {
        id: images_fifties_ceil01_png_texture
        objectName: "images/fifties_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_ceil01.png"
    }
    Texture {
        id: images_fifties_cmp4e_png_texture
        objectName: "images/fifties_cmp4e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp4e.png"
    }
    Texture {
        id: images_fiftsfile1_png_texture
        objectName: "images/fiftsfile1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile1.png"
    }
    Texture {
        id: images_fiftsfile2b_png_texture
        objectName: "images/fiftsfile2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile2b.png"
    }
    Texture {
        id: images_pfab_bks1a_png_texture
        objectName: "images/pfab_bks1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks1a.png"
    }
    Texture {
        id: images_generic006_png_texture
        objectName: "images/generic006.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic006.png"
    }
    Texture {
        id: images_babtech9d_png_texture
        objectName: "images/babtech9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech9d.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images__0_generic85_png_texture
        objectName: "images/+0~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic85.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_flatbed_top_png_texture
        objectName: "images/flatbed_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_top.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images__0_tnnl_lgt2_png_texture
        objectName: "images/+0~tnnl_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt2.png"
    }
    Texture {
        id: images_flatbed_tlite2_png_texture
        objectName: "images/flatbed_tlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_tlite2.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_babtech_bordl9_png_texture
        objectName: "images/babtech_bordl9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_bordl9.png"
    }
    Texture {
        id: images_flatbed_pod_png_texture
        objectName: "images/flatbed_pod.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_pod.png"
    }
    Texture {
        id: images_babtech_ceil02_png_texture
        objectName: "images/babtech_ceil02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil02.png"
    }
    Texture {
        id: images_babtech_dr1c_png_texture
        objectName: "images/babtech_dr1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr1c.png"
    }
    Texture {
        id: images_flatbed_hlite2_png_texture
        objectName: "images/flatbed_hlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_hlite2.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images_baseflr01_png_texture
        objectName: "images/baseflr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/baseflr01.png"
    }
    Texture {
        id: images_flatbed_engine_png_texture
        objectName: "images/flatbed_engine.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_engine.png"
    }
    Texture {
        id: images_c1a1_flr1_png_texture
        objectName: "images/c1a1_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr1.png"
    }
    Texture {
        id: images_generic95c_png_texture
        objectName: "images/generic95c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic95c.png"
    }
    Texture {
        id: images_lab1_stair1b_png_texture
        objectName: "images/lab1_stair1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair1b.png"
    }
    Texture {
        id: images_generic109_png_texture
        objectName: "images/generic109.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic109.png"
    }
    Texture {
        id: images_generic101e_png_texture
        objectName: "images/generic101e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101e.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_lab1_cab2_png_texture
        objectName: "images/lab1_cab2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cab2.png"
    }
    Texture {
        id: images_lab1_brd3g_png_texture
        objectName: "images/lab1_brd3g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3g.png"
    }
    Texture {
        id: images_generic101d_png_texture
        objectName: "images/generic101d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101d.png"
    }
    Texture {
        id: images_generic039_png_texture
        objectName: "images/generic039.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic039.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_generic015a_png_texture
        objectName: "images/generic015a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015a.png"
    }
    Texture {
        id: images_lab1_brd3fy_png_texture
        objectName: "images/lab1_brd3fy.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3fy.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images__a_generic85_png_texture
        objectName: "images/+a~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic85.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images__a_tnnl_lgt1_png_texture
        objectName: "images/+a~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt1.png"
    }
    Texture {
        id: images__a_tnnl_lgt2_png_texture
        objectName: "images/+a~tnnl_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt2.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model2__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model3__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model4__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model4__stairrail1_material
        objectName: "_stairrail1"
        frameMaps: [{ colorMap: images__stairrail1_png_texture }]
    }
    BrushMaterial {
        id: model5__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model5__stairrail1_material
        objectName: "_stairrail1"
        frameMaps: [{ colorMap: images__stairrail1_png_texture }]
    }
    BrushMaterial {
        id: model6__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model6__stairrail1_material
        objectName: "_stairrail1"
        frameMaps: [{ colorMap: images__stairrail1_png_texture }]
    }
    BrushMaterial {
        id: model7__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model7__stairrail1_material
        objectName: "_stairrail1"
        frameMaps: [{ colorMap: images__stairrail1_png_texture }]
    }
    BrushMaterial {
        id: model9__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model10__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model15__tension5_material
        objectName: "_tension5"
        frameMaps: [{ colorMap: images__tension5_png_texture }]
    }
    BrushMaterial {
        id: model16__tension5_material
        objectName: "_tension5"
        frameMaps: [{ colorMap: images__tension5_png_texture }]
    }
    BrushMaterial {
        id: model20__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model21__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model22__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model28__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model29__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model30__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model31__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model32__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model36_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model36__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5a_material
        objectName: "fifties_dsk5a"
        frameMaps: [{ colorMap: images_fifties_dsk5a_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks2c_material
        objectName: "pfab_bks2c"
        frameMaps: [{ colorMap: images_pfab_bks2c_png_texture }]
    }
    BrushMaterial {
        id: cardbox1_material
        objectName: "cardbox1"
        frameMaps: [{ colorMap: images_cardbox1_png_texture }]
    }
    BrushMaterial {
        id: flatbed_pod_material
        objectName: "flatbed_pod"
        frameMaps: [{ colorMap: images_flatbed_pod_png_texture }]
    }
    BrushMaterial {
        id: flatbed_engine_material
        objectName: "flatbed_engine"
        frameMaps: [{ colorMap: images_flatbed_engine_png_texture }]
    }
    BrushMaterial {
        id: cardboxtop1_material
        objectName: "cardboxtop1"
        frameMaps: [{ colorMap: images_cardboxtop1_png_texture }]
    }
    BrushMaterial {
        id: cardboxtop2_material
        objectName: "cardboxtop2"
        frameMaps: [{ colorMap: images_cardboxtop2_png_texture }]
    }
    BrushMaterial {
        id: _0_lab_crt1_material
        objectName: "+0~lab_crt1"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0_lab_crt1_png_texture }]
        frameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: cardboxbot1_material
        objectName: "cardboxbot1"
        frameMaps: [{ colorMap: images_cardboxbot1_png_texture }]
    }
    BrushMaterial {
        id: flatbed_hlite2_material
        objectName: "flatbed_hlite2"
        frameMaps: [{ colorMap: images_flatbed_hlite2_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks2b_material
        objectName: "pfab_bks2b"
        frameMaps: [{ colorMap: images_pfab_bks2b_png_texture }]
    }
    BrushMaterial {
        id: cardbox4_material
        objectName: "cardbox4"
        frameMaps: [{ colorMap: images_cardbox4_png_texture }]
    }
    BrushMaterial {
        id: paper3_material
        objectName: "paper3"
        frameMaps: [{ colorMap: images_paper3_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: paper4_material
        objectName: "paper4"
        frameMaps: [{ colorMap: images_paper4_png_texture }]
    }
    BrushMaterial {
        id: flatbed_top_material
        objectName: "flatbed_top"
        frameMaps: [{ colorMap: images_flatbed_top_png_texture }]
    }
    BrushMaterial {
        id: paper5_material
        objectName: "paper5"
        frameMaps: [{ colorMap: images_paper5_png_texture }]
    }
    BrushMaterial {
        id: paper6_material
        objectName: "paper6"
        frameMaps: [{ colorMap: images_paper6_png_texture }]
    }
    BrushMaterial {
        id: flatbed_tlite2_material
        objectName: "flatbed_tlite2"
        frameMaps: [{ colorMap: images_flatbed_tlite2_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks3c_material
        objectName: "pfab_bks3c"
        frameMaps: [{ colorMap: images_pfab_bks3c_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk1_material
        objectName: "fifties_dsk1"
        frameMaps: [{ colorMap: images_fifties_dsk1_png_texture }]
    }
    BrushMaterial {
        id: prefabbook2_material
        objectName: "prefabbook2"
        frameMaps: [{ colorMap: images_prefabbook2_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1a_material
        objectName: "pfab_trsh1a"
        frameMaps: [{ colorMap: images_pfab_trsh1a_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks3b_material
        objectName: "pfab_bks3b"
        frameMaps: [{ colorMap: images_pfab_bks3b_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1b_material
        objectName: "pfab_trsh1b"
        frameMaps: [{ colorMap: images_pfab_trsh1b_png_texture }]
    }
    BrushMaterial {
        id: prefabbook3_material
        objectName: "prefabbook3"
        frameMaps: [{ colorMap: images_prefabbook3_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1c_material
        objectName: "pfab_trsh1c"
        frameMaps: [{ colorMap: images_pfab_trsh1c_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks3a_material
        objectName: "pfab_bks3a"
        frameMaps: [{ colorMap: images_pfab_bks3a_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1d_material
        objectName: "pfab_trsh1d"
        frameMaps: [{ colorMap: images_pfab_trsh1d_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks1a_material
        objectName: "pfab_bks1a"
        frameMaps: [{ colorMap: images_pfab_bks1a_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks1b_material
        objectName: "pfab_bks1b"
        frameMaps: [{ colorMap: images_pfab_bks1b_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks2a_material
        objectName: "pfab_bks2a"
        frameMaps: [{ colorMap: images_pfab_bks2a_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: pfab_dskdrwr_material
        objectName: "pfab_dskdrwr"
        frameMaps: [{ colorMap: images_pfab_dskdrwr_png_texture }]
    }
    BrushMaterial {
        id: out_wall7_material
        objectName: "out_wall7"
        frameMaps: [{ colorMap: images_out_wall7_png_texture }]
    }
    BrushMaterial {
        id: out_wall4b_material
        objectName: "out_wall4b"
        frameMaps: [{ colorMap: images_out_wall4b_png_texture }]
    }
    BrushMaterial {
        id: out_snbagc_material
        objectName: "out_snbagc"
        frameMaps: [{ colorMap: images_out_snbagc_png_texture }]
    }
    BrushMaterial {
        id: out_snbag_material
        objectName: "out_snbag"
        frameMaps: [{ colorMap: images_out_snbag_png_texture }]
    }
    BrushMaterial {
        id: out_roof2b_material
        objectName: "out_roof2b"
        frameMaps: [{ colorMap: images_out_roof2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: silo2_p2_material
        objectName: "silo2_p2"
        frameMaps: [{ colorMap: images_silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair1b_material
        objectName: "lab1_stair1b"
        frameMaps: [{ colorMap: images_lab1_stair1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_cab2_material
        objectName: "lab1_cab2"
        frameMaps: [{ colorMap: images_lab1_cab2_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3g_material
        objectName: "lab1_brd3g"
        frameMaps: [{ colorMap: images_lab1_brd3g_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3fy_material
        objectName: "lab1_brd3fy"
        frameMaps: [{ colorMap: images_lab1_brd3fy_png_texture }]
    }
    BrushMaterial {
        id: generic95c_material
        objectName: "generic95c"
        frameMaps: [{ colorMap: images_generic95c_png_texture }]
    }
    BrushMaterial {
        id: generic109_material
        objectName: "generic109"
        frameMaps: [{ colorMap: images_generic109_png_texture }]
    }
    BrushMaterial {
        id: generic101e_material
        objectName: "generic101e"
        frameMaps: [{ colorMap: images_generic101e_png_texture }]
    }
    BrushMaterial {
        id: generic101d_material
        objectName: "generic101d"
        frameMaps: [{ colorMap: images_generic101d_png_texture }]
    }
    BrushMaterial {
        id: silo2_w2b_material
        objectName: "silo2_w2b"
        frameMaps: [{ colorMap: images_silo2_w2b_png_texture }]
    }
    BrushMaterial {
        id: steel_material
        objectName: "steel"
        frameMaps: [{ colorMap: images_steel_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: stripes5_material
        objectName: "stripes5"
        frameMaps: [{ colorMap: images_stripes5_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1_material
        objectName: "tnnl_brd1"
        frameMaps: [{ colorMap: images_tnnl_brd1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c4_material
        objectName: "tnnl_c4"
        frameMaps: [{ colorMap: images_tnnl_c4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr12a_material
        objectName: "tnnl_flr12a"
        frameMaps: [{ colorMap: images_tnnl_flr12a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr2_material
        objectName: "tnnl_flr2"
        frameMaps: [{ colorMap: images_tnnl_flr2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4b_material
        objectName: "tnnl_flr4b"
        frameMaps: [{ colorMap: images_tnnl_flr4b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7d_material
        objectName: "tnnl_flr7d"
        frameMaps: [{ colorMap: images_tnnl_flr7d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr8_material
        objectName: "tnnl_flr8"
        frameMaps: [{ colorMap: images_tnnl_flr8_png_texture }]
    }
    BrushMaterial {
        id: tnnl_lgtbrd2_material
        objectName: "tnnl_lgtbrd2"
        frameMaps: [{ colorMap: images_tnnl_lgtbrd2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swr1_material
        objectName: "tnnl_swr1"
        frameMaps: [{ colorMap: images_tnnl_swr1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12a2_material
        objectName: "tnnl_w12a2"
        frameMaps: [{ colorMap: images_tnnl_w12a2_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: _0_generic85_material
        objectName: "+0~generic85"
        frameMaps: [{ colorMap: images__0_generic85_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic85_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt2_material
        objectName: "+0~tnnl_lgt2"
        frameMaps: [{ colorMap: images__0_tnnl_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt2_png_texture }]
    }
    BrushMaterial {
        id: babtech9d_material
        objectName: "babtech9d"
        frameMaps: [{ colorMap: images_babtech9d_png_texture }]
    }
    BrushMaterial {
        id: babtech_bordl9_material
        objectName: "babtech_bordl9"
        frameMaps: [{ colorMap: images_babtech_bordl9_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil02_material
        objectName: "babtech_ceil02"
        frameMaps: [{ colorMap: images_babtech_ceil02_png_texture }]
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
        id: baseflr01_material
        objectName: "baseflr01"
        frameMaps: [{ colorMap: images_baseflr01_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr1_material
        objectName: "c1a1_flr1"
        frameMaps: [{ colorMap: images_c1a1_flr1_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w2_material
        objectName: "c1a4b_w2"
        frameMaps: [{ colorMap: images_c1a4b_w2_png_texture }]
    }
    BrushMaterial {
        id: c2a2_dr_material
        objectName: "c2a2_dr"
        frameMaps: [{ colorMap: images_c2a2_dr_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w14e_material
        objectName: "tnnl_w14e"
        frameMaps: [{ colorMap: images_tnnl_w14e_png_texture }]
    }
    BrushMaterial {
        id: crete3_ceil03c_material
        objectName: "crete3_ceil03c"
        frameMaps: [{ colorMap: images_crete3_ceil03c_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: crete4b1_material
        objectName: "crete4b1"
        frameMaps: [{ colorMap: images_crete4b1_png_texture }]
    }
    BrushMaterial {
        id: crete4_stp01_material
        objectName: "crete4_stp01"
        frameMaps: [{ colorMap: images_crete4_stp01_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt2_material
        objectName: "duct_vnt2"
        frameMaps: [{ colorMap: images_duct_vnt2_png_texture }]
    }
    BrushMaterial {
        id: duct_wall04_material
        objectName: "duct_wall04"
        frameMaps: [{ colorMap: images_duct_wall04_png_texture }]
    }
    BrushMaterial {
        id: fifties_ceil01_material
        objectName: "fifties_ceil01"
        frameMaps: [{ colorMap: images_fifties_ceil01_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp4e_material
        objectName: "fifties_cmp4e"
        frameMaps: [{ colorMap: images_fifties_cmp4e_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile1_material
        objectName: "fiftsfile1"
        frameMaps: [{ colorMap: images_fiftsfile1_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile2b_material
        objectName: "fiftsfile2b"
        frameMaps: [{ colorMap: images_fiftsfile2b_png_texture }]
    }
    BrushMaterial {
        id: generic006_material
        objectName: "generic006"
        frameMaps: [{ colorMap: images_generic006_png_texture }]
    }
    BrushMaterial {
        id: generic015a_material
        objectName: "generic015a"
        frameMaps: [{ colorMap: images_generic015a_png_texture }]
    }
    BrushMaterial {
        id: generic039_material
        objectName: "generic039"
        frameMaps: [{ colorMap: images_generic039_png_texture }]
    }
    BrushMaterial {
        id: _tension5_material
        objectName: "_tension5"
        frameMaps: [{ colorMap: images__tension5_png_texture }]
    }
    BrushMaterial {
        id: _grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: emerglight_material
        objectName: "emerglight"
        frameMaps: [{ colorMap: images_emerglight_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con1b_material
        objectName: "ca1x_con1b"
        frameMaps: [{ colorMap: images_ca1x_con1b_png_texture }]
    }
    BrushMaterial {
        id: crate08_material
        objectName: "crate08"
        frameMaps: [{ colorMap: images_crate08_png_texture }]
    }
    BrushMaterial {
        id: crate08b_material
        objectName: "crate08b"
        frameMaps: [{ colorMap: images_crate08b_png_texture }]
    }
    BrushMaterial {
        id: _tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent1_material
        objectName: "pfab_vent1"
        frameMaps: [{ colorMap: images_pfab_vent1_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent2_material
        objectName: "pfab_vent2"
        frameMaps: [{ colorMap: images_pfab_vent2_png_texture }]
    }
    BrushMaterial {
        id: _light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4_material
        objectName: "tnnl_w4"
        frameMaps: [{ colorMap: images_tnnl_w4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4b_material
        objectName: "tnnl_w4b"
        frameMaps: [{ colorMap: images_tnnl_w4b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4b4_material
        objectName: "tnnl_w4b4"
        frameMaps: [{ colorMap: images_tnnl_w4b4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4c_material
        objectName: "tnnl_w4c"
        frameMaps: [{ colorMap: images_tnnl_w4c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5_material
        objectName: "tnnl_w5"
        frameMaps: [{ colorMap: images_tnnl_w5_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5a_material
        objectName: "tnnl_w5a"
        frameMaps: [{ colorMap: images_tnnl_w5a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5c_material
        objectName: "tnnl_w5c"
        frameMaps: [{ colorMap: images_tnnl_w5c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5d_material
        objectName: "tnnl_w5d"
        frameMaps: [{ colorMap: images_tnnl_w5d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5e3_material
        objectName: "tnnl_w5e3"
        frameMaps: [{ colorMap: images_tnnl_w5e3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5f_material
        objectName: "tnnl_w5f"
        frameMaps: [{ colorMap: images_tnnl_w5f_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w6_material
        objectName: "tnnl_w6"
        frameMaps: [{ colorMap: images_tnnl_w6_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w7_material
        objectName: "tnnl_w7"
        frameMaps: [{ colorMap: images_tnnl_w7_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w7b_material
        objectName: "tnnl_w7b"
        frameMaps: [{ colorMap: images_tnnl_w7b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w8_material
        objectName: "tnnl_w8"
        frameMaps: [{ colorMap: images_tnnl_w8_png_texture }]
    }
    BrushMaterial {
        id: _rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent3_material
        objectName: "pfab_vent3"
        frameMaps: [{ colorMap: images_pfab_vent3_png_texture }]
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
        id: _light3f_material
        objectName: "~light3f"
        frameMaps: [{ colorMap: images__light3f_png_texture }]
    }
    BrushMaterial {
        id: _tracklite_material
        objectName: "~tracklite"
        frameMaps: [{ colorMap: images__tracklite_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: _stairrail1_material
        objectName: "_stairrail1"
        frameMaps: [{ colorMap: images__stairrail1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a2c_root
        objectName: "c2a2c_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a2c_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a2c
                castsShadows: false
                objectName: "c2a2c"
                source: "meshes/c2a2c_mesh.mesh"
                materials: [
                    _0_fifts_lght5_material,
                    _0_generic85_material,
                    _0_generic86b_material,
                    _0_light6a_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt2_material,
                    babtech9d_material,
                    babtech_bordl9_material,
                    babtech_ceil02_material,
                    babtech_dr1c_material,
                    babtech_dr4c_material,
                    baseflr01_material,
                    c1a1_flr1_material,
                    c1a4b_w2_material,
                    c2a2_dr_material,
                    con1_wall01p_material,
                    crete2_flr03c_material,
                    crete3_ceil03c_material,
                    crete3_flr04_material,
                    crete3_wall02_material,
                    crete4b1_material,
                    crete4_stp01_material,
                    drkmtlt_bord11_material,
                    duct_vnt2_material,
                    duct_wall04_material,
                    fifties_ceil01_material,
                    fifties_cmp4e_material,
                    fiftsfile1_material,
                    fiftsfile2b_material,
                    generic006_material,
                    generic015a_material,
                    generic039_material,
                    generic101d_material,
                    generic101e_material,
                    generic109_material,
                    generic95c_material,
                    lab1_brd3fy_material,
                    lab1_brd3g_material,
                    lab1_cab2_material,
                    lab1_stair1b_material,
                    lab1_stair2b_material,
                    lab1_trim3_material,
                    out_roof2b_material,
                    out_snbag_material,
                    out_snbagc_material,
                    out_wall4b_material,
                    out_wall7_material,
                    pfab_dskdrwr_material,
                    red_material,
                    silo2_p2_material,
                    silo2_w2b_material,
                    steel_material,
                    stripes2_material,
                    stripes5_material,
                    tnnl_brd1_material,
                    tnnl_c4_material,
                    tnnl_flr12a_material,
                    tnnl_flr2_material,
                    tnnl_flr4b_material,
                    tnnl_flr7d_material,
                    tnnl_flr8_material,
                    tnnl_lgtbrd2_material,
                    tnnl_swr1_material,
                    tnnl_swrc1_material,
                    tnnl_w12a2_material,
                    tnnl_w14e_material,
                    tnnl_w4_material,
                    tnnl_w4b_material,
                    tnnl_w4b4_material,
                    tnnl_w4c_material,
                    tnnl_w5_material,
                    tnnl_w5a_material,
                    tnnl_w5c_material,
                    tnnl_w5d_material,
                    tnnl_w5e3_material,
                    tnnl_w5f_material,
                    tnnl_w6_material,
                    tnnl_w7_material,
                    tnnl_w7b_material,
                    tnnl_w8_material,
                    _rail1b_material,
                    _light3b_material,
                    _light3c_material,
                    _light3e_material,
                    _light3f_material,
                    _tracklite_material,
                    black_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__rail1c_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh183.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh183.mesh"
                castsShadows: false
                materials: [
                    model2__rail1c_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh185.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh185.mesh"
                castsShadows: false
                materials: [
                    model3__rail1c_material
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
                    model4__rail1_material,
                    model4__stairrail1_material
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
                    model5__rail1_material,
                    model5__stairrail1_material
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
                    model6__rail1_material,
                    model6__stairrail1_material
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
                    model7__rail1_material,
                    model7__stairrail1_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/_8_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_8_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/_grate3a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3a_mesh.mesh"
                castsShadows: false
                materials: [
                    model9__grate3a_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_grate3a_mesh209.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3a_mesh209.mesh"
                castsShadows: false
                materials: [
                    model10__grate3a_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_lgtbrd2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_lgtbrd2_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_lgtbrd2_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_lgtbrd2_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_lgtbrd2_mesh213.mesh"
                castsShadows: false
                materials: [
                    tnnl_lgtbrd2_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_lgtbrd2_mesh215.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_lgtbrd2_mesh215.mesh"
                castsShadows: false
                materials: [
                    tnnl_lgtbrd2_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_lgtbrd2_mesh217.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_lgtbrd2_mesh217.mesh"
                castsShadows: false
                materials: [
                    tnnl_lgtbrd2_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_tension5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension5_mesh.mesh"
                castsShadows: false
                materials: [
                    model15__tension5_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_tension5_mesh223.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension5_mesh223.mesh"
                castsShadows: false
                materials: [
                    model16__tension5_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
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
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/generic039_mesh227.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic039_mesh227.mesh"
                castsShadows: false
                materials: [
                    generic039_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/generic039_mesh229.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic039_mesh229.mesh"
                castsShadows: false
                materials: [
                    generic039_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/_grate3a_mesh231.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3a_mesh231.mesh"
                castsShadows: false
                materials: [
                    model20__grate3a_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/_grate3a_mesh233.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3a_mesh233.mesh"
                castsShadows: false
                materials: [
                    model21__grate3a_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_grate3a_mesh235.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3a_mesh235.mesh"
                castsShadows: false
                materials: [
                    model22__grate3a_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(15.04, 10.68, 8.76)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-15.04, -10.68, -8.76)
                shape: ConvexHullShape { source: "meshes/_23_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-15.04, -10.68, -8.76)
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            position: Qt.vector3d(14.52, 10.68, 8.76)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-14.52, -10.68, -8.76)
                shape: ConvexHullShape { source: "meshes/_24_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-14.52, -10.68, -8.76)
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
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
            shape: ConvexHullShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh.mesh"
                castsShadows: false
                materials: [
                    model28__tension4_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh257.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh257.mesh"
                castsShadows: false
                materials: [
                    model29__tension4_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh259.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh259.mesh"
                castsShadows: false
                materials: [
                    model30__tension4_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh261.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh261.mesh"
                castsShadows: false
                materials: [
                    model31__tension4_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh.mesh"
                castsShadows: false
                materials: [
                    model32__rail1b_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: ConvexHullShape { source: "meshes/_33_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            position: Qt.vector3d(23.16, 10.68, -2.56)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-23.16, -10.68, 2.56)
                shape: ConvexHullShape { source: "meshes/_34_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-23.16, -10.68, 2.56)
                source: "meshes/_34_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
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
                    pfab_vent1_material,
                    pfab_vent2_material,
                    pfab_vent3_material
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
                    model36_generic99c_material,
                    model36__ladder1_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: ConvexHullShape { source: "meshes/_37_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_37_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    crate09b_material,
                    paper3_material,
                    paper4_material,
                    paper5_material,
                    paper6_material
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
                    _0_lab_crt1_material,
                    crate09b_material,
                    generic108a_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dsk5a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dsk5a_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk5a_material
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
                    cardbox1_material,
                    cardboxtop1_material,
                    cardboxtop2_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    cardbox4_material,
                    cardboxbot1_material,
                    cardboxtop2_material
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
                    cardbox1_material,
                    cardboxtop1_material,
                    cardboxtop2_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dsk5a_mesh323.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dsk5a_mesh323.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk5a_material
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
                    cardbox1_material,
                    cardboxtop1_material,
                    cardboxtop2_material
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
                    cardbox4_material,
                    cardboxbot1_material,
                    cardboxtop2_material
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
                    cardbox1_material,
                    cardboxtop1_material,
                    cardboxtop2_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dsk5a_mesh331.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dsk5a_mesh331.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk5a_material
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
                    cardbox1_material,
                    cardboxtop1_material,
                    cardboxtop2_material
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
                    cardbox4_material,
                    cardboxbot1_material,
                    cardboxtop2_material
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
                    cardbox1_material,
                    cardboxtop1_material,
                    cardboxtop2_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dsk5a_mesh339.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dsk5a_mesh339.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk5a_material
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
                    cardbox1_material,
                    cardboxtop1_material,
                    cardboxtop2_material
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
                    cardbox4_material,
                    cardboxbot1_material,
                    cardboxtop2_material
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
                    cardbox1_material,
                    cardboxtop1_material,
                    cardboxtop2_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dsk5a_mesh347.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dsk5a_mesh347.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk5a_material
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
                    cardbox4_material,
                    cardboxbot1_material,
                    cardboxtop2_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/_58_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_58_mesh.mesh"
                castsShadows: false
                materials: [
                    cardbox4_material,
                    cardboxbot1_material,
                    cardboxtop2_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            position: Qt.vector3d(21.81, 12.64, 17.38)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-21.81, -12.64, -17.38)
                shape: ConvexHullShape { source: "meshes/_59_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-21.81, -12.64, -17.38)
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic028_material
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
                    fifties_dsk1_material,
                    pfab_trsh1a_material,
                    pfab_trsh1b_material,
                    pfab_trsh1c_material,
                    pfab_trsh1d_material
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
                    pfab_bks1b_material,
                    pfab_bks3a_material,
                    pfab_bks3b_material,
                    pfab_bks3c_material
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
                    pfab_bks1b_material,
                    pfab_bks2a_material,
                    pfab_bks2b_material,
                    pfab_bks2c_material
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
                    pfab_bks1b_material,
                    pfab_bks3a_material,
                    pfab_bks3b_material,
                    pfab_bks3c_material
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
                    pfab_bks1b_material,
                    pfab_bks2a_material,
                    pfab_bks2b_material,
                    pfab_bks2c_material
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
                    fiftsfile1_material,
                    fiftsfile2b_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/fiftsfile2b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fiftsfile2b_mesh.mesh"
                castsShadows: false
                materials: [
                    fiftsfile2b_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/fiftsfile2b_mesh395.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fiftsfile2b_mesh395.mesh"
                castsShadows: false
                materials: [
                    fiftsfile2b_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/fiftsfile2b_mesh397.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fiftsfile2b_mesh397.mesh"
                castsShadows: false
                materials: [
                    fiftsfile2b_material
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
                    fiftsfile1_material,
                    fiftsfile2b_material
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
                    fiftsfile1_material,
                    fiftsfile2b_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/fiftsfile2b_mesh403.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fiftsfile2b_mesh403.mesh"
                castsShadows: false
                materials: [
                    fiftsfile2b_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/fiftsfile2b_mesh405.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fiftsfile2b_mesh405.mesh"
                castsShadows: false
                materials: [
                    fiftsfile2b_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/fiftsfile2b_mesh407.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fiftsfile2b_mesh407.mesh"
                castsShadows: false
                materials: [
                    fiftsfile2b_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/fiftsfile2b_mesh409.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fiftsfile2b_mesh409.mesh"
                castsShadows: false
                materials: [
                    fiftsfile2b_material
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
                    fiftsfile1_material,
                    fiftsfile2b_material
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
                    fiftsfile1_material,
                    fiftsfile2b_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: MeshShape { source: "meshes/fiftsfile2b_mesh415.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fiftsfile2b_mesh415.mesh"
                castsShadows: false
                materials: [
                    fiftsfile2b_material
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
                    fiftsfile1_material,
                    fiftsfile2b_material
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
                    babtech_dr4c_material,
                    pfab_bks1a_material,
                    pfab_bks1b_material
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
                    pfab_bks1a_material,
                    pfab_bks1b_material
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
                    pfab_bks1a_material,
                    pfab_bks1b_material,
                    prefabbook3_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: MeshShape { source: "meshes/_82_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_82_mesh.mesh"
                castsShadows: false
                materials: [
                    pfab_bks1a_material,
                    pfab_bks1b_material,
                    prefabbook2_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/_83_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_83_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4c_material,
                    pfab_bks1a_material,
                    pfab_bks1b_material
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
                    babtech_dr4c_material,
                    pfab_bks1a_material,
                    pfab_bks1b_material,
                    prefabbook2_material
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
                    babtech_dr4c_material,
                    pfab_bks1a_material,
                    pfab_bks1b_material,
                    prefabbook3_material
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
                    babtech_dr4c_material,
                    pfab_bks1a_material,
                    pfab_bks1b_material,
                    prefabbook3_material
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
                    babtech_dr4c_material,
                    pfab_bks1a_material,
                    pfab_bks1b_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: MeshShape { source: "meshes/_88_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_88_mesh.mesh"
                castsShadows: false
                materials: [
                    pfab_bks1a_material,
                    pfab_bks1b_material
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
                    babtech_dr4c_material,
                    pfab_bks1a_material,
                    pfab_bks1b_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            position: Qt.vector3d(36.66, 1.4, -34.95)
            shape: MeshShape { source: "meshes/_90_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_90_mesh.mesh"
                castsShadows: false
                materials: [
                    flatbed_engine_material,
                    flatbed_hlite2_material,
                    flatbed_pod_material,
                    flatbed_tlite2_material,
                    flatbed_top_material,
                    generic012_material,
                    lab1_trim3_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: ConvexHullShape { source: "meshes/_91_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_91_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
    }

    // Animations:
}
