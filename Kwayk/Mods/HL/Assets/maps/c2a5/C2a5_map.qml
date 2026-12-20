import QtQuick
import QtQuick3D
import QtQuick3D.JoltPhysics

import Kwayk.Core
import Kwayk.Mods.HL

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
    property alias model_136: _136
    property alias model_137: _137
    property alias model_138: _138
    property alias model_139: _139
    property alias model_140: _140
    property alias model_141: _141
    property alias model_142: _142
    property alias model_143: _143
    property alias model_144: _144
    property alias model_145: _145
    property alias model_146: _146
    property alias model_147: _147
    property alias model_148: _148
    property alias model_149: _149
    property alias model_150: _150
    property alias model_151: _151
    property alias model_152: _152
    property alias model_153: _153

    // Resources
    Texture {
        id: images_out_snbag_png_texture
        objectName: "images/out_snbag.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbag.png"
    }
    Texture {
        id: images__c2a54_png_texture
        objectName: "images/!c2a54.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!c2a54.png"
    }
    Texture {
        id: images_tnnl_w5_png_texture
        objectName: "images/tnnl_w5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5.png"
    }
    Texture {
        id: images_generic011_png_texture
        objectName: "images/generic011.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic011.png"
    }
    Texture {
        id: images_tnnl_w4c_png_texture
        objectName: "images/tnnl_w4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4c.png"
    }
    Texture {
        id: images_tnnl_flr6b_png_texture
        objectName: "images/tnnl_flr6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr6b.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_silo2_c1c_png_texture
        objectName: "images/silo2_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1c.png"
    }
    Texture {
        id: images_out_snbagc_png_texture
        objectName: "images/out_snbagc.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbagc.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_out_pav3_png_texture
        objectName: "images/out_pav3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pav3.png"
    }
    Texture {
        id: images_out_mud1_png_texture
        objectName: "images/out_mud1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_mud1.png"
    }
    Texture {
        id: images_out_grvl3_png_texture
        objectName: "images/out_grvl3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_grvl3.png"
    }
    Texture {
        id: images_out_fuel2_png_texture
        objectName: "images/out_fuel2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_fuel2.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_crete2_flr03a_png_texture
        objectName: "images/crete2_flr03a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03a.png"
    }
    Texture {
        id: images__rustyrungs_png_texture
        objectName: "images/_rustyrungs.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rustyrungs.png"
    }
    Texture {
        id: images__grid1_png_texture
        objectName: "images/_grid1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grid1.png"
    }
    Texture {
        id: images_sign59_png_texture
        objectName: "images/sign59.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign59.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    Texture {
        id: images__blue_png_texture
        objectName: "images/_blue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_blue.png"
    }
    Texture {
        id: images_generic101b2_png_texture
        objectName: "images/generic101b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101b2.png"
    }
    Texture {
        id: images__rail1c_png_texture
        objectName: "images/_rail1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1c.png"
    }
    Texture {
        id: images__0crete_swtch1a_png_texture
        objectName: "images/+0crete_swtch1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0crete_swtch1a.png"
    }
    Texture {
        id: images__ladder3a_png_texture
        objectName: "images/_ladder3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder3a.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images__ladder3b_png_texture
        objectName: "images/_ladder3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder3b.png"
    }
    Texture {
        id: images__grass2_png_texture
        objectName: "images/_grass2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grass2.png"
    }
    Texture {
        id: images_c2a4_brd4r_png_texture
        objectName: "images/c2a4_brd4r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd4r.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_c1a1_gad2_png_texture
        objectName: "images/c1a1_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad2.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images__0out_grvl1_png_texture
        objectName: "images/-0out_grvl1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_grvl1.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images__0out_rk3_png_texture
        objectName: "images/-0out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk3.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images__0out_w3_png_texture
        objectName: "images/-0out_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_w3.png"
    }
    Texture {
        id: images_barrel4_png_texture
        objectName: "images/barrel4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel4.png"
    }
    Texture {
        id: images__2lab3_flr1b_png_texture
        objectName: "images/-2lab3_flr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2lab3_flr1b.png"
    }
    Texture {
        id: images__0button4_png_texture
        objectName: "images/+0button4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button4.png"
    }
    Texture {
        id: images_babtech_bordl9_png_texture
        objectName: "images/babtech_bordl9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_bordl9.png"
    }
    Texture {
        id: images__0_generic85_png_texture
        objectName: "images/+0~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic85.png"
    }
    Texture {
        id: images_c1a1_gad4a_png_texture
        objectName: "images/c1a1_gad4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad4a.png"
    }
    Texture {
        id: images_barreltop_png_texture
        objectName: "images/barreltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barreltop.png"
    }
    Texture {
        id: images_c1a1_w1i_png_texture
        objectName: "images/c1a1_w1i.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1i.png"
    }
    Texture {
        id: images_c2a5_sign1_png_texture
        objectName: "images/c2a5_sign1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5_sign1.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_c2a5_intk3_png_texture
        objectName: "images/c2a5_intk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5_intk3.png"
    }
    Texture {
        id: images_c2a5_intk_png_texture
        objectName: "images/c2a5_intk.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5_intk.png"
    }
    Texture {
        id: images_barrel3_png_texture
        objectName: "images/barrel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel3.png"
    }
    Texture {
        id: images_c2a5_dr_png_texture
        objectName: "images/c2a5_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5_dr.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__abutton4_png_texture
        objectName: "images/+abutton4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton4.png"
    }
    Texture {
        id: images__acrete_swtch1a_png_texture
        objectName: "images/+acrete_swtch1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+acrete_swtch1a.png"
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
        id: images__a_generic85_png_texture
        objectName: "images/+a~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic85.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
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
    BrushMaterial {
        id: model1_c2a4_brd4r_material
        objectName: "c2a4_brd4r"
        frameMaps: [{ colorMap: images_c2a4_brd4r_png_texture }]
    }
    BrushMaterial {
        id: model3__ladder3b_material
        objectName: "_ladder3b"
        alphaBlend: true
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model5__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model5__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model7_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model7__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model8_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model8__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model9_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model9__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model9__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model10_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model10__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model10__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model11_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model11__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model12_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model12__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model12__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model13_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model13__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model13__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model14_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model14__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model14__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model15_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model15__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model16_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model16__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model16__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model17_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model17__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model17__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model18_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model18__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model18__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model19_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model19__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model19__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model20_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model20__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model20__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model21_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model21__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model21__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model22_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model22__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model23__grid1_material
        objectName: "_grid1"
        frameMaps: [{ colorMap: images__grid1_png_texture }]
    }
    BrushMaterial {
        id: model29__ladder3a_material
        objectName: "_ladder3a"
        alphaBlend: true
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model29__ladder3b_material
        objectName: "_ladder3b"
        alphaBlend: true
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model34__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model34__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model35__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model35__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model36__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model36__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model37__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model37__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model38__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model38__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model39__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model39__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model40_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model45_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model46_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model49__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model49__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model50__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model50__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model61_barrel3_material
        objectName: "barrel3"
        frameMaps: [{ colorMap: images_barrel3_png_texture }]
    }
    BrushMaterial {
        id: model76_barrel3_material
        objectName: "barrel3"
        frameMaps: [{ colorMap: images_barrel3_png_texture }]
    }
    BrushMaterial {
        id: model97_barrel3_material
        objectName: "barrel3"
        frameMaps: [{ colorMap: images_barrel3_png_texture }]
    }
    BrushMaterial {
        id: model123_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model123__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model123__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model125_fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: model125__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model125__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model126__0out_w3_material
        objectName: "-0out_w3"
        frameMaps: [{ colorMap: images__0out_w3_png_texture }]
    }
    BrushMaterial {
        id: model126_crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: model126_tnnl_flr6b_material
        objectName: "tnnl_flr6b"
        frameMaps: [{ colorMap: images_tnnl_flr6b_png_texture }]
    }
    BrushMaterial {
        id: model126_tnnl_w5_material
        objectName: "tnnl_w5"
        frameMaps: [{ colorMap: images_tnnl_w5_png_texture }]
    }
    BrushMaterial {
        id: model131_generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: model131__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model152_c2a5_dr_material
        objectName: "c2a5_dr"
        frameMaps: [{ colorMap: images_c2a5_dr_png_texture }]
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: _0button4_material
        objectName: "+0button4"
        frameMaps: [{ colorMap: images__0button4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton4_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: sign59_material
        objectName: "sign59"
        frameMaps: [{ colorMap: images_sign59_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1_material
        objectName: "tnnl_brd1"
        frameMaps: [{ colorMap: images_tnnl_brd1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr6b_material
        objectName: "tnnl_flr6b"
        frameMaps: [{ colorMap: images_tnnl_flr6b_png_texture }]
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
    WaterMaterial {
        id: _c2a54_material
        colorMap: images__c2a54_png_texture
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: c2a4_brd4r_material
        objectName: "c2a4_brd4r"
        frameMaps: [{ colorMap: images_c2a4_brd4r_png_texture }]
    }
    BrushMaterial {
        id: _ladder3b_material
        objectName: "_ladder3b"
        alphaBlend: true
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: _rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: _0crete_swtch1a_material
        objectName: "+0crete_swtch1a"
        frameMaps: [{ colorMap: images__0crete_swtch1a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__acrete_swtch1a_png_texture }]
    }
    BrushMaterial {
        id: _rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: _blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1i_material
        objectName: "c1a1_w1i"
        frameMaps: [{ colorMap: images_c1a1_w1i_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0_generic85_material
        objectName: "+0~generic85"
        frameMaps: [{ colorMap: images__0_generic85_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic85_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0_light3a_material
        objectName: "+0~light3a"
        frameMaps: [{ colorMap: images__0_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light3a_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: _alab1_w6_material
        objectName: "+alab1_w6"
        frameMaps: [{ colorMap: images__alab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
    }
    BrushMaterial {
        id: _0out_grvl1_material
        objectName: "-0out_grvl1"
        frameMaps: [{ colorMap: images__0out_grvl1_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: _0out_w3_material
        objectName: "-0out_w3"
        frameMaps: [{ colorMap: images__0out_w3_png_texture }]
    }
    BrushMaterial {
        id: _2lab3_flr1b_material
        objectName: "-2lab3_flr1b"
        frameMaps: [{ colorMap: images__2lab3_flr1b_png_texture }]
    }
    BrushMaterial {
        id: babtech_bordl9_material
        objectName: "babtech_bordl9"
        frameMaps: [{ colorMap: images_babtech_bordl9_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad2_material
        objectName: "c1a1_gad2"
        frameMaps: [{ colorMap: images_c1a1_gad2_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad4a_material
        objectName: "c1a1_gad4a"
        frameMaps: [{ colorMap: images_c1a1_gad4a_png_texture }]
    }
    BrushMaterial {
        id: c2a5_dr_material
        objectName: "c2a5_dr"
        frameMaps: [{ colorMap: images_c2a5_dr_png_texture }]
    }
    BrushMaterial {
        id: c2a5_intk_material
        objectName: "c2a5_intk"
        frameMaps: [{ colorMap: images_c2a5_intk_png_texture }]
    }
    BrushMaterial {
        id: c2a5_intk3_material
        objectName: "c2a5_intk3"
        frameMaps: [{ colorMap: images_c2a5_intk3_png_texture }]
    }
    BrushMaterial {
        id: c2a5_sign1_material
        objectName: "c2a5_sign1"
        frameMaps: [{ colorMap: images_c2a5_sign1_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03a_material
        objectName: "crete2_flr03a"
        frameMaps: [{ colorMap: images_crete2_flr03a_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: out_fuel2_material
        objectName: "out_fuel2"
        frameMaps: [{ colorMap: images_out_fuel2_png_texture }]
    }
    BrushMaterial {
        id: out_grvl3_material
        objectName: "out_grvl3"
        frameMaps: [{ colorMap: images_out_grvl3_png_texture }]
    }
    BrushMaterial {
        id: out_mud1_material
        objectName: "out_mud1"
        frameMaps: [{ colorMap: images_out_mud1_png_texture }]
    }
    BrushMaterial {
        id: out_pav3_material
        objectName: "out_pav3"
        frameMaps: [{ colorMap: images_out_pav3_png_texture }]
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
        id: barrel4_material
        objectName: "barrel4"
        frameMaps: [{ colorMap: images_barrel4_png_texture }]
    }
    BrushMaterial {
        id: _grid1_material
        objectName: "_grid1"
        frameMaps: [{ colorMap: images__grid1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: generic101b2_material
        objectName: "generic101b2"
        frameMaps: [{ colorMap: images_generic101b2_png_texture }]
    }
    BrushMaterial {
        id: _ladder3a_material
        objectName: "_ladder3a"
        alphaBlend: true
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: _grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a5_root
        objectName: "c2a5_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a5_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a5
                castsShadows: false
                objectName: "c2a5"
                source: "meshes/c2a5_mesh.mesh"
                materials: [
                    _0lab1_w6_material,
                    _0_fifties_lgt2_material,
                    _0_generic85_material,
                    _0_generic86_material,
                    _0_light3a_material,
                    _0_light6a_material,
                    _alab1_w6_material,
                    _0out_grvl1_material,
                    _0out_rk3_material,
                    _0out_w3_material,
                    _2lab3_flr1b_material,
                    babtech_bordl9_material,
                    c1a1_gad2_material,
                    c1a1_gad4a_material,
                    c1a1_w1i_material,
                    c2a5_dr_material,
                    c2a5_intk_material,
                    c2a5_intk3_material,
                    c2a5_sign1_material,
                    crete2_flr03a_material,
                    crete4_flr01_material,
                    fifties_cmp3b_material,
                    out_fuel2_material,
                    out_grvl3_material,
                    out_mud1_material,
                    out_pav3_material,
                    out_snbag_material,
                    out_snbagc_material,
                    silo2_c1c_material,
                    tnnl_brd1_material,
                    tnnl_flr6b_material,
                    tnnl_w4c_material,
                    tnnl_w5_material,
                    _c2a54_material,
                    black_material,
                    sky_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/c2a4_brd4r_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a4_brd4r_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_c2a4_brd4r_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder3b_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder3b_mesh.mesh"
                castsShadows: false
                materials: [
                    _ladder3b_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/_ladder3b_mesh85.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3b_mesh85.mesh"
                castsShadows: false
                materials: [
                    model3__ladder3b_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/black_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/black_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material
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
                    model5__grate4a_material,
                    model5__rustyrungs_material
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
                    _0crete_swtch1a_material,
                    _0out_w3_material,
                    c1a1_w1i_material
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
                    model7_fifties_cmp3b_material,
                    model7__rail1c_material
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
                    model8_fifties_cmp3b_material,
                    model8__rail1c_material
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
                    model9_fifties_cmp3b_material,
                    model9__blue_material,
                    model9__rail1c_material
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
                    model10_fifties_cmp3b_material,
                    model10__blue_material,
                    model10__rail1c_material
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
                    model11_fifties_cmp3b_material,
                    model11__rail1c_material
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
                    model12_fifties_cmp3b_material,
                    model12__blue_material,
                    model12__rail1c_material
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
                    model13_fifties_cmp3b_material,
                    model13__blue_material,
                    model13__rail1c_material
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
                    model14_fifties_cmp3b_material,
                    model14__blue_material,
                    model14__rail1c_material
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
                    model15_fifties_cmp3b_material,
                    model15__rail1c_material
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
                    model16_fifties_cmp3b_material,
                    model16__blue_material,
                    model16__rail1c_material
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
                    model17_fifties_cmp3b_material,
                    model17__blue_material,
                    model17__rail1c_material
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
                    model18_fifties_cmp3b_material,
                    model18__blue_material,
                    model18__rail1c_material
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
                    model19_fifties_cmp3b_material,
                    model19__blue_material,
                    model19__rail1c_material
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
                    model20_fifties_cmp3b_material,
                    model20__blue_material,
                    model20__rail1c_material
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
                    model21_fifties_cmp3b_material,
                    model21__blue_material,
                    model21__rail1c_material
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
                    model22_fifties_cmp3b_material,
                    model22__rail1c_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/_grid1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grid1_mesh.mesh"
                castsShadows: false
                materials: [
                    model23__grid1_material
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
            shape: MeshShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    generic101b2_material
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
                    generic101b2_material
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
                    model29__ladder3a_material,
                    model29__ladder3b_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: ConvexHullShape { source: "meshes/fifties_cmp3b_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_cmp3b_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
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
            id: _32
            objectName: "_32"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh161.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh161.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: ConvexHullShape { source: "meshes/_c2a54_mesh163.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_c2a54_mesh163.mesh"
                castsShadows: false
                materials: [
                    _c2a54_material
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
                    model34__blue_material,
                    model34__grass2_material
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
                    model35__blue_material,
                    model35__grass2_material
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
                    model36__blue_material,
                    model36__grass2_material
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
                    model37__blue_material,
                    model37__grass2_material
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
                    model38__blue_material,
                    model38__grass2_material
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
                    model39__blue_material,
                    model39__grass2_material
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
                    model40_aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    aaatrigger_material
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
                    model45_aaatrigger_material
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
                    model46_aaatrigger_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/_0out_rk3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_rk3_mesh.mesh"
                castsShadows: false
                materials: [
                    _0out_rk3_material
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
            shape: MeshShape { source: "meshes/_49_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_49_mesh.mesh"
                castsShadows: false
                materials: [
                    model49__blue_material,
                    model49__grass2_material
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
                    model50__blue_material,
                    model50__grass2_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            position: Qt.vector3d(0.88, 0.64, -20.96)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-0.88, -0.64, 20.96)
                shape: ConvexHullShape { source: "meshes/_51_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-0.88, -0.64, 20.96)
                source: "meshes/_51_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            position: Qt.vector3d(1.52, 0.64, -17.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-1.52, -0.64, 17.04)
                shape: ConvexHullShape { source: "meshes/_52_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-1.52, -0.64, 17.04)
                source: "meshes/_52_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            position: Qt.vector3d(1.04, 0.64, -16.88)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-1.04, -0.64, 16.88)
                shape: ConvexHullShape { source: "meshes/_53_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-1.04, -0.64, 16.88)
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            position: Qt.vector3d(1.6, 0.64, -20.96)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-1.6, -0.64, 20.96)
                shape: ConvexHullShape { source: "meshes/_54_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-1.6, -0.64, 20.96)
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            position: Qt.vector3d(2, 0.64, -16.72)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-2, -0.64, 16.72)
                shape: ConvexHullShape { source: "meshes/_55_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-2, -0.64, 16.72)
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            position: Qt.vector3d(4.4, 0.64, -19.92)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-4.4, -0.64, 19.92)
                shape: ConvexHullShape { source: "meshes/_56_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-4.4, -0.64, 19.92)
                source: "meshes/_56_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            position: Qt.vector3d(3.92, 0.64, -19.76)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-3.92, -0.64, 19.76)
                shape: ConvexHullShape { source: "meshes/_57_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-3.92, -0.64, 19.76)
                source: "meshes/_57_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            position: Qt.vector3d(4.88, 0.64, -19.6)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-4.88, -0.64, 19.6)
                shape: ConvexHullShape { source: "meshes/_58_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-4.88, -0.64, 19.6)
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
            position: Qt.vector3d(1.52, 0.64, -16.48)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-1.52, -0.64, 16.48)
                shape: ConvexHullShape { source: "meshes/_59_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-1.52, -0.64, 16.48)
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel4_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _60
            visible: false
            simulationEnabled: false
            objectName: "_60"
            userData: world
            shape: ConvexHullShape { source: "meshes/_60_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_60_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _61
            visible: false
            simulationEnabled: false
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/barrel3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/barrel3_mesh.mesh"
                castsShadows: false
                materials: [
                    model61_barrel3_material
                ]
            }
        }
        Body {
            id: _62
            visible: false
            simulationEnabled: false
            objectName: "_62"
            userData: world
            shape: ConvexHullShape { source: "meshes/_62_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_62_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _63
            visible: false
            simulationEnabled: false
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _64
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
            objectName: "_65"
            userData: world
            shape: ConvexHullShape { source: "meshes/_65_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_65_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _66
            visible: false
            simulationEnabled: false
            objectName: "_66"
            userData: world
            shape: ConvexHullShape { source: "meshes/_66_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_66_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _67
            visible: false
            simulationEnabled: false
            objectName: "_67"
            userData: world
            shape: ConvexHullShape { source: "meshes/_67_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_67_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _68
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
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
            position: Qt.vector3d(6.8, 0.64, -15.76)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.8, -0.64, 15.76)
                shape: ConvexHullShape { source: "meshes/_71_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.8, -0.64, 15.76)
                source: "meshes/_71_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            position: Qt.vector3d(5.84, 0.64, -16.24)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.84, -0.64, 16.24)
                shape: ConvexHullShape { source: "meshes/_72_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.84, -0.64, 16.24)
                source: "meshes/_72_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            position: Qt.vector3d(6.32, 0.64, -16.4)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.32, -0.64, 16.4)
                shape: ConvexHullShape { source: "meshes/_73_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.32, -0.64, 16.4)
                source: "meshes/_73_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            position: Qt.vector3d(6.32, 0.64, -15.84)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.32, -0.64, 15.84)
                shape: ConvexHullShape { source: "meshes/_74_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.32, -0.64, 15.84)
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel4_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _75
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/barrel3_mesh257.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/barrel3_mesh257.mesh"
                castsShadows: false
                materials: [
                    model76_barrel3_material
                ]
            }
        }
        Body {
            id: _77
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
            objectName: "_78"
            userData: world
            shape: ConvexHullShape { source: "meshes/_78_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_78_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _79
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
            objectName: "_80"
            userData: world
            shape: ConvexHullShape { source: "meshes/_80_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
            objectName: "_84"
            userData: world
            shape: ConvexHullShape { source: "meshes/_84_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_84_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _85
            visible: false
            simulationEnabled: false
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
                    aaatrigger_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3b_mesh293.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3b_mesh293.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            position: Qt.vector3d(9.68, 0.64, -14.8)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-9.68, -0.64, 14.8)
                shape: ConvexHullShape { source: "meshes/_92_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-9.68, -0.64, 14.8)
                source: "meshes/_92_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            position: Qt.vector3d(9.68, 0.64, -15.44)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-9.68, -0.64, 15.44)
                shape: ConvexHullShape { source: "meshes/_93_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-9.68, -0.64, 15.44)
                source: "meshes/_93_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            position: Qt.vector3d(10.64, 0.64, -15.28)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.64, -0.64, 15.28)
                shape: ConvexHullShape { source: "meshes/_94_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.64, -0.64, 15.28)
                source: "meshes/_94_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            position: Qt.vector3d(10.16, 0.64, -14.88)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.16, -0.64, 14.88)
                shape: ConvexHullShape { source: "meshes/_95_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.16, -0.64, 14.88)
                source: "meshes/_95_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel4_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _96
            visible: false
            simulationEnabled: false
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
        Body {
            id: _97
            visible: false
            simulationEnabled: false
            objectName: "_97"
            userData: world
            shape: MeshShape { source: "meshes/barrel3_mesh305.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/barrel3_mesh305.mesh"
                castsShadows: false
                materials: [
                    model97_barrel3_material
                ]
            }
        }
        Body {
            id: _98
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
            objectName: "_100"
            userData: world
            shape: ConvexHullShape { source: "meshes/_100_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_100_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _101
            visible: false
            simulationEnabled: false
            objectName: "_101"
            userData: world
            shape: ConvexHullShape { source: "meshes/_101_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_101_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _102
            visible: false
            simulationEnabled: false
            objectName: "_102"
            userData: world
            shape: ConvexHullShape { source: "meshes/_102_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_102_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _103
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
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
            visible: false
            simulationEnabled: false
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
            position: Qt.vector3d(10.64, 0.64, -14.64)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.64, -0.64, 14.64)
                shape: ConvexHullShape { source: "meshes/_107_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.64, -0.64, 14.64)
                source: "meshes/_107_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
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
            shape: MeshShape { source: "meshes/_109_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_109_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    sign59_material
                ]
            }
        }
        Body {
            id: _110
            objectName: "_110"
            userData: world
            shape: ConvexHullShape { source: "meshes/c2a5_dr_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c2a5_dr_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a5_dr_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
            shape: ConvexHullShape { source: "meshes/_119_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_119_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _120
            objectName: "_120"
            userData: world
            shape: ConvexHullShape { source: "meshes/_120_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_120_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_123_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_123_mesh.mesh"
                castsShadows: false
                materials: [
                    model123_fifties_cmp3b_material,
                    model123__blue_material,
                    model123__rail1c_material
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
                    _0out_w3_material,
                    crete4_flr01_material,
                    tnnl_flr6b_material,
                    tnnl_w5_material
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
                    model125_fifties_cmp3b_material,
                    model125__blue_material,
                    model125__rail1c_material
                ]
            }
        }
        Body {
            id: _126
            objectName: "_126"
            userData: world
            shape: MeshShape { source: "meshes/_126_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_126_mesh.mesh"
                castsShadows: false
                materials: [
                    model126__0out_w3_material,
                    model126_crete4_flr01_material,
                    model126_tnnl_flr6b_material,
                    model126_tnnl_w5_material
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
                    crete4_flr01_material,
                    tnnl_flr6b_material,
                    tnnl_w5_material
                ]
            }
        }
        Body {
            id: _129
            objectName: "_129"
            userData: world
            shape: MeshShape { source: "meshes/_129_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_129_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_bordl9_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _130
            objectName: "_130"
            userData: world
            shape: MeshShape { source: "meshes/_130_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_130_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    black_material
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
                    model131_generic011_material,
                    model131__grate4a_material
                ]
            }
        }
        Body {
            id: _132
            objectName: "_132"
            userData: world
            position: Qt.vector3d(-2.88, -10.93, 6.72)
            shape: MeshShape { source: "meshes/_132_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_132_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic011_material
                ]
            }
        }
        Body {
            id: _133
            objectName: "_133"
            userData: world
            position: Qt.vector3d(-1.34, -12.8, 5.44)
            shape: MeshShape { source: "meshes/generic011_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic011_mesh.mesh"
                castsShadows: false
                materials: [
                    generic011_material
                ]
            }
        }
        Body {
            id: _134
            objectName: "_134"
            userData: world
            position: Qt.vector3d(-1.34, -12.8, 8)
            shape: MeshShape { source: "meshes/generic011_mesh385.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic011_mesh385.mesh"
                castsShadows: false
                materials: [
                    generic011_material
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
                    out_snbag_material,
                    out_snbagc_material,
                    black_material
                ]
            }
        }
        Body {
            id: _136
            objectName: "_136"
            userData: world
            shape: ConvexHullShape { source: "meshes/_136_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_136_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _137
            objectName: "_137"
            userData: world
            shape: ConvexHullShape { source: "meshes/_137_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_137_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _138
            objectName: "_138"
            userData: world
            shape: ConvexHullShape { source: "meshes/_138_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_138_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _139
            objectName: "_139"
            userData: world
            shape: MeshShape { source: "meshes/_139_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_139_mesh.mesh"
                castsShadows: false
                materials: [
                    _0medkit_material,
                    medkitedge1_material,
                    black_material
                ]
            }
        }
        Body {
            id: _140
            objectName: "_140"
            userData: world
            shape: MeshShape { source: "meshes/black_mesh401.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/black_mesh401.mesh"
                castsShadows: false
                materials: [
                    black_material
                ]
            }
        }
        Body {
            id: _141
            objectName: "_141"
            userData: world
            shape: MeshShape { source: "meshes/black_mesh403.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/black_mesh403.mesh"
                castsShadows: false
                materials: [
                    black_material
                ]
            }
        }
        Body {
            id: _142
            objectName: "_142"
            userData: world
            shape: MeshShape { source: "meshes/_0out_rk3_mesh405.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_rk3_mesh405.mesh"
                castsShadows: false
                materials: [
                    _0out_rk3_material
                ]
            }
        }
        Body {
            id: _143
            objectName: "_143"
            userData: world
            shape: MeshShape { source: "meshes/_0out_rk3_mesh407.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_rk3_mesh407.mesh"
                castsShadows: false
                materials: [
                    _0out_rk3_material
                ]
            }
        }
        Body {
            id: _144
            objectName: "_144"
            userData: world
            shape: MeshShape { source: "meshes/_144_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_144_mesh.mesh"
                castsShadows: false
                materials: [
                    _0button4_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _145
            objectName: "_145"
            userData: world
            shape: MeshShape { source: "meshes/_145_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_145_mesh.mesh"
                castsShadows: false
                materials: [
                    _0button4_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _146
            objectName: "_146"
            userData: world
            shape: MeshShape { source: "meshes/crete4_flr01_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete4_flr01_mesh.mesh"
                castsShadows: false
                materials: [
                    crete4_flr01_material
                ]
            }
        }
        Body {
            id: _147
            objectName: "_147"
            userData: world
            shape: MeshShape { source: "meshes/crete4_flr01_mesh417.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete4_flr01_mesh417.mesh"
                castsShadows: false
                materials: [
                    crete4_flr01_material
                ]
            }
        }
        Body {
            id: _148
            objectName: "_148"
            userData: world
            shape: MeshShape { source: "meshes/crete4_flr01_mesh419.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete4_flr01_mesh419.mesh"
                castsShadows: false
                materials: [
                    crete4_flr01_material
                ]
            }
        }
        Body {
            id: _149
            objectName: "_149"
            userData: world
            shape: MeshShape { source: "meshes/crete4_flr01_mesh421.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete4_flr01_mesh421.mesh"
                castsShadows: false
                materials: [
                    crete4_flr01_material
                ]
            }
        }
        Body {
            id: _150
            objectName: "_150"
            userData: world
            shape: MeshShape { source: "meshes/crete4_flr01_mesh423.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crete4_flr01_mesh423.mesh"
                castsShadows: false
                materials: [
                    crete4_flr01_material
                ]
            }
        }
        Body {
            id: _151
            objectName: "_151"
            userData: world
            shape: ConvexHullShape { source: "meshes/_151_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_151_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _152
            objectName: "_152"
            userData: world
            shape: MeshShape { source: "meshes/c2a5_dr_mesh427.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a5_dr_mesh427.mesh"
                castsShadows: false
                materials: [
                    model152_c2a5_dr_material
                ]
            }
        }
        Body {
            id: _153
            objectName: "_153"
            userData: world
            position: Qt.vector3d(1.2, 0.64, -20.56)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-1.2, -0.64, 20.56)
                shape: ConvexHullShape { source: "meshes/_153_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-1.2, -0.64, 20.56)
                source: "meshes/_153_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
    }

    // Animations:
}
