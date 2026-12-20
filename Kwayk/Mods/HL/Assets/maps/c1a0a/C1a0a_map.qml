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
        id: images_tnnl_flr12a_png_texture
        objectName: "images/tnnl_flr12a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr12a.png"
    }
    Texture {
        id: images_c1a0_wx_png_texture
        objectName: "images/c1a0_wx.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_wx.png"
    }
    Texture {
        id: images__0c2a4e_w1_png_texture
        objectName: "images/-0c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4e_w1.png"
    }
    Texture {
        id: images_c1a0_labw5_png_texture
        objectName: "images/c1a0_labw5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw5.png"
    }
    Texture {
        id: images_c1a0_flipsign7_png_texture
        objectName: "images/c1a0_flipsign7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_flipsign7.png"
    }
    Texture {
        id: images_c1a0_labglu_png_texture
        objectName: "images/c1a0_labglu.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labglu.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images_c1a0_flipsign8_png_texture
        objectName: "images/c1a0_flipsign8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_flipsign8.png"
    }
    Texture {
        id: images__0_drkmtls1_png_texture
        objectName: "images/+0~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls1.png"
    }
    Texture {
        id: images_sign73b_png_texture
        objectName: "images/sign73b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign73b.png"
    }
    Texture {
        id: images_c1a1a_sign1_png_texture
        objectName: "images/c1a1a_sign1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_sign1.png"
    }
    Texture {
        id: images_lab5_c2c_png_texture
        objectName: "images/lab5_c2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2c.png"
    }
    Texture {
        id: images_c1a1w1c_png_texture
        objectName: "images/c1a1w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1c.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_c1a0_flipsign4_png_texture
        objectName: "images/c1a0_flipsign4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_flipsign4.png"
    }
    Texture {
        id: images_c1a0_w1d4_png_texture
        objectName: "images/c1a0_w1d4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_w1d4.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images_c1a0_flipsign2_png_texture
        objectName: "images/c1a0_flipsign2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_flipsign2.png"
    }
    Texture {
        id: images__trn_lt1_png_texture
        objectName: "images/~trn_lt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~trn_lt1.png"
    }
    Texture {
        id: images_c1a1_laser_png_texture
        objectName: "images/c1a1_laser.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_laser.png"
    }
    Texture {
        id: images_c1a1w1l_png_texture
        objectName: "images/c1a1w1l.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1l.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_c1a1w1n_png_texture
        objectName: "images/c1a1w1n.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1n.png"
    }
    Texture {
        id: images_sign16_png_texture
        objectName: "images/sign16.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign16.png"
    }
    Texture {
        id: images_c1a0_flipsign1_png_texture
        objectName: "images/c1a0_flipsign1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_flipsign1.png"
    }
    Texture {
        id: images_fifties_cmp5_png_texture
        objectName: "images/fifties_cmp5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp5.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_c1a0_flipsign5_png_texture
        objectName: "images/c1a0_flipsign5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_flipsign5.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images__fence2_png_texture
        objectName: "images/_fence2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_fence2.png"
    }
    Texture {
        id: images_sign9_png_texture
        objectName: "images/sign9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign9.png"
    }
    Texture {
        id: images__0button1_png_texture
        objectName: "images/+0button1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button1.png"
    }
    Texture {
        id: images__aelev_up_png_texture
        objectName: "images/+aelev_up.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+aelev_up.png"
    }
    Texture {
        id: images_duct_wall02_png_texture
        objectName: "images/duct_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall02.png"
    }
    Texture {
        id: images_c2a4c2_png_texture
        objectName: "images/c2a4c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4c2.png"
    }
    Texture {
        id: images_c1a1dr4_png_texture
        objectName: "images/c1a1dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1dr4.png"
    }
    Texture {
        id: images_drkmtlt_bord13_png_texture
        objectName: "images/drkmtlt_bord13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord13.png"
    }
    Texture {
        id: images__aelev_down_png_texture
        objectName: "images/+aelev_down.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+aelev_down.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    Texture {
        id: images_c2a4_brd2a_png_texture
        objectName: "images/c2a4_brd2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd2a.png"
    }
    Texture {
        id: images_glassblue1_png_texture
        objectName: "images/glassblue1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glassblue1.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images_drkmtlt_ceil01b_png_texture
        objectName: "images/drkmtlt_ceil01b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_ceil01b.png"
    }
    Texture {
        id: images_c1a1_w1_png_texture
        objectName: "images/c1a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1.png"
    }
    Texture {
        id: images_fifties_cmp3c_png_texture
        objectName: "images/fifties_cmp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3c.png"
    }
    Texture {
        id: images_generic015v_png_texture
        objectName: "images/generic015v.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_c1a0_labw7b_png_texture
        objectName: "images/c1a0_labw7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw7b.png"
    }
    Texture {
        id: images_c1a0_c1_png_texture
        objectName: "images/c1a0_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_c1.png"
    }
    Texture {
        id: images_c2a4_w1a_png_texture
        objectName: "images/c2a4_w1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_w1a.png"
    }
    Texture {
        id: images_sign49_03_png_texture
        objectName: "images/sign49_03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign49_03.png"
    }
    Texture {
        id: images_lab5_c2b_png_texture
        objectName: "images/lab5_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2b.png"
    }
    Texture {
        id: images_c1a0_labflre_png_texture
        objectName: "images/c1a0_labflre.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflre.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images_c1a1a_w3a_png_texture
        objectName: "images/c1a1a_w3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w3a.png"
    }
    Texture {
        id: images__0_generic85_png_texture
        objectName: "images/+0~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic85.png"
    }
    Texture {
        id: images_generic_114_png_texture
        objectName: "images/generic_114.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_114.png"
    }
    Texture {
        id: images_c1a1_tnk1_png_texture
        objectName: "images/c1a1_tnk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_tnk1.png"
    }
    Texture {
        id: images_generic031b_png_texture
        objectName: "images/generic031b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031b.png"
    }
    Texture {
        id: images_sign50_png_texture
        objectName: "images/sign50.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign50.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images_c1a1w1k_png_texture
        objectName: "images/c1a1w1k.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1k.png"
    }
    Texture {
        id: images_duct_vnt_png_texture
        objectName: "images/duct_vnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_lab1_flr10_png_texture
        objectName: "images/lab1_flr10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_flr10.png"
    }
    Texture {
        id: images_c1a1_flr2a_png_texture
        objectName: "images/c1a1_flr2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr2a.png"
    }
    Texture {
        id: images_c1a1a_w3_png_texture
        objectName: "images/c1a1a_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w3.png"
    }
    Texture {
        id: images_c1a1_w1b_png_texture
        objectName: "images/c1a1_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1b.png"
    }
    Texture {
        id: images_c1a1w1d_png_texture
        objectName: "images/c1a1w1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1d.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images_c1a1w1m_png_texture
        objectName: "images/c1a1w1m.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1m.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images_c1a1w1j_png_texture
        objectName: "images/c1a1w1j.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1j.png"
    }
    Texture {
        id: images_c1a1_gad4_png_texture
        objectName: "images/c1a1_gad4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad4.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images_c1a1_gad4a_png_texture
        objectName: "images/c1a1_gad4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad4a.png"
    }
    Texture {
        id: images_c1a1_gad3_png_texture
        objectName: "images/c1a1_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad3.png"
    }
    Texture {
        id: images_c1a0_flipsign3_png_texture
        objectName: "images/c1a0_flipsign3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_flipsign3.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images_babtech_bordl9_png_texture
        objectName: "images/babtech_bordl9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_bordl9.png"
    }
    Texture {
        id: images_c1a0_flipsign6_png_texture
        objectName: "images/c1a0_flipsign6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_flipsign6.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images__a_generic85_png_texture
        objectName: "images/+a~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic85.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images__a_drkmtls1_png_texture
        objectName: "images/+a~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~drkmtls1.png"
    }
    Texture {
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__0elev_down_png_texture
        objectName: "images/+0elev_down.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0elev_down.png"
    }
    Texture {
        id: images__0elev_up_png_texture
        objectName: "images/+0elev_up.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0elev_up.png"
    }
    Texture {
        id: images__abutton1_png_texture
        objectName: "images/+abutton1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton1.png"
    }
    BrushMaterial {
        id: model3_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model4_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model7_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model7_c2a4_brd2a_material
        objectName: "c2a4_brd2a"
        frameMaps: [{ colorMap: images_c2a4_brd2a_png_texture }]
    }
    BrushMaterial {
        id: model8_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model8_c2a4_brd2a_material
        objectName: "c2a4_brd2a"
        frameMaps: [{ colorMap: images_c2a4_brd2a_png_texture }]
    }
    BrushMaterial {
        id: model18_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model21_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model36_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model37_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model42_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model45_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model46_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model49_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model51__fence2_material
        alphaBlend: true
        objectName: "_fence2"
        frameMaps: [{ colorMap: images__fence2_png_texture }]
    }
    BrushMaterial {
        id: model52_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model55_c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: model55__aelev_down_material
        objectName: "+aelev_down"
        frameMaps: [{ colorMap: images__aelev_down_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_down_png_texture }]
    }
    BrushMaterial {
        id: model56__fence2_material
        alphaBlend: true
        objectName: "_fence2"
        frameMaps: [{ colorMap: images__fence2_png_texture }]
    }
    BrushMaterial {
        id: model57_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model61_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model62_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model82__ladder1_material
        alphaBlend: true
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model85__ladder1_material
        alphaBlend: true
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: sign9_material
        objectName: "sign9"
        frameMaps: [{ colorMap: images_sign9_png_texture }]
    }
    BrushMaterial {
        id: _0button1_material
        objectName: "+0button1"
        frameMaps: [{ colorMap: images__0button1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton1_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1_material
        objectName: "c1a1_w1"
        frameMaps: [{ colorMap: images_c1a1_w1_png_texture }]
    }
    BrushMaterial {
        id: duct_wall02_material
        objectName: "duct_wall02"
        frameMaps: [{ colorMap: images_duct_wall02_png_texture }]
    }
    BrushMaterial {
        id: c2a4c2_material
        objectName: "c2a4c2"
        frameMaps: [{ colorMap: images_c2a4c2_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord13_material
        objectName: "drkmtlt_bord13"
        frameMaps: [{ colorMap: images_drkmtlt_bord13_png_texture }]
    }
    BrushMaterial {
        id: c1a0_flipsign5_material
        objectName: "c1a0_flipsign5"
        frameMaps: [{ colorMap: images_c1a0_flipsign5_png_texture }]
    }
    BrushMaterial {
        id: c1a0_flipsign7_material
        objectName: "c1a0_flipsign7"
        frameMaps: [{ colorMap: images_c1a0_flipsign7_png_texture }]
    }
    BrushMaterial {
        id: sign50_material
        objectName: "sign50"
        frameMaps: [{ colorMap: images_sign50_png_texture }]
    }
    BrushMaterial {
        id: c1a0_flipsign6_material
        objectName: "c1a0_flipsign6"
        frameMaps: [{ colorMap: images_c1a0_flipsign6_png_texture }]
    }
    BrushMaterial {
        id: c1a0_flipsign8_material
        objectName: "c1a0_flipsign8"
        frameMaps: [{ colorMap: images_c1a0_flipsign8_png_texture }]
    }
    BrushMaterial {
        id: c1a0_flipsign2_material
        objectName: "c1a0_flipsign2"
        frameMaps: [{ colorMap: images_c1a0_flipsign2_png_texture }]
    }
    BrushMaterial {
        id: c1a0_flipsign4_material
        objectName: "c1a0_flipsign4"
        frameMaps: [{ colorMap: images_c1a0_flipsign4_png_texture }]
    }
    BrushMaterial {
        id: c1a0_flipsign1_material
        objectName: "c1a0_flipsign1"
        frameMaps: [{ colorMap: images_c1a0_flipsign1_png_texture }]
    }
    BrushMaterial {
        id: c2a4_w1a_material
        objectName: "c2a4_w1a"
        frameMaps: [{ colorMap: images_c2a4_w1a_png_texture }]
    }
    BrushMaterial {
        id: c1a0_flipsign3_material
        objectName: "c1a0_flipsign3"
        frameMaps: [{ colorMap: images_c1a0_flipsign3_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad4_material
        objectName: "c1a1_gad4"
        frameMaps: [{ colorMap: images_c1a1_gad4_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad3_material
        objectName: "c1a1_gad3"
        frameMaps: [{ colorMap: images_c1a1_gad3_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp5_material
        objectName: "fifties_cmp5"
        frameMaps: [{ colorMap: images_fifties_cmp5_png_texture }]
    }
    BrushMaterial {
        id: sign16_material
        objectName: "sign16"
        frameMaps: [{ colorMap: images_sign16_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1n_material
        objectName: "c1a1w1n"
        frameMaps: [{ colorMap: images_c1a1w1n_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1l_material
        objectName: "c1a1w1l"
        frameMaps: [{ colorMap: images_c1a1w1l_png_texture }]
    }
    BrushMaterial {
        id: c1a1_laser_material
        objectName: "c1a1_laser"
        frameMaps: [{ colorMap: images_c1a1_laser_png_texture }]
    }
    BrushMaterial {
        id: _trn_lt1_material
        objectName: "~trn_lt1"
        frameMaps: [{ colorMap: images__trn_lt1_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad4a_material
        objectName: "c1a1_gad4a"
        frameMaps: [{ colorMap: images_c1a1_gad4a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr12a_material
        objectName: "tnnl_flr12a"
        frameMaps: [{ colorMap: images_tnnl_flr12a_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1c_material
        objectName: "c1a1w1c"
        frameMaps: [{ colorMap: images_c1a1w1c_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2c_material
        objectName: "lab5_c2c"
        frameMaps: [{ colorMap: images_lab5_c2c_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_sign1_material
        objectName: "c1a1a_sign1"
        frameMaps: [{ colorMap: images_c1a1a_sign1_png_texture }]
    }
    BrushMaterial {
        id: sign73b_material
        objectName: "sign73b"
        frameMaps: [{ colorMap: images_sign73b_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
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
        id: c1a0_labglu_material
        objectName: "c1a0_labglu"
        frameMaps: [{ colorMap: images_c1a0_labglu_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw5_material
        objectName: "c1a0_labw5"
        frameMaps: [{ colorMap: images_c1a0_labw5_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4e_w1_material
        objectName: "-0c2a4e_w1"
        frameMaps: [{ colorMap: images__0c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1k_material
        objectName: "c1a1w1k"
        frameMaps: [{ colorMap: images_c1a1w1k_png_texture }]
    }
    BrushMaterial {
        id: _a_fifties_lgt2_material
        objectName: "+a~fifties_lgt2"
        frameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1m_material
        objectName: "c1a1w1m"
        frameMaps: [{ colorMap: images_c1a1w1m_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1b_material
        objectName: "c1a1_w1b"
        frameMaps: [{ colorMap: images_c1a1_w1b_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w3_material
        objectName: "c1a1a_w3"
        frameMaps: [{ colorMap: images_c1a1a_w3_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr2a_material
        objectName: "c1a1_flr2a"
        frameMaps: [{ colorMap: images_c1a1_flr2a_png_texture }]
    }
    BrushMaterial {
        id: lab1_flr10_material
        objectName: "lab1_flr10"
        frameMaps: [{ colorMap: images_lab1_flr10_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt_material
        objectName: "duct_vnt"
        frameMaps: [{ colorMap: images_duct_vnt_png_texture }]
    }
    BrushMaterial {
        id: c1a0_wx_material
        objectName: "c1a0_wx"
        frameMaps: [{ colorMap: images_c1a0_wx_png_texture }]
    }
    BrushMaterial {
        id: _a_light3a_material
        objectName: "+a~light3a"
        frameMaps: [{ colorMap: images__a_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light3a_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: generic031b_material
        objectName: "generic031b"
        frameMaps: [{ colorMap: images_generic031b_png_texture }]
    }
    BrushMaterial {
        id: c1a1_tnk1_material
        objectName: "c1a1_tnk1"
        frameMaps: [{ colorMap: images_c1a1_tnk1_png_texture }]
    }
    BrushMaterial {
        id: generic_114_material
        objectName: "generic_114"
        frameMaps: [{ colorMap: images_generic_114_png_texture }]
    }
    BrushMaterial {
        id: _0_generic85_material
        objectName: "+0~generic85"
        frameMaps: [{ colorMap: images__0_generic85_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic85_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w3a_material
        objectName: "c1a1a_w3a"
        frameMaps: [{ colorMap: images_c1a1a_w3a_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: babtech_bordl9_material
        objectName: "babtech_bordl9"
        frameMaps: [{ colorMap: images_babtech_bordl9_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1j_material
        objectName: "c1a1w1j"
        frameMaps: [{ colorMap: images_c1a1w1j_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: _aelev_down_material
        objectName: "+aelev_down"
        frameMaps: [{ colorMap: images__aelev_down_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_down_png_texture }]
    }
    BrushMaterial {
        id: c1a1dr4_material
        objectName: "c1a1dr4"
        frameMaps: [{ colorMap: images_c1a1dr4_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd2a_material
        objectName: "c2a4_brd2a"
        frameMaps: [{ colorMap: images_c2a4_brd2a_png_texture }]
    }
    BrushMaterial {
        id: _aelev_up_material
        objectName: "+aelev_up"
        frameMaps: [{ colorMap: images__aelev_up_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_up_png_texture }]
    }
    BrushMaterial {
        id: generic015v_material
        objectName: "generic015v"
        frameMaps: [{ colorMap: images_generic015v_png_texture }]
    }
    BrushMaterial {
        id: c1a0_w1d4_material
        objectName: "c1a0_w1d4"
        frameMaps: [{ colorMap: images_c1a0_w1d4_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labflre_material
        objectName: "c1a0_labflre"
        frameMaps: [{ colorMap: images_c1a0_labflre_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2b_material
        objectName: "lab5_c2b"
        frameMaps: [{ colorMap: images_lab5_c2b_png_texture }]
    }
    BrushMaterial {
        id: sign49_03_material
        objectName: "sign49_03"
        frameMaps: [{ colorMap: images_sign49_03_png_texture }]
    }
    BrushMaterial {
        id: c1a0_c1_material
        objectName: "c1a0_c1"
        frameMaps: [{ colorMap: images_c1a0_c1_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw7b_material
        objectName: "c1a0_labw7b"
        frameMaps: [{ colorMap: images_c1a0_labw7b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a0a_root
        objectName: "c1a0a_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a0a_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a0a
                castsShadows: false
                objectName: "c1a0a"
                source: "meshes/c1a0a_mesh.mesh"
                materials: [
                    c1a1_w1_material,
                    _a_fifties_lgt2_material,
                    generic028_material,
                    c1a1w1m_material,
                    tnnl_flr1a_material,
                    c1a1w1d_material,
                    c1a1_w1b_material,
                    c1a1a_w3_material,
                    c1a1_flr2a_material,
                    lab1_flr10_material,
                    _0_light5a_material,
                    duct_vnt_material,
                    c1a1w1k_material,
                    _a_light3a_material,
                    fifties_cmp3b_material,
                    generic031b_material,
                    c1a1_tnk1_material,
                    generic_114_material,
                    _0_generic85_material,
                    c1a1a_w3a_material,
                    _0lab1_w6_material,
                    babtech_bordl9_material,
                    _0_generic86b_material,
                    c1a1w1j_material,
                    c1a1_gad4a_material,
                    c1a1_gad4_material,
                    c1a1_gad3_material,
                    crete4_flr01_material,
                    stripes2_material,
                    drkmtlt_bord11_material,
                    fifties_cmp5_material,
                    sign16_material,
                    c1a1w1n_material,
                    black_material,
                    c1a1w1l_material,
                    c1a1_laser_material,
                    _trn_lt1_material,
                    lab1_panel1d_material,
                    tnnl_flr12a_material,
                    basetrim02_material,
                    c1a1w1c_material,
                    lab5_c2c_material,
                    c1a1a_sign1_material,
                    sign73b_material,
                    _0_drkmtls1_material,
                    _ageneric_113_material,
                    c1a0_labglu_material,
                    c1a0_labw5_material,
                    _0c2a4e_w1_material,
                    c1a0_wx_material,
                    c1a0_w1d4_material,
                    c1a0_labflre_material,
                    lab5_c2b_material,
                    sign49_03_material,
                    c1a0_c1_material,
                    c1a0_labw7b_material,
                    _0_fifts_lght01_material,
                    _spotblue_material,
                    lab1_stair2b_material,
                    _0_fifties_lgt2_material,
                    _spotyellow_material,
                    generic015v_material,
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh135.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh135.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model3_glass_med_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh.mesh"
                castsShadows: false
                materials: [
                    model4_glassblue1_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh147.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh147.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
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
                    model7_glassblue1_material,
                    model7_c2a4_brd2a_material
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
                    model8_glassblue1_material,
                    model8_c2a4_brd2a_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh155.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh157.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh157.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a1_w1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1_w1_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: ConvexHullShape { source: "meshes/_12_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_12_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/babtech_bordl9_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_bordl9_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_bordl9_material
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
                    drkmtlt_bord11_material,
                    _aelev_down_material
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
                    c1a1w1m_material,
                    c1a1w1d_material,
                    c1a1dr4_material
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
            shape: MeshShape { source: "meshes/glassblue1_mesh179.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh179.mesh"
                castsShadows: false
                materials: [
                    model18_glassblue1_material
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
                    c1a1w1d_material,
                    _0_generic85_material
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
                    drkmtlt_bord11_material,
                    _aelev_up_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh187.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh187.mesh"
                castsShadows: false
                materials: [
                    model21_glass_med_material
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
                    fifties_cmp3b_material,
                    babtech_bordl9_material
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
                    fifties_cmp3b_material,
                    babtech_bordl9_material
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
                    fifties_cmp3b_material,
                    babtech_bordl9_material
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
                    fifties_cmp3b_material,
                    babtech_bordl9_material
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
                    fifties_cmp3b_material,
                    babtech_bordl9_material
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
                    fifties_cmp3b_material,
                    babtech_bordl9_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/_28_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    babtech_bordl9_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/_29_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    generic031b_material,
                    babtech_bordl9_material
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
                    black_material,
                    sign9_material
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
                    c1a1_w1b_material,
                    sign49_03_material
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
                    c1a1_w1_material,
                    tnnl_flr1a_material,
                    c1a1w1d_material,
                    c1a1_flr2a_material,
                    _0_light5a_material,
                    stripes2_material,
                    drkmtlt_ceil01b_material,
                    _0button1_material,
                    duct_wall02_material,
                    c2a4c2_material,
                    drkmtlt_bord13_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh221.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh221.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh223.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh223.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh225.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh225.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh227.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh227.mesh"
                castsShadows: false
                materials: [
                    model36_glassblue1_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh229.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh229.mesh"
                castsShadows: false
                materials: [
                    model37_glassblue1_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: ConvexHullShape { source: "meshes/_38_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_38_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: ConvexHullShape { source: "meshes/_39_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_39_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a1_w1_mesh235.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1_w1_mesh235.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a1_w1_mesh237.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1_w1_mesh237.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh239.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh239.mesh"
                castsShadows: false
                materials: [
                    model42_glass_med_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh241.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh241.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh243.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh243.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh245.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh245.mesh"
                castsShadows: false
                materials: [
                    model45_glass_med_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh247.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh247.mesh"
                castsShadows: false
                materials: [
                    model46_glass_med_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh249.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh249.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh251.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh251.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh253.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh253.mesh"
                castsShadows: false
                materials: [
                    model49_glass_med_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            position: Qt.vector3d(-19.76, -1.16, -15.6)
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
            id: _51
            objectName: "_51"
            userData: world
            shape: MeshShape { source: "meshes/_fence2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_fence2_mesh.mesh"
                castsShadows: false
                materials: [
                    model51__fence2_material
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
                    model52_aaatrigger_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: ConvexHullShape { source: "meshes/tnnl_flr12a_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/tnnl_flr12a_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr12a_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: ConvexHullShape { source: "meshes/tnnl_flr12a_mesh265.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/tnnl_flr12a_mesh265.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr12a_material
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
                    model55_c1a1w1d_material,
                    model55__aelev_down_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/_fence2_mesh269.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_fence2_mesh269.mesh"
                castsShadows: false
                materials: [
                    model56__fence2_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh271.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh271.mesh"
                castsShadows: false
                materials: [
                    model57_glassblue1_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/c2a4_brd2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a4_brd2a_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4_brd2a_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: ConvexHullShape { source: "meshes/_59_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1b_material,
                    c2a4_w1a_material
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
                    c1a1w1m_material,
                    c1a1w1d_material,
                    c1a1dr4_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh281.mesh"
                castsShadows: false
                materials: [
                    model61_glassblue1_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh283.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh283.mesh"
                castsShadows: false
                materials: [
                    model62_glassblue1_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: ConvexHullShape { source: "meshes/_63_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_63_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1_material,
                    c1a1w1d_material,
                    c1a1_flr2a_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            position: Qt.vector3d(-19.16, 7.77, -6.5)
            shape: MeshShape { source: "meshes/_64_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_64_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign7_material,
                    c1a0_flipsign8_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            position: Qt.vector3d(-19.16, 7.95, -6.5)
            shape: MeshShape { source: "meshes/_65_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_65_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign7_material,
                    c1a0_flipsign8_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            position: Qt.vector3d(-19.16, 8.13, -6.5)
            shape: MeshShape { source: "meshes/_66_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_66_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign7_material,
                    c1a0_flipsign8_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            position: Qt.vector3d(-19.16, 8.31, -6.5)
            shape: MeshShape { source: "meshes/_67_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_67_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign7_material,
                    c1a0_flipsign8_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            position: Qt.vector3d(-19.16, 7.77, -8.38)
            shape: MeshShape { source: "meshes/_68_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_68_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign4_material,
                    c1a0_flipsign2_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            position: Qt.vector3d(-19.16, 7.95, -8.38)
            shape: MeshShape { source: "meshes/_69_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_69_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign4_material,
                    c1a0_flipsign2_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            position: Qt.vector3d(-19.16, 8.13, -8.38)
            shape: MeshShape { source: "meshes/_70_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_70_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign4_material,
                    c1a0_flipsign2_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            position: Qt.vector3d(-19.16, 8.31, -8.38)
            shape: MeshShape { source: "meshes/_71_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_71_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign4_material,
                    c1a0_flipsign2_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            position: Qt.vector3d(-23.08, 8.13, -6.5)
            shape: MeshShape { source: "meshes/_72_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_72_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign1_material,
                    c1a0_flipsign5_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            position: Qt.vector3d(-23.08, 7.95, -6.5)
            shape: MeshShape { source: "meshes/_73_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_73_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign1_material,
                    c1a0_flipsign5_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            position: Qt.vector3d(-23.08, 7.77, -6.5)
            shape: MeshShape { source: "meshes/_74_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign1_material,
                    c1a0_flipsign5_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            position: Qt.vector3d(-23.08, 8.31, -6.5)
            shape: MeshShape { source: "meshes/_75_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_75_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign1_material,
                    c1a0_flipsign5_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            position: Qt.vector3d(-23.08, 7.77, -8.38)
            shape: MeshShape { source: "meshes/_76_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_76_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign5_material,
                    c1a0_flipsign3_material,
                    c1a0_flipsign6_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            position: Qt.vector3d(-23.08, 7.95, -8.38)
            shape: MeshShape { source: "meshes/_77_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_77_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign3_material,
                    c1a0_flipsign6_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            position: Qt.vector3d(-23.08, 8.13, -8.38)
            shape: MeshShape { source: "meshes/_78_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_78_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign3_material,
                    c1a0_flipsign6_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            position: Qt.vector3d(-23.08, 8.31, -8.38)
            shape: MeshShape { source: "meshes/_79_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_79_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a0_flipsign3_material,
                    c1a0_flipsign6_material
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
                    c1a1w1d_material,
                    sign50_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh339.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh339.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    model82__ladder1_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a1w1d_mesh345.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1w1d_mesh345.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a1w1d_mesh347.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1w1d_mesh347.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh349.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh349.mesh"
                castsShadows: false
                materials: [
                    model85__ladder1_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh351.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh351.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh353.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh353.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh355.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh355.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh357.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh357.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh359.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh359.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh361.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh361.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
    }

    // Animations:
}
