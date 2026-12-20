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
    property alias model_104: _104
    property alias model_105: _105
    property alias model_106: _106
    property alias model_107: _107
    property alias model_108: _108
    property alias model_109: _109
    property alias model_110: _110
    property alias model_111: _111
    property alias model_112: _112
    property alias model_113: _113
    property alias model_114: _114
    property alias model_115: _115
    property alias model_116: _116
    property alias model_117: _117
    property alias model_118: _118
    property alias model_119: _119
    property alias model_120: _120
    property alias model_121: _121
    property alias model_122: _122
    property alias model_123: _123
    property alias model_124: _124
    property alias model_125: _125
    // Resources
    Texture {
        id: images_lab5_c2b_png_texture
        objectName: "images/lab5_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2b.png"
    }
    Texture {
        id: images__light3f_png_texture
        objectName: "images/~light3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3f.png"
    }
    Texture {
        id: images_c1a1_tnk1_png_texture
        objectName: "images/c1a1_tnk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_tnk1.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images_c1a1a_w3c_png_texture
        objectName: "images/c1a1a_w3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w3c.png"
    }
    Texture {
        id: images_c1a1a_w3b_png_texture
        objectName: "images/c1a1a_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w3b.png"
    }
    Texture {
        id: images_c1a0_labflre_png_texture
        objectName: "images/c1a0_labflre.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflre.png"
    }
    Texture {
        id: images__lab1_comp8b_png_texture
        objectName: "images/~lab1_comp8b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp8b.png"
    }
    Texture {
        id: images_lab1_comp3d_png_texture
        objectName: "images/lab1_comp3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3d.png"
    }
    Texture {
        id: images__a_light1_png_texture
        objectName: "images/+a~light1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light1.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images__0genpipe1_png_texture
        objectName: "images/-0genpipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0genpipe1.png"
    }
    Texture {
        id: images_c1a1w1m_png_texture
        objectName: "images/c1a1w1m.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1m.png"
    }
    Texture {
        id: images_c1a1w1l_png_texture
        objectName: "images/c1a1w1l.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1l.png"
    }
    Texture {
        id: images__0_lab1_cmp2_png_texture
        objectName: "images/+0~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_cmp2.png"
    }
    Texture {
        id: images_c1a1a_w3a_png_texture
        objectName: "images/c1a1a_w3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w3a.png"
    }
    Texture {
        id: images_c1a1_gad4a_png_texture
        objectName: "images/c1a1_gad4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad4a.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images__light5f_png_texture
        objectName: "images/~light5f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light5f.png"
    }
    Texture {
        id: images_c1a1w1k_png_texture
        objectName: "images/c1a1w1k.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1k.png"
    }
    Texture {
        id: images_c3a2a_w1_png_texture
        objectName: "images/c3a2a_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1.png"
    }
    Texture {
        id: images_generic015v3_png_texture
        objectName: "images/generic015v3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v3.png"
    }
    Texture {
        id: images_flatbed_hlite2_png_texture
        objectName: "images/flatbed_hlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_hlite2.png"
    }
    Texture {
        id: images_flatbed_lite2_png_texture
        objectName: "images/flatbed_lite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_lite2.png"
    }
    Texture {
        id: images_c2a4_brd2a_png_texture
        objectName: "images/c2a4_brd2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd2a.png"
    }
    Texture {
        id: images_babtech_bordl9_png_texture
        objectName: "images/babtech_bordl9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_bordl9.png"
    }
    Texture {
        id: images_sign50_png_texture
        objectName: "images/sign50.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign50.png"
    }
    Texture {
        id: images_c2a4_brd2b_png_texture
        objectName: "images/c2a4_brd2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd2b.png"
    }
    Texture {
        id: images__0_light1_png_texture
        objectName: "images/+0~light1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light1.png"
    }
    Texture {
        id: images_lab1_comp3c_png_texture
        objectName: "images/lab1_comp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3c.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images_c1a1_dr3_png_texture
        objectName: "images/c1a1_dr3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_dr3.png"
    }
    Texture {
        id: images_c1a1dooredge_png_texture
        objectName: "images/c1a1dooredge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1dooredge.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_c1a1_dr3b_png_texture
        objectName: "images/c1a1_dr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_dr3b.png"
    }
    Texture {
        id: images_c2a4_w1a_png_texture
        objectName: "images/c2a4_w1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_w1a.png"
    }
    Texture {
        id: images_sign51_png_texture
        objectName: "images/sign51.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign51.png"
    }
    Texture {
        id: images__aelev_up_png_texture
        objectName: "images/+aelev_up.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+aelev_up.png"
    }
    Texture {
        id: images_c2a4c2_png_texture
        objectName: "images/c2a4c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4c2.png"
    }
    Texture {
        id: images_fiftsfile2_png_texture
        objectName: "images/fiftsfile2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile2.png"
    }
    Texture {
        id: images_drkmtlt_bord13_png_texture
        objectName: "images/drkmtlt_bord13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord13.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images_c1a1_trim2_png_texture
        objectName: "images/c1a1_trim2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_trim2.png"
    }
    Texture {
        id: images_c1a1_gad3_png_texture
        objectName: "images/c1a1_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad3.png"
    }
    Texture {
        id: images_fade2_png_texture
        objectName: "images/fade2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fade2.png"
    }
    Texture {
        id: images__aelev_down_png_texture
        objectName: "images/+aelev_down.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+aelev_down.png"
    }
    Texture {
        id: images_babtech_dr1e_png_texture
        objectName: "images/babtech_dr1e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr1e.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_generic015v_png_texture
        objectName: "images/generic015v.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v.png"
    }
    Texture {
        id: images__0lab1_cmpm2_png_texture
        objectName: "images/+0lab1_cmpm2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_cmpm2.png"
    }
    Texture {
        id: images__0fifties_c_png_texture
        objectName: "images/-0fifties_c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_c.png"
    }
    Texture {
        id: images__0_fifties_cau_png_texture
        objectName: "images/+0~fifties_cau.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_cau.png"
    }
    Texture {
        id: images__ladder2_png_texture
        objectName: "images/_ladder2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2.png"
    }
    Texture {
        id: images_glassblue1_png_texture
        objectName: "images/glassblue1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glassblue1.png"
    }
    Texture {
        id: images_c1a1w1c_png_texture
        objectName: "images/c1a1w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1c.png"
    }
    Texture {
        id: images_lab5_c2c_png_texture
        objectName: "images/lab5_c2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2c.png"
    }
    Texture {
        id: images_c1a1a_w4a_png_texture
        objectName: "images/c1a1a_w4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w4a.png"
    }
    Texture {
        id: images_babtech_dr1d_png_texture
        objectName: "images/babtech_dr1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr1d.png"
    }
    Texture {
        id: images_generic015r_png_texture
        objectName: "images/generic015r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015r.png"
    }
    Texture {
        id: images_lab1_gad1_png_texture
        objectName: "images/lab1_gad1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad1.png"
    }
    Texture {
        id: images_c3a2b_reac_png_texture
        objectName: "images/c3a2b_reac.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac.png"
    }
    Texture {
        id: images_generic015p_png_texture
        objectName: "images/generic015p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015p.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_c1a1_w1b_png_texture
        objectName: "images/c1a1_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1b.png"
    }
    Texture {
        id: images_lab1_comp7_png_texture
        objectName: "images/lab1_comp7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp7.png"
    }
    Texture {
        id: images_lab1_comp10f_png_texture
        objectName: "images/lab1_comp10f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10f.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_ca1x_c2b_png_texture
        objectName: "images/ca1x_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_c2b.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images__rail2_png_texture
        objectName: "images/_rail2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail2.png"
    }
    Texture {
        id: images__grate2_png_texture
        objectName: "images/_grate2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images__alab1_w6b_png_texture
        objectName: "images/+alab1_w6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6b.png"
    }
    Texture {
        id: images_trrm_pan4_png_texture
        objectName: "images/trrm_pan4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan4.png"
    }
    Texture {
        id: images_c3a2b_reac2e4_png_texture
        objectName: "images/c3a2b_reac2e4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac2e4.png"
    }
    Texture {
        id: images__0_drkmtls2_png_texture
        objectName: "images/+0~drkmtls2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls2.png"
    }
    Texture {
        id: images_lab1_w6a_png_texture
        objectName: "images/lab1_w6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w6a.png"
    }
    Texture {
        id: images_c3a1_gear2_png_texture
        objectName: "images/c3a1_gear2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_gear2.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_out_tnt1c_png_texture
        objectName: "images/out_tnt1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_tnt1c.png"
    }
    Texture {
        id: images__2lab3_flr1b_png_texture
        objectName: "images/-2lab3_flr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2lab3_flr1b.png"
    }
    Texture {
        id: images_nwbarrel_png_texture
        objectName: "images/nwbarrel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/nwbarrel.png"
    }
    Texture {
        id: images_c3a2a_telred1b_png_texture
        objectName: "images/c3a2a_telred1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_telred1b.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_trrm_pan1_png_texture
        objectName: "images/trrm_pan1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan1.png"
    }
    Texture {
        id: images_generic015u_png_texture
        objectName: "images/generic015u.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015u.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images_c1a1_gad4_png_texture
        objectName: "images/c1a1_gad4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad4.png"
    }
    Texture {
        id: images_prefab_pot1_png_texture
        objectName: "images/prefab_pot1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/prefab_pot1.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_drkmtlt_ceil01b_png_texture
        objectName: "images/drkmtlt_ceil01b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_ceil01b.png"
    }
    Texture {
        id: images_generic031b_png_texture
        objectName: "images/generic031b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031b.png"
    }
    Texture {
        id: images_c1a1w1d_png_texture
        objectName: "images/c1a1w1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1d.png"
    }
    Texture {
        id: images_c1a1w1j_png_texture
        objectName: "images/c1a1w1j.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1j.png"
    }
    Texture {
        id: images_c1a1_flr2b_png_texture
        objectName: "images/c1a1_flr2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr2b.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_lab1_flr10_png_texture
        objectName: "images/lab1_flr10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_flr10.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_c1a1_w1_png_texture
        objectName: "images/c1a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1.png"
    }
    Texture {
        id: images_c1a1a_w4_png_texture
        objectName: "images/c1a1a_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w4.png"
    }
    Texture {
        id: images_lab1_stair1b_png_texture
        objectName: "images/lab1_stair1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair1b.png"
    }
    Texture {
        id: images_fifties_dsk5a_png_texture
        objectName: "images/fifties_dsk5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5a.png"
    }
    Texture {
        id: images_lab1_comp3e_png_texture
        objectName: "images/lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3e.png"
    }
    Texture {
        id: images_fifties_cmp3c_png_texture
        objectName: "images/fifties_cmp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3c.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_trrm_pan6_png_texture
        objectName: "images/trrm_pan6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan6.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images__0lab1_w6b_png_texture
        objectName: "images/+0lab1_w6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6b.png"
    }
    Texture {
        id: images__a_drkmtls2_png_texture
        objectName: "images/+a~drkmtls2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~drkmtls2.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images__0elev_up_png_texture
        objectName: "images/+0elev_up.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0elev_up.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
    }
    Texture {
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
    }
    Texture {
        id: images__0elev_down_png_texture
        objectName: "images/+0elev_down.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0elev_down.png"
    }
    Texture {
        id: images__a_fifties_cau_png_texture
        objectName: "images/+a~fifties_cau.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_cau.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model5_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model5__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model7__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model8_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model8__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model9_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model9__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model12_c3a2b_reac_material
        objectName: "c3a2b_reac"
        frameMaps: [{ colorMap: images_c3a2b_reac_png_texture }]
    }
    BrushMaterial {
        id: model12_black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: model12_fade2_material
        objectName: "fade2"
        frameMaps: [{ colorMap: images_fade2_png_texture }]
    }
    BrushMaterial {
        id: model13_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model13__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model14_c3a2b_reac_material
        objectName: "c3a2b_reac"
        frameMaps: [{ colorMap: images_c3a2b_reac_png_texture }]
    }
    BrushMaterial {
        id: model14_black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: model14_fade2_material
        objectName: "fade2"
        frameMaps: [{ colorMap: images_fade2_png_texture }]
    }
    BrushMaterial {
        id: model16_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model17_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model18_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model21_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model28_generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: model30_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model33_generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: model39_generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: model45_c2a4_brd2a_material
        objectName: "c2a4_brd2a"
        frameMaps: [{ colorMap: images_c2a4_brd2a_png_texture }]
    }
    BrushMaterial {
        id: model47_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model52_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model53_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model58_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model60_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model65_c1a1_flr2b_material
        objectName: "c1a1_flr2b"
        frameMaps: [{ colorMap: images_c1a1_flr2b_png_texture }]
    }
    BrushMaterial {
        id: model66_c1a1_flr2b_material
        objectName: "c1a1_flr2b"
        frameMaps: [{ colorMap: images_c1a1_flr2b_png_texture }]
    }
    BrushMaterial {
        id: model67_c1a1_flr2b_material
        objectName: "c1a1_flr2b"
        frameMaps: [{ colorMap: images_c1a1_flr2b_png_texture }]
    }
    BrushMaterial {
        id: model68_c1a1_flr2b_material
        objectName: "c1a1_flr2b"
        frameMaps: [{ colorMap: images_c1a1_flr2b_png_texture }]
    }
    BrushMaterial {
        id: model79_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model80_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model81_c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: model83_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model85_c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: model86_c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: model87_generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: model93_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model94_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model100_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model103__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model106_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model109_c1a1_gad4_material
        objectName: "c1a1_gad4"
        frameMaps: [{ colorMap: images_c1a1_gad4_png_texture }]
    }
    BrushMaterial {
        id: model111_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model112_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model113_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model117_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model117__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model118__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model119_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model119__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model120_c2a4c2_material
        objectName: "c2a4c2"
        frameMaps: [{ colorMap: images_c2a4c2_png_texture }]
    }
    BrushMaterial {
        id: model120__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model121__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model122__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model124_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model124__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad3_material
        objectName: "c1a1_gad3"
        frameMaps: [{ colorMap: images_c1a1_gad3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: c2a4_w1a_material
        objectName: "c2a4_w1a"
        frameMaps: [{ colorMap: images_c2a4_w1a_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1k_material
        objectName: "c1a1w1k"
        frameMaps: [{ colorMap: images_c1a1w1k_png_texture }]
    }
    BrushMaterial {
        id: generic015v3_material
        objectName: "generic015v3"
        frameMaps: [{ colorMap: images_generic015v3_png_texture }]
    }
    BrushMaterial {
        id: c1a1_trim2_material
        objectName: "c1a1_trim2"
        frameMaps: [{ colorMap: images_c1a1_trim2_png_texture }]
    }
    BrushMaterial {
        id: c2a4c2_material
        objectName: "c2a4c2"
        frameMaps: [{ colorMap: images_c2a4c2_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1j_material
        objectName: "c1a1w1j"
        frameMaps: [{ colorMap: images_c1a1w1j_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile2_material
        objectName: "fiftsfile2"
        frameMaps: [{ colorMap: images_fiftsfile2_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair1b_material
        objectName: "lab1_stair1b"
        frameMaps: [{ colorMap: images_lab1_stair1b_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord13_material
        objectName: "drkmtlt_bord13"
        frameMaps: [{ colorMap: images_drkmtlt_bord13_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr2b_material
        objectName: "c1a1_flr2b"
        frameMaps: [{ colorMap: images_c1a1_flr2b_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1_material
        objectName: "c3a2a_w1"
        frameMaps: [{ colorMap: images_c3a2a_w1_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_cmpm2_material
        objectName: "+0lab1_cmpm2"
        frameMaps: [{ colorMap: images__0lab1_cmpm2_png_texture }]
        frameCount: 4
        frameDuration: 100
    }
    BrushMaterial {
        id: c1a1_w1_material
        objectName: "c1a1_w1"
        frameMaps: [{ colorMap: images_c1a1_w1_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_c_material
        objectName: "-0fifties_c"
        frameMaps: [{ colorMap: images__0fifties_c_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _light5f_material
        objectName: "~light5f"
        frameMaps: [{ colorMap: images__light5f_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_cau_material
        objectName: "+0~fifties_cau"
        frameMaps: [{ colorMap: images__0_fifties_cau_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_cau_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w4_material
        objectName: "c1a1a_w4"
        frameMaps: [{ colorMap: images_c1a1a_w4_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1b_material
        objectName: "c1a1_w1b"
        frameMaps: [{ colorMap: images_c1a1_w1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_flr10_material
        objectName: "lab1_flr10"
        frameMaps: [{ colorMap: images_lab1_flr10_png_texture }]
    }
    BrushMaterial {
        id: _aelev_down_material
        objectName: "+aelev_down"
        frameMaps: [{ colorMap: images__aelev_down_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_down_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr1e_material
        objectName: "babtech_dr1e"
        frameMaps: [{ colorMap: images_babtech_dr1e_png_texture }]
    }
    BrushMaterial {
        id: _alab1_w6_material
        objectName: "+alab1_w6"
        frameMaps: [{ colorMap: images__alab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: generic015v_material
        objectName: "generic015v"
        frameMaps: [{ colorMap: images_generic015v_png_texture }]
    }
    BrushMaterial {
        id: sign50_material
        objectName: "sign50"
        frameMaps: [{ colorMap: images_sign50_png_texture }]
    }
    BrushMaterial {
        id: _a_light4a_material
        objectName: "+a~light4a"
        frameMaps: [{ colorMap: images__a_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light4a_png_texture }]
    }
    BrushMaterial {
        id: _0_light1_material
        objectName: "+0~light1"
        frameMaps: [{ colorMap: images__0_light1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light1_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: _2lab3_flr1b_material
        objectName: "-2lab3_flr1b"
        frameMaps: [{ colorMap: images__2lab3_flr1b_png_texture }]
    }
    BrushMaterial {
        id: _0genpipe1_material
        objectName: "-0genpipe1"
        frameMaps: [{ colorMap: images__0genpipe1_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1m_material
        objectName: "c1a1w1m"
        frameMaps: [{ colorMap: images_c1a1w1m_png_texture }]
    }
    BrushMaterial {
        id: nwbarrel_material
        objectName: "nwbarrel"
        frameMaps: [{ colorMap: images_nwbarrel_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1l_material
        objectName: "c1a1w1l"
        frameMaps: [{ colorMap: images_c1a1w1l_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd2b_material
        objectName: "c2a4_brd2b"
        frameMaps: [{ colorMap: images_c2a4_brd2b_png_texture }]
    }
    BrushMaterial {
        id: _0_lab1_cmp2_material
        objectName: "+0~lab1_cmp2"
        frameMaps: [{ colorMap: images__0_lab1_cmp2_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: c3a2a_telred1b_material
        objectName: "c3a2a_telred1b"
        frameMaps: [{ colorMap: images_c3a2a_telred1b_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w3a_material
        objectName: "c1a1a_w3a"
        frameMaps: [{ colorMap: images_c1a1a_w3a_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan6_material
        objectName: "trrm_pan6"
        frameMaps: [{ colorMap: images_trrm_pan6_png_texture }]
    }
    BrushMaterial {
        id: out_tnt1c_material
        objectName: "out_tnt1c"
        frameMaps: [{ colorMap: images_out_tnt1c_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1c_material
        objectName: "c1a1w1c"
        frameMaps: [{ colorMap: images_c1a1w1c_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad4a_material
        objectName: "c1a1_gad4a"
        frameMaps: [{ colorMap: images_c1a1_gad4a_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2c_material
        objectName: "lab5_c2c"
        frameMaps: [{ colorMap: images_lab5_c2c_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan1_material
        objectName: "trrm_pan1"
        frameMaps: [{ colorMap: images_trrm_pan1_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w4a_material
        objectName: "c1a1a_w4a"
        frameMaps: [{ colorMap: images_c1a1a_w4a_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr1d_material
        objectName: "babtech_dr1d"
        frameMaps: [{ colorMap: images_babtech_dr1d_png_texture }]
    }
    BrushMaterial {
        id: generic015u_material
        objectName: "generic015u"
        frameMaps: [{ colorMap: images_generic015u_png_texture }]
    }
    BrushMaterial {
        id: generic015r_material
        objectName: "generic015r"
        frameMaps: [{ colorMap: images_generic015r_png_texture }]
    }
    BrushMaterial {
        id: babtech_bordl9_material
        objectName: "babtech_bordl9"
        frameMaps: [{ colorMap: images_babtech_bordl9_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad1_material
        objectName: "lab1_gad1"
        frameMaps: [{ colorMap: images_lab1_gad1_png_texture }]
    }
    BrushMaterial {
        id: _a_fifties_lgt2_material
        objectName: "+a~fifties_lgt2"
        frameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5a_material
        objectName: "fifties_dsk5a"
        frameMaps: [{ colorMap: images_fifties_dsk5a_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: c1a1_dr3b_material
        objectName: "c1a1_dr3b"
        frameMaps: [{ colorMap: images_c1a1_dr3b_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan4_material
        objectName: "trrm_pan4"
        frameMaps: [{ colorMap: images_trrm_pan4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: c1a1_dr3_material
        objectName: "c1a1_dr3"
        frameMaps: [{ colorMap: images_c1a1_dr3_png_texture }]
    }
    BrushMaterial {
        id: _light3f_material
        objectName: "~light3f"
        frameMaps: [{ colorMap: images__light3f_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac2e4_material
        objectName: "c3a2b_reac2e4"
        frameMaps: [{ colorMap: images_c3a2b_reac2e4_png_texture }]
    }
    BrushMaterial {
        id: c1a1_tnk1_material
        objectName: "c1a1_tnk1"
        frameMaps: [{ colorMap: images_c1a1_tnk1_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3e_material
        objectName: "lab1_comp3e"
        frameMaps: [{ colorMap: images_lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls2_material
        objectName: "+0~drkmtls2"
        frameMaps: [{ colorMap: images__0_drkmtls2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls2_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w3c_material
        objectName: "c1a1a_w3c"
        frameMaps: [{ colorMap: images_c1a1a_w3c_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac_material
        objectName: "c3a2b_reac"
        frameMaps: [{ colorMap: images_c3a2b_reac_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w3b_material
        objectName: "c1a1a_w3b"
        frameMaps: [{ colorMap: images_c1a1a_w3b_png_texture }]
    }
    BrushMaterial {
        id: lab1_w6a_material
        objectName: "lab1_w6a"
        frameMaps: [{ colorMap: images_lab1_w6a_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labflre_material
        objectName: "c1a0_labflre"
        frameMaps: [{ colorMap: images_c1a0_labflre_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp8b_material
        objectName: "~lab1_comp8b"
        frameMaps: [{ colorMap: images__lab1_comp8b_png_texture }]
    }
    BrushMaterial {
        id: c3a1_gear2_material
        objectName: "c3a1_gear2"
        frameMaps: [{ colorMap: images_c3a1_gear2_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3d_material
        objectName: "lab1_comp3d"
        frameMaps: [{ colorMap: images_lab1_comp3d_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3c_material
        objectName: "lab1_comp3c"
        frameMaps: [{ colorMap: images_lab1_comp3c_png_texture }]
    }
    BrushMaterial {
        id: _a_light1_material
        objectName: "+a~light1"
        frameMaps: [{ colorMap: images__a_light1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light1_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2b_material
        objectName: "lab5_c2b"
        frameMaps: [{ colorMap: images_lab5_c2b_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: sign51_material
        objectName: "sign51"
        frameMaps: [{ colorMap: images_sign51_png_texture }]
    }
    BrushMaterial {
        id: flatbed_hlite2_material
        objectName: "flatbed_hlite2"
        frameMaps: [{ colorMap: images_flatbed_hlite2_png_texture }]
    }
    BrushMaterial {
        id: generic031b_material
        objectName: "generic031b"
        frameMaps: [{ colorMap: images_generic031b_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: c1a1dooredge_material
        objectName: "c1a1dooredge"
        frameMaps: [{ colorMap: images_c1a1dooredge_png_texture }]
    }
    BrushMaterial {
        id: ca1x_c2b_material
        objectName: "ca1x_c2b"
        frameMaps: [{ colorMap: images_ca1x_c2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: generic015p_material
        objectName: "generic015p"
        frameMaps: [{ colorMap: images_generic015p_png_texture }]
    }
    BrushMaterial {
        id: _alab1_w6b_material
        objectName: "+alab1_w6b"
        frameMaps: [{ colorMap: images__alab1_w6b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0lab1_w6b_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd2a_material
        objectName: "c2a4_brd2a"
        frameMaps: [{ colorMap: images_c2a4_brd2a_png_texture }]
    }
    BrushMaterial {
        id: glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad4_material
        objectName: "c1a1_gad4"
        frameMaps: [{ colorMap: images_c1a1_gad4_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp7_material
        objectName: "lab1_comp7"
        frameMaps: [{ colorMap: images_lab1_comp7_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10f_material
        objectName: "lab1_comp10f"
        frameMaps: [{ colorMap: images_lab1_comp10f_png_texture }]
    }
    BrushMaterial {
        id: prefab_pot1_material
        objectName: "prefab_pot1"
        frameMaps: [{ colorMap: images_prefab_pot1_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: flatbed_lite2_material
        objectName: "flatbed_lite2"
        frameMaps: [{ colorMap: images_flatbed_lite2_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: _a_light3a_material
        objectName: "+a~light3a"
        frameMaps: [{ colorMap: images__a_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light3a_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: _aelev_up_material
        objectName: "+aelev_up"
        frameMaps: [{ colorMap: images__aelev_up_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_up_png_texture }]
    }
    BrushMaterial {
        id: _ageneric_113_material
        objectName: "+ageneric_113"
        frameMaps: [{ colorMap: images__ageneric_113_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0generic_113_png_texture }]
        alternateFrameCount: 2
        frameDuration: 100
    }

    // Nodes:
    Node {
        id: c1a0c_root
        objectName: "c1a0c_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a0c_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a0c
                castsShadows: false
                objectName: "c1a0c"
                source: "meshes/c1a0c_mesh.mesh"
                materials: [
                    c1a1_w1b_material,
                    c1a1a_w4_material,
                    c1a1_w1_material,
                    drkmtlt_bord11_material,
                    lab1_flr10_material,
                    basetrim02_material,
                    tnnl_flr1a_material,
                    c1a1_flr2b_material,
                    c1a1w1j_material,
                    c1a1w1d_material,
                    generic031b_material,
                    drkmtlt_ceil01b_material,
                    _0_light6a_material,
                    prefab_pot1_material,
                    c1a1_gad4_material,
                    _alab1_w6b_material,
                    _a_fifties_lgt2_material,
                    generic015u_material,
                    trrm_pan1_material,
                    stripes2_material,
                    c3a2a_telred1b_material,
                    nwbarrel_material,
                    _2lab3_flr1b_material,
                    out_tnt1c_material,
                    generic028_material,
                    c3a1_gear2_material,
                    lab1_w6a_material,
                    _0_drkmtls2_material,
                    c3a2b_reac2e4_material,
                    trrm_pan4_material,
                    fifties_dsk5a_material,
                    lab1_comp3e_material,
                    fifties_cmp3c_material,
                    trrm_pan6_material,
                    lab1_panel1d_material,
                    lab1_stair2b_material,
                    lab1_stair1b_material,
                    _alab1_w6_material,
                    _0_generic86r_material,
                    _light5f_material,
                    c1a1w1k_material,
                    c3a2a_w1_material,
                    generic015v3_material,
                    flatbed_hlite2_material,
                    flatbed_lite2_material,
                    c2a4_brd2a_material,
                    babtech_bordl9_material,
                    c1a1_gad4a_material,
                    c2a4_brd2b_material,
                    _0_light1_material,
                    lab1_comp3c_material,
                    _0lab1_w6_material,
                    c1a1_dr3_material,
                    c1a1dooredge_material,
                    crete3_flr04_material,
                    c1a1_dr3b_material,
                    tnnl_flr4_material,
                    _light3f_material,
                    c1a1_tnk1_material,
                    _0_generic86b_material,
                    c1a1a_w3c_material,
                    c1a1a_w3b_material,
                    c1a0_labflre_material,
                    _lab1_comp8b_material,
                    lab1_comp3d_material,
                    _a_light1_material,
                    lab5_c2b_material,
                    fifties_cmp3b_material,
                    _a_light4a_material,
                    _0_light4a_material,
                    _0genpipe1_material,
                    c1a1w1m_material,
                    c1a1w1l_material,
                    _0_lab1_cmp2_material,
                    c1a1a_w3a_material,
                    sign50_material,
                    c1a1w1c_material,
                    lab5_c2c_material,
                    c1a1a_w4a_material,
                    babtech_dr1d_material,
                    generic015r_material,
                    lab1_gad1_material,
                    c3a2b_reac_material,
                    generic015p_material,
                    black_material,
                    glassblue1_material,
                    lab1_comp7_material,
                    lab1_comp10f_material,
                    _light3c_material,
                    ca1x_c2b_material,
                    _a_light3a_material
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
            position: Qt.vector3d(-3, 6.68, -17.24)
            shape: MeshShape { source: "meshes/_2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_2_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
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
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh193.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh193.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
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
                    model5_fifties_cmp3c_material,
                    model5__rail2_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh199.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh199.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/_grate2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2_mesh.mesh"
                castsShadows: false
                materials: [
                    model7__grate2_material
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
                    model8_fifties_cmp3c_material,
                    model8__rail2_material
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
                    model9_fifties_cmp3c_material,
                    model9__rail2_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            position: Qt.vector3d(-2.08, -1.64, -9.44)
            shape: MeshShape { source: "meshes/_10_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material,
                    _0_generic86_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            position: Qt.vector3d(-7.2, -1.64, -9.44)
            shape: MeshShape { source: "meshes/_11_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material,
                    _0_generic86_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            position: Qt.vector3d(-2.08, -1.8, -9.44)
            shape: MeshShape { source: "meshes/_12_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_12_mesh.mesh"
                castsShadows: false
                materials: [
                    model12_c3a2b_reac_material,
                    model12_black_material,
                    model12_fade2_material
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
                    model13_fifties_cmp3c_material,
                    model13__rail2_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            position: Qt.vector3d(-7.2, -1.8, -9.44)
            shape: MeshShape { source: "meshes/_14_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_14_mesh.mesh"
                castsShadows: false
                materials: [
                    model14_c3a2b_reac_material,
                    model14_black_material,
                    model14_fade2_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            position: Qt.vector3d(1.86, -1.52, -11.72)
            shape: MeshShape { source: "meshes/_15_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_15_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material,
                    _alab1_w6b_material,
                    fifties_dsk5a_material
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
                    model16_aaatrigger_material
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
                    model17_aaatrigger_material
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
                    model18_aaatrigger_material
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
            shape: MeshShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material,
                    sign51_material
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
                    model21_aaatrigger_material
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
                    drkmtlt_ceil01b_material,
                    flatbed_lite2_material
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
            position: Qt.vector3d(-9.12, 8.36, -15.44)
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
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(-9.6, 8.36, -15.04)
            shape: MeshShape { source: "meshes/fifties_dsk5a_mesh247.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dsk5a_mesh247.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk5a_material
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
                    nwbarrel_material,
                    crete3_flr04_material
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
            shape: MeshShape { source: "meshes/generic028_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh.mesh"
                castsShadows: false
                materials: [
                    model28_generic028_material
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
                    aaatrigger_material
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
                    model30_aaatrigger_material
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
                    lab1_w6a_material,
                    _0_generic86r_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/generic031b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic031b_mesh.mesh"
                castsShadows: false
                materials: [
                    generic031b_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh263.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh263.mesh"
                castsShadows: false
                materials: [
                    model33_generic028_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/generic031b_mesh265.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic031b_mesh265.mesh"
                castsShadows: false
                materials: [
                    generic031b_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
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
                    babtech_bordl9_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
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
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3b_mesh273.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3b_mesh273.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh275.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh275.mesh"
                castsShadows: false
                materials: [
                    model39_generic028_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3b_mesh277.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3b_mesh277.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/generic031b_mesh279.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic031b_mesh279.mesh"
                castsShadows: false
                materials: [
                    generic031b_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            position: Qt.vector3d(-2.14, -0.64, -9.83)
            shape: MeshShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material,
                    sign50_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: ConvexHullShape { source: "meshes/_43_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_43_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: ConvexHullShape { source: "meshes/_44_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_44_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1b_material,
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/c2a4_brd2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a4_brd2a_mesh.mesh"
                castsShadows: false
                materials: [
                    model45_c2a4_brd2a_material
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
                    fifties_cmp3b_material,
                    _aelev_up_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh.mesh"
                castsShadows: false
                materials: [
                    model47_glassblue1_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh295.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh295.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh297.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh297.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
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
            shape: ConvexHullShape { source: "meshes/c1a1_w1b_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1_w1b_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1b_material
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
            shape: MeshShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    model53_aaatrigger_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            position: Qt.vector3d(-6.08, -2.18, -1.36)
            shape: MeshShape { source: "meshes/_54_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material,
                    drkmtlt_ceil01b_material,
                    stripes2_material,
                    c2a4c2_material,
                    c1a1_tnk1_material,
                    fiftsfile2_material,
                    drkmtlt_bord13_material,
                    _0_light5a_material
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
                    c1a1w1d_material,
                    c1a1_gad4_material,
                    _ageneric_113_material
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
                    black_material,
                    _ageneric_113_material,
                    c1a1_trim2_material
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
            shape: MeshShape { source: "meshes/glassblue1_mesh327.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh327.mesh"
                castsShadows: false
                materials: [
                    model58_glassblue1_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh329.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh329.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh331.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh331.mesh"
                castsShadows: false
                materials: [
                    model60_glassblue1_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a1_w1b_mesh333.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1_w1b_mesh333.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1b_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a1_w1b_mesh335.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1_w1b_mesh335.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1b_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            position: Qt.vector3d(-3.76, -3.6, -10.03)
            shape: MeshShape { source: "meshes/_63_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_63_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material,
                    c1a1_gad3_material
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
            shape: MeshShape { source: "meshes/c1a1_flr2b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1_flr2b_mesh.mesh"
                castsShadows: false
                materials: [
                    model65_c1a1_flr2b_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/c1a1_flr2b_mesh345.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1_flr2b_mesh345.mesh"
                castsShadows: false
                materials: [
                    model66_c1a1_flr2b_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/c1a1_flr2b_mesh347.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1_flr2b_mesh347.mesh"
                castsShadows: false
                materials: [
                    model67_c1a1_flr2b_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/c1a1_flr2b_mesh349.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1_flr2b_mesh349.mesh"
                castsShadows: false
                materials: [
                    model68_c1a1_flr2b_material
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
                    black_material,
                    _ageneric_113_material,
                    c1a1_trim2_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: ConvexHullShape { source: "meshes/_70_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_70_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    black_material,
                    _ageneric_113_material,
                    c1a1_trim2_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: MeshShape { source: "meshes/lab1_comp3d_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_comp3d_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_comp3d_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/lab1_comp3d_mesh359.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_comp3d_mesh359.mesh"
                castsShadows: false
                materials: [
                    lab1_comp3d_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/lab1_comp3d_mesh361.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_comp3d_mesh361.mesh"
                castsShadows: false
                materials: [
                    lab1_comp3d_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a4_w1a_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a4_w1a_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4_w1a_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a4_w1a_mesh367.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a4_w1a_mesh367.mesh"
                castsShadows: false
                materials: [
                    c2a4_w1a_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a4_w1a_mesh369.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a4_w1a_mesh369.mesh"
                castsShadows: false
                materials: [
                    c2a4_w1a_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a4_w1a_mesh371.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a4_w1a_mesh371.mesh"
                castsShadows: false
                materials: [
                    c2a4_w1a_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh373.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh373.mesh"
                castsShadows: false
                materials: [
                    model79_glassblue1_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh375.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh375.mesh"
                castsShadows: false
                materials: [
                    model80_glassblue1_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh377.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh377.mesh"
                castsShadows: false
                materials: [
                    model81_c1a1w1d_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh379.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh379.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh381.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh381.mesh"
                castsShadows: false
                materials: [
                    model83_glassblue1_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a4_w1a_mesh383.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a4_w1a_mesh383.mesh"
                castsShadows: false
                materials: [
                    c2a4_w1a_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            position: Qt.vector3d(-8.39, -0.39, -9.54)
            shape: MeshShape { source: "meshes/c1a1w1d_mesh385.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh385.mesh"
                castsShadows: false
                materials: [
                    model85_c1a1w1d_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            position: Qt.vector3d(-8.38, -0.98, -9.52)
            shape: MeshShape { source: "meshes/c1a1w1d_mesh387.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh387.mesh"
                castsShadows: false
                materials: [
                    model86_c1a1w1d_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh389.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh389.mesh"
                castsShadows: false
                materials: [
                    model87_generic028_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic028_mesh391.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic028_mesh391.mesh"
                castsShadows: false
                materials: [
                    generic028_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic028_mesh393.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic028_mesh393.mesh"
                castsShadows: false
                materials: [
                    generic028_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic028_mesh395.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic028_mesh395.mesh"
                castsShadows: false
                materials: [
                    generic028_material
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
                    fifties_cmp3b_material,
                    _aelev_down_material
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
                    fifties_cmp3b_material,
                    _aelev_up_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh403.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh403.mesh"
                castsShadows: false
                materials: [
                    model93_glassblue1_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh405.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh405.mesh"
                castsShadows: false
                materials: [
                    model94_glassblue1_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a1_flr2b_mesh407.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1_flr2b_mesh407.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2b_material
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
                    c1a1w1d_material,
                    babtech_bordl9_material,
                    babtech_dr1e_material
                ]
            }
        }
        Body {
            id: _97
            objectName: "_97"
            userData: world
            shape: MeshShape { source: "meshes/_97_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_97_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_w1b_material,
                    c2a4_w1a_material,
                    _0_fifties_lgt2_material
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
                    generic015v_material,
                    _0lab1_cmpm2_material
                ]
            }
        }
        Body {
            id: _99
            objectName: "_99"
            userData: world
            shape: ConvexHullShape { source: "meshes/_99_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_99_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _100
            objectName: "_100"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh425.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh425.mesh"
                castsShadows: false
                materials: [
                    model100_glassblue1_material
                ]
            }
        }
        Body {
            id: _101
            objectName: "_101"
            userData: world
            shape: ConvexHullShape { source: "meshes/crete3_flr04_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/crete3_flr04_mesh.mesh"
                castsShadows: false
                materials: [
                    crete3_flr04_material
                ]
            }
        }
        Body {
            id: _102
            objectName: "_102"
            userData: world
            shape: ConvexHullShape { source: "meshes/_0fifties_c_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_0fifties_c_mesh.mesh"
                castsShadows: false
                materials: [
                    _0fifties_c_material
                ]
            }
        }
        Body {
            id: _103
            objectName: "_103"
            userData: world
            shape: MeshShape { source: "meshes/_rail2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail2_mesh.mesh"
                castsShadows: false
                materials: [
                    model103__rail2_material
                ]
            }
        }
        Body {
            id: _104
            objectName: "_104"
            userData: world
            shape: ConvexHullShape { source: "meshes/_104_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_104_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _105
            objectName: "_105"
            userData: world
            shape: ConvexHullShape { source: "meshes/_105_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_105_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _106
            objectName: "_106"
            userData: world
            shape: MeshShape { source: "meshes/_106_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_106_mesh.mesh"
                castsShadows: false
                materials: [
                    model106_aaatrigger_material
                ]
            }
        }
        Body {
            id: _107
            objectName: "_107"
            userData: world
            shape: ConvexHullShape { source: "meshes/_107_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_107_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _108
            objectName: "_108"
            userData: world
            shape: ConvexHullShape { source: "meshes/_108_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_108_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _109
            objectName: "_109"
            userData: world
            shape: MeshShape { source: "meshes/c1a1_gad4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1_gad4_mesh.mesh"
                castsShadows: false
                materials: [
                    model109_c1a1_gad4_material
                ]
            }
        }
        Body {
            id: _110
            objectName: "_110"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh447.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh447.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _111
            objectName: "_111"
            userData: world
            shape: MeshShape { source: "meshes/_111_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_111_mesh.mesh"
                castsShadows: false
                materials: [
                    model111_aaatrigger_material
                ]
            }
        }
        Body {
            id: _112
            objectName: "_112"
            userData: world
            shape: MeshShape { source: "meshes/_112_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_112_mesh.mesh"
                castsShadows: false
                materials: [
                    model112_aaatrigger_material
                ]
            }
        }
        Body {
            id: _113
            objectName: "_113"
            userData: world
            shape: MeshShape { source: "meshes/_113_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_113_mesh.mesh"
                castsShadows: false
                materials: [
                    model113_aaatrigger_material
                ]
            }
        }
        Body {
            id: _114
            objectName: "_114"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a4_brd2a_mesh455.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a4_brd2a_mesh455.mesh"
                castsShadows: false
                materials: [
                    c2a4_brd2a_material
                ]
            }
        }
        Body {
            id: _115
            objectName: "_115"
            userData: world
            shape: MeshShape { source: "meshes/_115_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_115_mesh.mesh"
                castsShadows: false
                materials: [
                    crete3_flr04_material,
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _116
            objectName: "_116"
            userData: world
            shape: MeshShape { source: "meshes/_116_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_116_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material,
                    _0_fifties_cau_material
                ]
            }
        }
        Body {
            id: _117
            objectName: "_117"
            userData: world
            shape: MeshShape { source: "meshes/_117_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_117_mesh.mesh"
                castsShadows: false
                materials: [
                    model117_fifties_cmp3b_material,
                    model117__rail2_material
                ]
            }
        }
        Body {
            id: _118
            objectName: "_118"
            userData: world
            shape: MeshShape { source: "meshes/_grate2_mesh465.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2_mesh465.mesh"
                castsShadows: false
                materials: [
                    model118__grate2_material
                ]
            }
        }
        Body {
            id: _119
            objectName: "_119"
            userData: world
            shape: MeshShape { source: "meshes/_119_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_119_mesh.mesh"
                castsShadows: false
                materials: [
                    model119_fifties_cmp3b_material,
                    model119__rail2_material
                ]
            }
        }
        Body {
            id: _120
            objectName: "_120"
            userData: world
            shape: MeshShape { source: "meshes/_120_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_120_mesh.mesh"
                castsShadows: false
                materials: [
                    model120_c2a4c2_material,
                    model120__grate2_material
                ]
            }
        }
        Body {
            id: _121
            objectName: "_121"
            userData: world
            shape: MeshShape { source: "meshes/_grate2_mesh471.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2_mesh471.mesh"
                castsShadows: false
                materials: [
                    model121__grate2_material
                ]
            }
        }
        Body {
            id: _122
            objectName: "_122"
            userData: world
            shape: MeshShape { source: "meshes/_grate2_mesh473.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2_mesh473.mesh"
                castsShadows: false
                materials: [
                    model122__grate2_material
                ]
            }
        }
        Body {
            id: _123
            objectName: "_123"
            userData: world
            shape: ConvexHullShape { source: "meshes/_123_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_123_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _124
            objectName: "_124"
            userData: world
            shape: MeshShape { source: "meshes/_124_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_124_mesh.mesh"
                castsShadows: false
                materials: [
                    model124_fifties_cmp3b_material,
                    model124__ladder2_material
                ]
            }
        }
        Body {
            id: _125
            objectName: "_125"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh481.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh481.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
    }

    // Animations:
}
