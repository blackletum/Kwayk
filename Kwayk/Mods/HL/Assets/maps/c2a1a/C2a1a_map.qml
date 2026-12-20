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
    property alias model_97: _97
    property alias model_98: _98
    property alias model_99: _99
    property alias model_100: _100
    property alias model_101: _101
    property alias model_102: _102
    property alias model_103: _103
    // Resources
    Texture {
        id: images_tnnl_flr6b_png_texture
        objectName: "images/tnnl_flr6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr6b.png"
    }
    Texture {
        id: images_sign77_png_texture
        objectName: "images/sign77.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign77.png"
    }
    Texture {
        id: images_sign78_png_texture
        objectName: "images/sign78.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign78.png"
    }
    Texture {
        id: images_silo2_c1c_png_texture
        objectName: "images/silo2_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1c.png"
    }
    Texture {
        id: images_silo2_wet4_png_texture
        objectName: "images/silo2_wet4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet4.png"
    }
    Texture {
        id: images_silo2_wetdr_png_texture
        objectName: "images/silo2_wetdr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wetdr.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_tnnl_brd1b_png_texture
        objectName: "images/tnnl_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1b.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_tnnl_flr5c_png_texture
        objectName: "images/tnnl_flr5c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr5c.png"
    }
    Texture {
        id: images_sign73_png_texture
        objectName: "images/sign73.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign73.png"
    }
    Texture {
        id: images_tnnl_gad3_png_texture
        objectName: "images/tnnl_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_gad3.png"
    }
    Texture {
        id: images_tnnl_gad4_png_texture
        objectName: "images/tnnl_gad4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_gad4.png"
    }
    Texture {
        id: images_tnnl_lgtbrd2_png_texture
        objectName: "images/tnnl_lgtbrd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_lgtbrd2.png"
    }
    Texture {
        id: images_tnnl_w12c2_png_texture
        objectName: "images/tnnl_w12c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c2.png"
    }
    Texture {
        id: images_tnnl_w12c2b_png_texture
        objectName: "images/tnnl_w12c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c2b.png"
    }
    Texture {
        id: images_tnnl_w12c3_png_texture
        objectName: "images/tnnl_w12c3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c3.png"
    }
    Texture {
        id: images_tnnl_w12c3b_png_texture
        objectName: "images/tnnl_w12c3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c3b.png"
    }
    Texture {
        id: images_tnnl_w12d4_png_texture
        objectName: "images/tnnl_w12d4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12d4.png"
    }
    Texture {
        id: images_tnnl_w14i_png_texture
        objectName: "images/tnnl_w14i.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w14i.png"
    }
    Texture {
        id: images_lab1_panel1e_png_texture
        objectName: "images/lab1_panel1e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1e.png"
    }
    Texture {
        id: images_generic121_png_texture
        objectName: "images/generic121.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic121.png"
    }
    Texture {
        id: images_generic64_png_texture
        objectName: "images/generic64.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic64.png"
    }
    Texture {
        id: images_generic80_png_texture
        objectName: "images/generic80.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic80.png"
    }
    Texture {
        id: images_generic86_png_texture
        objectName: "images/generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86.png"
    }
    Texture {
        id: images_generic94_png_texture
        objectName: "images/generic94.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic94.png"
    }
    Texture {
        id: images_generic_113a_png_texture
        objectName: "images/generic_113a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_113a.png"
    }
    Texture {
        id: images_generic_92_png_texture
        objectName: "images/generic_92.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_92.png"
    }
    Texture {
        id: images_lab1_brd3c_png_texture
        objectName: "images/lab1_brd3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3c.png"
    }
    Texture {
        id: images_lab1_brd3d_png_texture
        objectName: "images/lab1_brd3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3d.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images_tnnl_w1b_png_texture
        objectName: "images/tnnl_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w1b.png"
    }
    Texture {
        id: images_lab1_panel1f_png_texture
        objectName: "images/lab1_panel1f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1f.png"
    }
    Texture {
        id: images_lab1_paneli_png_texture
        objectName: "images/lab1_paneli.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_paneli.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_lab1_trim4_png_texture
        objectName: "images/lab1_trim4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim4.png"
    }
    Texture {
        id: images_metal_wall05c_png_texture
        objectName: "images/metal_wall05c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/metal_wall05c.png"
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
        id: images_sign41_png_texture
        objectName: "images/sign41.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign41.png"
    }
    Texture {
        id: images_sign55f_png_texture
        objectName: "images/sign55f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign55f.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_lab1_b4_png_texture
        objectName: "images/lab1_b4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_b4.png"
    }
    Texture {
        id: images_generic031b_png_texture
        objectName: "images/generic031b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031b.png"
    }
    Texture {
        id: images_lab1_gear2_png_texture
        objectName: "images/lab1_gear2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gear2.png"
    }
    Texture {
        id: images_lab1_gear3_png_texture
        objectName: "images/lab1_gear3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gear3.png"
    }
    Texture {
        id: images__rail1b_png_texture
        objectName: "images/_rail1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1b.png"
    }
    Texture {
        id: images__grate2a_png_texture
        objectName: "images/_grate2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2a.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images__0_lab_crt1_png_texture
        objectName: "images/+0~lab_crt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt1.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images_fifties_cmp3b2_png_texture
        objectName: "images/fifties_cmp3b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b2.png"
    }
    Texture {
        id: images_fifties_cmp2b2_png_texture
        objectName: "images/fifties_cmp2b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp2b2.png"
    }
    Texture {
        id: images__fence2_png_texture
        objectName: "images/_fence2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_fence2.png"
    }
    Texture {
        id: images_barrel3_png_texture
        objectName: "images/barrel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel3.png"
    }
    Texture {
        id: images_barreltop_png_texture
        objectName: "images/barreltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barreltop.png"
    }
    Texture {
        id: images_sign55d_png_texture
        objectName: "images/sign55d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign55d.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images_tnnl_w3_png_texture
        objectName: "images/tnnl_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w3.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images__trn_lt1b_png_texture
        objectName: "images/~trn_lt1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~trn_lt1b.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_generic028c_png_texture
        objectName: "images/generic028c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028c.png"
    }
    Texture {
        id: images_tnnl_plt1c_png_texture
        objectName: "images/tnnl_plt1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_plt1c.png"
    }
    Texture {
        id: images_water4b_png_texture
        objectName: "images/water4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water4b.png"
    }
    Texture {
        id: images__0button4_png_texture
        objectName: "images/+0button4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button4.png"
    }
    Texture {
        id: images_prefabbook1_png_texture
        objectName: "images/prefabbook1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/prefabbook1.png"
    }
    Texture {
        id: images_prefabbook3_png_texture
        objectName: "images/prefabbook3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/prefabbook3.png"
    }
    Texture {
        id: images__0sign42a_png_texture
        objectName: "images/+0sign42a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0sign42a.png"
    }
    Texture {
        id: images_bcrate02_png_texture
        objectName: "images/bcrate02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate02.png"
    }
    Texture {
        id: images_bcrate04_png_texture
        objectName: "images/bcrate04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate04.png"
    }
    Texture {
        id: images_bcrate07_png_texture
        objectName: "images/bcrate07.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate07.png"
    }
    Texture {
        id: images_bcrate08_png_texture
        objectName: "images/bcrate08.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate08.png"
    }
    Texture {
        id: images__asign42a_png_texture
        objectName: "images/+asign42a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+asign42a.png"
    }
    Texture {
        id: images_generic64b_png_texture
        objectName: "images/generic64b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic64b.png"
    }
    Texture {
        id: images_bcrate09a_png_texture
        objectName: "images/bcrate09a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09a.png"
    }
    Texture {
        id: images_bcrate09b_png_texture
        objectName: "images/bcrate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09b.png"
    }
    Texture {
        id: images_bcrate09c_png_texture
        objectName: "images/bcrate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09c.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_fifties_cmp4e_png_texture
        objectName: "images/fifties_cmp4e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp4e.png"
    }
    Texture {
        id: images__0silo2_p1_png_texture
        objectName: "images/-0silo2_p1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p1.png"
    }
    Texture {
        id: images_fifties_cmp4a_png_texture
        objectName: "images/fifties_cmp4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp4a.png"
    }
    Texture {
        id: images__0silo2_p2_png_texture
        objectName: "images/-0silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_fifties_cmp3a2_png_texture
        objectName: "images/fifties_cmp3a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3a2.png"
    }
    Texture {
        id: images__2tnnl_flr7_png_texture
        objectName: "images/-2tnnl_flr7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2tnnl_flr7.png"
    }
    Texture {
        id: images_duct_wall02_png_texture
        objectName: "images/duct_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall02.png"
    }
    Texture {
        id: images__0_tnnl_lgt2_png_texture
        objectName: "images/+0~tnnl_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt2.png"
    }
    Texture {
        id: images_duct_vnt2_png_texture
        objectName: "images/duct_vnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt2.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_duct_flr02_png_texture
        objectName: "images/duct_flr02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_flr02.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_drkmtlt_bord12_png_texture
        objectName: "images/drkmtlt_bord12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord12.png"
    }
    Texture {
        id: images_generic108a_png_texture
        objectName: "images/generic108a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic108a.png"
    }
    Texture {
        id: images_crete4_trd02_png_texture
        objectName: "images/crete4_trd02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_trd02.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_crete4_stp01_png_texture
        objectName: "images/crete4_stp01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_stp01.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images_c2a1_w1_png_texture
        objectName: "images/c2a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a1_w1.png"
    }
    Texture {
        id: images_crete3_flr05_png_texture
        objectName: "images/crete3_flr05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr05.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images_crete2_flr03c_png_texture
        objectName: "images/crete2_flr03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03c.png"
    }
    Texture {
        id: images_c2a1_w1a_png_texture
        objectName: "images/c2a1_w1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a1_w1a.png"
    }
    Texture {
        id: images_c2a1_w3_png_texture
        objectName: "images/c2a1_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a1_w3.png"
    }
    Texture {
        id: images__0_light1_png_texture
        objectName: "images/+0~light1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light1.png"
    }
    Texture {
        id: images_c2a1_w2_png_texture
        objectName: "images/c2a1_w2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a1_w2.png"
    }
    Texture {
        id: images_generic031_png_texture
        objectName: "images/generic031.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031.png"
    }
    Texture {
        id: images__abutton4_png_texture
        objectName: "images/+abutton4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton4.png"
    }
    Texture {
        id: images_generic015h_png_texture
        objectName: "images/generic015h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015h.png"
    }
    Texture {
        id: images__0genpipe1_png_texture
        objectName: "images/-0genpipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0genpipe1.png"
    }
    Texture {
        id: images_generic039_png_texture
        objectName: "images/generic039.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic039.png"
    }
    Texture {
        id: images__atnnl_gad2_png_texture
        objectName: "images/+atnnl_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+atnnl_gad2.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images_generic104b_png_texture
        objectName: "images/generic104b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104b.png"
    }
    Texture {
        id: images__a_fifts_lght3_png_texture
        objectName: "images/+a~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght3.png"
    }
    Texture {
        id: images_generic011_png_texture
        objectName: "images/generic011.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic011.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_generic038_png_texture
        objectName: "images/generic038.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic038.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__arecharge_png_texture
        objectName: "images/+arecharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+arecharge.png"
    }
    Texture {
        id: images__0tnnl_gad2_png_texture
        objectName: "images/+0tnnl_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0tnnl_gad2.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__0_fifts_lght3_png_texture
        objectName: "images/+0~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght3.png"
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
        id: images__0_lab1_cmp2_png_texture
        objectName: "images/+0~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_cmp2.png"
    }
    Texture {
        id: images__a_lab1_cmp2_png_texture
        objectName: "images/+a~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~lab1_cmp2.png"
    }
    Texture {
        id: images__a_light1_png_texture
        objectName: "images/+a~light1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light1.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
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
        id: model3_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model4_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    WaterMaterial {
        id: model6_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model19_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    WaterMaterial {
        id: model33_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    WaterMaterial {
        id: model34_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    WaterMaterial {
        id: model35_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model36__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model38__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model39__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    WaterMaterial {
        id: model43_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model45__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model82__fence2_material
        objectName: "_fence2"
        frameMaps: [{ colorMap: images__fence2_png_texture }]
    }
    BrushMaterial {
        id: model84__fence2_material
        objectName: "_fence2"
        frameMaps: [{ colorMap: images__fence2_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: generic031b_material
        objectName: "generic031b"
        frameMaps: [{ colorMap: images_generic031b_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: lab1_gear2_material
        objectName: "lab1_gear2"
        frameMaps: [{ colorMap: images_lab1_gear2_png_texture }]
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
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: _0_light3a_material
        objectName: "+0~light3a"
        frameMaps: [{ colorMap: images__0_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light3a_png_texture }]
    }
    BrushMaterial {
        id: _atnnl_gad2_material
        objectName: "+atnnl_gad2"
        frameMaps: [{ colorMap: images__atnnl_gad2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0tnnl_gad2_png_texture }]
    }
    BrushMaterial {
        id: _2_lab1_cmp2_material
        objectName: "+2~lab1_cmp2"
        frameMaps: [{ colorMap: images__0_lab1_cmp2_png_texture }]
        frameCount: 3
        alternateFrameMaps: [{ colorMap: images__a_lab1_cmp2_png_texture }]
        frameDuration: 100
    }
    BrushMaterial {
        id: lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: _abutton4_material
        objectName: "+abutton4"
        frameMaps: [{ colorMap: images__abutton4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0button4_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt2_material
        objectName: "+0~tnnl_lgt2"
        frameMaps: [{ colorMap: images__0_tnnl_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt2_png_texture }]
    }
    BrushMaterial {
        id: lab1_gear3_material
        objectName: "lab1_gear3"
        frameMaps: [{ colorMap: images_lab1_gear3_png_texture }]
    }
    BrushMaterial {
        id: _alab1_w6_material
        objectName: "+alab1_w6"
        frameMaps: [{ colorMap: images__alab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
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
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: sign55d_material
        objectName: "sign55d"
        frameMaps: [{ colorMap: images_sign55d_png_texture }]
    }
    BrushMaterial {
        id: _0sign42a_material
        objectName: "+0sign42a"
        frameMaps: [{ colorMap: images__0sign42a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__asign42a_png_texture }]
    }
    BrushMaterial {
        id: generic121_material
        objectName: "generic121"
        frameMaps: [{ colorMap: images_generic121_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b2_material
        objectName: "fifties_cmp3b2"
        frameMaps: [{ colorMap: images_fifties_cmp3b2_png_texture }]
    }
    BrushMaterial {
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: _0_light1_material
        objectName: "+0~light1"
        frameMaps: [{ colorMap: images__0_light1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light1_png_texture }]
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp2b2_material
        objectName: "fifties_cmp2b2"
        frameMaps: [{ colorMap: images_fifties_cmp2b2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: sign73_material
        objectName: "sign73"
        frameMaps: [{ colorMap: images_sign73_png_texture }]
    }
    BrushMaterial {
        id: sign77_material
        objectName: "sign77"
        frameMaps: [{ colorMap: images_sign77_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3a2_material
        objectName: "fifties_cmp3a2"
        frameMaps: [{ colorMap: images_fifties_cmp3a2_png_texture }]
    }
    BrushMaterial {
        id: sign78_material
        objectName: "sign78"
        frameMaps: [{ colorMap: images_sign78_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: duct_wall02_material
        objectName: "duct_wall02"
        frameMaps: [{ colorMap: images_duct_wall02_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet4_material
        objectName: "silo2_wet4"
        frameMaps: [{ colorMap: images_silo2_wet4_png_texture }]
    }
    BrushMaterial {
        id: silo2_wetdr_material
        objectName: "silo2_wetdr"
        frameMaps: [{ colorMap: images_silo2_wetdr_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt2_material
        objectName: "duct_vnt2"
        frameMaps: [{ colorMap: images_duct_vnt2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1_material
        objectName: "tnnl_brd1"
        frameMaps: [{ colorMap: images_tnnl_brd1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1b_material
        objectName: "tnnl_brd1b"
        frameMaps: [{ colorMap: images_tnnl_brd1b_png_texture }]
    }
    BrushMaterial {
        id: duct_flr02_material
        objectName: "duct_flr02"
        frameMaps: [{ colorMap: images_duct_flr02_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: sign55f_material
        objectName: "sign55f"
        frameMaps: [{ colorMap: images_sign55f_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord12_material
        objectName: "drkmtlt_bord12"
        frameMaps: [{ colorMap: images_drkmtlt_bord12_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr5c_material
        objectName: "tnnl_flr5c"
        frameMaps: [{ colorMap: images_tnnl_flr5c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr6b_material
        objectName: "tnnl_flr6b"
        frameMaps: [{ colorMap: images_tnnl_flr6b_png_texture }]
    }
    BrushMaterial {
        id: crete4_trd02_material
        objectName: "crete4_trd02"
        frameMaps: [{ colorMap: images_crete4_trd02_png_texture }]
    }
    BrushMaterial {
        id: tnnl_gad3_material
        objectName: "tnnl_gad3"
        frameMaps: [{ colorMap: images_tnnl_gad3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_gad4_material
        objectName: "tnnl_gad4"
        frameMaps: [{ colorMap: images_tnnl_gad4_png_texture }]
    }
    BrushMaterial {
        id: crete4_stp01_material
        objectName: "crete4_stp01"
        frameMaps: [{ colorMap: images_crete4_stp01_png_texture }]
    }
    BrushMaterial {
        id: tnnl_lgtbrd2_material
        objectName: "tnnl_lgtbrd2"
        frameMaps: [{ colorMap: images_tnnl_lgtbrd2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c2_material
        objectName: "tnnl_w12c2"
        frameMaps: [{ colorMap: images_tnnl_w12c2_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr05_material
        objectName: "crete3_flr05"
        frameMaps: [{ colorMap: images_crete3_flr05_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c2b_material
        objectName: "tnnl_w12c2b"
        frameMaps: [{ colorMap: images_tnnl_w12c2b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c3_material
        objectName: "tnnl_w12c3"
        frameMaps: [{ colorMap: images_tnnl_w12c3_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: generic031_material
        objectName: "generic031"
        frameMaps: [{ colorMap: images_generic031_png_texture }]
    }
    BrushMaterial {
        id: generic64_material
        objectName: "generic64"
        frameMaps: [{ colorMap: images_generic64_png_texture }]
    }
    BrushMaterial {
        id: generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: generic80_material
        objectName: "generic80"
        frameMaps: [{ colorMap: images_generic80_png_texture }]
    }
    BrushMaterial {
        id: generic86_material
        objectName: "generic86"
        frameMaps: [{ colorMap: images_generic86_png_texture }]
    }
    BrushMaterial {
        id: generic104b_material
        objectName: "generic104b"
        frameMaps: [{ colorMap: images_generic104b_png_texture }]
    }
    BrushMaterial {
        id: generic94_material
        objectName: "generic94"
        frameMaps: [{ colorMap: images_generic94_png_texture }]
    }
    BrushMaterial {
        id: generic_113a_material
        objectName: "generic_113a"
        frameMaps: [{ colorMap: images_generic_113a_png_texture }]
    }
    BrushMaterial {
        id: generic039_material
        objectName: "generic039"
        frameMaps: [{ colorMap: images_generic039_png_texture }]
    }
    BrushMaterial {
        id: generic_92_material
        objectName: "generic_92"
        frameMaps: [{ colorMap: images_generic_92_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3c_material
        objectName: "lab1_brd3c"
        frameMaps: [{ colorMap: images_lab1_brd3c_png_texture }]
    }
    BrushMaterial {
        id: generic038_material
        objectName: "generic038"
        frameMaps: [{ colorMap: images_generic038_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3d_material
        objectName: "lab1_brd3d"
        frameMaps: [{ colorMap: images_lab1_brd3d_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c3b_material
        objectName: "tnnl_w12c3b"
        frameMaps: [{ colorMap: images_tnnl_w12c3b_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1e_material
        objectName: "lab1_panel1e"
        frameMaps: [{ colorMap: images_lab1_panel1e_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1f_material
        objectName: "lab1_panel1f"
        frameMaps: [{ colorMap: images_lab1_panel1f_png_texture }]
    }
    BrushMaterial {
        id: generic015h_material
        objectName: "generic015h"
        frameMaps: [{ colorMap: images_generic015h_png_texture }]
    }
    BrushMaterial {
        id: lab1_paneli_material
        objectName: "lab1_paneli"
        frameMaps: [{ colorMap: images_lab1_paneli_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim4_material
        objectName: "lab1_trim4"
        frameMaps: [{ colorMap: images_lab1_trim4_png_texture }]
    }
    BrushMaterial {
        id: metal_wall05c_material
        objectName: "metal_wall05c"
        frameMaps: [{ colorMap: images_metal_wall05c_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp4e_material
        objectName: "fifties_cmp4e"
        frameMaps: [{ colorMap: images_fifties_cmp4e_png_texture }]
    }
    BrushMaterial {
        id: out_snbag_material
        objectName: "out_snbag"
        frameMaps: [{ colorMap: images_out_snbag_png_texture }]
    }
    BrushMaterial {
        id: out_snbagc_material
        objectName: "out_snbagc"
        frameMaps: [{ colorMap: images_out_snbagc_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp4a_material
        objectName: "fifties_cmp4a"
        frameMaps: [{ colorMap: images_fifties_cmp4a_png_texture }]
    }
    BrushMaterial {
        id: sign41_material
        objectName: "sign41"
        frameMaps: [{ colorMap: images_sign41_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p1_material
        objectName: "-0silo2_p1"
        frameMaps: [{ colorMap: images__0silo2_p1_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: bcrate02_material
        objectName: "bcrate02"
        frameMaps: [{ colorMap: images_bcrate02_png_texture }]
    }
    BrushMaterial {
        id: _2tnnl_flr7_material
        objectName: "-2tnnl_flr7"
        frameMaps: [{ colorMap: images__2tnnl_flr7_png_texture }]
    }
    BrushMaterial {
        id: bcrate04_material
        objectName: "bcrate04"
        frameMaps: [{ colorMap: images_bcrate04_png_texture }]
    }
    BrushMaterial {
        id: bcrate07_material
        objectName: "bcrate07"
        frameMaps: [{ colorMap: images_bcrate07_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2_material
        objectName: "-0silo2_p2"
        frameMaps: [{ colorMap: images__0silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: bcrate08_material
        objectName: "bcrate08"
        frameMaps: [{ colorMap: images_bcrate08_png_texture }]
    }
    BrushMaterial {
        id: _asign42a_material
        objectName: "+asign42a"
        frameMaps: [{ colorMap: images__asign42a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0sign42a_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: generic64b_material
        objectName: "generic64b"
        frameMaps: [{ colorMap: images_generic64b_png_texture }]
    }
    BrushMaterial {
        id: bcrate09a_material
        objectName: "bcrate09a"
        frameMaps: [{ colorMap: images_bcrate09a_png_texture }]
    }
    BrushMaterial {
        id: _0genpipe1_material
        objectName: "-0genpipe1"
        frameMaps: [{ colorMap: images__0genpipe1_png_texture }]
    }
    BrushMaterial {
        id: bcrate09b_material
        objectName: "bcrate09b"
        frameMaps: [{ colorMap: images_bcrate09b_png_texture }]
    }
    BrushMaterial {
        id: bcrate09c_material
        objectName: "bcrate09c"
        frameMaps: [{ colorMap: images_bcrate09c_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght3_material
        objectName: "+a~fifts_lght3"
        frameMaps: [{ colorMap: images__a_fifts_lght3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght3_png_texture }]
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12d4_material
        objectName: "tnnl_w12d4"
        frameMaps: [{ colorMap: images_tnnl_w12d4_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w14i_material
        objectName: "tnnl_w14i"
        frameMaps: [{ colorMap: images_tnnl_w14i_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w1b_material
        objectName: "tnnl_w1b"
        frameMaps: [{ colorMap: images_tnnl_w1b_png_texture }]
    }
    BrushMaterial {
        id: c2a1_w3_material
        objectName: "c2a1_w3"
        frameMaps: [{ colorMap: images_c2a1_w3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w3_material
        objectName: "tnnl_w3"
        frameMaps: [{ colorMap: images_tnnl_w3_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: c2a1_w2_material
        objectName: "c2a1_w2"
        frameMaps: [{ colorMap: images_c2a1_w2_png_texture }]
    }
    BrushMaterial {
        id: _trn_lt1b_material
        objectName: "~trn_lt1b"
        frameMaps: [{ colorMap: images__trn_lt1b_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: c2a1_w1a_material
        objectName: "c2a1_w1a"
        frameMaps: [{ colorMap: images_c2a1_w1a_png_texture }]
    }
    BrushMaterial {
        id: generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_plt1c_material
        objectName: "tnnl_plt1c"
        frameMaps: [{ colorMap: images_tnnl_plt1c_png_texture }]
    }
    BrushMaterial {
        id: c2a1_w1_material
        objectName: "c2a1_w1"
        frameMaps: [{ colorMap: images_c2a1_w1_png_texture }]
    }
    BrushMaterial {
        id: _0button4_material
        objectName: "+0button4"
        frameMaps: [{ colorMap: images__0button4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton4_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: prefabbook1_material
        objectName: "prefabbook1"
        frameMaps: [{ colorMap: images_prefabbook1_png_texture }]
    }
    BrushMaterial {
        id: prefabbook3_material
        objectName: "prefabbook3"
        frameMaps: [{ colorMap: images_prefabbook3_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a1a_root
        objectName: "c2a1a_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a1a_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a1a
                castsShadows: false
                objectName: "c2a1a"
                source: "meshes/c2a1a_mesh.mesh"
                materials: [
                    _0sign42a_material,
                    _0_fifties_lgt2_material,
                    _0_generic86_material,
                    _0_generic86r_material,
                    _0_light1_material,
                    _0_light3a_material,
                    _0_light6a_material,
                    _0_tnnl_lgt2_material,
                    _abutton4_material,
                    _alab1_w6_material,
                    _atnnl_gad2_material,
                    _a_fifts_lght3_material,
                    _0genpipe1_material,
                    _0silo2_p1_material,
                    _0silo2_p2_material,
                    _2tnnl_flr7_material,
                    babtech_ceil01_material,
                    basetrim02_material,
                    c2a1_w1_material,
                    c2a1_w1a_material,
                    c2a1_w2_material,
                    c2a1_w3_material,
                    crete2_flr03c_material,
                    crete3_flr04_material,
                    crete3_flr05_material,
                    crete4_stp01_material,
                    crete4_trd02_material,
                    drkmtlt_bord12_material,
                    duct_flr02_material,
                    duct_vnt2_material,
                    duct_wall02_material,
                    fifties_cmp3a2_material,
                    fifties_cmp3b_material,
                    fifties_cmp4a_material,
                    fifties_cmp4e_material,
                    generic011_material,
                    generic015h_material,
                    generic031_material,
                    generic038_material,
                    generic039_material,
                    generic104b_material,
                    generic108a_material,
                    generic121_material,
                    generic64_material,
                    generic80_material,
                    generic86_material,
                    generic94_material,
                    generic_113a_material,
                    generic_92_material,
                    lab1_brd3c_material,
                    lab1_brd3d_material,
                    lab1_panel1d_material,
                    lab1_panel1e_material,
                    lab1_panel1f_material,
                    lab1_paneli_material,
                    lab1_trim3_material,
                    lab1_trim4_material,
                    metal_wall05c_material,
                    out_snbag_material,
                    out_snbagc_material,
                    sign41_material,
                    sign55f_material,
                    sign73_material,
                    sign77_material,
                    sign78_material,
                    silo2_c1c_material,
                    silo2_wet4_material,
                    silo2_wetdr_material,
                    tnnl_brd1_material,
                    tnnl_brd1b_material,
                    tnnl_flr1a_material,
                    tnnl_flr4_material,
                    tnnl_flr5c_material,
                    tnnl_flr6b_material,
                    tnnl_gad3_material,
                    tnnl_gad4_material,
                    tnnl_lgtbrd2_material,
                    tnnl_w12c2_material,
                    tnnl_w12c2b_material,
                    tnnl_w12c3_material,
                    tnnl_w12c3b_material,
                    tnnl_w12d4_material,
                    tnnl_w14i_material,
                    tnnl_w1b_material,
                    tnnl_w3_material,
                    _light3c_material,
                    _trn_lt1b_material,
                    black_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(-21.44, -3.56, -8)
            shape: MeshShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    generic011_material,
                    silo2_c1c_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            position: Qt.vector3d(-21.44, -3.56, -0.96)
            shape: MeshShape { source: "meshes/_2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_2_mesh.mesh"
                castsShadows: false
                materials: [
                    generic011_material,
                    silo2_c1c_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh.mesh"
                castsShadows: false
                materials: [
                    model3_generic028c_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh189.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh189.mesh"
                castsShadows: false
                materials: [
                    model4_generic028c_material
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
                    generic028c_material,
                    tnnl_plt1c_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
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
                    model6_water4b_material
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
                    _0button4_material,
                    babtech_ceil01_material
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
                    prefabbook1_material,
                    prefabbook3_material,
                    red_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/_9_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_9_mesh.mesh"
                castsShadows: false
                materials: [
                    _0button4_material,
                    babtech_ceil01_material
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
                    prefabbook1_material,
                    prefabbook3_material,
                    red_material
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
                    bcrate02_material,
                    bcrate04_material,
                    bcrate07_material,
                    bcrate08_material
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
                    bcrate07_material,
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
                    _asign42a_material,
                    tnnl_w12c2b_material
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
                    bcrate04_material,
                    bcrate07_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_15_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_15_mesh.mesh"
                castsShadows: false
                materials: [
                    generic64b_material,
                    sign41_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material,
                    crate09_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            position: Qt.vector3d(-15.61, -2.52, -4.46)
            shape: MeshShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    generic108a_material,
                    silo2_wet4_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh251.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh251.mesh"
                castsShadows: false
                materials: [
                    model19_generic028c_material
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
                    aaatrigger_material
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
                    drkmtlt_bord12_material,
                    lab1_b4_material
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
                    drkmtlt_bord12_material,
                    lab1_b4_material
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
                    babtech_ceil01_material,
                    generic031b_material,
                    generic_113a_material,
                    lab1_b4_material,
                    silo2_c1c_material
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
                    babtech_ceil01_material,
                    generic031b_material,
                    generic_113a_material,
                    lab1_b4_material,
                    silo2_c1c_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(-20.53, -4.24, -5.36)
            shape: MeshShape { source: "meshes/_25_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear2_material,
                    lab1_gear3_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            position: Qt.vector3d(-20.53, -4.33, -5.16)
            shape: MeshShape { source: "meshes/_26_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_26_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gear2_material,
                    lab1_gear3_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3b_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3b_mesh279.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3b_mesh279.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: ConvexHullShape { source: "meshes/_29_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate07_material,
                    bcrate08_material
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
                    bcrate04_material,
                    bcrate07_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3b_mesh285.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3b_mesh285.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: ConvexHullShape { source: "meshes/_32_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate07_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: ConvexHullShape { source: "meshes/water4b_mesh289.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water4b_mesh289.mesh"
                castsShadows: false
                materials: [
                    model33_water4b_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: ConvexHullShape { source: "meshes/water4b_mesh291.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water4b_mesh291.mesh"
                castsShadows: false
                materials: [
                    model34_water4b_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: ConvexHullShape { source: "meshes/water4b_mesh293.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water4b_mesh293.mesh"
                castsShadows: false
                materials: [
                    model35_water4b_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh.mesh"
                castsShadows: false
                materials: [
                    model36__rail1b_material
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
            shape: MeshShape { source: "meshes/_grate2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh.mesh"
                castsShadows: false
                materials: [
                    model38__grate2a_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh305.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh305.mesh"
                castsShadows: false
                materials: [
                    model39__grate2a_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: ConvexHullShape { source: "meshes/_40_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_40_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: ConvexHullShape { source: "meshes/_41_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_41_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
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
            id: _43
            objectName: "_43"
            userData: world
            shape: ConvexHullShape { source: "meshes/water4b_mesh313.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water4b_mesh313.mesh"
                castsShadows: false
                materials: [
                    model43_water4b_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    _ladder1_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh319.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh319.mesh"
                castsShadows: false
                materials: [
                    model45__ladder1_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: ConvexHullShape { source: "meshes/_46_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_46_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    _0medkit_material,
                    medkitedge1_material,
                    black_material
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
                    _0medkit_material,
                    medkitedge1_material,
                    black_material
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
                    _0_lab_crt1_material,
                    crate09b_material,
                    generic108a_material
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
                    _2_lab1_cmp2_material,
                    crate09b_material,
                    generic108a_material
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
                    _2_lab1_cmp2_material,
                    crate09b_material,
                    generic108a_material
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
                    _0_lab_crt1_material,
                    crate09b_material,
                    generic108a_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: ConvexHullShape { source: "meshes/_57_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_57_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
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
                    _0recharge_material,
                    rechargeedge1_material,
                    black_material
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
                    bcrate08_material,
                    crate09_material,
                    crate09b_material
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
                    fifties_cmp3b_material,
                    fifties_cmp3b2_material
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
                    fifties_cmp2b2_material,
                    fifties_cmp3b_material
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
                    fifties_cmp3b_material,
                    fifties_cmp3b2_material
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
                    crete2_flr03c_material,
                    duct_vnt2_material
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
                    crete4_stp01_material,
                    duct_vnt2_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/_68_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_68_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    fifties_cmp3b2_material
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
                    fifties_cmp3b_material,
                    fifties_cmp3b2_material,
                    fifties_cmp4a_material,
                    tnnl_w12c2_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/metal_wall05c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/metal_wall05c_mesh.mesh"
                castsShadows: false
                materials: [
                    metal_wall05c_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: ConvexHullShape { source: "meshes/_77_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_77_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    _0silo2_p2_material,
                    metal_wall05c_material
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
                    _0silo2_p2_material,
                    metal_wall05c_material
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
                    _0silo2_p2_material,
                    metal_wall05c_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            shape: ConvexHullShape { source: "meshes/_81_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
            shape: MeshShape { source: "meshes/_fence2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_fence2_mesh.mesh"
                castsShadows: false
                materials: [
                    model82__fence2_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            position: Qt.vector3d(-19.28, -2.8, -2.88)
            shape: MeshShape { source: "meshes/crete3_flr04_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete3_flr04_mesh.mesh"
                castsShadows: false
                materials: [
                    crete3_flr04_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/_fence2_mesh417.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_fence2_mesh417.mesh"
                castsShadows: false
                materials: [
                    model84__fence2_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            position: Qt.vector3d(-19.28, -2.8, -6.08)
            shape: MeshShape { source: "meshes/crete3_flr04_mesh419.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete3_flr04_mesh419.mesh"
                castsShadows: false
                materials: [
                    crete3_flr04_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            position: Qt.vector3d(-22.08, 0.48, 6.8)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(22.08, -0.48, -6.8)
                shape: ConvexHullShape { source: "meshes/_86_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(22.08, -0.48, -6.8)
                source: "meshes/_86_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            position: Qt.vector3d(-21.6, 0.48, 6.8)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(21.6, -0.48, -6.8)
                shape: ConvexHullShape { source: "meshes/_87_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(21.6, -0.48, -6.8)
                source: "meshes/_87_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            position: Qt.vector3d(-20.72, 0.48, 5.84)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(20.72, -0.48, -5.84)
                shape: ConvexHullShape { source: "meshes/_88_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(20.72, -0.48, -5.84)
                source: "meshes/_88_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            position: Qt.vector3d(-20.72, 0.48, 5.36)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(20.72, -0.48, -5.36)
                shape: ConvexHullShape { source: "meshes/_89_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(20.72, -0.48, -5.36)
                source: "meshes/_89_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: ConvexHullShape { source: "meshes/_90_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_90_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: MeshShape { source: "meshes/generic015h_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic015h_mesh.mesh"
                castsShadows: false
                materials: [
                    generic015h_material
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
                    crate09_material,
                    crate09b_material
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
                    crate09_material,
                    crate09b_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            shape: MeshShape { source: "meshes/_95_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_95_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            shape: MeshShape { source: "meshes/_96_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_96_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate09a_material,
                    bcrate09b_material
                ]
            }
        }
        Body {
            id: _97
            objectName: "_97"
            userData: world
            shape: ConvexHullShape { source: "meshes/_97_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_97_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _98
            objectName: "_98"
            userData: world
            shape: MeshShape { source: "meshes/_98_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_98_mesh.mesh"
                castsShadows: false
                materials: [
                    generic64b_material,
                    sign41_material
                ]
            }
        }
        Body {
            id: _99
            objectName: "_99"
            userData: world
            shape: MeshShape { source: "meshes/_99_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_99_mesh.mesh"
                castsShadows: false
                materials: [
                    generic64b_material,
                    sign55d_material
                ]
            }
        }
        Body {
            id: _100
            objectName: "_100"
            userData: world
            shape: MeshShape { source: "meshes/_100_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_100_mesh.mesh"
                castsShadows: false
                materials: [
                    generic64b_material,
                    sign55d_material
                ]
            }
        }
        Body {
            id: _101
            objectName: "_101"
            userData: world
            shape: MeshShape { source: "meshes/_101_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_101_mesh.mesh"
                castsShadows: false
                materials: [
                    _asign42a_material,
                    tnnl_w12c2b_material
                ]
            }
        }
        Body {
            id: _102
            objectName: "_102"
            userData: world
            shape: MeshShape { source: "meshes/_102_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_102_mesh.mesh"
                castsShadows: false
                materials: [
                    _0button4_material,
                    _0silo2_p2_material,
                    tnnl_flr4_material,
                    tnnl_w12c2_material
                ]
            }
        }
        Body {
            id: _103
            objectName: "_103"
            userData: world
            shape: ConvexHullShape { source: "meshes/_103_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_103_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
    }

    // Animations:
}
