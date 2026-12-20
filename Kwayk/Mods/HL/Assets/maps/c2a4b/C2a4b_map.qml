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
    property alias model_130: _130
    property alias model_131: _131
    property alias model_132: _132
    property alias model_133: _133
    property alias model_134: _134
    property alias model_135: _135
    // Resources
    Texture {
        id: images_babtech_dr1c_png_texture
        objectName: "images/babtech_dr1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr1c.png"
    }
    Texture {
        id: images_pfab_trsh1a_png_texture
        objectName: "images/pfab_trsh1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1a.png"
    }
    Texture {
        id: images_out_wall2c_png_texture
        objectName: "images/out_wall2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall2c.png"
    }
    Texture {
        id: images_out_box2d_png_texture
        objectName: "images/out_box2d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_box2d.png"
    }
    Texture {
        id: images_bcrate26_png_texture
        objectName: "images/bcrate26.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate26.png"
    }
    Texture {
        id: images_out_box2b_png_texture
        objectName: "images/out_box2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_box2b.png"
    }
    Texture {
        id: images_out_box2_png_texture
        objectName: "images/out_box2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_box2.png"
    }
    Texture {
        id: images_lab1_swch2_png_texture
        objectName: "images/lab1_swch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_swch2.png"
    }
    Texture {
        id: images_lab1_panelh_png_texture
        objectName: "images/lab1_panelh.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panelh.png"
    }
    Texture {
        id: images_lab1_comp9e_png_texture
        objectName: "images/lab1_comp9e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp9e.png"
    }
    Texture {
        id: images_lab1_brd3g_png_texture
        objectName: "images/lab1_brd3g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3g.png"
    }
    Texture {
        id: images_lab1_brd3c_png_texture
        objectName: "images/lab1_brd3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3c.png"
    }
    Texture {
        id: images_generic76_png_texture
        objectName: "images/generic76.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic76.png"
    }
    Texture {
        id: images_pfab_trsh1b_png_texture
        objectName: "images/pfab_trsh1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1b.png"
    }
    Texture {
        id: images_generic015h_png_texture
        objectName: "images/generic015h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015h.png"
    }
    Texture {
        id: images_generic009_png_texture
        objectName: "images/generic009.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic009.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_duct_flr02_png_texture
        objectName: "images/duct_flr02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_flr02.png"
    }
    Texture {
        id: images_crete4_flr02d_png_texture
        objectName: "images/crete4_flr02d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr02d.png"
    }
    Texture {
        id: images_crete2_wall01_png_texture
        objectName: "images/crete2_wall01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_wall01.png"
    }
    Texture {
        id: images_fifties_dr1_png_texture
        objectName: "images/fifties_dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr1.png"
    }
    Texture {
        id: images_crete2_flr03c_png_texture
        objectName: "images/crete2_flr03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03c.png"
    }
    Texture {
        id: images_c3a1_w3b_png_texture
        objectName: "images/c3a1_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w3b.png"
    }
    Texture {
        id: images_fifties_dsk5b_png_texture
        objectName: "images/fifties_dsk5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5b.png"
    }
    Texture {
        id: images_c2a4b_sign1_png_texture
        objectName: "images/c2a4b_sign1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4b_sign1.png"
    }
    Texture {
        id: images_c2a3turbine4_png_texture
        objectName: "images/c2a3turbine4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine4.png"
    }
    Texture {
        id: images_silo2_pan6_png_texture
        objectName: "images/silo2_pan6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_pan6.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_scroll_conv3_png_texture
        objectName: "images/scroll_conv3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scroll_conv3.png"
    }
    Texture {
        id: images_c2a4_conv2_png_texture
        objectName: "images/c2a4_conv2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_conv2.png"
    }
    Texture {
        id: images_c2a4_conv1_png_texture
        objectName: "images/c2a4_conv1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_conv1.png"
    }
    Texture {
        id: images_out_w8dr1_png_texture
        objectName: "images/out_w8dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w8dr1.png"
    }
    Texture {
        id: images__c2a54_png_texture
        objectName: "images/!c2a54.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!c2a54.png"
    }
    Texture {
        id: images_tnnl_swr2_png_texture
        objectName: "images/tnnl_swr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swr2.png"
    }
    Texture {
        id: images_tnnl_swr1_png_texture
        objectName: "images/tnnl_swr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swr1.png"
    }
    Texture {
        id: images_tnnl_brd1b_png_texture
        objectName: "images/tnnl_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1b.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_stain_wall06_png_texture
        objectName: "images/stain_wall06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stain_wall06.png"
    }
    Texture {
        id: images_stain_wall05_png_texture
        objectName: "images/stain_wall05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stain_wall05.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__0_metalstch2_png_texture
        objectName: "images/+0~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~metalstch2.png"
    }
    Texture {
        id: images_silo2_gad2_png_texture
        objectName: "images/silo2_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_gad2.png"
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
        id: images_sign81_png_texture
        objectName: "images/sign81.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign81.png"
    }
    Texture {
        id: images_sign74_png_texture
        objectName: "images/sign74.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign74.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_sign73b_png_texture
        objectName: "images/sign73b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign73b.png"
    }
    Texture {
        id: images_sign58_png_texture
        objectName: "images/sign58.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign58.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_sign3_png_texture
        objectName: "images/sign3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign3.png"
    }
    Texture {
        id: images__0fifties_w12_png_texture
        objectName: "images/-0fifties_w12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_w12.png"
    }
    Texture {
        id: images__0silo2_p4_png_texture
        objectName: "images/-0silo2_p4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p4.png"
    }
    Texture {
        id: images_cardboxtop1_png_texture
        objectName: "images/cardboxtop1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardboxtop1.png"
    }
    Texture {
        id: images__0silo2_p3_png_texture
        objectName: "images/-0silo2_p3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p3.png"
    }
    Texture {
        id: images__0silo2_p2b_png_texture
        objectName: "images/-0silo2_p2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2b.png"
    }
    Texture {
        id: images_fifties_dsk5a_png_texture
        objectName: "images/fifties_dsk5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5a.png"
    }
    Texture {
        id: images__0silo2_p2_png_texture
        objectName: "images/-0silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2.png"
    }
    Texture {
        id: images__0silo2_c1_png_texture
        objectName: "images/-0silo2_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_c1.png"
    }
    Texture {
        id: images__0out_c3b_png_texture
        objectName: "images/-0out_c3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_c3b.png"
    }
    Texture {
        id: images__0genpipe1_png_texture
        objectName: "images/-0genpipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0genpipe1.png"
    }
    Texture {
        id: images__0fifties_w12b_png_texture
        objectName: "images/-0fifties_w12b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_w12b.png"
    }
    Texture {
        id: images_pfab_trsh1c_png_texture
        objectName: "images/pfab_trsh1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1c.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images__0c2a4_cor2_png_texture
        objectName: "images/-0c2a4_cor2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4_cor2.png"
    }
    Texture {
        id: images_pfab_trsh1d_png_texture
        objectName: "images/pfab_trsh1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1d.png"
    }
    Texture {
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images__a_fifts_lght3_png_texture
        objectName: "images/+a~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght3.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images_fifties_dsk1_png_texture
        objectName: "images/fifties_dsk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk1.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images__0_fifts_lght3_png_texture
        objectName: "images/+0~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght3.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__0silo2_pan2_png_texture
        objectName: "images/-0silo2_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_pan2.png"
    }
    Texture {
        id: images_babtech_ceil03_png_texture
        objectName: "images/babtech_ceil03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil03.png"
    }
    Texture {
        id: images_cardbox1_png_texture
        objectName: "images/cardbox1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardbox1.png"
    }
    Texture {
        id: images_basetrim01_png_texture
        objectName: "images/basetrim01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim01.png"
    }
    Texture {
        id: images_c1a3floor02_png_texture
        objectName: "images/c1a3floor02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3floor02.png"
    }
    Texture {
        id: images_fifties_dsk5dx_png_texture
        objectName: "images/fifties_dsk5dx.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5dx.png"
    }
    Texture {
        id: images_cardboxbot1_png_texture
        objectName: "images/cardboxbot1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardboxbot1.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_c1a4b_w3_png_texture
        objectName: "images/c1a4b_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3.png"
    }
    Texture {
        id: images_cardbox4_png_texture
        objectName: "images/cardbox4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/cardbox4.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images__a_metalstch2_png_texture
        objectName: "images/+a~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~metalstch2.png"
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
        id: model29_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model29_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model29_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model29_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model30_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model30_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model30_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model30_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model31_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model31_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model31_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model31_generic015h_material
        objectName: "generic015h"
        frameMaps: [{ colorMap: images_generic015h_png_texture }]
    }
    BrushMaterial {
        id: model31_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model32_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model32_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model32_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model32_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model33_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model33_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model33_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model33_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model34_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model34_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model34_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model34_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model35_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model35_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model35_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model35_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model36_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model36_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model36_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model36_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model37_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model37_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model37_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model37_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model38_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model38_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model38_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model39_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model39_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model39_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model40_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model40_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model40_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model41_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model41_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model41_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model41_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model42_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model42_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model42_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model42_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model43_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model43_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model43_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model43_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model44_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model44_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model44_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model44_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model45_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model45_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model45_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model45_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model46_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model46_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model46_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model63__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model64__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model66__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model67__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model101__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model107__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model109__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model125_fifties_dr1_material
        objectName: "fifties_dr1"
        frameMaps: [{ colorMap: images_fifties_dr1_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5dx_material
        objectName: "fifties_dsk5dx"
        frameMaps: [{ colorMap: images_fifties_dsk5dx_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1c_material
        objectName: "pfab_trsh1c"
        frameMaps: [{ colorMap: images_pfab_trsh1c_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: cardbox4_material
        objectName: "cardbox4"
        frameMaps: [{ colorMap: images_cardbox4_png_texture }]
    }
    BrushMaterial {
        id: bcrate26_material
        objectName: "bcrate26"
        frameMaps: [{ colorMap: images_bcrate26_png_texture }]
    }
    BrushMaterial {
        id: cardboxbot1_material
        objectName: "cardboxbot1"
        frameMaps: [{ colorMap: images_cardboxbot1_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5a_material
        objectName: "fifties_dsk5a"
        frameMaps: [{ colorMap: images_fifties_dsk5a_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr1c_material
        objectName: "babtech_dr1c"
        frameMaps: [{ colorMap: images_babtech_dr1c_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5b_material
        objectName: "fifties_dsk5b"
        frameMaps: [{ colorMap: images_fifties_dsk5b_png_texture }]
    }
    BrushMaterial {
        id: cardboxtop1_material
        objectName: "cardboxtop1"
        frameMaps: [{ colorMap: images_cardboxtop1_png_texture }]
    }
    BrushMaterial {
        id: cardbox1_material
        objectName: "cardbox1"
        frameMaps: [{ colorMap: images_cardbox1_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk1_material
        objectName: "fifties_dsk1"
        frameMaps: [{ colorMap: images_fifties_dsk1_png_texture }]
    }
    BrushMaterial {
        id: _0_metalstch2_material
        objectName: "+0~metalstch2"
        frameMaps: [{ colorMap: images__0_metalstch2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_metalstch2_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr1_material
        objectName: "fifties_dr1"
        frameMaps: [{ colorMap: images_fifties_dr1_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1d_material
        objectName: "pfab_trsh1d"
        frameMaps: [{ colorMap: images_pfab_trsh1d_png_texture }]
    }
    BrushMaterial {
        id: lab1_swch2_material
        objectName: "lab1_swch2"
        frameMaps: [{ colorMap: images_lab1_swch2_png_texture }]
    }
    BrushMaterial {
        id: c2a4b_sign1_material
        objectName: "c2a4b_sign1"
        frameMaps: [{ colorMap: images_c2a4b_sign1_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w3b_material
        objectName: "c3a1_w3b"
        frameMaps: [{ colorMap: images_c3a1_w3b_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: crete2_wall01_material
        objectName: "crete2_wall01"
        frameMaps: [{ colorMap: images_crete2_wall01_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr02d_material
        objectName: "crete4_flr02d"
        frameMaps: [{ colorMap: images_crete4_flr02d_png_texture }]
    }
    BrushMaterial {
        id: duct_flr02_material
        objectName: "duct_flr02"
        frameMaps: [{ colorMap: images_duct_flr02_png_texture }]
    }
    BrushMaterial {
        id: generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: generic015h_material
        objectName: "generic015h"
        frameMaps: [{ colorMap: images_generic015h_png_texture }]
    }
    BrushMaterial {
        id: generic76_material
        objectName: "generic76"
        frameMaps: [{ colorMap: images_generic76_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3c_material
        objectName: "lab1_brd3c"
        frameMaps: [{ colorMap: images_lab1_brd3c_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3g_material
        objectName: "lab1_brd3g"
        frameMaps: [{ colorMap: images_lab1_brd3g_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp9e_material
        objectName: "lab1_comp9e"
        frameMaps: [{ colorMap: images_lab1_comp9e_png_texture }]
    }
    BrushMaterial {
        id: lab1_panelh_material
        objectName: "lab1_panelh"
        frameMaps: [{ colorMap: images_lab1_panelh_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine4_material
        objectName: "c2a3turbine4"
        frameMaps: [{ colorMap: images_c2a3turbine4_png_texture }]
    }
    BrushMaterial {
        id: out_box2_material
        objectName: "out_box2"
        frameMaps: [{ colorMap: images_out_box2_png_texture }]
    }
    BrushMaterial {
        id: out_box2b_material
        objectName: "out_box2b"
        frameMaps: [{ colorMap: images_out_box2b_png_texture }]
    }
    BrushMaterial {
        id: out_box2d_material
        objectName: "out_box2d"
        frameMaps: [{ colorMap: images_out_box2d_png_texture }]
    }
    BrushMaterial {
        id: out_wall2c_material
        objectName: "out_wall2c"
        frameMaps: [{ colorMap: images_out_wall2c_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1a_material
        objectName: "pfab_trsh1a"
        frameMaps: [{ colorMap: images_pfab_trsh1a_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1b_material
        objectName: "pfab_trsh1b"
        frameMaps: [{ colorMap: images_pfab_trsh1b_png_texture }]
    }
    BrushMaterial {
        id: sign3_material
        objectName: "sign3"
        frameMaps: [{ colorMap: images_sign3_png_texture }]
    }
    BrushMaterial {
        id: sign58_material
        objectName: "sign58"
        frameMaps: [{ colorMap: images_sign58_png_texture }]
    }
    BrushMaterial {
        id: sign73b_material
        objectName: "sign73b"
        frameMaps: [{ colorMap: images_sign73b_png_texture }]
    }
    BrushMaterial {
        id: sign74_material
        objectName: "sign74"
        frameMaps: [{ colorMap: images_sign74_png_texture }]
    }
    BrushMaterial {
        id: sign81_material
        objectName: "sign81"
        frameMaps: [{ colorMap: images_sign81_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1a_material
        objectName: "silo2_brd1a"
        frameMaps: [{ colorMap: images_silo2_brd1a_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_c1_material
        objectName: "-0silo2_c1"
        frameMaps: [{ colorMap: images__0silo2_c1_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght3_material
        objectName: "+0~fifts_lght3"
        frameMaps: [{ colorMap: images__0_fifts_lght3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght3_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght3_material
        objectName: "+a~fifts_lght3"
        frameMaps: [{ colorMap: images__a_fifts_lght3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght3_png_texture }]
    }
    BrushMaterial {
        id: _a_generic65_material
        objectName: "+a~generic65"
        frameMaps: [{ colorMap: images__a_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic65_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4_cor2_material
        objectName: "-0c2a4_cor2"
        frameMaps: [{ colorMap: images__0c2a4_cor2_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_w12_material
        objectName: "-0fifties_w12"
        frameMaps: [{ colorMap: images__0fifties_w12_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_w12b_material
        objectName: "-0fifties_w12b"
        frameMaps: [{ colorMap: images__0fifties_w12b_png_texture }]
    }
    BrushMaterial {
        id: _0genpipe1_material
        objectName: "-0genpipe1"
        frameMaps: [{ colorMap: images__0genpipe1_png_texture }]
    }
    BrushMaterial {
        id: _0out_c3b_material
        objectName: "-0out_c3b"
        frameMaps: [{ colorMap: images__0out_c3b_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1b_material
        objectName: "silo2_brd1b"
        frameMaps: [{ colorMap: images_silo2_brd1b_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2_material
        objectName: "-0silo2_p2"
        frameMaps: [{ colorMap: images__0silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2b_material
        objectName: "-0silo2_p2b"
        frameMaps: [{ colorMap: images__0silo2_p2b_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p3_material
        objectName: "-0silo2_p3"
        frameMaps: [{ colorMap: images__0silo2_p3_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p4_material
        objectName: "-0silo2_p4"
        frameMaps: [{ colorMap: images__0silo2_p4_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_pan2_material
        objectName: "-0silo2_pan2"
        frameMaps: [{ colorMap: images__0silo2_pan2_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil03_material
        objectName: "babtech_ceil03"
        frameMaps: [{ colorMap: images_babtech_ceil03_png_texture }]
    }
    BrushMaterial {
        id: basetrim01_material
        objectName: "basetrim01"
        frameMaps: [{ colorMap: images_basetrim01_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: c1a3floor02_material
        objectName: "c1a3floor02"
        frameMaps: [{ colorMap: images_c1a3floor02_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3_material
        objectName: "c1a4b_w3"
        frameMaps: [{ colorMap: images_c1a4b_w3_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: silo2_gad2_material
        objectName: "silo2_gad2"
        frameMaps: [{ colorMap: images_silo2_gad2_png_texture }]
    }
    BrushMaterial {
        id: silo2_pan6_material
        objectName: "silo2_pan6"
        frameMaps: [{ colorMap: images_silo2_pan6_png_texture }]
    }
    BrushMaterial {
        id: stain_wall05_material
        objectName: "stain_wall05"
        frameMaps: [{ colorMap: images_stain_wall05_png_texture }]
    }
    BrushMaterial {
        id: stain_wall06_material
        objectName: "stain_wall06"
        frameMaps: [{ colorMap: images_stain_wall06_png_texture }]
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
        id: tnnl_swr1_material
        objectName: "tnnl_swr1"
        frameMaps: [{ colorMap: images_tnnl_swr1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swr2_material
        objectName: "tnnl_swr2"
        frameMaps: [{ colorMap: images_tnnl_swr2_png_texture }]
    }
    WaterMaterial {
        id: _c2a54_material
        objectName: "!c2a54"
        colorMap: images__c2a54_png_texture
        waterColor: "#2f2711"
    }
    BrushMaterial {
        id: out_w8dr1_material
        objectName: "out_w8dr1"
        frameMaps: [{ colorMap: images_out_w8dr1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a4b_root
        objectName: "c2a4b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a4b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a4b
                castsShadows: false
                objectName: "c2a4b"
                source: "meshes/c2a4b_mesh.mesh"
                materials: [
                    _0_fifties_lgt2_material,
                    _0_fifts_lght3_material,
                    _0_fifts_lght5_material,
                    _0_generic86r_material,
                    _0_light4a_material,
                    _0_tnnl_lgt4_material,
                    _a_fifts_lght3_material,
                    _a_generic65_material,
                    _0c2a4_cor2_material,
                    _0fifties_w12_material,
                    _0fifties_w12b_material,
                    _0genpipe1_material,
                    _0out_c3b_material,
                    _0silo2_c1_material,
                    _0silo2_p2_material,
                    _0silo2_p2b_material,
                    _0silo2_p3_material,
                    _0silo2_p4_material,
                    _0silo2_pan2_material,
                    babtech_ceil01_material,
                    babtech_ceil03_material,
                    basetrim01_material,
                    black_material,
                    c1a3floor02_material,
                    c1a4b_w3_material,
                    c2a3turbine2_material,
                    c2a3turbine4_material,
                    c2a4b_sign1_material,
                    c3a1_w3b_material,
                    crete2_flr03c_material,
                    crete2_wall01_material,
                    crete4_flr02d_material,
                    duct_flr02_material,
                    generic009_material,
                    generic015h_material,
                    generic76_material,
                    lab1_brd3c_material,
                    lab1_brd3g_material,
                    lab1_comp9e_material,
                    lab1_panelh_material,
                    lab1_swch2_material,
                    out_box2_material,
                    out_box2b_material,
                    out_box2d_material,
                    out_wall2c_material,
                    pfab_trsh1a_material,
                    pfab_trsh1b_material,
                    sign3_material,
                    sign58_material,
                    sign73b_material,
                    sign74_material,
                    sign81_material,
                    silo2_brd1a_material,
                    silo2_brd1b_material,
                    silo2_c1c_material,
                    silo2_gad2_material,
                    silo2_pan6_material,
                    stain_wall05_material,
                    stain_wall06_material,
                    tnnl_brd1_material,
                    tnnl_brd1b_material,
                    tnnl_swr1_material,
                    tnnl_swr2_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh135.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh135.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            position: Qt.vector3d(0.32, -7.04, 10.4)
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
            id: _4
            objectName: "_4"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh141.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh141.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(0.4, -8.8, -3.76)
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material,
                    generic009_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh145.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh145.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh147.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh147.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            position: Qt.vector3d(0.4, -8.8, -4.88)
            shape: MeshShape { source: "meshes/_9_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_9_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material,
                    generic009_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: ConvexHullShape { source: "meshes/_10_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            position: Qt.vector3d(-2.72, -9.36, -10.56)
            shape: MeshShape { source: "meshes/_11_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material,
                    generic009_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            position: Qt.vector3d(-5.16, -8.76, -1.52)
            shape: MeshShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material,
                    generic009_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            position: Qt.vector3d(-5.12, -9.92, 3.2)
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
            id: _18
            objectName: "_18"
            userData: world
            position: Qt.vector3d(-2.4, -6.16, 4.36)
            shape: MeshShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    out_w8dr1_material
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
                    c2a3turbine2_material,
                    lab1_brd3c_material,
                    silo2_c1c_material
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
                    c2a3turbine2_material,
                    c3a1_w3b_material,
                    lab1_brd3c_material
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
                    c2a3turbine2_material,
                    lab1_brd3c_material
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
                    c2a3turbine2_material,
                    lab1_brd3c_material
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
                    c2a3turbine2_material,
                    lab1_brd3c_material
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
                    c2a3turbine2_material,
                    lab1_brd3c_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(15.32, -7.22, 9.12)
            shape: MeshShape { source: "meshes/babtech_ceil01_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_ceil01_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            position: Qt.vector3d(15.32, -7.22, 9.6)
            shape: MeshShape { source: "meshes/babtech_ceil01_mesh187.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_ceil01_mesh187.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            position: Qt.vector3d(15.32, -7.22, 10.08)
            shape: MeshShape { source: "meshes/babtech_ceil01_mesh189.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_ceil01_mesh189.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: ConvexHullShape { source: "meshes/_28_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    model29_c2a4_conv1_material,
                    model29_c2a4_conv2_material,
                    model29_generic009_material,
                    model29_scroll_conv3_material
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
                    model30_c2a4_conv1_material,
                    model30_c2a4_conv2_material,
                    model30_generic009_material,
                    model30_scroll_conv3_material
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
                    model31_c2a4_conv1_material,
                    model31_c2a4_conv2_material,
                    model31_generic009_material,
                    model31_generic015h_material,
                    model31_scroll_conv3_material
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
                    model32_c2a4_conv1_material,
                    model32_c2a4_conv2_material,
                    model32_generic009_material,
                    model32_scroll_conv3_material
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
                    model33_c2a4_conv1_material,
                    model33_c2a4_conv2_material,
                    model33_generic009_material,
                    model33_scroll_conv3_material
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
                    model34_c2a4_conv1_material,
                    model34_c2a4_conv2_material,
                    model34_generic009_material,
                    model34_scroll_conv3_material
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
                    model35_c2a4_conv1_material,
                    model35_c2a4_conv2_material,
                    model35_generic009_material,
                    model35_scroll_conv3_material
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
                    model36_c2a4_conv1_material,
                    model36_c2a4_conv2_material,
                    model36_generic009_material,
                    model36_scroll_conv3_material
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
                    model37_c2a4_conv1_material,
                    model37_c2a4_conv2_material,
                    model37_generic009_material,
                    model37_scroll_conv3_material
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
                    model38_c2a4_conv1_material,
                    model38_c2a4_conv2_material,
                    model38_scroll_conv3_material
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
                    model39_c2a4_conv1_material,
                    model39_c2a4_conv2_material,
                    model39_scroll_conv3_material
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
                    model40_c2a4_conv1_material,
                    model40_c2a4_conv2_material,
                    model40_scroll_conv3_material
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
                    model41_c2a4_conv1_material,
                    model41_c2a4_conv2_material,
                    model41_generic009_material,
                    model41_scroll_conv3_material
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
                    model42_c2a4_conv1_material,
                    model42_c2a4_conv2_material,
                    model42_generic009_material,
                    model42_scroll_conv3_material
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
                    model43_c2a4_conv1_material,
                    model43_c2a4_conv2_material,
                    model43_generic009_material,
                    model43_scroll_conv3_material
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
                    model44_c2a4_conv1_material,
                    model44_c2a4_conv2_material,
                    model44_generic009_material,
                    model44_scroll_conv3_material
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
                    model45_c2a4_conv1_material,
                    model45_c2a4_conv2_material,
                    model45_generic009_material,
                    model45_scroll_conv3_material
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
                    model46_c2a4_conv1_material,
                    model46_c2a4_conv2_material,
                    model46_scroll_conv3_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh235.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh235.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh237.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh237.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh239.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh239.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh241.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh241.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh243.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh243.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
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
            shape: ConvexHullShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/_56_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_56_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/_58_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_58_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh259.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh259.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh261.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh261.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh263.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh263.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh265.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh265.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model63__grate4a_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh271.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh271.mesh"
                castsShadows: false
                materials: [
                    model64__grate4a_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            position: Qt.vector3d(3.2, -6.16, 4.36)
            shape: MeshShape { source: "meshes/_65_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_65_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh275.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh275.mesh"
                castsShadows: false
                materials: [
                    model66__grate4a_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh277.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh277.mesh"
                castsShadows: false
                materials: [
                    model67__grate4a_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh279.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh279.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh281.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh281.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh283.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh283.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh285.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh285.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh287.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh287.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh289.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh289.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh291.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh291.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh293.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh293.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh295.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh295.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh297.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh297.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh299.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh299.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh301.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh301.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh303.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh303.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh305.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh305.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh307.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh307.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh309.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh309.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh311.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh311.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh313.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh313.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh315.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh315.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh317.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh317.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh319.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh319.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh321.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh321.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh323.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh323.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh325.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh325.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh327.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh327.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh329.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh329.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh331.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh331.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh333.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh333.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh335.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh335.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _97
            objectName: "_97"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh337.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh337.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _98
            objectName: "_98"
            userData: world
            shape: ConvexHullShape { source: "meshes/_98_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_98_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_100_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_100_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_metalstch2_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _101
            objectName: "_101"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh347.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh347.mesh"
                castsShadows: false
                materials: [
                    model101__grate4a_material
                ]
            }
        }
        Body {
            id: _102
            objectName: "_102"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4b_w3_mesh349.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4b_w3_mesh349.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _106
            objectName: "_106"
            userData: world
            shape: ConvexHullShape { source: "meshes/_106_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_106_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _107
            objectName: "_107"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh359.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh359.mesh"
                castsShadows: false
                materials: [
                    model107__grate4a_material
                ]
            }
        }
        Body {
            id: _108
            objectName: "_108"
            userData: world
            shape: MeshShape { source: "meshes/_108_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_108_mesh.mesh"
                castsShadows: false
                materials: [
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
                ]
            }
        }
        Body {
            id: _109
            objectName: "_109"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh367.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh367.mesh"
                castsShadows: false
                materials: [
                    model109__grate4a_material
                ]
            }
        }
        Body {
            id: _110
            objectName: "_110"
            userData: world
            shape: ConvexHullShape { source: "meshes/_110_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_110_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _111
            objectName: "_111"
            userData: world
            shape: ConvexHullShape { source: "meshes/_111_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_111_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _112
            objectName: "_112"
            userData: world
            shape: ConvexHullShape { source: "meshes/_112_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_112_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _113
            objectName: "_113"
            userData: world
            shape: ConvexHullShape { source: "meshes/_113_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_113_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _114
            objectName: "_114"
            userData: world
            position: Qt.vector3d(2.72, -2.56, -2.56)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-2.72, 2.56, 2.56)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-2.72, 2.56, 2.56)
                source: "meshes/bcrate26_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _115
            objectName: "_115"
            userData: world
            position: Qt.vector3d(1.76, -2.88, -2.88)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-1.76, 2.88, 2.88)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh381.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-1.76, 2.88, 2.88)
                source: "meshes/bcrate26_mesh381.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _116
            objectName: "_116"
            userData: world
            position: Qt.vector3d(1.92, -2.88, -3.68)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-1.92, 2.88, 3.68)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh383.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-1.92, 2.88, 3.68)
                source: "meshes/bcrate26_mesh383.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _117
            objectName: "_117"
            userData: world
            position: Qt.vector3d(-1.92, -2.88, -4.16)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(1.92, 2.88, 4.16)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh385.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(1.92, 2.88, 4.16)
                source: "meshes/bcrate26_mesh385.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _118
            objectName: "_118"
            userData: world
            position: Qt.vector3d(-1.76, -2.56, -3.36)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(1.76, 2.56, 3.36)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh387.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(1.76, 2.56, 3.36)
                source: "meshes/bcrate26_mesh387.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _119
            objectName: "_119"
            userData: world
            position: Qt.vector3d(-2.08, -2.88, -2.4)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.08, 2.88, 2.4)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh389.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.08, 2.88, 2.4)
                source: "meshes/bcrate26_mesh389.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _120
            objectName: "_120"
            userData: world
            position: Qt.vector3d(-0.64, -2.88, -2.56)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.64, 2.88, 2.56)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh391.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(0.64, 2.88, 2.56)
                source: "meshes/bcrate26_mesh391.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _121
            objectName: "_121"
            userData: world
            shape: ConvexHullShape { source: "meshes/_121_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_121_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _122
            objectName: "_122"
            userData: world
            shape: MeshShape { source: "meshes/_122_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_122_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    babtech_dr1c_material,
                    drkmtlt_bord11_material
                ]
            }
        }
        Body {
            id: _123
            objectName: "_123"
            userData: world
            shape: MeshShape { source: "meshes/_123_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_123_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    fifties_dr1_material,
                    fifties_dsk5b_material,
                    fifties_dsk5dx_material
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
                    cardbox1_material,
                    cardbox4_material,
                    cardboxbot1_material,
                    cardboxtop1_material,
                    fifties_dsk5a_material
                ]
            }
        }
        Body {
            id: _125
            objectName: "_125"
            userData: world
            shape: MeshShape { source: "meshes/fifties_dr1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dr1_mesh.mesh"
                castsShadows: false
                materials: [
                    model125_fifties_dr1_material
                ]
            }
        }
        Body {
            id: _126
            objectName: "_126"
            userData: world
            shape: ConvexHullShape { source: "meshes/_126_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_126_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _127
            objectName: "_127"
            userData: world
            shape: ConvexHullShape { source: "meshes/_127_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_127_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _128
            objectName: "_128"
            userData: world
            shape: MeshShape { source: "meshes/_128_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_128_mesh.mesh"
                castsShadows: false
                materials: [
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
                ]
            }
        }
        Body {
            id: _129
            objectName: "_129"
            userData: world
            shape: ConvexHullShape { source: "meshes/_129_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_129_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _130
            objectName: "_130"
            userData: world
            shape: ConvexHullShape { source: "meshes/_130_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_130_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _131
            objectName: "_131"
            userData: world
            shape: MeshShape { source: "meshes/_131_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_131_mesh.mesh"
                castsShadows: false
                materials: [
                    pfab_trsh1a_material,
                    pfab_trsh1c_material,
                    pfab_trsh1d_material
                ]
            }
        }
        Body {
            id: _132
            objectName: "_132"
            userData: world
            shape: MeshShape { source: "meshes/_132_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_132_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk1_material,
                    pfab_trsh1b_material
                ]
            }
        }
        Body {
            id: _133
            objectName: "_133"
            userData: world
            shape: MeshShape { source: "meshes/_133_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_133_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk1_material,
                    pfab_trsh1b_material
                ]
            }
        }
        Body {
            id: _134
            objectName: "_134"
            userData: world
            shape: MeshShape { source: "meshes/_134_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_134_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk1_material,
                    pfab_trsh1b_material
                ]
            }
        }
        Body {
            id: _135
            objectName: "_135"
            userData: world
            shape: MeshShape { source: "meshes/_135_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_135_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk1_material,
                    pfab_trsh1b_material
                ]
            }
        }
    }

    // Animations:
}
