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

    // Resources
    Texture {
        id: images_out_vnt_png_texture
        objectName: "images/out_vnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_vnt.png"
    }
    Texture {
        id: images_sign49_04_png_texture
        objectName: "images/sign49_04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign49_04.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images__0lab1_w6b_png_texture
        objectName: "images/+0lab1_w6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6b.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images_generic_113a_png_texture
        objectName: "images/generic_113a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_113a.png"
    }
    Texture {
        id: images_fifties_cmp4e_png_texture
        objectName: "images/fifties_cmp4e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp4e.png"
    }
    Texture {
        id: images_table2_png_texture
        objectName: "images/table2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/table2.png"
    }
    Texture {
        id: images_generic015v2_png_texture
        objectName: "images/generic015v2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v2.png"
    }
    Texture {
        id: images_generic011_png_texture
        objectName: "images/generic011.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic011.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images__0silo2_p2_png_texture
        objectName: "images/-0silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images__0waterf_png_texture
        objectName: "images/+0waterf.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0waterf.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images_yellow_png_texture
        objectName: "images/yellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/yellow.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_lab10_dr1c_png_texture
        objectName: "images/lab10_dr1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab10_dr1c.png"
    }
    Texture {
        id: images_out_dmplid_png_texture
        objectName: "images/out_dmplid.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmplid.png"
    }
    Texture {
        id: images_out_dmp4b_png_texture
        objectName: "images/out_dmp4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmp4b.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_out_dmp4c_png_texture
        objectName: "images/out_dmp4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmp4c.png"
    }
    Texture {
        id: images_out_dmp4a_png_texture
        objectName: "images/out_dmp4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmp4a.png"
    }
    Texture {
        id: images_generic67_png_texture
        objectName: "images/generic67.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic67.png"
    }
    Texture {
        id: images_stripes3_png_texture
        objectName: "images/stripes3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes3.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_sign26b_png_texture
        objectName: "images/sign26b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign26b.png"
    }
    Texture {
        id: images_lab1_w1_png_texture
        objectName: "images/lab1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w1.png"
    }
    Texture {
        id: images__0_fifts_lght4_png_texture
        objectName: "images/+0~fifts_lght4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght4.png"
    }
    Texture {
        id: images__a_fifts_lght4_png_texture
        objectName: "images/+a~fifts_lght4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght4.png"
    }
    Texture {
        id: images_lab1_w1a_png_texture
        objectName: "images/lab1_w1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w1a.png"
    }
    Texture {
        id: images_generic015v_png_texture
        objectName: "images/generic015v.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v.png"
    }
    Texture {
        id: images_lab1_gear4_png_texture
        objectName: "images/lab1_gear4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gear4.png"
    }
    Texture {
        id: images__0_metalstch2_png_texture
        objectName: "images/+0~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~metalstch2.png"
    }
    Texture {
        id: images_generic_113_png_texture
        objectName: "images/generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_113.png"
    }
    Texture {
        id: images_fifties_dr8b_png_texture
        objectName: "images/fifties_dr8b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr8b.png"
    }
    Texture {
        id: images_generic116_png_texture
        objectName: "images/generic116.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic116.png"
    }
    Texture {
        id: images__0laser1fall_png_texture
        objectName: "images/+0laser1fall.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0laser1fall.png"
    }
    Texture {
        id: images_barreltop_png_texture
        objectName: "images/barreltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barreltop.png"
    }
    Texture {
        id: images_nwbarrel_png_texture
        objectName: "images/nwbarrel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/nwbarrel.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_generic93_png_texture
        objectName: "images/generic93.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic93.png"
    }
    Texture {
        id: images_sign7_png_texture
        objectName: "images/sign7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign7.png"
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
        id: images__ladder2b_png_texture
        objectName: "images/_ladder2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2b.png"
    }
    Texture {
        id: images__rustyrungs_png_texture
        objectName: "images/_rustyrungs.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rustyrungs.png"
    }
    Texture {
        id: images_tech_pan4_png_texture
        objectName: "images/tech_pan4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_pan4.png"
    }
    Texture {
        id: images_lab1_brd3d_png_texture
        objectName: "images/lab1_brd3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3d.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images_water4b_png_texture
        objectName: "images/water4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water4b.png"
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
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images_c2a4x_c3_png_texture
        objectName: "images/c2a4x_c3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_c3.png"
    }
    Texture {
        id: images_c2a4e_w1b_png_texture
        objectName: "images/c2a4e_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1b.png"
    }
    Texture {
        id: images_c1a1sign3_png_texture
        objectName: "images/c1a1sign3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1sign3.png"
    }
    Texture {
        id: images_generic69_png_texture
        objectName: "images/generic69.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic69.png"
    }
    Texture {
        id: images_lab1_c4d2_png_texture
        objectName: "images/lab1_c4d2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_c4d2.png"
    }
    Texture {
        id: images_c1a1_flr2b_png_texture
        objectName: "images/c1a1_flr2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr2b.png"
    }
    Texture {
        id: images_fifties_dr1_png_texture
        objectName: "images/fifties_dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr1.png"
    }
    Texture {
        id: images_ammo04_png_texture
        objectName: "images/ammo04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo04.png"
    }
    Texture {
        id: images_ammo03_png_texture
        objectName: "images/ammo03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo03.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_lab1_brd3fy_png_texture
        objectName: "images/lab1_brd3fy.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3fy.png"
    }
    Texture {
        id: images_generic108a_png_texture
        objectName: "images/generic108a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic108a.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_lab1_brd3e_png_texture
        objectName: "images/lab1_brd3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3e.png"
    }
    Texture {
        id: images_baseflr01_png_texture
        objectName: "images/baseflr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/baseflr01.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images_duct_wall02_png_texture
        objectName: "images/duct_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall02.png"
    }
    Texture {
        id: images_c1a1_trim2_png_texture
        objectName: "images/c1a1_trim2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_trim2.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images_lab1_panel1f_png_texture
        objectName: "images/lab1_panel1f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1f.png"
    }
    Texture {
        id: images_generic95_png_texture
        objectName: "images/generic95.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic95.png"
    }
    Texture {
        id: images_fifties_cmp3c_png_texture
        objectName: "images/fifties_cmp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3c.png"
    }
    Texture {
        id: images_duct_vnt_png_texture
        objectName: "images/duct_vnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt.png"
    }
    Texture {
        id: images_lab1_brd3g_png_texture
        objectName: "images/lab1_brd3g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3g.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images_lab1_panelh_png_texture
        objectName: "images/lab1_panelh.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panelh.png"
    }
    Texture {
        id: images_generic77_png_texture
        objectName: "images/generic77.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic77.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images_crete4_flr03_png_texture
        objectName: "images/crete4_flr03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr03.png"
    }
    Texture {
        id: images_drkmtlt_ceil01b_png_texture
        objectName: "images/drkmtlt_ceil01b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_ceil01b.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_c1a1_c1b_png_texture
        objectName: "images/c1a1_c1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_c1b.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images__0_generic85_png_texture
        objectName: "images/+0~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic85.png"
    }
    Texture {
        id: images_steel_png_texture
        objectName: "images/steel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/steel.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_chromebar_png_texture
        objectName: "images/chromebar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chromebar.png"
    }
    Texture {
        id: images_lab1_panel2_png_texture
        objectName: "images/lab1_panel2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel2.png"
    }
    Texture {
        id: images_generic015v3_png_texture
        objectName: "images/generic015v3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v3.png"
    }
    Texture {
        id: images_lab1_brd3b_png_texture
        objectName: "images/lab1_brd3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3b.png"
    }
    Texture {
        id: images_metal_wall04_png_texture
        objectName: "images/metal_wall04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/metal_wall04.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images__a_generic85_png_texture
        objectName: "images/+a~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic85.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
    }
    Texture {
        id: images__alab1_w6b_png_texture
        objectName: "images/+alab1_w6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6b.png"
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
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model4__0laser1fall_material
        objectName: "+0laser1fall"
        frameMaps: [{ colorMap: images__0laser1fall_png_texture }]
        frameCount: 4
        frameDuration: 100
    }
    BrushMaterial {
        id: model21_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model21__ladder2b_material
        objectName: "_ladder2b"
        frameMaps: [{ colorMap: images__ladder2b_png_texture }]
    }
    BrushMaterial {
        id: model21__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model42_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model49_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model56_lab1_brd3fy_material
        objectName: "lab1_brd3fy"
        frameMaps: [{ colorMap: images_lab1_brd3fy_png_texture }]
    }
    BrushMaterial {
        id: model57_generic_113_material
        objectName: "generic_113"
        frameMaps: [{ colorMap: images_generic_113_png_texture }]
    }
    BrushMaterial {
        id: model58_generic_113_material
        objectName: "generic_113"
        frameMaps: [{ colorMap: images_generic_113_png_texture }]
    }
    BrushMaterial {
        id: model59_lab1_brd3fy_material
        objectName: "lab1_brd3fy"
        frameMaps: [{ colorMap: images_lab1_brd3fy_png_texture }]
    }
    WaterMaterial {
        id: model65_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model96__0waterf_material
        objectName: "+0waterf"
        frameMaps: [{ colorMap: images__0waterf_png_texture }]
        frameCount: 5
        frameDuration: 100
    }
    BrushMaterial {
        id: model98_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model112__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model117_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model118_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model122_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model123_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model124_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model126_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model129_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model131_c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: model131__spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: model132_c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: model132__spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr8b_material
        objectName: "fifties_dr8b"
        frameMaps: [{ colorMap: images_fifties_dr8b_png_texture }]
    }
    BrushMaterial {
        id: tech_pan4_material
        objectName: "tech_pan4"
        frameMaps: [{ colorMap: images_tech_pan4_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3d_material
        objectName: "lab1_brd3d"
        frameMaps: [{ colorMap: images_lab1_brd3d_png_texture }]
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
        id: generic93_material
        objectName: "generic93"
        frameMaps: [{ colorMap: images_generic93_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: generic67_material
        objectName: "generic67"
        frameMaps: [{ colorMap: images_generic67_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: c1a1_trim2_material
        objectName: "c1a1_trim2"
        frameMaps: [{ colorMap: images_c1a1_trim2_png_texture }]
    }
    BrushMaterial {
        id: yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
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
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: generic77_material
        objectName: "generic77"
        frameMaps: [{ colorMap: images_generic77_png_texture }]
    }
    BrushMaterial {
        id: lab1_w1a_material
        objectName: "lab1_w1a"
        frameMaps: [{ colorMap: images_lab1_w1a_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: chromebar_material
        objectName: "chromebar"
        frameMaps: [{ colorMap: images_chromebar_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3b_material
        objectName: "lab1_brd3b"
        frameMaps: [{ colorMap: images_lab1_brd3b_png_texture }]
    }
    BrushMaterial {
        id: lab10_dr1c_material
        objectName: "lab10_dr1c"
        frameMaps: [{ colorMap: images_lab10_dr1c_png_texture }]
    }
    BrushMaterial {
        id: out_dmplid_material
        objectName: "out_dmplid"
        frameMaps: [{ colorMap: images_out_dmplid_png_texture }]
    }
    BrushMaterial {
        id: out_dmp4b_material
        objectName: "out_dmp4b"
        frameMaps: [{ colorMap: images_out_dmp4b_png_texture }]
    }
    BrushMaterial {
        id: out_dmp4c_material
        objectName: "out_dmp4c"
        frameMaps: [{ colorMap: images_out_dmp4c_png_texture }]
    }
    BrushMaterial {
        id: out_dmp4a_material
        objectName: "out_dmp4a"
        frameMaps: [{ colorMap: images_out_dmp4a_png_texture }]
    }
    BrushMaterial {
        id: stripes3_material
        objectName: "stripes3"
        frameMaps: [{ colorMap: images_stripes3_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: sign26b_material
        objectName: "sign26b"
        frameMaps: [{ colorMap: images_sign26b_png_texture }]
    }
    BrushMaterial {
        id: lab1_w1_material
        objectName: "lab1_w1"
        frameMaps: [{ colorMap: images_lab1_w1_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght4_material
        objectName: "+0~fifts_lght4"
        frameMaps: [{ colorMap: images__0_fifts_lght4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght4_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght4_material
        objectName: "+a~fifts_lght4"
        frameMaps: [{ colorMap: images__a_fifts_lght4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght4_png_texture }]
    }
    BrushMaterial {
        id: c1a1_c1b_material
        objectName: "c1a1_c1b"
        frameMaps: [{ colorMap: images_c1a1_c1b_png_texture }]
    }
    BrushMaterial {
        id: generic015v_material
        objectName: "generic015v"
        frameMaps: [{ colorMap: images_generic015v_png_texture }]
    }
    BrushMaterial {
        id: generic015v2_material
        objectName: "generic015v2"
        frameMaps: [{ colorMap: images_generic015v2_png_texture }]
    }
    BrushMaterial {
        id: sign49_04_material
        objectName: "sign49_04"
        frameMaps: [{ colorMap: images_sign49_04_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6b_material
        objectName: "+0lab1_w6b"
        frameMaps: [{ colorMap: images__0lab1_w6b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6b_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: generic_113a_material
        objectName: "generic_113a"
        frameMaps: [{ colorMap: images_generic_113a_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp4e_material
        objectName: "fifties_cmp4e"
        frameMaps: [{ colorMap: images_fifties_cmp4e_png_texture }]
    }
    BrushMaterial {
        id: table2_material
        objectName: "table2"
        frameMaps: [{ colorMap: images_table2_png_texture }]
    }
    BrushMaterial {
        id: out_vnt_material
        objectName: "out_vnt"
        frameMaps: [{ colorMap: images_out_vnt_png_texture }]
    }
    BrushMaterial {
        id: generic011_material
        objectName: "generic011"
        frameMaps: [{ colorMap: images_generic011_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel2_material
        objectName: "lab1_panel2"
        frameMaps: [{ colorMap: images_lab1_panel2_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3fy_material
        objectName: "lab1_brd3fy"
        frameMaps: [{ colorMap: images_lab1_brd3fy_png_texture }]
    }
    BrushMaterial {
        id: duct_wall02_material
        objectName: "duct_wall02"
        frameMaps: [{ colorMap: images_duct_wall02_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: lab1_panelh_material
        objectName: "lab1_panelh"
        frameMaps: [{ colorMap: images_lab1_panelh_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: steel_material
        objectName: "steel"
        frameMaps: [{ colorMap: images_steel_png_texture }]
    }
    BrushMaterial {
        id: _0_generic85_material
        objectName: "+0~generic85"
        frameMaps: [{ colorMap: images__0_generic85_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic85_png_texture }]
    }
    BrushMaterial {
        id: generic015v3_material
        objectName: "generic015v3"
        frameMaps: [{ colorMap: images_generic015v3_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr03_material
        objectName: "crete4_flr03"
        frameMaps: [{ colorMap: images_crete4_flr03_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: baseflr01_material
        objectName: "baseflr01"
        frameMaps: [{ colorMap: images_baseflr01_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2_material
        objectName: "-0silo2_p2"
        frameMaps: [{ colorMap: images__0silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: generic95_material
        objectName: "generic95"
        frameMaps: [{ colorMap: images_generic95_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3g_material
        objectName: "lab1_brd3g"
        frameMaps: [{ colorMap: images_lab1_brd3g_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: _alab1_w6_material
        objectName: "+alab1_w6"
        frameMaps: [{ colorMap: images__alab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt_material
        objectName: "duct_vnt"
        frameMaps: [{ colorMap: images_duct_vnt_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1f_material
        objectName: "lab1_panel1f"
        frameMaps: [{ colorMap: images_lab1_panel1f_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: _a_fifties_lgt2_material
        objectName: "+a~fifties_lgt2"
        frameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3e_material
        objectName: "lab1_brd3e"
        frameMaps: [{ colorMap: images_lab1_brd3e_png_texture }]
    }
    BrushMaterial {
        id: generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: metal_wall04_material
        objectName: "metal_wall04"
        frameMaps: [{ colorMap: images_metal_wall04_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: nwbarrel_material
        objectName: "nwbarrel"
        frameMaps: [{ colorMap: images_nwbarrel_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: lab1_gear4_material
        objectName: "lab1_gear4"
        frameMaps: [{ colorMap: images_lab1_gear4_png_texture }]
    }
    BrushMaterial {
        id: sign7_material
        objectName: "sign7"
        frameMaps: [{ colorMap: images_sign7_png_texture }]
    }
    BrushMaterial {
        id: barreltop_material
        objectName: "barreltop"
        frameMaps: [{ colorMap: images_barreltop_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: _0waterf_material
        objectName: "+0waterf"
        frameMaps: [{ colorMap: images__0waterf_png_texture }]
        frameCount: 5
        frameDuration: 100
    }
    BrushMaterial {
        id: ammo02_material
        objectName: "ammo02"
        frameMaps: [{ colorMap: images_ammo02_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
    }
    BrushMaterial {
        id: ammo03_material
        objectName: "ammo03"
        frameMaps: [{ colorMap: images_ammo03_png_texture }]
    }
    BrushMaterial {
        id: ammo04_material
        objectName: "ammo04"
        frameMaps: [{ colorMap: images_ammo04_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr1_material
        objectName: "fifties_dr1"
        frameMaps: [{ colorMap: images_fifties_dr1_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr2b_material
        objectName: "c1a1_flr2b"
        frameMaps: [{ colorMap: images_c1a1_flr2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_c4d2_material
        objectName: "lab1_c4d2"
        frameMaps: [{ colorMap: images_lab1_c4d2_png_texture }]
    }
    BrushMaterial {
        id: generic69_material
        objectName: "generic69"
        frameMaps: [{ colorMap: images_generic69_png_texture }]
    }
    BrushMaterial {
        id: c1a1sign3_material
        objectName: "c1a1sign3"
        frameMaps: [{ colorMap: images_c1a1sign3_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_c3_material
        objectName: "c2a4x_c3"
        frameMaps: [{ colorMap: images_c2a4x_c3_png_texture }]
    }
    BrushMaterial {
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: _a_generic86_material
        objectName: "+a~generic86"
        frameMaps: [{ colorMap: images__a_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic86_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: _0_metalstch2_material
        objectName: "+0~metalstch2"
        frameMaps: [{ colorMap: images__0_metalstch2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_metalstch2_png_texture }]
    }
    BrushMaterial {
        id: generic_113_material
        objectName: "generic_113"
        frameMaps: [{ colorMap: images_generic_113_png_texture }]
    }
    BrushMaterial {
        id: generic116_material
        objectName: "generic116"
        frameMaps: [{ colorMap: images_generic116_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a1b_root
        objectName: "c1a1b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a1b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a1b
                castsShadows: false
                objectName: "c1a1b"
                source: "meshes/c1a1b_mesh.mesh"
                materials: [
                    lab1_brd3d_material,
                    lab1_panel2_material,
                    lab1_brd3fy_material,
                    duct_wall02_material,
                    fifties_cmp3c_material,
                    lab1_panelh_material,
                    _0_generic86b_material,
                    _0_generic86_material,
                    steel_material,
                    _0_generic85_material,
                    generic015v3_material,
                    basetrim02_material,
                    crete4_flr03_material,
                    drkmtlt_bord11_material,
                    baseflr01_material,
                    _0lab1_w6_material,
                    generic95_material,
                    lab1_brd3g_material,
                    crete4_flr01_material,
                    _alab1_w6_material,
                    duct_vnt_material,
                    lab1_panel1f_material,
                    lab1_panel1d_material,
                    _a_fifties_lgt2_material,
                    lab1_brd3e_material,
                    generic108a_material,
                    metal_wall04_material,
                    black_material,
                    _0_generic86r_material,
                    c1a1_c1b_material,
                    drkmtlt_ceil01b_material,
                    chromebar_material,
                    lab1_brd3b_material,
                    lab10_dr1c_material,
                    out_dmplid_material,
                    out_dmp4b_material,
                    out_dmp4c_material,
                    out_dmp4a_material,
                    stripes3_material,
                    _0_fifties_lgt2_material,
                    sign26b_material,
                    lab1_w1_material,
                    _0_fifts_lght4_material,
                    _a_fifts_lght4_material,
                    lab1_w1a_material,
                    generic015v_material,
                    generic015v2_material,
                    sign49_04_material,
                    _0_light5a_material,
                    _0lab1_w6b_material,
                    lab1_stair2b_material,
                    _0_light4a_material,
                    generic_113a_material,
                    fifties_cmp4e_material,
                    table2_material,
                    out_vnt_material,
                    generic011_material,
                    c2a3turbine2_material,
                    _0silo2_p2_material,
                    _0waterf_material,
                    ammo02_material,
                    ammo01_material,
                    ammo03_material,
                    ammo04_material,
                    fifties_dr1_material,
                    c1a1_flr2b_material,
                    lab1_c4d2_material,
                    generic69_material,
                    c1a1sign3_material,
                    c2a4e_w1b_material,
                    c2a4x_c3_material,
                    _spotblue_material,
                    tnnl_flr1a_material,
                    _spotyellow_material,
                    _a_generic86_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_glass_med_material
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
                    generic028_material,
                    _0_metalstch2_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            position: Qt.vector3d(9.84, -1.72, -10.22)
            shape: MeshShape { source: "meshes/_3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_3_mesh.mesh"
                castsShadows: false
                materials: [
                    generic_113_material,
                    generic116_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_0laser1fall_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0laser1fall_mesh.mesh"
                castsShadows: false
                materials: [
                    model4__0laser1fall_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            position: Qt.vector3d(10.03, -2.16, -14.53)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.03, 2.16, 14.53)
                shape: ConvexHullShape { source: "meshes/_5_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.03, 2.16, 14.53)
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(1.14, -1.64, -13.92)
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    babtech_dr4c_material,
                    lab1_gear4_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(10.4, -1.64, -16.62)
            shape: MeshShape { source: "meshes/_7_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_7_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    babtech_dr4c_material,
                    lab1_gear4_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            position: Qt.vector3d(1.6, -0.7, 3.23)
            shape: MeshShape { source: "meshes/_8_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_8_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material,
                    drkmtlt_bord11_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/_0_light4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_light4a_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_light4a_material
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
                    lab1_panel2_material,
                    basetrim02_material,
                    sign7_material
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
                    lab10_dr1c_material,
                    out_vnt_material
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
            shape: MeshShape { source: "meshes/stripes3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/stripes3_mesh.mesh"
                castsShadows: false
                materials: [
                    stripes3_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            position: Qt.vector3d(10.4, -1.72, -12.4)
            shape: MeshShape { source: "meshes/_15_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_15_mesh.mesh"
                castsShadows: false
                materials: [
                    out_dmplid_material,
                    out_dmp4b_material,
                    out_dmp4a_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: ConvexHullShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    lab1_panel2_material,
                    basetrim02_material,
                    sign7_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/duct_vnt_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/duct_vnt_mesh.mesh"
                castsShadows: false
                materials: [
                    duct_vnt_material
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
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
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
                    model21_fifties_cmp3c_material,
                    model21__ladder2b_material,
                    model21__rustyrungs_material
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
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh227.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh227.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh229.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh229.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh231.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh231.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            position: Qt.vector3d(10.97, -2.16, -13.39)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.97, 2.16, 13.39)
                shape: ConvexHullShape { source: "meshes/_26_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.97, 2.16, 13.39)
                source: "meshes/_26_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            position: Qt.vector3d(13.16, -2.19, -19.63)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-13.16, 2.19, 19.63)
                shape: ConvexHullShape { source: "meshes/_27_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-13.16, 2.19, 19.63)
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            position: Qt.vector3d(14.66, -2.19, -18.37)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-14.66, 2.19, 18.37)
                shape: ConvexHullShape { source: "meshes/_28_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-14.66, 2.19, 18.37)
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            position: Qt.vector3d(10.31, -1.99, -7.82)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.31, 1.99, 7.82)
                shape: ConvexHullShape { source: "meshes/_29_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.31, 1.99, 7.82)
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            position: Qt.vector3d(10.8, -1.99, -7.82)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.8, 1.99, 7.82)
                shape: ConvexHullShape { source: "meshes/_30_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.8, 1.99, 7.82)
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            position: Qt.vector3d(11.39, -1.99, -10.17)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-11.39, 1.99, 10.17)
                shape: ConvexHullShape { source: "meshes/_31_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-11.39, 1.99, 10.17)
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            position: Qt.vector3d(7.87, -2.19, -4.11)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-7.87, 2.19, 4.11)
                shape: ConvexHullShape { source: "meshes/_32_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-7.87, 2.19, 4.11)
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            position: Qt.vector3d(5.99, -0.35, 1.79)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.99, 0.35, -1.79)
                shape: ConvexHullShape { source: "meshes/_33_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.99, 0.35, -1.79)
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            position: Qt.vector3d(6.83, -0.35, 3.65)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.83, 0.35, -3.65)
                shape: ConvexHullShape { source: "meshes/_34_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.83, 0.35, -3.65)
                source: "meshes/_34_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            position: Qt.vector3d(5.99, -0.35, 3.39)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.99, 0.35, -3.39)
                shape: ConvexHullShape { source: "meshes/_35_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.99, 0.35, -3.39)
                source: "meshes/_35_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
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
                    steel_material,
                    _0_metalstch2_material,
                    tech_pan4_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/steel_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/steel_mesh.mesh"
                castsShadows: false
                materials: [
                    steel_material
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
                    steel_material,
                    drkmtlt_bord11_material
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
                    drkmtlt_bord11_material,
                    lab1_brd3e_material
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
            shape: MeshShape { source: "meshes/glass_med_mesh267.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh267.mesh"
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
            shape: MeshShape { source: "meshes/_44_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_44_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    medkitedge1_material,
                    _0medkit_material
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
                    black_material,
                    medkitedge1_material,
                    _0medkit_material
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
            shape: ConvexHullShape { source: "meshes/_47_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_47_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_bord11_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_bord11_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh285.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh285.mesh"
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
            shape: MeshShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_panel2_material,
                    _0_fifties_lgt2_material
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
            shape: MeshShape { source: "meshes/generic_113_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_113_mesh.mesh"
                castsShadows: false
                materials: [
                    generic_113_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: MeshShape { source: "meshes/generic_113_mesh293.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_113_mesh293.mesh"
                castsShadows: false
                materials: [
                    generic_113_material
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
                    generic_113_material,
                    generic93_material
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
                    generic_113_material,
                    generic93_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3fy_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3fy_mesh.mesh"
                castsShadows: false
                materials: [
                    model56_lab1_brd3fy_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            position: Qt.vector3d(3.84, -1.88, -14.8)
            shape: MeshShape { source: "meshes/generic_113_mesh303.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_113_mesh303.mesh"
                castsShadows: false
                materials: [
                    model57_generic_113_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/generic_113_mesh305.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_113_mesh305.mesh"
                castsShadows: false
                materials: [
                    model58_generic_113_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3fy_mesh307.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3fy_mesh307.mesh"
                castsShadows: false
                materials: [
                    model59_lab1_brd3fy_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            position: Qt.vector3d(5.28, -2.2, -8.87)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.28, 2.2, 8.87)
                shape: ConvexHullShape { source: "meshes/_60_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.28, 2.2, 8.87)
                source: "meshes/_60_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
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
                    black_material,
                    medkitedge1_material,
                    _0medkit_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            position: Qt.vector3d(7.44, -0.38, 0.36)
            shape: MeshShape { source: "meshes/_62_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_62_mesh.mesh"
                castsShadows: false
                materials: [
                    generic116_material,
                    fifties_dr8b_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh317.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh317.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh319.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh319.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            position: Qt.vector3d(8.14, -8.72, -26.76)
            shape: ConvexHullShape { source: "meshes/water4b_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water4b_mesh.mesh"
                castsShadows: false
                materials: [
                    model65_water4b_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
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
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/generic011_mesh327.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic011_mesh327.mesh"
                castsShadows: false
                materials: [
                    generic011_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/generic011_mesh329.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic011_mesh329.mesh"
                castsShadows: false
                materials: [
                    generic011_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: ConvexHullShape { source: "meshes/drkmtlt_ceil01b_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: ConvexHullShape { source: "meshes/drkmtlt_ceil01b_mesh333.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh333.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: ConvexHullShape { source: "meshes/drkmtlt_ceil01b_mesh335.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh335.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: ConvexHullShape { source: "meshes/drkmtlt_ceil01b_mesh337.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh337.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: ConvexHullShape { source: "meshes/drkmtlt_ceil01b_mesh339.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh339.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: ConvexHullShape { source: "meshes/drkmtlt_ceil01b_mesh341.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh341.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh343.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh343.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh345.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh345.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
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
            objectName: "_79"
            userData: world
            position: Qt.vector3d(4.29, -2.61, -17.5)
            shape: MeshShape { source: "meshes/chromebar_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/chromebar_mesh.mesh"
                castsShadows: false
                materials: [
                    chromebar_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            position: Qt.vector3d(7.25, -2.61, -22.04)
            shape: MeshShape { source: "meshes/chromebar_mesh353.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/chromebar_mesh353.mesh"
                castsShadows: false
                materials: [
                    chromebar_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            position: Qt.vector3d(8.57, -2.62, -22.05)
            shape: MeshShape { source: "meshes/_81_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_81_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            position: Qt.vector3d(11.86, -2.62, -23.47)
            shape: MeshShape { source: "meshes/_82_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_82_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            position: Qt.vector3d(11.86, -2.62, -20.82)
            shape: MeshShape { source: "meshes/_83_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_83_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            position: Qt.vector3d(9.32, -2.61, -15.56)
            shape: MeshShape { source: "meshes/chromebar_mesh365.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/chromebar_mesh365.mesh"
                castsShadows: false
                materials: [
                    chromebar_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            position: Qt.vector3d(10.64, -2.62, -15.57)
            shape: MeshShape { source: "meshes/_85_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_85_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            position: Qt.vector3d(8, -2.62, -15.57)
            shape: MeshShape { source: "meshes/_86_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_86_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            position: Qt.vector3d(11.86, -2.62, -18.18)
            shape: MeshShape { source: "meshes/_87_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_87_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            position: Qt.vector3d(4.29, -2.62, -18.82)
            shape: MeshShape { source: "meshes/_88_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_88_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            position: Qt.vector3d(4.29, -2.62, -16.18)
            shape: MeshShape { source: "meshes/_89_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_89_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _90
            objectName: "_90"
            userData: world
            position: Qt.vector3d(4.29, -2.61, -20.15)
            shape: MeshShape { source: "meshes/chromebar_mesh377.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/chromebar_mesh377.mesh"
                castsShadows: false
                materials: [
                    chromebar_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            position: Qt.vector3d(5.93, -2.62, -22.05)
            shape: MeshShape { source: "meshes/_91_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_91_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            position: Qt.vector3d(4.29, -2.62, -21.47)
            shape: MeshShape { source: "meshes/_92_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_92_mesh.mesh"
                castsShadows: false
                materials: [
                    yellow_material,
                    babtech_ceil01_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            position: Qt.vector3d(11.86, -2.61, -22.15)
            shape: MeshShape { source: "meshes/chromebar_mesh383.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/chromebar_mesh383.mesh"
                castsShadows: false
                materials: [
                    chromebar_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            position: Qt.vector3d(11.86, -2.61, -19.5)
            shape: MeshShape { source: "meshes/chromebar_mesh385.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/chromebar_mesh385.mesh"
                castsShadows: false
                materials: [
                    chromebar_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            shape: ConvexHullShape { source: "meshes/_95_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_95_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            shape: MeshShape { source: "meshes/_0waterf_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0waterf_mesh.mesh"
                castsShadows: false
                materials: [
                    model96__0waterf_material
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
                    model98_aaatrigger_material
                ]
            }
        }
        Body {
            id: _99
            objectName: "_99"
            userData: world
            position: Qt.vector3d(3.66, -2.2, -13.01)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-3.66, 2.2, 13.01)
                shape: ConvexHullShape { source: "meshes/_99_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-3.66, 2.2, 13.01)
                source: "meshes/_99_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _100
            objectName: "_100"
            userData: world
            position: Qt.vector3d(4.77, -2.2, -11.37)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-4.77, 2.2, 11.37)
                shape: ConvexHullShape { source: "meshes/_100_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-4.77, 2.2, 11.37)
                source: "meshes/_100_mesh.mesh"
                castsShadows: false
                materials: [
                    barreltop_material,
                    nwbarrel_material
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
                    basetrim02_material,
                    generic46_material,
                    generic67_material,
                    con1_wall01p_material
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
                    drkmtlt_bord11_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _103
            objectName: "_103"
            userData: world
            shape: MeshShape { source: "meshes/_103_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_103_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    nwbarrel_material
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
                    drkmtlt_bord11_material,
                    nwbarrel_material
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
                    nwbarrel_material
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
                    basetrim02_material,
                    generic46_material,
                    generic67_material,
                    con1_wall01p_material
                ]
            }
        }
        Body {
            id: _107
            objectName: "_107"
            userData: world
            shape: MeshShape { source: "meshes/_107_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_107_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _108
            objectName: "_108"
            userData: world
            position: Qt.vector3d(7.12, -2.54, -17.7)
            shape: MeshShape { source: "meshes/out_vnt_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_vnt_mesh.mesh"
                castsShadows: false
                materials: [
                    out_vnt_material
                ]
            }
        }
        Body {
            id: _109
            objectName: "_109"
            userData: world
            position: Qt.vector3d(8.76, -2.54, -18.96)
            shape: MeshShape { source: "meshes/out_vnt_mesh421.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_vnt_mesh421.mesh"
                castsShadows: false
                materials: [
                    out_vnt_material
                ]
            }
        }
        Body {
            id: _110
            objectName: "_110"
            userData: world
            shape: MeshShape { source: "meshes/out_vnt_mesh423.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_vnt_mesh423.mesh"
                castsShadows: false
                materials: [
                    out_vnt_material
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
                    generic_113_material,
                    generic116_material
                ]
            }
        }
        Body {
            id: _112
            objectName: "_112"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model112__grate4a_material
                ]
            }
        }
        Body {
            id: _113
            objectName: "_113"
            userData: world
            position: Qt.vector3d(11.61, -3.77, -24.08)
            shape: MeshShape { source: "meshes/_113_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_113_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic011_material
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
                    fifties_dr1_material,
                    generic77_material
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
            shape: MeshShape { source: "meshes/_116_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_116_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    _ageneric_113_material,
                    c1a1_trim2_material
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
                    model117_aaatrigger_material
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
                    model118_aaatrigger_material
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
            shape: MeshShape { source: "meshes/_120_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_120_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    medkitedge1_material,
                    _0medkit_material
                ]
            }
        }
        Body {
            id: _121
            objectName: "_121"
            userData: world
            shape: MeshShape { source: "meshes/_0_light4a_mesh453.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_light4a_mesh453.mesh"
                castsShadows: false
                materials: [
                    _0_light4a_material
                ]
            }
        }
        Body {
            id: _122
            objectName: "_122"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh455.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh455.mesh"
                castsShadows: false
                materials: [
                    model122_glass_med_material
                ]
            }
        }
        Body {
            id: _123
            objectName: "_123"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh457.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh457.mesh"
                castsShadows: false
                materials: [
                    model123_glass_med_material
                ]
            }
        }
        Body {
            id: _124
            objectName: "_124"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh459.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh459.mesh"
                castsShadows: false
                materials: [
                    model124_glass_med_material
                ]
            }
        }
        Body {
            id: _125
            objectName: "_125"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_bord11_mesh461.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_bord11_mesh461.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material
                ]
            }
        }
        Body {
            id: _126
            objectName: "_126"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh463.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh463.mesh"
                castsShadows: false
                materials: [
                    model126_glass_med_material
                ]
            }
        }
        Body {
            id: _127
            objectName: "_127"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_bord11_mesh465.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_bord11_mesh465.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material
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
            shape: MeshShape { source: "meshes/glass_med_mesh469.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh469.mesh"
                castsShadows: false
                materials: [
                    model129_glass_med_material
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
                    drkmtlt_bord11_material,
                    generic028_material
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
                    model131_c2a4e_w1b_material,
                    model131__spotyellow_material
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
                    model132_c2a4e_w1b_material,
                    model132__spotyellow_material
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
    }

    // Animations:
}
