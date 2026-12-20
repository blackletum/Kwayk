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
    property alias model_136: _136
    property alias model_137: _137
    // Resources
    Texture {
        id: images_generic45_png_texture
        objectName: "images/generic45.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic45.png"
    }
    Texture {
        id: images_generic011_png_texture
        objectName: "images/generic011.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic011.png"
    }
    Texture {
        id: images_silo2_c1_png_texture
        objectName: "images/silo2_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1.png"
    }
    Texture {
        id: images_silo2_brd1b_png_texture
        objectName: "images/silo2_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_brd1b.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_out_w2_png_texture
        objectName: "images/out_w2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w2.png"
    }
    Texture {
        id: images_lab3_w6brd_png_texture
        objectName: "images/lab3_w6brd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_w6brd.png"
    }
    Texture {
        id: images_lab3_brd4b_png_texture
        objectName: "images/lab3_brd4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_brd4b.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_lab1_gear3_png_texture
        objectName: "images/lab1_gear3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gear3.png"
    }
    Texture {
        id: images_lab1_gear2_png_texture
        objectName: "images/lab1_gear2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gear2.png"
    }
    Texture {
        id: images_lab1_flr10_png_texture
        objectName: "images/lab1_flr10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_flr10.png"
    }
    Texture {
        id: images_silo2_gad2_png_texture
        objectName: "images/silo2_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_gad2.png"
    }
    Texture {
        id: images_lab10_dr1c_png_texture
        objectName: "images/lab10_dr1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab10_dr1c.png"
    }
    Texture {
        id: images_generic86d_png_texture
        objectName: "images/generic86d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86d.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_generic77_png_texture
        objectName: "images/generic77.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic77.png"
    }
    Texture {
        id: images_generic015k_png_texture
        objectName: "images/generic015k.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015k.png"
    }
    Texture {
        id: images_generic015a_png_texture
        objectName: "images/generic015a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015a.png"
    }
    Texture {
        id: images_poster18_png_texture
        objectName: "images/poster18.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster18.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_fifties_cmp4a_png_texture
        objectName: "images/fifties_cmp4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp4a.png"
    }
    Texture {
        id: images_fifties_cmp3b2_png_texture
        objectName: "images/fifties_cmp3b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b2.png"
    }
    Texture {
        id: images_out_w8dr1_png_texture
        objectName: "images/out_w8dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w8dr1.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images_fill2_png_texture
        objectName: "images/fill2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fill2.png"
    }
    Texture {
        id: images_generic028c_png_texture
        objectName: "images/generic028c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028c.png"
    }
    Texture {
        id: images_ca1x_con1b_png_texture
        objectName: "images/ca1x_con1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_con1b.png"
    }
    Texture {
        id: images_emerglight_png_texture
        objectName: "images/emerglight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/emerglight.png"
    }
    Texture {
        id: images__0silo2_p1_png_texture
        objectName: "images/-0silo2_p1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p1.png"
    }
    Texture {
        id: images_glassgreen_png_texture
        objectName: "images/glassgreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glassgreen.png"
    }
    Texture {
        id: images__rustyrungs_png_texture
        objectName: "images/_rustyrungs.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rustyrungs.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images_silo2_brd1a_png_texture
        objectName: "images/silo2_brd1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_brd1a.png"
    }
    Texture {
        id: images_lab3_w9_png_texture
        objectName: "images/lab3_w9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_w9.png"
    }
    Texture {
        id: images_fill1_png_texture
        objectName: "images/fill1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fill1.png"
    }
    Texture {
        id: images__gwater6_png_texture
        objectName: "images/!gwater6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!gwater6.png"
    }
    Texture {
        id: images__spotred_png_texture
        objectName: "images/~spotred.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotred.png"
    }
    Texture {
        id: images__lab1_cmp_png_texture
        objectName: "images/~lab1_cmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_cmp.png"
    }
    Texture {
        id: images_tnnl_w5d_png_texture
        objectName: "images/tnnl_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5d.png"
    }
    Texture {
        id: images_tnnl_w4a_png_texture
        objectName: "images/tnnl_w4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4a.png"
    }
    Texture {
        id: images_tnnl_flr7b_png_texture
        objectName: "images/tnnl_flr7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7b.png"
    }
    Texture {
        id: images_skkylightdim_png_texture
        objectName: "images/skkylightdim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/skkylightdim.png"
    }
    Texture {
        id: images_fifties_dr3b_png_texture
        objectName: "images/fifties_dr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr3b.png"
    }
    Texture {
        id: images_silo2_gad4_png_texture
        objectName: "images/silo2_gad4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_gad4.png"
    }
    Texture {
        id: images_babtech_dr4b_png_texture
        objectName: "images/babtech_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4b.png"
    }
    Texture {
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images_c2a3turbine4_png_texture
        objectName: "images/c2a3turbine4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine4.png"
    }
    Texture {
        id: images_c2a3turbine3_png_texture
        objectName: "images/c2a3turbine3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine3.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images_c2a3turbine1_png_texture
        objectName: "images/c2a3turbine1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine1.png"
    }
    Texture {
        id: images_c2a1_w1_png_texture
        objectName: "images/c2a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a1_w1.png"
    }
    Texture {
        id: images_c1a0_labflre_png_texture
        objectName: "images/c1a0_labflre.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflre.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_babtech_dr4_png_texture
        objectName: "images/babtech_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4.png"
    }
    Texture {
        id: images__0silo2_wall1_png_texture
        objectName: "images/-0silo2_wall1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_wall1.png"
    }
    Texture {
        id: images__0silo2_p4_png_texture
        objectName: "images/-0silo2_p4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p4.png"
    }
    Texture {
        id: images__0silo2_p2_png_texture
        objectName: "images/-0silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2.png"
    }
    Texture {
        id: images__0out_dirt2_png_texture
        objectName: "images/-0out_dirt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_dirt2.png"
    }
    Texture {
        id: images__0out_cuby_png_texture
        objectName: "images/-0out_cuby.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_cuby.png"
    }
    Texture {
        id: images__0lab3_flr4_png_texture
        objectName: "images/-0lab3_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0lab3_flr4.png"
    }
    Texture {
        id: images__0fift_wall13_png_texture
        objectName: "images/-0fift_wall13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fift_wall13.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_c3a1_w3b_png_texture
        objectName: "images/c3a1_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w3b.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_fifties_cmp1c_png_texture
        objectName: "images/fifties_cmp1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp1c.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_fifties_cmp1b_png_texture
        objectName: "images/fifties_cmp1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp1b.png"
    }
    Texture {
        id: images_fifties_cmp1a_png_texture
        objectName: "images/fifties_cmp1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp1a.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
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
        id: model1_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model2_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model3_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model5_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model6_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model7_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model8_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model10_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model12_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model13_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model14_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model15_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model16_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model17_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model18_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model27_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model31_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model32_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model43_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model44_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model45_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model53_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model54_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model55_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model56_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model57_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model58_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model59_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model60_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model61_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model62_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model63_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model74_glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: model75_glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: model79_c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: model79__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model107_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model112_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model121_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con1b_material
        objectName: "ca1x_con1b"
        frameMaps: [{ colorMap: images_ca1x_con1b_png_texture }]
    }
    BrushMaterial {
        id: emerglight_material
        objectName: "emerglight"
        frameMaps: [{ colorMap: images_emerglight_png_texture }]
    }
    BrushMaterial {
        id: glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: generic45_material
        objectName: "generic45"
        frameMaps: [{ colorMap: images_generic45_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: poster18_material
        objectName: "poster18"
        frameMaps: [{ colorMap: images_poster18_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr3b_material
        objectName: "fifties_dr3b"
        frameMaps: [{ colorMap: images_fifties_dr3b_png_texture }]
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
    }
    BrushMaterial {
        id: generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: _rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: lab3_w9_material
        objectName: "lab3_w9"
        frameMaps: [{ colorMap: images_lab3_w9_png_texture }]
    }
    BrushMaterial {
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: out_w2_material
        objectName: "out_w2"
        frameMaps: [{ colorMap: images_out_w2_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: generic015a_material
        objectName: "generic015a"
        frameMaps: [{ colorMap: images_generic015a_png_texture }]
    }
    BrushMaterial {
        id: generic015k_material
        objectName: "generic015k"
        frameMaps: [{ colorMap: images_generic015k_png_texture }]
    }
    BrushMaterial {
        id: generic77_material
        objectName: "generic77"
        frameMaps: [{ colorMap: images_generic77_png_texture }]
    }
    BrushMaterial {
        id: generic86d_material
        objectName: "generic86d"
        frameMaps: [{ colorMap: images_generic86d_png_texture }]
    }
    BrushMaterial {
        id: lab10_dr1c_material
        objectName: "lab10_dr1c"
        frameMaps: [{ colorMap: images_lab10_dr1c_png_texture }]
    }
    BrushMaterial {
        id: lab1_flr10_material
        objectName: "lab1_flr10"
        frameMaps: [{ colorMap: images_lab1_flr10_png_texture }]
    }
    BrushMaterial {
        id: lab1_gear2_material
        objectName: "lab1_gear2"
        frameMaps: [{ colorMap: images_lab1_gear2_png_texture }]
    }
    BrushMaterial {
        id: lab1_gear3_material
        objectName: "lab1_gear3"
        frameMaps: [{ colorMap: images_lab1_gear3_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: lab3_brd4b_material
        objectName: "lab3_brd4b"
        frameMaps: [{ colorMap: images_lab3_brd4b_png_texture }]
    }
    BrushMaterial {
        id: lab3_w6brd_material
        objectName: "lab3_w6brd"
        frameMaps: [{ colorMap: images_lab3_w6brd_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1a_material
        objectName: "silo2_brd1a"
        frameMaps: [{ colorMap: images_silo2_brd1a_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1b_material
        objectName: "silo2_brd1b"
        frameMaps: [{ colorMap: images_silo2_brd1b_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1_material
        objectName: "silo2_c1"
        frameMaps: [{ colorMap: images_silo2_c1_png_texture }]
    }
    BrushMaterial {
        id: silo2_gad2_material
        objectName: "silo2_gad2"
        frameMaps: [{ colorMap: images_silo2_gad2_png_texture }]
    }
    BrushMaterial {
        id: silo2_gad4_material
        objectName: "silo2_gad4"
        frameMaps: [{ colorMap: images_silo2_gad4_png_texture }]
    }
    BrushMaterial {
        id: skkylightdim_material
        objectName: "skkylightdim"
        frameMaps: [{ colorMap: images_skkylightdim_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7b_material
        objectName: "tnnl_flr7b"
        frameMaps: [{ colorMap: images_tnnl_flr7b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4a_material
        objectName: "tnnl_w4a"
        frameMaps: [{ colorMap: images_tnnl_w4a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5d_material
        objectName: "tnnl_w5d"
        frameMaps: [{ colorMap: images_tnnl_w5d_png_texture }]
    }
    BrushMaterial {
        id: _lab1_cmp_material
        objectName: "~lab1_cmp"
        frameMaps: [{ colorMap: images__lab1_cmp_png_texture }]
    }
    BrushMaterial {
        id: _spotred_material
        objectName: "~spotred"
        frameMaps: [{ colorMap: images__spotred_png_texture }]
    }
    WaterMaterial {
        id: _gwater6_material
        objectName: "!gwater6"
        colorMap: images__gwater6_png_texture
        waterColor: "#0d1006"
    }
    BrushMaterial {
        id: c2a3turbine1_material
        objectName: "c2a3turbine1"
        frameMaps: [{ colorMap: images_c2a3turbine1_png_texture }]
    }
    BrushMaterial {
        id: _0fift_wall13_material
        objectName: "-0fift_wall13"
        frameMaps: [{ colorMap: images__0fift_wall13_png_texture }]
    }
    BrushMaterial {
        id: _0lab3_flr4_material
        objectName: "-0lab3_flr4"
        frameMaps: [{ colorMap: images__0lab3_flr4_png_texture }]
    }
    BrushMaterial {
        id: _0out_cuby_material
        objectName: "-0out_cuby"
        frameMaps: [{ colorMap: images__0out_cuby_png_texture }]
    }
    BrushMaterial {
        id: _0out_dirt2_material
        objectName: "-0out_dirt2"
        frameMaps: [{ colorMap: images__0out_dirt2_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2_material
        objectName: "-0silo2_p2"
        frameMaps: [{ colorMap: images__0silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p4_material
        objectName: "-0silo2_p4"
        frameMaps: [{ colorMap: images__0silo2_p4_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_wall1_material
        objectName: "-0silo2_wall1"
        frameMaps: [{ colorMap: images__0silo2_wall1_png_texture }]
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
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labflre_material
        objectName: "c1a0_labflre"
        frameMaps: [{ colorMap: images_c1a0_labflre_png_texture }]
    }
    BrushMaterial {
        id: c2a1_w1_material
        objectName: "c2a1_w1"
        frameMaps: [{ colorMap: images_c2a1_w1_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine3_material
        objectName: "c2a3turbine3"
        frameMaps: [{ colorMap: images_c2a3turbine3_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine4_material
        objectName: "c2a3turbine4"
        frameMaps: [{ colorMap: images_c2a3turbine4_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w3b_material
        objectName: "c3a1_w3b"
        frameMaps: [{ colorMap: images_c3a1_w3b_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp1a_material
        objectName: "fifties_cmp1a"
        frameMaps: [{ colorMap: images_fifties_cmp1a_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp1b_material
        objectName: "fifties_cmp1b"
        frameMaps: [{ colorMap: images_fifties_cmp1b_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp1c_material
        objectName: "fifties_cmp1c"
        frameMaps: [{ colorMap: images_fifties_cmp1c_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b2_material
        objectName: "fifties_cmp3b2"
        frameMaps: [{ colorMap: images_fifties_cmp3b2_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp4a_material
        objectName: "fifties_cmp4a"
        frameMaps: [{ colorMap: images_fifties_cmp4a_png_texture }]
    }
    BrushMaterial {
        id: generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: out_w8dr1_material
        objectName: "out_w8dr1"
        frameMaps: [{ colorMap: images_out_w8dr1_png_texture }]
    }
    BrushMaterial {
        id: _a_generic86_material
        objectName: "+a~generic86"
        frameMaps: [{ colorMap: images__a_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p1_material
        objectName: "-0silo2_p1"
        frameMaps: [{ colorMap: images__0silo2_p1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a3a_root
        objectName: "c2a3a_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a3a_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a3a
                castsShadows: false
                objectName: "c2a3a"
                source: "meshes/c2a3a_mesh.mesh"
                materials: [
                    _0_generic86_material,
                    _0fift_wall13_material,
                    _0lab3_flr4_material,
                    _0out_cuby_material,
                    _0out_dirt2_material,
                    _0silo2_p2_material,
                    _0silo2_p4_material,
                    _0silo2_wall1_material,
                    babtech_dr4_material,
                    babtech_dr4b_material,
                    basetrim02_material,
                    c1a0_labflre_material,
                    c2a1_w1_material,
                    c2a3turbine1_material,
                    c2a3turbine2_material,
                    c2a3turbine3_material,
                    c2a3turbine4_material,
                    c3a1_w3b_material,
                    crete3_flr04_material,
                    drkmtlt_bord11_material,
                    fifties_cmp1a_material,
                    fifties_cmp1b_material,
                    fifties_cmp1c_material,
                    fifties_cmp3b_material,
                    fifties_cmp3b2_material,
                    fifties_cmp4a_material,
                    generic012_material,
                    generic014h_material,
                    generic015a_material,
                    generic015k_material,
                    generic77_material,
                    generic86d_material,
                    lab10_dr1c_material,
                    lab1_flr10_material,
                    lab1_gear2_material,
                    lab1_gear3_material,
                    lab1_stair2b_material,
                    lab3_brd4b_material,
                    lab3_w6brd_material,
                    out_w2_material,
                    silo2_brd1a_material,
                    silo2_brd1b_material,
                    silo2_c1_material,
                    silo2_gad2_material,
                    silo2_gad4_material,
                    skkylightdim_material,
                    tnnl_flr7b_material,
                    tnnl_w4a_material,
                    tnnl_w5d_material,
                    _lab1_cmp_material,
                    _spotred_material,
                    _gwater6_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_fill1_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh113.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh113.mesh"
                castsShadows: false
                materials: [
                    model2_fill1_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh115.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh115.mesh"
                castsShadows: false
                materials: [
                    model3_fill1_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(-0.86, 5.84, 1.9)
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material,
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh121.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh121.mesh"
                castsShadows: false
                materials: [
                    model5_fill1_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh123.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh123.mesh"
                castsShadows: false
                materials: [
                    model6_fill1_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh125.mesh"
                castsShadows: false
                materials: [
                    model7_fill1_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh127.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh127.mesh"
                castsShadows: false
                materials: [
                    model8_fill1_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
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
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh131.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh131.mesh"
                castsShadows: false
                materials: [
                    model10_fill1_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/generic012_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic012_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh135.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh135.mesh"
                castsShadows: false
                materials: [
                    model12_fill1_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh137.mesh"
                castsShadows: false
                materials: [
                    model13_fill1_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh139.mesh"
                castsShadows: false
                materials: [
                    model14_fill1_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh141.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh141.mesh"
                castsShadows: false
                materials: [
                    model15_fill1_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh143.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh143.mesh"
                castsShadows: false
                materials: [
                    model16_fill1_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh145.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh145.mesh"
                castsShadows: false
                materials: [
                    model17_fill1_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh147.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh147.mesh"
                castsShadows: false
                materials: [
                    model18_fill1_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            position: Qt.vector3d(1.86, 5.8, -7)
            shape: MeshShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    fifties_cmp3b2_material,
                    fifties_cmp4a_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            position: Qt.vector3d(1.46, 6.16, -6.28)
            shape: MeshShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material,
                    out_w8dr1_material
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
                    _0silo2_p1_material,
                    generic012_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: ConvexHullShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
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
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh163.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh165.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh165.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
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
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh169.mesh"
                castsShadows: false
                materials: [
                    model27_fill1_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh171.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh171.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh173.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh173.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh175.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh175.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh.mesh"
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
            shape: MeshShape { source: "meshes/fill1_mesh181.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh181.mesh"
                castsShadows: false
                materials: [
                    model32_fill1_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh185.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh185.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh187.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh187.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh189.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh189.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh191.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh191.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh193.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh193.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh195.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh195.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh197.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh197.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh199.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh199.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh201.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh201.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh203.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh203.mesh"
                castsShadows: false
                materials: [
                    model43_fill1_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh205.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh205.mesh"
                castsShadows: false
                materials: [
                    model44_fill1_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh207.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh207.mesh"
                castsShadows: false
                materials: [
                    model45_fill1_material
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
                    generic012_material,
                    _spotyellow_material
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
                    _a_generic86_material,
                    generic012_material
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
                    generic012_material,
                    _spotyellow_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            position: Qt.vector3d(-8, 9.35, -15.35)
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh219.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh219.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh221.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh221.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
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
            shape: MeshShape { source: "meshes/_52_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_52_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4_material,
                    babtech_dr4c_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh.mesh"
                castsShadows: false
                materials: [
                    model53_fill2_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh233.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh233.mesh"
                castsShadows: false
                materials: [
                    model54_fill2_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh235.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh235.mesh"
                castsShadows: false
                materials: [
                    model55_fill2_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh237.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh237.mesh"
                castsShadows: false
                materials: [
                    model56_fill2_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh239.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh239.mesh"
                castsShadows: false
                materials: [
                    model57_fill1_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh241.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh241.mesh"
                castsShadows: false
                materials: [
                    model58_fill1_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh243.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh243.mesh"
                castsShadows: false
                materials: [
                    model59_fill2_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh245.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh245.mesh"
                castsShadows: false
                materials: [
                    model60_fill2_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh247.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh247.mesh"
                castsShadows: false
                materials: [
                    model61_fill2_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh249.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh249.mesh"
                castsShadows: false
                materials: [
                    model62_fill1_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh251.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh251.mesh"
                castsShadows: false
                materials: [
                    model63_fill2_material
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
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material,
                    generic012_material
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
                    generic012_material,
                    generic015a_material,
                    generic015k_material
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
                    generic014h_material,
                    generic015a_material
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
                    generic014h_material,
                    generic015a_material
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
                    generic014h_material,
                    generic015a_material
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
                    generic014h_material,
                    generic015a_material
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
                    generic014h_material,
                    generic015a_material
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
                    generic014h_material,
                    generic015a_material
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
                    generic014h_material,
                    generic015a_material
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
                    generic014h_material,
                    generic015a_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/glassgreen_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassgreen_mesh.mesh"
                castsShadows: false
                materials: [
                    model74_glassgreen_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: MeshShape { source: "meshes/glassgreen_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassgreen_mesh281.mesh"
                castsShadows: false
                materials: [
                    model75_glassgreen_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: ConvexHullShape { source: "meshes/_76_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_76_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    babtech_dr4_material,
                    babtech_dr4c_material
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
                    model79_c2a3turbine2_material,
                    model79__rustyrungs_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh293.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh293.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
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
                    _0_tnnl_lgt4_material,
                    lab3_w6brd_material,
                    lab3_w9_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh313.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh313.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh315.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh315.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh317.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh317.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh319.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh319.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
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
                    c2a3turbine2_material,
                    c2a3turbine3_material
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
                    c2a3turbine2_material,
                    c2a3turbine3_material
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
                    c2a3turbine2_material,
                    c2a3turbine3_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh327.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh327.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh329.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh329.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _97
            objectName: "_97"
            userData: world
            position: Qt.vector3d(-12.96, 5.28, -11.85)
            shape: MeshShape { source: "meshes/_97_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_97_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    fifties_dr3b_material,
                    generic011_material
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
            shape: MeshShape { source: "meshes/_99_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_99_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fifties_lgt2_material,
                    drkmtlt_bord11_material
                ]
            }
        }
        Body {
            id: _100
            objectName: "_100"
            userData: world
            shape: MeshShape { source: "meshes/generic012_mesh343.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic012_mesh343.mesh"
                castsShadows: false
                materials: [
                    generic012_material
                ]
            }
        }
        Body {
            id: _101
            objectName: "_101"
            userData: world
            shape: MeshShape { source: "meshes/generic012_mesh345.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic012_mesh345.mesh"
                castsShadows: false
                materials: [
                    generic012_material
                ]
            }
        }
        Body {
            id: _102
            objectName: "_102"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh347.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh347.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _103
            objectName: "_103"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh349.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh349.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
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
                    generic45_material,
                    generic46_material
                ]
            }
        }
        Body {
            id: _105
            objectName: "_105"
            userData: world
            shape: MeshShape { source: "meshes/_105_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_105_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    poster18_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _107
            objectName: "_107"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh363.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh363.mesh"
                castsShadows: false
                materials: [
                    model107_fill2_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
                ]
            }
        }
        Body {
            id: _110
            objectName: "_110"
            userData: world
            shape: MeshShape { source: "meshes/_110_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_110_mesh.mesh"
                castsShadows: false
                materials: [
                    _0recharge_material,
                    black_material,
                    rechargeedge1_material
                ]
            }
        }
        Body {
            id: _111
            objectName: "_111"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh381.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh381.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _112
            objectName: "_112"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh383.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh383.mesh"
                castsShadows: false
                materials: [
                    model112_fill1_material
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
                    _0_tnnl_lgt4_material,
                    lab3_w6brd_material,
                    lab3_w9_material
                ]
            }
        }
        Body {
            id: _114
            objectName: "_114"
            userData: world
            shape: MeshShape { source: "meshes/_114_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_114_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    lab3_w6brd_material,
                    lab3_w9_material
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
                    _0_tnnl_lgt4_material,
                    lab3_w6brd_material,
                    lab3_w9_material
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
                    _0_tnnl_lgt4_material,
                    lab3_w6brd_material,
                    lab3_w9_material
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
                    _0_tnnl_lgt4_material,
                    lab3_w6brd_material,
                    lab3_w9_material
                ]
            }
        }
        Body {
            id: _118
            objectName: "_118"
            userData: world
            shape: MeshShape { source: "meshes/_118_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_118_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_tnnl_lgt4_material,
                    lab3_w6brd_material,
                    lab3_w9_material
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
                    _0_tnnl_lgt4_material,
                    lab3_w6brd_material,
                    lab3_w9_material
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
                    _0_tnnl_lgt4_material,
                    lab3_w6brd_material,
                    lab3_w9_material
                ]
            }
        }
        Body {
            id: _121
            objectName: "_121"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh401.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh401.mesh"
                castsShadows: false
                materials: [
                    model121_fill2_material
                ]
            }
        }
        Body {
            id: _122
            objectName: "_122"
            userData: world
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
            id: _123
            objectName: "_123"
            userData: world
            shape: MeshShape { source: "meshes/generic011_mesh405.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic011_mesh405.mesh"
                castsShadows: false
                materials: [
                    generic011_material
                ]
            }
        }
        Body {
            id: _124
            objectName: "_124"
            userData: world
            shape: ConvexHullShape { source: "meshes/_124_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_124_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _125
            objectName: "_125"
            userData: world
            shape: ConvexHullShape { source: "meshes/_125_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_125_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/_128_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_128_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _133
            objectName: "_133"
            userData: world
            shape: ConvexHullShape { source: "meshes/_133_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_133_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _134
            objectName: "_134"
            userData: world
            shape: ConvexHullShape { source: "meshes/_134_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_134_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _135
            objectName: "_135"
            userData: world
            shape: ConvexHullShape { source: "meshes/_135_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_135_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _136
            objectName: "_136"
            userData: world
            shape: MeshShape { source: "meshes/_136_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
    }

    // Animations:
}
