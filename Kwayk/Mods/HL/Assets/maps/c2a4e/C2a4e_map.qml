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
    property alias model_126: _126
    property alias model_127: _127
    property alias model_128: _128
    property alias model_129: _129
    // Resources
    Texture {
        id: images_drkmtlt_wall08b_png_texture
        objectName: "images/drkmtlt_wall08b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_wall08b.png"
    }
    Texture {
        id: images_crate02b_png_texture
        objectName: "images/crate02b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate02b.png"
    }
    Texture {
        id: images_lab1_brd3c_png_texture
        objectName: "images/lab1_brd3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3c.png"
    }
    Texture {
        id: images_c2a4x_dr5_png_texture
        objectName: "images/c2a4x_dr5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_dr5.png"
    }
    Texture {
        id: images_lab1_bluxflr1_png_texture
        objectName: "images/lab1_bluxflr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_bluxflr1.png"
    }
    Texture {
        id: images_generic104b_png_texture
        objectName: "images/generic104b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104b.png"
    }
    Texture {
        id: images_generic102b_png_texture
        objectName: "images/generic102b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic102b.png"
    }
    Texture {
        id: images_generic028c_png_texture
        objectName: "images/generic028c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028c.png"
    }
    Texture {
        id: images_generic015v_png_texture
        objectName: "images/generic015v.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_freezerc2_png_texture
        objectName: "images/freezerc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerc2.png"
    }
    Texture {
        id: images_fifties_wall14u_png_texture
        objectName: "images/fifties_wall14u.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_wall14u.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_elev1_trim_png_texture
        objectName: "images/elev1_trim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_trim.png"
    }
    Texture {
        id: images_lab1_cmpm6_png_texture
        objectName: "images/lab1_cmpm6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cmpm6.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_crete4_flr02d_png_texture
        objectName: "images/crete4_flr02d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr02d.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_crete2_flr03c_png_texture
        objectName: "images/crete2_flr03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03c.png"
    }
    Texture {
        id: images_c2a4_trim1_png_texture
        objectName: "images/c2a4_trim1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_trim1.png"
    }
    Texture {
        id: images_c2a4_pan4_png_texture
        objectName: "images/c2a4_pan4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_pan4.png"
    }
    Texture {
        id: images_c2a4_pan2_png_texture
        objectName: "images/c2a4_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_pan2.png"
    }
    Texture {
        id: images__light5a_png_texture
        objectName: "images/~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light5a.png"
    }
    Texture {
        id: images_c2a4_flr6_png_texture
        objectName: "images/c2a4_flr6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_flr6.png"
    }
    Texture {
        id: images_c2a4_flr4_png_texture
        objectName: "images/c2a4_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_flr4.png"
    }
    Texture {
        id: images_c2a4_c2_png_texture
        objectName: "images/c2a4_c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_c2.png"
    }
    Texture {
        id: images_c2a4_brd1y3_png_texture
        objectName: "images/c2a4_brd1y3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd1y3.png"
    }
    Texture {
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_sign87_png_texture
        objectName: "images/sign87.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign87.png"
    }
    Texture {
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
    }
    Texture {
        id: images_sign86_png_texture
        objectName: "images/sign86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign86.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_sign62_png_texture
        objectName: "images/sign62.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign62.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images_tnnl_w1b_png_texture
        objectName: "images/tnnl_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w1b.png"
    }
    Texture {
        id: images_out_wall2c_png_texture
        objectName: "images/out_wall2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall2c.png"
    }
    Texture {
        id: images_lab5_c2d_png_texture
        objectName: "images/lab5_c2d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2d.png"
    }
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images_lab1_trim1_png_texture
        objectName: "images/lab1_trim1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim1.png"
    }
    Texture {
        id: images__0lab1_comp10e_png_texture
        objectName: "images/+0lab1_comp10e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp10e.png"
    }
    Texture {
        id: images_lab1_flr8d_png_texture
        objectName: "images/lab1_flr8d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_flr8d.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_lab1_flr4c_png_texture
        objectName: "images/lab1_flr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_flr4c.png"
    }
    Texture {
        id: images_lab1_comp8_png_texture
        objectName: "images/lab1_comp8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp8.png"
    }
    Texture {
        id: images__light5e_png_texture
        objectName: "images/~light5e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light5e.png"
    }
    Texture {
        id: images_lab1_comp3e_png_texture
        objectName: "images/lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3e.png"
    }
    Texture {
        id: images_lab1_comp3d_png_texture
        objectName: "images/lab1_comp3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3d.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images_lab1_comp3b_png_texture
        objectName: "images/lab1_comp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3b.png"
    }
    Texture {
        id: images_lab1_comp3a_png_texture
        objectName: "images/lab1_comp3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3a.png"
    }
    Texture {
        id: images__trn_lt1_png_texture
        objectName: "images/~trn_lt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~trn_lt1.png"
    }
    Texture {
        id: images_lab1_comp10a_png_texture
        objectName: "images/lab1_comp10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10a.png"
    }
    Texture {
        id: images__0c2a4d_panel_png_texture
        objectName: "images/-0c2a4d_panel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4d_panel.png"
    }
    Texture {
        id: images_c2a4xc2_png_texture
        objectName: "images/c2a4xc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4xc2.png"
    }
    Texture {
        id: images_bcrate09b_png_texture
        objectName: "images/bcrate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09b.png"
    }
    Texture {
        id: images_c2a4e_w1c_png_texture
        objectName: "images/c2a4e_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1c.png"
    }
    Texture {
        id: images__grate2a_png_texture
        objectName: "images/_grate2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2a.png"
    }
    Texture {
        id: images_c2a4e_w1b_png_texture
        objectName: "images/c2a4e_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1b.png"
    }
    Texture {
        id: images_bcrate09c_png_texture
        objectName: "images/bcrate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09c.png"
    }
    Texture {
        id: images_c1a1_gad1_png_texture
        objectName: "images/c1a1_gad1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad1.png"
    }
    Texture {
        id: images_c1a1dooredge_png_texture
        objectName: "images/c1a1dooredge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1dooredge.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__2lab3_flr1b_png_texture
        objectName: "images/-2lab3_flr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2lab3_flr1b.png"
    }
    Texture {
        id: images__0c2a4_pan2_png_texture
        objectName: "images/-0c2a4_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4_pan2.png"
    }
    Texture {
        id: images__0c2a4_pan1_png_texture
        objectName: "images/-0c2a4_pan1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4_pan1.png"
    }
    Texture {
        id: images_c2a4x_pan3_png_texture
        objectName: "images/c2a4x_pan3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_pan3.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images_crate10_png_texture
        objectName: "images/crate10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate10.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images_crate13_png_texture
        objectName: "images/crate13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate13.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images_c2a4x_dr4_png_texture
        objectName: "images/c2a4x_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_dr4.png"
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
        id: images__0_c2a4_cmp1_png_texture
        objectName: "images/+0~c2a4_cmp1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~c2a4_cmp1.png"
    }
    Texture {
        id: images_c2a4x_brd2a_png_texture
        objectName: "images/c2a4x_brd2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_brd2a.png"
    }
    Texture {
        id: images_c2a4x_c3_png_texture
        objectName: "images/c2a4x_c3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_c3.png"
    }
    Texture {
        id: images_c2a4x_glu_png_texture
        objectName: "images/c2a4x_glu.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_glu.png"
    }
    Texture {
        id: images__0button1_png_texture
        objectName: "images/+0button1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button1.png"
    }
    Texture {
        id: images_c2a4x_brd2b_png_texture
        objectName: "images/c2a4x_brd2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_brd2b.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images_c2a4x_h2e4_png_texture
        objectName: "images/c2a4x_h2e4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_h2e4.png"
    }
    Texture {
        id: images__rail2_png_texture
        objectName: "images/_rail2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail2.png"
    }
    Texture {
        id: images_c2a4x_c1_png_texture
        objectName: "images/c2a4x_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_c1.png"
    }
    Texture {
        id: images_c2a4x_h2e2_png_texture
        objectName: "images/c2a4x_h2e2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_h2e2.png"
    }
    Texture {
        id: images__abutton1_png_texture
        objectName: "images/+abutton1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton1.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images__0lab1_comp9a2_png_texture
        objectName: "images/+0lab1_comp9a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp9a2.png"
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
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model4__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model5__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model6__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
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
        id: model9_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model10_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model11_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model12_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model13_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model14_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model15_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model16_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model18__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model19__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model20__0_generic65_material
        objectName: "+0~generic65"
        frameMaps: [{ colorMap: images__0_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic65_png_texture }]
    }
    BrushMaterial {
        id: model20_c2a4_pan2_material
        objectName: "c2a4_pan2"
        frameMaps: [{ colorMap: images_c2a4_pan2_png_texture }]
    }
    BrushMaterial {
        id: model21__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model25__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model26__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model27__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model28__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model31_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model51_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model58_c2a4_flr4_material
        objectName: "c2a4_flr4"
        frameMaps: [{ colorMap: images_c2a4_flr4_png_texture }]
    }
    BrushMaterial {
        id: model58__light5a_material
        objectName: "~light5a"
        frameMaps: [{ colorMap: images__light5a_png_texture }]
    }
    BrushMaterial {
        id: model59_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model60_c2a4_flr4_material
        objectName: "c2a4_flr4"
        frameMaps: [{ colorMap: images_c2a4_flr4_png_texture }]
    }
    BrushMaterial {
        id: model60__light5a_material
        objectName: "~light5a"
        frameMaps: [{ colorMap: images__light5a_png_texture }]
    }
    BrushMaterial {
        id: model61_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model78_crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: model78__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model79_crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: model79__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model82__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model82_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model83__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model85__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model85_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model86__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model91__0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: model91_lab1_flr4c_material
        objectName: "lab1_flr4c"
        frameMaps: [{ colorMap: images_lab1_flr4c_png_texture }]
    }
    BrushMaterial {
        id: model92__0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: model92_lab1_flr4c_material
        objectName: "lab1_flr4c"
        frameMaps: [{ colorMap: images_lab1_flr4c_png_texture }]
    }
    BrushMaterial {
        id: model93__0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: model93_lab1_flr4c_material
        objectName: "lab1_flr4c"
        frameMaps: [{ colorMap: images_lab1_flr4c_png_texture }]
    }
    BrushMaterial {
        id: model94__0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: model94_lab1_flr4c_material
        objectName: "lab1_flr4c"
        frameMaps: [{ colorMap: images_lab1_flr4c_png_texture }]
    }
    BrushMaterial {
        id: model97_red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: model98_red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: model104__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model104_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model110_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model120_c2a4_pan2_material
        objectName: "c2a4_pan2"
        frameMaps: [{ colorMap: images_c2a4_pan2_png_texture }]
    }
    BrushMaterial {
        id: model121_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model126_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model127_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model128_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model129_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: _0_c2a4_cmp1_material
        objectName: "+0~c2a4_cmp1"
        frameMaps: [{ colorMap: images__0_c2a4_cmp1_png_texture }]
        frameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: _light5a_material
        objectName: "~light5a"
        frameMaps: [{ colorMap: images__light5a_png_texture }]
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: crate02b_material
        objectName: "crate02b"
        frameMaps: [{ colorMap: images_crate02b_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: bcrate09c_material
        objectName: "bcrate09c"
        frameMaps: [{ colorMap: images_bcrate09c_png_texture }]
    }
    BrushMaterial {
        id: _0button1_material
        objectName: "+0button1"
        frameMaps: [{ colorMap: images__0button1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton1_png_texture }]
    }
    BrushMaterial {
        id: bcrate09b_material
        objectName: "bcrate09b"
        frameMaps: [{ colorMap: images_bcrate09b_png_texture }]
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
        id: _0lab1_comp10e_material
        objectName: "+0lab1_comp10e"
        frameMaps: [{ colorMap: images__0lab1_comp10e_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: _0generic_113_material
        objectName: "+0generic_113"
        frameMaps: [{ colorMap: images__0generic_113_png_texture }]
        frameCount: 2
        alternateFrameMaps: [{ colorMap: images__ageneric_113_png_texture }]
        frameDuration: 100
    }
    BrushMaterial {
        id: generic015v_material
        objectName: "generic015v"
        frameMaps: [{ colorMap: images_generic015v_png_texture }]
    }
    BrushMaterial {
        id: c2a4_c2_material
        objectName: "c2a4_c2"
        frameMaps: [{ colorMap: images_c2a4_c2_png_texture }]
    }
    BrushMaterial {
        id: c2a4_flr4_material
        objectName: "c2a4_flr4"
        frameMaps: [{ colorMap: images_c2a4_flr4_png_texture }]
    }
    BrushMaterial {
        id: c2a4_flr6_material
        objectName: "c2a4_flr6"
        frameMaps: [{ colorMap: images_c2a4_flr6_png_texture }]
    }
    BrushMaterial {
        id: c2a4_pan2_material
        objectName: "c2a4_pan2"
        frameMaps: [{ colorMap: images_c2a4_pan2_png_texture }]
    }
    BrushMaterial {
        id: c2a4_pan4_material
        objectName: "c2a4_pan4"
        frameMaps: [{ colorMap: images_c2a4_pan4_png_texture }]
    }
    BrushMaterial {
        id: c2a4_trim1_material
        objectName: "c2a4_trim1"
        frameMaps: [{ colorMap: images_c2a4_trim1_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr02d_material
        objectName: "crete4_flr02d"
        frameMaps: [{ colorMap: images_crete4_flr02d_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_wall08b_material
        objectName: "drkmtlt_wall08b"
        frameMaps: [{ colorMap: images_drkmtlt_wall08b_png_texture }]
    }
    BrushMaterial {
        id: elev1_trim_material
        objectName: "elev1_trim"
        frameMaps: [{ colorMap: images_elev1_trim_png_texture }]
    }
    BrushMaterial {
        id: fifties_wall14u_material
        objectName: "fifties_wall14u"
        frameMaps: [{ colorMap: images_fifties_wall14u_png_texture }]
    }
    BrushMaterial {
        id: freezerc2_material
        objectName: "freezerc2"
        frameMaps: [{ colorMap: images_freezerc2_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd1y3_material
        objectName: "c2a4_brd1y3"
        frameMaps: [{ colorMap: images_c2a4_brd1y3_png_texture }]
    }
    BrushMaterial {
        id: generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: generic102b_material
        objectName: "generic102b"
        frameMaps: [{ colorMap: images_generic102b_png_texture }]
    }
    BrushMaterial {
        id: generic104b_material
        objectName: "generic104b"
        frameMaps: [{ colorMap: images_generic104b_png_texture }]
    }
    BrushMaterial {
        id: lab1_bluxflr1_material
        objectName: "lab1_bluxflr1"
        frameMaps: [{ colorMap: images_lab1_bluxflr1_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3c_material
        objectName: "lab1_brd3c"
        frameMaps: [{ colorMap: images_lab1_brd3c_png_texture }]
    }
    BrushMaterial {
        id: lab1_cmpm6_material
        objectName: "lab1_cmpm6"
        frameMaps: [{ colorMap: images_lab1_cmpm6_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10a_material
        objectName: "lab1_comp10a"
        frameMaps: [{ colorMap: images_lab1_comp10a_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3a_material
        objectName: "lab1_comp3a"
        frameMaps: [{ colorMap: images_lab1_comp3a_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3b_material
        objectName: "lab1_comp3b"
        frameMaps: [{ colorMap: images_lab1_comp3b_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3d_material
        objectName: "lab1_comp3d"
        frameMaps: [{ colorMap: images_lab1_comp3d_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3e_material
        objectName: "lab1_comp3e"
        frameMaps: [{ colorMap: images_lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp8_material
        objectName: "lab1_comp8"
        frameMaps: [{ colorMap: images_lab1_comp8_png_texture }]
    }
    BrushMaterial {
        id: c1a1dooredge_material
        objectName: "c1a1dooredge"
        frameMaps: [{ colorMap: images_c1a1dooredge_png_texture }]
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
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: _2lab1_comp9a2_material
        objectName: "+2lab1_comp9a2"
        frameMaps: [{ colorMap: images__0lab1_comp9a2_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: _a_fifts_lght5_material
        objectName: "+a~fifts_lght5"
        frameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: _a_generic86_material
        objectName: "+a~generic86"
        frameMaps: [{ colorMap: images__a_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4d_panel_material
        objectName: "-0c2a4d_panel"
        frameMaps: [{ colorMap: images__0c2a4d_panel_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4_pan1_material
        objectName: "-0c2a4_pan1"
        frameMaps: [{ colorMap: images__0c2a4_pan1_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4_pan2_material
        objectName: "-0c2a4_pan2"
        frameMaps: [{ colorMap: images__0c2a4_pan2_png_texture }]
    }
    BrushMaterial {
        id: _2lab3_flr1b_material
        objectName: "-2lab3_flr1b"
        frameMaps: [{ colorMap: images__2lab3_flr1b_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: lab1_flr4c_material
        objectName: "lab1_flr4c"
        frameMaps: [{ colorMap: images_lab1_flr4c_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad1_material
        objectName: "c1a1_gad1"
        frameMaps: [{ colorMap: images_c1a1_gad1_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1c_material
        objectName: "c2a4e_w1c"
        frameMaps: [{ colorMap: images_c2a4e_w1c_png_texture }]
    }
    BrushMaterial {
        id: c2a4xc2_material
        objectName: "c2a4xc2"
        frameMaps: [{ colorMap: images_c2a4xc2_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_brd2a_material
        objectName: "c2a4x_brd2a"
        frameMaps: [{ colorMap: images_c2a4x_brd2a_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_brd2b_material
        objectName: "c2a4x_brd2b"
        frameMaps: [{ colorMap: images_c2a4x_brd2b_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_c1_material
        objectName: "c2a4x_c1"
        frameMaps: [{ colorMap: images_c2a4x_c1_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_c3_material
        objectName: "c2a4x_c3"
        frameMaps: [{ colorMap: images_c2a4x_c3_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_glu_material
        objectName: "c2a4x_glu"
        frameMaps: [{ colorMap: images_c2a4x_glu_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_h2e2_material
        objectName: "c2a4x_h2e2"
        frameMaps: [{ colorMap: images_c2a4x_h2e2_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_h2e4_material
        objectName: "c2a4x_h2e4"
        frameMaps: [{ colorMap: images_c2a4x_h2e4_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_pan3_material
        objectName: "c2a4x_pan3"
        frameMaps: [{ colorMap: images_c2a4x_pan3_png_texture }]
    }
    BrushMaterial {
        id: _grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: _rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: _0_generic65_material
        objectName: "+0~generic65"
        frameMaps: [{ colorMap: images__0_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic65_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_dr4_material
        objectName: "c2a4x_dr4"
        frameMaps: [{ colorMap: images_c2a4x_dr4_png_texture }]
    }
    BrushMaterial {
        id: _light5e_material
        objectName: "~light5e"
        frameMaps: [{ colorMap: images__light5e_png_texture }]
    }
    BrushMaterial {
        id: lab1_flr8d_material
        objectName: "lab1_flr8d"
        frameMaps: [{ colorMap: images_lab1_flr8d_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim1_material
        objectName: "lab1_trim1"
        frameMaps: [{ colorMap: images_lab1_trim1_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2d_material
        objectName: "lab5_c2d"
        frameMaps: [{ colorMap: images_lab5_c2d_png_texture }]
    }
    BrushMaterial {
        id: out_wall2c_material
        objectName: "out_wall2c"
        frameMaps: [{ colorMap: images_out_wall2c_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: sign62_material
        objectName: "sign62"
        frameMaps: [{ colorMap: images_sign62_png_texture }]
    }
    BrushMaterial {
        id: sign86_material
        objectName: "sign86"
        frameMaps: [{ colorMap: images_sign86_png_texture }]
    }
    BrushMaterial {
        id: sign87_material
        objectName: "sign87"
        frameMaps: [{ colorMap: images_sign87_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w1b_material
        objectName: "tnnl_w1b"
        frameMaps: [{ colorMap: images_tnnl_w1b_png_texture }]
    }
    BrushMaterial {
        id: _light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: _trn_lt1_material
        objectName: "~trn_lt1"
        frameMaps: [{ colorMap: images__trn_lt1_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_dr5_material
        objectName: "c2a4x_dr5"
        frameMaps: [{ colorMap: images_c2a4x_dr5_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a4e_root
        objectName: "c2a4e_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a4e_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a4e
                castsShadows: false
                objectName: "c2a4e"
                source: "meshes/c2a4e_mesh.mesh"
                materials: [
                    _0lab1_comp10e_material,
                    _0_fifties_lgt2_material,
                    _0_fifts_lght01_material,
                    _0_fifts_lght5_material,
                    _0_generic86_material,
                    _0_generic86b_material,
                    _2lab1_comp9a2_material,
                    _a_fifts_lght5_material,
                    _a_generic86_material,
                    _0c2a4d_panel_material,
                    _0c2a4_pan1_material,
                    _0c2a4_pan2_material,
                    _2lab3_flr1b_material,
                    black_material,
                    c1a1dooredge_material,
                    c1a1_gad1_material,
                    c2a4e_w1b_material,
                    c2a4e_w1c_material,
                    c2a4xc2_material,
                    c2a4x_brd2a_material,
                    c2a4x_brd2b_material,
                    c2a4x_c1_material,
                    c2a4x_c3_material,
                    c2a4x_glu_material,
                    c2a4x_h2e2_material,
                    c2a4x_h2e4_material,
                    c2a4x_pan3_material,
                    c2a4_brd1y3_material,
                    c2a4_c2_material,
                    c2a4_flr4_material,
                    c2a4_flr6_material,
                    c2a4_pan2_material,
                    c2a4_pan4_material,
                    c2a4_trim1_material,
                    crete2_flr03c_material,
                    crete3_flr04_material,
                    crete4_flr02d_material,
                    drkmtlt_wall08b_material,
                    elev1_trim_material,
                    fifties_wall14u_material,
                    freezerc2_material,
                    generic015v_material,
                    generic028c_material,
                    generic102b_material,
                    generic104b_material,
                    lab1_bluxflr1_material,
                    lab1_brd3c_material,
                    lab1_cmpm6_material,
                    lab1_comp10a_material,
                    lab1_comp3a_material,
                    lab1_comp3b_material,
                    lab1_comp3d_material,
                    lab1_comp3e_material,
                    lab1_comp8_material,
                    lab1_flr4c_material,
                    lab1_flr8d_material,
                    lab1_trim1_material,
                    lab5_c2d_material,
                    out_wall2c_material,
                    red_material,
                    sign62_material,
                    sign86_material,
                    sign87_material,
                    sky_material,
                    stripes2_material,
                    tnnl_w1b_material,
                    _light3b_material,
                    _light3c_material,
                    _light5e_material,
                    _spotyellow_material,
                    _trn_lt1_material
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
                    c2a4x_dr5_material,
                    c2a4x_glu_material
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
                    c2a4x_dr5_material,
                    c2a4x_glu_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: ConvexHullShape { source: "meshes/_3_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_3_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model4__grate4a_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh161.mesh"
                castsShadows: false
                materials: [
                    model5__grate4a_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh163.mesh"
                castsShadows: false
                materials: [
                    model6__grate4a_material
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
            shape: MeshShape { source: "meshes/generic028c_mesh167.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh167.mesh"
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
            shape: MeshShape { source: "meshes/generic028c_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh169.mesh"
                castsShadows: false
                materials: [
                    model9_generic028c_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh171.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh171.mesh"
                castsShadows: false
                materials: [
                    model10_generic028c_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh173.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh173.mesh"
                castsShadows: false
                materials: [
                    model11_generic028c_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh175.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh175.mesh"
                castsShadows: false
                materials: [
                    model12_generic028c_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh177.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh177.mesh"
                castsShadows: false
                materials: [
                    model13_generic028c_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh179.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh179.mesh"
                castsShadows: false
                materials: [
                    model14_generic028c_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh181.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh181.mesh"
                castsShadows: false
                materials: [
                    model15_generic028c_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh183.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh183.mesh"
                castsShadows: false
                materials: [
                    model16_generic028c_material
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
            shape: MeshShape { source: "meshes/_rail2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail2_mesh.mesh"
                castsShadows: false
                materials: [
                    model18__rail2_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/_rail2_mesh191.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail2_mesh191.mesh"
                castsShadows: false
                materials: [
                    model19__rail2_material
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
                    model20__0_generic65_material,
                    model20_c2a4_pan2_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh.mesh"
                castsShadows: false
                materials: [
                    model21__grate2a_material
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
                    c2a4x_dr5_material,
                    c2a4x_glu_material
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
                    c2a4x_dr5_material,
                    c2a4x_glu_material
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
            shape: MeshShape { source: "meshes/_grate2a_mesh207.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh207.mesh"
                castsShadows: false
                materials: [
                    model25__grate2a_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh209.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh209.mesh"
                castsShadows: false
                materials: [
                    model26__grate2a_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh211.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh211.mesh"
                castsShadows: false
                materials: [
                    model27__grate2a_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh213.mesh"
                castsShadows: false
                materials: [
                    model28__grate2a_material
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
                    c2a4x_dr5_material,
                    c2a4x_glu_material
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
                    crete3_flr04_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh219.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh219.mesh"
                castsShadows: false
                materials: [
                    model31_generic028c_material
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
                    c2a4x_dr4_material,
                    c2a4x_glu_material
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
                    c2a4x_glu_material,
                    c2a4x_h2e2_material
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
                    c2a4x_dr5_material,
                    c2a4x_glu_material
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
                    c2a4x_dr5_material,
                    c2a4x_glu_material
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
                    crete3_flr04_material,
                    stripes2_material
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
                    crete3_flr04_material,
                    stripes2_material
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
            shape: MeshShape { source: "meshes/_41_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_41_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4x_dr4_material,
                    c2a4x_glu_material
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
                    c2a4x_dr4_material,
                    c2a4x_glu_material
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
                    c2a4x_dr4_material,
                    c2a4x_glu_material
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
                    c2a4x_dr4_material,
                    c2a4x_glu_material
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
                    c2a4x_dr5_material,
                    c2a4x_glu_material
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
                    c2a4xc2_material,
                    c2a4x_dr4_material,
                    c2a4x_glu_material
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
                    c2a4xc2_material,
                    c2a4x_dr4_material,
                    c2a4x_glu_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: ConvexHullShape { source: "meshes/_48_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_48_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: ConvexHullShape { source: "meshes/_49_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_49_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            position: Qt.vector3d(10.88, 1.68, 0)
            shape: MeshShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_generic86_material,
                    _2lab3_flr1b_material,
                    c2a4e_w1b_material,
                    out_wall2c_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            position: Qt.vector3d(10.88, 1.98, 0)
            shape: MeshShape { source: "meshes/generic028c_mesh261.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh261.mesh"
                castsShadows: false
                materials: [
                    model51_generic028c_material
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
                    c2a4xc2_material,
                    c2a4x_dr4_material,
                    c2a4x_glu_material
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
                    c2a4xc2_material,
                    c2a4x_dr4_material,
                    c2a4x_glu_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            position: Qt.vector3d(-13.12, 0.8, 15.36)
            shape: MeshShape { source: "meshes/_54_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    _0c2a4_pan1_material,
                    generic028c_material,
                    generic104b_material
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
                    _0_c2a4_cmp1_material,
                    generic102b_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            position: Qt.vector3d(-13.12, 1.12, 15.36)
            shape: MeshShape { source: "meshes/_56_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_56_mesh.mesh"
                castsShadows: false
                materials: [
                    generic028c_material,
                    generic104b_material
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
                    c2a4e_w1b_material,
                    c2a4_pan2_material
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
                    model58_c2a4_flr4_material,
                    model58__light5a_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh281.mesh"
                castsShadows: false
                materials: [
                    model59_generic028c_material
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
                    model60_c2a4_flr4_material,
                    model60__light5a_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh285.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh285.mesh"
                castsShadows: false
                materials: [
                    model61_generic028c_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            shape: MeshShape { source: "meshes/crate02b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate02b_mesh.mesh"
                castsShadows: false
                materials: [
                    crate02b_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/crate02b_mesh301.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate02b_mesh301.mesh"
                castsShadows: false
                materials: [
                    crate02b_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/crate02b_mesh303.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate02b_mesh303.mesh"
                castsShadows: false
                materials: [
                    crate02b_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/crate02b_mesh305.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate02b_mesh305.mesh"
                castsShadows: false
                materials: [
                    crate02b_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: ConvexHullShape { source: "meshes/_69_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_69_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    _0recharge_material,
                    black_material,
                    rechargeedge1_material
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
                    _0generic_113_material,
                    c2a4x_glu_material,
                    elev1_trim_material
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
                    _0lab1_comp10e_material,
                    _0c2a4_pan2_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/crate02b_mesh321.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate02b_mesh321.mesh"
                castsShadows: false
                materials: [
                    crate02b_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/crate02b_mesh323.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate02b_mesh323.mesh"
                castsShadows: false
                materials: [
                    crate02b_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: ConvexHullShape { source: "meshes/_75_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_75_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/red_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/red_mesh.mesh"
                castsShadows: false
                materials: [
                    red_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh329.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh329.mesh"
                castsShadows: false
                materials: [
                    generic028c_material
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
                    model78_crete3_flr04_material,
                    model78__grate4a_material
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
                    model79_crete3_flr04_material,
                    model79__grate4a_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a4_flr6_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a4_flr6_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4_flr6_material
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
                    _0lab1_comp10e_material,
                    elev1_trim_material,
                    generic028c_material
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
                    model82__0_fifties_lgt2_material,
                    model82_generic028c_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/_0_fifties_lgt2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_fifties_lgt2_mesh.mesh"
                castsShadows: false
                materials: [
                    model83__0_fifties_lgt2_material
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
                    _0lab1_comp10e_material,
                    elev1_trim_material,
                    generic028c_material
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
                    model85__0_fifties_lgt2_material,
                    model85_generic028c_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: MeshShape { source: "meshes/_0_fifties_lgt2_mesh347.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_fifties_lgt2_mesh347.mesh"
                castsShadows: false
                materials: [
                    model86__0_fifties_lgt2_material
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
                    _0lab1_comp10e_material,
                    _0c2a4_pan1_material,
                    generic028c_material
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
                    _2lab1_comp9a2_material,
                    _0c2a4_pan1_material,
                    generic028c_material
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
                    _0lab1_comp10e_material,
                    _0c2a4_pan1_material,
                    generic028c_material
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
                    _2lab1_comp9a2_material,
                    _0c2a4_pan1_material,
                    generic028c_material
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
                    model91__0_fifts_lght5_material,
                    model91_lab1_flr4c_material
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
                    model92__0_fifts_lght5_material,
                    model92_lab1_flr4c_material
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
                    model93__0_fifts_lght5_material,
                    model93_lab1_flr4c_material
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
                    model94__0_fifts_lght5_material,
                    model94_lab1_flr4c_material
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
                    _0_fifties_lgt2_material,
                    generic028c_material,
                    _light5a_material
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
                    _0_fifties_lgt2_material,
                    generic028c_material,
                    _light5a_material
                ]
            }
        }
        Body {
            id: _97
            objectName: "_97"
            userData: world
            shape: MeshShape { source: "meshes/red_mesh369.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/red_mesh369.mesh"
                castsShadows: false
                materials: [
                    model97_red_material
                ]
            }
        }
        Body {
            id: _98
            objectName: "_98"
            userData: world
            shape: MeshShape { source: "meshes/red_mesh371.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/red_mesh371.mesh"
                castsShadows: false
                materials: [
                    model98_red_material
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
                    crete3_flr04_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _100
            objectName: "_100"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_wall08b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_wall08b_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_wall08b_material
                ]
            }
        }
        Body {
            id: _101
            objectName: "_101"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_wall08b_mesh377.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_wall08b_mesh377.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_wall08b_material
                ]
            }
        }
        Body {
            id: _102
            objectName: "_102"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_wall08b_mesh379.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_wall08b_mesh379.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_wall08b_material
                ]
            }
        }
        Body {
            id: _103
            objectName: "_103"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_wall08b_mesh381.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_wall08b_mesh381.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_wall08b_material
                ]
            }
        }
        Body {
            id: _104
            objectName: "_104"
            userData: world
            shape: MeshShape { source: "meshes/_104_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_104_mesh.mesh"
                castsShadows: false
                materials: [
                    model104__0_fifties_lgt2_material,
                    model104_generic028c_material
                ]
            }
        }
        Body {
            id: _105
            objectName: "_105"
            userData: world
            position: Qt.vector3d(-7.84, 4.52, 4.8)
            shape: MeshShape { source: "meshes/generic028c_mesh385.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh385.mesh"
                castsShadows: false
                materials: [
                    generic028c_material
                ]
            }
        }
        Body {
            id: _106
            objectName: "_106"
            userData: world
            position: Qt.vector3d(-7.68, 4.52, 4.64)
            shape: MeshShape { source: "meshes/generic028c_mesh387.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh387.mesh"
                castsShadows: false
                materials: [
                    generic028c_material
                ]
            }
        }
        Body {
            id: _107
            objectName: "_107"
            userData: world
            position: Qt.vector3d(-7.68, 4.52, 4.96)
            shape: MeshShape { source: "meshes/generic028c_mesh389.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh389.mesh"
                castsShadows: false
                materials: [
                    generic028c_material
                ]
            }
        }
        Body {
            id: _108
            objectName: "_108"
            userData: world
            position: Qt.vector3d(-7.52, 4.52, 4.8)
            shape: MeshShape { source: "meshes/generic028c_mesh391.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh391.mesh"
                castsShadows: false
                materials: [
                    generic028c_material
                ]
            }
        }
        Body {
            id: _109
            objectName: "_109"
            userData: world
            shape: MeshShape { source: "meshes/_109_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_109_mesh.mesh"
                castsShadows: false
                materials: [
                    _0button1_material,
                    _2lab3_flr1b_material
                ]
            }
        }
        Body {
            id: _110
            objectName: "_110"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh397.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh397.mesh"
                castsShadows: false
                materials: [
                    model110_generic028c_material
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
                    _0button1_material,
                    _0c2a4d_panel_material,
                    generic028c_material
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
                    bcrate09b_material,
                    bcrate09c_material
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
                    bcrate09b_material,
                    bcrate09c_material
                ]
            }
        }
        Body {
            id: _114
            objectName: "_114"
            userData: world
            shape: ConvexHullShape { source: "meshes/_114_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_114_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _115
            objectName: "_115"
            userData: world
            shape: ConvexHullShape { source: "meshes/_115_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_115_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _116
            objectName: "_116"
            userData: world
            shape: ConvexHullShape { source: "meshes/_116_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_116_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _117
            objectName: "_117"
            userData: world
            shape: ConvexHullShape { source: "meshes/_117_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_117_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _118
            objectName: "_118"
            userData: world
            shape: ConvexHullShape { source: "meshes/_118_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_118_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _119
            objectName: "_119"
            userData: world
            shape: MeshShape { source: "meshes/c2a4e_w1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a4e_w1b_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4e_w1b_material
                ]
            }
        }
        Body {
            id: _120
            objectName: "_120"
            userData: world
            shape: MeshShape { source: "meshes/c2a4_pan2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a4_pan2_mesh.mesh"
                castsShadows: false
                materials: [
                    model120_c2a4_pan2_material
                ]
            }
        }
        Body {
            id: _121
            objectName: "_121"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh423.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh423.mesh"
                castsShadows: false
                materials: [
                    model121_generic028c_material
                ]
            }
        }
        Body {
            id: _122
            objectName: "_122"
            userData: world
            shape: ConvexHullShape { source: "meshes/_122_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_122_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/crate02b_mesh429.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate02b_mesh429.mesh"
                castsShadows: false
                materials: [
                    crate02b_material
                ]
            }
        }
        Body {
            id: _125
            objectName: "_125"
            userData: world
            shape: MeshShape { source: "meshes/_125_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_125_mesh.mesh"
                castsShadows: false
                materials: [
                    crate10_material,
                    crate13_material
                ]
            }
        }
        Body {
            id: _126
            objectName: "_126"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh437.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh437.mesh"
                castsShadows: false
                materials: [
                    model126_generic028c_material
                ]
            }
        }
        Body {
            id: _127
            objectName: "_127"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh439.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh439.mesh"
                castsShadows: false
                materials: [
                    model127_generic028c_material
                ]
            }
        }
        Body {
            id: _128
            objectName: "_128"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh441.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh441.mesh"
                castsShadows: false
                materials: [
                    model128_generic028c_material
                ]
            }
        }
        Body {
            id: _129
            objectName: "_129"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh443.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh443.mesh"
                castsShadows: false
                materials: [
                    model129_generic028c_material
                ]
            }
        }
    }

    // Animations:
}
