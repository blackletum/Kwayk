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
    // Resources
    Texture {
        id: images__aelev_up_png_texture
        objectName: "images/+aelev_up.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+aelev_up.png"
    }
    Texture {
        id: images_generic028c_png_texture
        objectName: "images/generic028c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028c.png"
    }
    Texture {
        id: images_lab5_c2b_png_texture
        objectName: "images/lab5_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2b.png"
    }
    Texture {
        id: images_lab1_comp3c_png_texture
        objectName: "images/lab1_comp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3c.png"
    }
    Texture {
        id: images__lab1_comp8b_png_texture
        objectName: "images/~lab1_comp8b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp8b.png"
    }
    Texture {
        id: images_generic015p_png_texture
        objectName: "images/generic015p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015p.png"
    }
    Texture {
        id: images__0_lab1_cmp2_png_texture
        objectName: "images/+0~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_cmp2.png"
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
        id: images_lab1_comp3d_png_texture
        objectName: "images/lab1_comp3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3d.png"
    }
    Texture {
        id: images__0genpipe1_png_texture
        objectName: "images/-0genpipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0genpipe1.png"
    }
    Texture {
        id: images_c2a4_brd2b_png_texture
        objectName: "images/c2a4_brd2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd2b.png"
    }
    Texture {
        id: images_c1a1a_w3a_png_texture
        objectName: "images/c1a1a_w3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w3a.png"
    }
    Texture {
        id: images__0lab1_cmpm3_png_texture
        objectName: "images/+0lab1_cmpm3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_cmpm3.png"
    }
    Texture {
        id: images_sign50_png_texture
        objectName: "images/sign50.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign50.png"
    }
    Texture {
        id: images_c1a1w1c_png_texture
        objectName: "images/c1a1w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1c.png"
    }
    Texture {
        id: images__0metswitch1_png_texture
        objectName: "images/+0metswitch1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0metswitch1.png"
    }
    Texture {
        id: images_c1a1w1j_png_texture
        objectName: "images/c1a1w1j.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1j.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images_c1a1w1l_png_texture
        objectName: "images/c1a1w1l.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1l.png"
    }
    Texture {
        id: images__0_drkmtls2_png_texture
        objectName: "images/+0~drkmtls2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls2.png"
    }
    Texture {
        id: images__0_light1_png_texture
        objectName: "images/+0~light1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light1.png"
    }
    Texture {
        id: images_c1a1a_w4a_png_texture
        objectName: "images/c1a1a_w4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w4a.png"
    }
    Texture {
        id: images_babtech_bordl9_png_texture
        objectName: "images/babtech_bordl9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_bordl9.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images_lab5_c2c_png_texture
        objectName: "images/lab5_c2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2c.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images__gratestep2_png_texture
        objectName: "images/_gratestep2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_gratestep2.png"
    }
    Texture {
        id: images_generic031b_png_texture
        objectName: "images/generic031b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031b.png"
    }
    Texture {
        id: images_c2a4_brd2a_png_texture
        objectName: "images/c2a4_brd2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd2a.png"
    }
    Texture {
        id: images_c1a0_labflre_png_texture
        objectName: "images/c1a0_labflre.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflre.png"
    }
    Texture {
        id: images_ca1x_c2b_png_texture
        objectName: "images/ca1x_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_c2b.png"
    }
    Texture {
        id: images_c1a1_trim2_png_texture
        objectName: "images/c1a1_trim2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_trim2.png"
    }
    Texture {
        id: images_c1a1_dr3_png_texture
        objectName: "images/c1a1_dr3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_dr3.png"
    }
    Texture {
        id: images_c1a1_dr3b_png_texture
        objectName: "images/c1a1_dr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_dr3b.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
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
        id: images_ca1x_c2d_png_texture
        objectName: "images/ca1x_c2d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_c2d.png"
    }
    Texture {
        id: images_ca1x_c2a_png_texture
        objectName: "images/ca1x_c2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_c2a.png"
    }
    Texture {
        id: images__2lab3_flr1b_png_texture
        objectName: "images/-2lab3_flr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2lab3_flr1b.png"
    }
    Texture {
        id: images_ca1x_c2c_png_texture
        objectName: "images/ca1x_c2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_c2c.png"
    }
    Texture {
        id: images_babtech_dr1e_png_texture
        objectName: "images/babtech_dr1e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr1e.png"
    }
    Texture {
        id: images__0_fifties_cau_png_texture
        objectName: "images/+0~fifties_cau.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_cau.png"
    }
    Texture {
        id: images__aelev_down_png_texture
        objectName: "images/+aelev_down.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+aelev_down.png"
    }
    Texture {
        id: images__rail2_png_texture
        objectName: "images/_rail2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail2.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images__grate2_png_texture
        objectName: "images/_grate2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2.png"
    }
    Texture {
        id: images_c1a1w1m_png_texture
        objectName: "images/c1a1w1m.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1m.png"
    }
    Texture {
        id: images_c3a2b_reac_png_texture
        objectName: "images/c3a2b_reac.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac.png"
    }
    Texture {
        id: images_lab1_gad1_png_texture
        objectName: "images/lab1_gad1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad1.png"
    }
    Texture {
        id: images_c1a1_tnk1_png_texture
        objectName: "images/c1a1_tnk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_tnk1.png"
    }
    Texture {
        id: images_generic015r_png_texture
        objectName: "images/generic015r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015r.png"
    }
    Texture {
        id: images_c1a1_gad4a_png_texture
        objectName: "images/c1a1_gad4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad4a.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images_c1a1_gad3_png_texture
        objectName: "images/c1a1_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad3.png"
    }
    Texture {
        id: images_c1a1_gad4_png_texture
        objectName: "images/c1a1_gad4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad4.png"
    }
    Texture {
        id: images_drkmtlt_bord13_png_texture
        objectName: "images/drkmtlt_bord13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord13.png"
    }
    Texture {
        id: images_sign51_png_texture
        objectName: "images/sign51.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign51.png"
    }
    Texture {
        id: images_c1a1_window_png_texture
        objectName: "images/c1a1_window.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_window.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images_generic027_png_texture
        objectName: "images/generic027.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic027.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_nwbarrel_png_texture
        objectName: "images/nwbarrel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/nwbarrel.png"
    }
    Texture {
        id: images_c1a1_w1b_png_texture
        objectName: "images/c1a1_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1b.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_c3a2b_reac2e4_png_texture
        objectName: "images/c3a2b_reac2e4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac2e4.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images_flatbed_hlite2_png_texture
        objectName: "images/flatbed_hlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_hlite2.png"
    }
    Texture {
        id: images_babtech_dr1d_png_texture
        objectName: "images/babtech_dr1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr1d.png"
    }
    Texture {
        id: images__0lab1_cmpm2_png_texture
        objectName: "images/+0lab1_cmpm2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_cmpm2.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images_c1a1a_w4_png_texture
        objectName: "images/c1a1a_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1a_w4.png"
    }
    Texture {
        id: images_lab1_cmpm5_png_texture
        objectName: "images/lab1_cmpm5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cmpm5.png"
    }
    Texture {
        id: images_generic015v3_png_texture
        objectName: "images/generic015v3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v3.png"
    }
    Texture {
        id: images_generic015v_png_texture
        objectName: "images/generic015v.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v.png"
    }
    Texture {
        id: images_c1a3yellow_png_texture
        objectName: "images/c1a3yellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3yellow.png"
    }
    Texture {
        id: images_c3a2a_w1_png_texture
        objectName: "images/c3a2a_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1.png"
    }
    Texture {
        id: images_trrm_pan4_png_texture
        objectName: "images/trrm_pan4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan4.png"
    }
    Texture {
        id: images_c1a1w1k_png_texture
        objectName: "images/c1a1w1k.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1k.png"
    }
    Texture {
        id: images_fifties_dsk5a_png_texture
        objectName: "images/fifties_dsk5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5a.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_drkmtlt_ceil01b_png_texture
        objectName: "images/drkmtlt_ceil01b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_ceil01b.png"
    }
    Texture {
        id: images_lab1_comp3e_png_texture
        objectName: "images/lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3e.png"
    }
    Texture {
        id: images_lab1_stair1b_png_texture
        objectName: "images/lab1_stair1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair1b.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images_fifties_cmp3c_png_texture
        objectName: "images/fifties_cmp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3c.png"
    }
    Texture {
        id: images_lab1_w6a_png_texture
        objectName: "images/lab1_w6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w6a.png"
    }
    Texture {
        id: images_trrm_pan1_png_texture
        objectName: "images/trrm_pan1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan1.png"
    }
    Texture {
        id: images_c3a2a_telred1b_png_texture
        objectName: "images/c3a2a_telred1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_telred1b.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_generic015u_png_texture
        objectName: "images/generic015u.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015u.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images_c1a1w1d_png_texture
        objectName: "images/c1a1w1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1d.png"
    }
    Texture {
        id: images__ladder2_png_texture
        objectName: "images/_ladder2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2.png"
    }
    Texture {
        id: images_trrm_pan6_png_texture
        objectName: "images/trrm_pan6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan6.png"
    }
    Texture {
        id: images_c1a1_flr2a_png_texture
        objectName: "images/c1a1_flr2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr2a.png"
    }
    Texture {
        id: images_c1a1_w1_png_texture
        objectName: "images/c1a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1.png"
    }
    Texture {
        id: images_c3a1_gear2_png_texture
        objectName: "images/c3a1_gear2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_gear2.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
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
        id: images__a_light1_png_texture
        objectName: "images/+a~light1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light1.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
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
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
    }
    Texture {
        id: images__ametswitch1_png_texture
        objectName: "images/+ametswitch1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ametswitch1.png"
    }
    Texture {
        id: images__0elev_up_png_texture
        objectName: "images/+0elev_up.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0elev_up.png"
    }
    Texture {
        id: images__a_drkmtls2_png_texture
        objectName: "images/+a~drkmtls2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~drkmtls2.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model2_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model4_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model10_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model10__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model11_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model11__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model12_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model12__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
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
        id: model18_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model18__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model19_c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: model19__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model20_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model20__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model21__2lab3_flr1b_material
        objectName: "-2lab3_flr1b"
        frameMaps: [{ colorMap: images__2lab3_flr1b_png_texture }]
    }
    BrushMaterial {
        id: model21__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model22_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model22__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model28_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model29_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model32_generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: model37_generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: model39_generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: model56_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model58_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model67__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model68__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model69__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model70__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model71__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model71_red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: model83__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model85_c1a3yellow_material
        objectName: "c1a3yellow"
        frameMaps: [{ colorMap: images_c1a3yellow_png_texture }]
    }
    BrushMaterial {
        id: model87_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model88_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model89_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model89__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model91_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model91__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model92__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model93_fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: model93__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model94_c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: model94__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model95__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model96__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: c1a1_trim2_material
        objectName: "c1a1_trim2"
        frameMaps: [{ colorMap: images_c1a1_trim2_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1m_material
        objectName: "c1a1w1m"
        frameMaps: [{ colorMap: images_c1a1w1m_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_cau_material
        objectName: "+0~fifties_cau"
        frameMaps: [{ colorMap: images__0_fifties_cau_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_cau_png_texture }]
    }
    BrushMaterial {
        id: generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_cmpm2_material
        objectName: "+0lab1_cmpm2"
        frameMaps: [{ colorMap: images__0lab1_cmpm2_png_texture }]
        frameCount: 4
        frameDuration: 100
    }
    BrushMaterial {
        id: generic015v_material
        objectName: "generic015v"
        frameMaps: [{ colorMap: images_generic015v_png_texture }]
    }
    BrushMaterial {
        id: generic015p_material
        objectName: "generic015p"
        frameMaps: [{ colorMap: images_generic015p_png_texture }]
    }
    BrushMaterial {
        id: _0metswitch1_material
        objectName: "+0metswitch1"
        frameMaps: [{ colorMap: images__0metswitch1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__ametswitch1_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord13_material
        objectName: "drkmtlt_bord13"
        frameMaps: [{ colorMap: images_drkmtlt_bord13_png_texture }]
    }
    BrushMaterial {
        id: c1a1_tnk1_material
        objectName: "c1a1_tnk1"
        frameMaps: [{ colorMap: images_c1a1_tnk1_png_texture }]
    }
    BrushMaterial {
        id: _aelev_up_material
        objectName: "+aelev_up"
        frameMaps: [{ colorMap: images__aelev_up_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_up_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan6_material
        objectName: "trrm_pan6"
        frameMaps: [{ colorMap: images_trrm_pan6_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: lab1_w6a_material
        objectName: "lab1_w6a"
        frameMaps: [{ colorMap: images_lab1_w6a_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr2a_material
        objectName: "c1a1_flr2a"
        frameMaps: [{ colorMap: images_c1a1_flr2a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1l_material
        objectName: "c1a1w1l"
        frameMaps: [{ colorMap: images_c1a1w1l_png_texture }]
    }
    BrushMaterial {
        id: _0_light1_material
        objectName: "+0~light1"
        frameMaps: [{ colorMap: images__0_light1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light1_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w4a_material
        objectName: "c1a1a_w4a"
        frameMaps: [{ colorMap: images_c1a1a_w4a_png_texture }]
    }
    BrushMaterial {
        id: babtech_bordl9_material
        objectName: "babtech_bordl9"
        frameMaps: [{ colorMap: images_babtech_bordl9_png_texture }]
    }
    BrushMaterial {
        id: _a_light3a_material
        objectName: "+a~light3a"
        frameMaps: [{ colorMap: images__a_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light3a_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1j_material
        objectName: "c1a1w1j"
        frameMaps: [{ colorMap: images_c1a1w1j_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair1b_material
        objectName: "lab1_stair1b"
        frameMaps: [{ colorMap: images_lab1_stair1b_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: generic031b_material
        objectName: "generic031b"
        frameMaps: [{ colorMap: images_generic031b_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd2a_material
        objectName: "c2a4_brd2a"
        frameMaps: [{ colorMap: images_c2a4_brd2a_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labflre_material
        objectName: "c1a0_labflre"
        frameMaps: [{ colorMap: images_c1a0_labflre_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3d_material
        objectName: "lab1_comp3d"
        frameMaps: [{ colorMap: images_lab1_comp3d_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2b_material
        objectName: "lab5_c2b"
        frameMaps: [{ colorMap: images_lab5_c2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3c_material
        objectName: "lab1_comp3c"
        frameMaps: [{ colorMap: images_lab1_comp3c_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp8b_material
        objectName: "~lab1_comp8b"
        frameMaps: [{ colorMap: images__lab1_comp8b_png_texture }]
    }
    BrushMaterial {
        id: _0_lab1_cmp2_material
        objectName: "+0~lab1_cmp2"
        frameMaps: [{ colorMap: images__0_lab1_cmp2_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: c1a1a_w3c_material
        objectName: "c1a1a_w3c"
        frameMaps: [{ colorMap: images_c1a1a_w3c_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w3b_material
        objectName: "c1a1a_w3b"
        frameMaps: [{ colorMap: images_c1a1a_w3b_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac2e4_material
        objectName: "c3a2b_reac2e4"
        frameMaps: [{ colorMap: images_c3a2b_reac2e4_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1b_material
        objectName: "c1a1_w1b"
        frameMaps: [{ colorMap: images_c1a1_w1b_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _a_fifties_lgt2_material
        objectName: "+a~fifties_lgt2"
        frameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1_material
        objectName: "c1a1_w1"
        frameMaps: [{ colorMap: images_c1a1_w1_png_texture }]
    }
    BrushMaterial {
        id: generic015u_material
        objectName: "generic015u"
        frameMaps: [{ colorMap: images_generic015u_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan1_material
        objectName: "trrm_pan1"
        frameMaps: [{ colorMap: images_trrm_pan1_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_telred1b_material
        objectName: "c3a2a_telred1b"
        frameMaps: [{ colorMap: images_c3a2a_telred1b_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: c3a1_gear2_material
        objectName: "c3a1_gear2"
        frameMaps: [{ colorMap: images_c3a1_gear2_png_texture }]
    }
    BrushMaterial {
        id: _0genpipe1_material
        objectName: "-0genpipe1"
        frameMaps: [{ colorMap: images__0genpipe1_png_texture }]
    }
    BrushMaterial {
        id: lab1_cmpm5_material
        objectName: "lab1_cmpm5"
        frameMaps: [{ colorMap: images_lab1_cmpm5_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan4_material
        objectName: "trrm_pan4"
        frameMaps: [{ colorMap: images_trrm_pan4_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5a_material
        objectName: "fifties_dsk5a"
        frameMaps: [{ colorMap: images_fifties_dsk5a_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3e_material
        objectName: "lab1_comp3e"
        frameMaps: [{ colorMap: images_lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1k_material
        objectName: "c1a1w1k"
        frameMaps: [{ colorMap: images_c1a1w1k_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1_material
        objectName: "c3a2a_w1"
        frameMaps: [{ colorMap: images_c3a2a_w1_png_texture }]
    }
    BrushMaterial {
        id: generic015v3_material
        objectName: "generic015v3"
        frameMaps: [{ colorMap: images_generic015v3_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w4_material
        objectName: "c1a1a_w4"
        frameMaps: [{ colorMap: images_c1a1a_w4_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr1d_material
        objectName: "babtech_dr1d"
        frameMaps: [{ colorMap: images_babtech_dr1d_png_texture }]
    }
    BrushMaterial {
        id: flatbed_hlite2_material
        objectName: "flatbed_hlite2"
        frameMaps: [{ colorMap: images_flatbed_hlite2_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: ca1x_c2c_material
        objectName: "ca1x_c2c"
        frameMaps: [{ colorMap: images_ca1x_c2c_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr1e_material
        objectName: "babtech_dr1e"
        frameMaps: [{ colorMap: images_babtech_dr1e_png_texture }]
    }
    BrushMaterial {
        id: ca1x_c2b_material
        objectName: "ca1x_c2b"
        frameMaps: [{ colorMap: images_ca1x_c2b_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad4_material
        objectName: "c1a1_gad4"
        frameMaps: [{ colorMap: images_c1a1_gad4_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd2b_material
        objectName: "c2a4_brd2b"
        frameMaps: [{ colorMap: images_c2a4_brd2b_png_texture }]
    }
    BrushMaterial {
        id: c1a1a_w3a_material
        objectName: "c1a1a_w3a"
        frameMaps: [{ colorMap: images_c1a1a_w3a_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_cmpm3_material
        objectName: "+0lab1_cmpm3"
        frameMaps: [{ colorMap: images__0lab1_cmpm3_png_texture }]
        frameCount: 6
        frameDuration: 100
    }
    BrushMaterial {
        id: sign50_material
        objectName: "sign50"
        frameMaps: [{ colorMap: images_sign50_png_texture }]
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
        id: nwbarrel_material
        objectName: "nwbarrel"
        frameMaps: [{ colorMap: images_nwbarrel_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: c1a1_window_material
        objectName: "c1a1_window"
        frameMaps: [{ colorMap: images_c1a1_window_png_texture }]
    }
    BrushMaterial {
        id: sign51_material
        objectName: "sign51"
        frameMaps: [{ colorMap: images_sign51_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad3_material
        objectName: "c1a1_gad3"
        frameMaps: [{ colorMap: images_c1a1_gad3_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad4a_material
        objectName: "c1a1_gad4a"
        frameMaps: [{ colorMap: images_c1a1_gad4a_png_texture }]
    }
    BrushMaterial {
        id: generic015r_material
        objectName: "generic015r"
        frameMaps: [{ colorMap: images_generic015r_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad1_material
        objectName: "lab1_gad1"
        frameMaps: [{ colorMap: images_lab1_gad1_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac_material
        objectName: "c3a2b_reac"
        frameMaps: [{ colorMap: images_c3a2b_reac_png_texture }]
    }
    BrushMaterial {
        id: _2lab3_flr1b_material
        objectName: "-2lab3_flr1b"
        frameMaps: [{ colorMap: images__2lab3_flr1b_png_texture }]
    }
    BrushMaterial {
        id: c1a1_dr3_material
        objectName: "c1a1_dr3"
        frameMaps: [{ colorMap: images_c1a1_dr3_png_texture }]
    }
    BrushMaterial {
        id: c1a1_dr3b_material
        objectName: "c1a1_dr3b"
        frameMaps: [{ colorMap: images_c1a1_dr3b_png_texture }]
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
        id: ca1x_c2d_material
        objectName: "ca1x_c2d"
        frameMaps: [{ colorMap: images_ca1x_c2d_png_texture }]
    }
    BrushMaterial {
        id: ca1x_c2a_material
        objectName: "ca1x_c2a"
        frameMaps: [{ colorMap: images_ca1x_c2a_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls2_material
        objectName: "+0~drkmtls2"
        frameMaps: [{ colorMap: images__0_drkmtls2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls2_png_texture }]
    }
    BrushMaterial {
        id: _aelev_down_material
        objectName: "+aelev_down"
        frameMaps: [{ colorMap: images__aelev_down_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_down_png_texture }]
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
        id: _alab1_w6_material
        objectName: "+alab1_w6"
        frameMaps: [{ colorMap: images__alab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a0b_root
        objectName: "c1a0b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a0b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a0b
                castsShadows: false
                objectName: "c1a0b"
                source: "meshes/c1a0b_mesh.mesh"
                materials: [
                    c1a1w1m_material,
                    _0_light4a_material,
                    c1a1_w1b_material,
                    drkmtlt_ceil01b_material,
                    _0_fifties_lgt2_material,
                    _a_fifties_lgt2_material,
                    c1a1_w1_material,
                    generic015u_material,
                    trrm_pan1_material,
                    stripes2_material,
                    fifties_cmp3c_material,
                    c3a2a_telred1b_material,
                    c1a1w1d_material,
                    c3a1_gear2_material,
                    c3a2b_reac2e4_material,
                    lab1_cmpm5_material,
                    trrm_pan4_material,
                    fifties_dsk5a_material,
                    lab1_comp3e_material,
                    lab1_panel1d_material,
                    c1a1w1k_material,
                    c3a2a_w1_material,
                    generic015v3_material,
                    c1a1a_w4_material,
                    babtech_dr1d_material,
                    flatbed_hlite2_material,
                    lab1_stair2b_material,
                    lab1_stair1b_material,
                    trrm_pan6_material,
                    _0_generic86r_material,
                    basetrim02_material,
                    lab1_w6a_material,
                    _0_generic86b_material,
                    c1a1_flr2a_material,
                    tnnl_flr1a_material,
                    c1a1w1l_material,
                    _0_light1_material,
                    c1a1a_w4a_material,
                    babtech_bordl9_material,
                    _a_light3a_material,
                    c1a1w1j_material,
                    drkmtlt_bord11_material,
                    _0lab1_w6_material,
                    _light3c_material,
                    generic031b_material,
                    c2a4_brd2a_material,
                    c1a0_labflre_material,
                    lab1_comp3d_material,
                    lab5_c2b_material,
                    lab1_comp3c_material,
                    _lab1_comp8b_material,
                    _0_lab1_cmp2_material,
                    c1a1a_w3c_material,
                    c1a1a_w3b_material,
                    _0genpipe1_material,
                    c2a4_brd2b_material,
                    c1a1a_w3a_material,
                    _0lab1_cmpm3_material,
                    sign50_material,
                    c1a1w1c_material,
                    lab5_c2c_material,
                    nwbarrel_material,
                    black_material,
                    generic027_material,
                    glass_med_material,
                    c1a1_window_material,
                    sign51_material,
                    c1a1_gad4_material,
                    c1a1_gad3_material,
                    c1a1_gad4a_material,
                    generic015r_material,
                    lab1_gad1_material,
                    c3a2b_reac_material,
                    _2lab3_flr1b_material,
                    c1a1_dr3_material,
                    c1a1_dr3b_material,
                    lab1_comp7_material,
                    lab1_comp10f_material,
                    ca1x_c2d_material,
                    ca1x_c2a_material,
                    ca1x_c2b_material,
                    ca1x_c2c_material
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
                    c1a1w1d_material,
                    babtech_bordl9_material,
                    babtech_dr1e_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model2_glass_med_material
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
            shape: MeshShape { source: "meshes/glass_med_mesh177.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh177.mesh"
                castsShadows: false
                materials: [
                    model4_glass_med_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh179.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh179.mesh"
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
            shape: ConvexHullShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(-5.44, 0.12, -15.24)
            shape: MeshShape { source: "meshes/generic027_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh.mesh"
                castsShadows: false
                materials: [
                    generic027_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            position: Qt.vector3d(-5.44, 0.12, -18.04)
            shape: MeshShape { source: "meshes/generic027_mesh187.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh187.mesh"
                castsShadows: false
                materials: [
                    generic027_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            position: Qt.vector3d(-7.84, 0.12, -16.64)
            shape: MeshShape { source: "meshes/generic027_mesh189.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh189.mesh"
                castsShadows: false
                materials: [
                    generic027_material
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
                    model10_fifties_cmp3c_material,
                    model10__rail2_material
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
                    model11_fifties_cmp3c_material,
                    model11__rail2_material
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
                    model12_fifties_cmp3c_material,
                    model12__rail2_material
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
            shape: MeshShape { source: "meshes/_14_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_14_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material,
                    _alab1_w6_material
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
                    drkmtlt_ceil01b_material,
                    _alab1_w6_material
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
                    drkmtlt_ceil01b_material,
                    _alab1_w6_material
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
                    drkmtlt_ceil01b_material,
                    _alab1_w6_material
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
                    model18_fifties_cmp3c_material,
                    model18__rail2_material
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
                    model19_c1a1w1d_material,
                    model19__grate2_material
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
                    model20_fifties_cmp3c_material,
                    model20__rail2_material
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
                    model21__2lab3_flr1b_material,
                    model21__grate2_material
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
                    model22_fifties_cmp3c_material,
                    model22__rail2_material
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
            shape: MeshShape { source: "meshes/c1a1w1d_mesh231.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh231.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh233.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh233.mesh"
                castsShadows: false
                materials: [
                    model28_glass_med_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh235.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh235.mesh"
                castsShadows: false
                materials: [
                    model29_glass_med_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh237.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh237.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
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
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/generic027_mesh241.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh241.mesh"
                castsShadows: false
                materials: [
                    model32_generic027_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/generic031b_mesh243.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic031b_mesh243.mesh"
                castsShadows: false
                materials: [
                    generic031b_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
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
                    fifties_cmp3c_material,
                    babtech_bordl9_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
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
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/generic027_mesh251.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh251.mesh"
                castsShadows: false
                materials: [
                    model37_generic027_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh253.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh253.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/generic027_mesh255.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh255.mesh"
                castsShadows: false
                materials: [
                    model39_generic027_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh257.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh257.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/generic031b_mesh259.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic031b_mesh259.mesh"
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
            shape: MeshShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material,
                    _aelev_down_material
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
                    c1a1w1d_material,
                    _0_fifties_cau_material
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
            shape: ConvexHullShape { source: "meshes/_45_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_45_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    fifties_cmp3c_material,
                    babtech_bordl9_material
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
                    fifties_cmp3c_material,
                    babtech_bordl9_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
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
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: MeshShape { source: "meshes/_0_lab1_cmp2_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_lab1_cmp2_mesh281.mesh"
                castsShadows: false
                materials: [
                    _0_lab1_cmp2_material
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
                    c1a1_w1b_material,
                    _0_lab1_cmp2_material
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
                    c1a1_w1b_material,
                    _0_lab1_cmp2_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a1_flr2a_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a1_flr2a_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material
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
                    black_material,
                    _ageneric_113_material,
                    c1a1_trim2_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            position: Qt.vector3d(-6.08, -2.18, -1.36)
            shape: MeshShape { source: "meshes/_55_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material,
                    stripes2_material,
                    c1a1w1d_material,
                    c1a1_flr2a_material,
                    c1a1_tnk1_material,
                    _0_light5a_material,
                    drkmtlt_bord13_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh303.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh303.mesh"
                castsShadows: false
                materials: [
                    model56_glass_med_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh305.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh305.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh307.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh307.mesh"
                castsShadows: false
                materials: [
                    model58_glass_med_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh309.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh309.mesh"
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
            shape: MeshShape { source: "meshes/_60_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_60_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk5a_material,
                    _0metswitch1_material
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
                    _ageneric_113_material,
                    c1a1_trim2_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: ConvexHullShape { source: "meshes/glass_med_mesh317.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/glass_med_mesh317.mesh"
                castsShadows: false
                materials: [
                    glass_med_material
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
                    fifties_cmp3c_material,
                    _aelev_down_material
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
                    fifties_cmp3c_material,
                    _aelev_up_material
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
                    fifties_cmp3c_material,
                    generic015p_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            position: Qt.vector3d(-6.24, -3.04, -17.97)
            shape: MeshShape { source: "meshes/_66_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_66_mesh.mesh"
                castsShadows: false
                materials: [
                    _2lab3_flr1b_material,
                    generic028c_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh.mesh"
                castsShadows: false
                materials: [
                    model67__gratestep2_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh337.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh337.mesh"
                castsShadows: false
                materials: [
                    model68__gratestep2_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh339.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh339.mesh"
                castsShadows: false
                materials: [
                    model69__gratestep2_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh341.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh341.mesh"
                castsShadows: false
                materials: [
                    model70__gratestep2_material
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
                    model71__gratestep2_material,
                    model71_red_material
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
                    lab1_w6a_material,
                    _0_drkmtls2_material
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
                    lab1_w6a_material,
                    _0_drkmtls2_material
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
                    lab1_w6a_material,
                    _0_drkmtls2_material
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
                    lab1_w6a_material,
                    _0_drkmtls2_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/generic027_mesh357.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh357.mesh"
                castsShadows: false
                materials: [
                    generic027_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            position: Qt.vector3d(-4.92, -2.97, -16.64)
            shape: MeshShape { source: "meshes/_77_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_77_mesh.mesh"
                castsShadows: false
                materials: [
                    _2lab3_flr1b_material,
                    generic028c_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            position: Qt.vector3d(-7.56, -2.97, -16.64)
            shape: MeshShape { source: "meshes/_78_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_78_mesh.mesh"
                castsShadows: false
                materials: [
                    _2lab3_flr1b_material,
                    generic028c_material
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
                    c1a1_w1b_material,
                    _0_fifties_lgt2_material,
                    c1a1w1d_material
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
                    generic015v_material,
                    _0lab1_cmpm2_material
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
                    drkmtlt_bord11_material,
                    generic027_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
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
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/_rail2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail2_mesh.mesh"
                castsShadows: false
                materials: [
                    model83__rail2_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/generic015p_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic015p_mesh.mesh"
                castsShadows: false
                materials: [
                    generic015p_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: MeshShape { source: "meshes/c1a3yellow_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a3yellow_mesh.mesh"
                castsShadows: false
                materials: [
                    model85_c1a3yellow_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            position: Qt.vector3d(-6.24, 1.48, -16.64)
            shape: MeshShape { source: "meshes/generic027_mesh383.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic027_mesh383.mesh"
                castsShadows: false
                materials: [
                    generic027_material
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
                    model87_aaatrigger_material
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
                    model88_aaatrigger_material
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
                    model89_fifties_cmp3c_material,
                    model89__ladder2_material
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
            shape: MeshShape { source: "meshes/_91_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_91_mesh.mesh"
                castsShadows: false
                materials: [
                    model91_fifties_cmp3c_material,
                    model91__rail2_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: MeshShape { source: "meshes/_grate2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2_mesh.mesh"
                castsShadows: false
                materials: [
                    model92__grate2_material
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
                    model93_fifties_cmp3c_material,
                    model93__rail2_material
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
                    model94_c1a1w1d_material,
                    model94__grate2_material
                ]
            }
        }
        Body {
            id: _95
            objectName: "_95"
            userData: world
            shape: MeshShape { source: "meshes/_grate2_mesh403.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2_mesh403.mesh"
                castsShadows: false
                materials: [
                    model95__grate2_material
                ]
            }
        }
        Body {
            id: _96
            objectName: "_96"
            userData: world
            shape: MeshShape { source: "meshes/_grate2_mesh405.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2_mesh405.mesh"
                castsShadows: false
                materials: [
                    model96__grate2_material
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
                    c1a1w1d_material,
                    sign50_material
                ]
            }
        }
        Body {
            id: _98
            objectName: "_98"
            userData: world
            shape: ConvexHullShape { source: "meshes/glass_med_mesh409.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/glass_med_mesh409.mesh"
                castsShadows: false
                materials: [
                    glass_med_material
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
                    black_material,
                    _ageneric_113_material,
                    c1a1_trim2_material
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
                    black_material,
                    _ageneric_113_material,
                    c1a1_trim2_material
                ]
            }
        }
        Body {
            id: _101
            objectName: "_101"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh415.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh415.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
    }

    // Animations:
}
