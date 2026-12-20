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
    // Resources
    Texture {
        id: images_ca1x_con_png_texture
        objectName: "images/ca1x_con.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_con.png"
    }
    Texture {
        id: images_lab1_door2a_png_texture
        objectName: "images/lab1_door2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_door2a.png"
    }
    Texture {
        id: images_lab1_c4d2_png_texture
        objectName: "images/lab1_c4d2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_c4d2.png"
    }
    Texture {
        id: images_lab1_bluxc1_png_texture
        objectName: "images/lab1_bluxc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_bluxc1.png"
    }
    Texture {
        id: images__ladder3a_png_texture
        objectName: "images/_ladder3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder3a.png"
    }
    Texture {
        id: images_lab10_tnk2_png_texture
        objectName: "images/lab10_tnk2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab10_tnk2.png"
    }
    Texture {
        id: images_fifties_dsk5a_png_texture
        objectName: "images/fifties_dsk5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5a.png"
    }
    Texture {
        id: images_fifties_dr4b_png_texture
        objectName: "images/fifties_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr4b.png"
    }
    Texture {
        id: images_ca1x_w1f_png_texture
        objectName: "images/ca1x_w1f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_w1f.png"
    }
    Texture {
        id: images_ca1x_w1e_png_texture
        objectName: "images/ca1x_w1e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_w1e.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images_ca1x_w1d_png_texture
        objectName: "images/ca1x_w1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_w1d.png"
    }
    Texture {
        id: images_ca1x_w1c_png_texture
        objectName: "images/ca1x_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_w1c.png"
    }
    Texture {
        id: images_ca1x_w1b_png_texture
        objectName: "images/ca1x_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_w1b.png"
    }
    Texture {
        id: images_ca1x_w1_png_texture
        objectName: "images/ca1x_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_w1.png"
    }
    Texture {
        id: images_c3a2sign37_png_texture
        objectName: "images/c3a2sign37.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign37.png"
    }
    Texture {
        id: images__grate2a_png_texture
        objectName: "images/_grate2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2a.png"
    }
    Texture {
        id: images_ca1x_c1c_png_texture
        objectName: "images/ca1x_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_c1c.png"
    }
    Texture {
        id: images_ca1x_c1b_png_texture
        objectName: "images/ca1x_c1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_c1b.png"
    }
    Texture {
        id: images_ca1x_c1a_png_texture
        objectName: "images/ca1x_c1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_c1a.png"
    }
    Texture {
        id: images_ca1x2b_png_texture
        objectName: "images/ca1x2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x2b.png"
    }
    Texture {
        id: images_c3a2_light_png_texture
        objectName: "images/c3a2_light.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_light.png"
    }
    Texture {
        id: images_c3a2_ceil_png_texture
        objectName: "images/c3a2_ceil.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_ceil.png"
    }
    Texture {
        id: images_c3a2sign55_png_texture
        objectName: "images/c3a2sign55.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign55.png"
    }
    Texture {
        id: images_c3a2sign33_png_texture
        objectName: "images/c3a2sign33.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign33.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images_c3a2sign32_png_texture
        objectName: "images/c3a2sign32.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign32.png"
    }
    Texture {
        id: images_c3a2sign00_png_texture
        objectName: "images/c3a2sign00.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign00.png"
    }
    Texture {
        id: images_c3a2b_reac5_png_texture
        objectName: "images/c3a2b_reac5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac5.png"
    }
    Texture {
        id: images_white_png_texture
        objectName: "images/white.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/white.png"
    }
    Texture {
        id: images_c3a2b_reac1_png_texture
        objectName: "images/c3a2b_reac1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac1.png"
    }
    Texture {
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images_lab1_comp10f_png_texture
        objectName: "images/lab1_comp10f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10f.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images_ca1x_sup5_png_texture
        objectName: "images/ca1x_sup5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_sup5.png"
    }
    Texture {
        id: images__lab1_comp3b_png_texture
        objectName: "images/~lab1_comp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3b.png"
    }
    Texture {
        id: images_xcrate9d_png_texture
        objectName: "images/xcrate9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate9d.png"
    }
    Texture {
        id: images_ca1x_sup5c_png_texture
        objectName: "images/ca1x_sup5c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_sup5c.png"
    }
    Texture {
        id: images_xcrate9b_png_texture
        objectName: "images/xcrate9b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate9b.png"
    }
    Texture {
        id: images_xcrate9a_png_texture
        objectName: "images/xcrate9a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate9a.png"
    }
    Texture {
        id: images_xcrate11b_png_texture
        objectName: "images/xcrate11b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate11b.png"
    }
    Texture {
        id: images_xcrate11a_png_texture
        objectName: "images/xcrate11a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate11a.png"
    }
    Texture {
        id: images_ca1x_c1d_png_texture
        objectName: "images/ca1x_c1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_c1d.png"
    }
    Texture {
        id: images_trrm_pan8_png_texture
        objectName: "images/trrm_pan8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan8.png"
    }
    Texture {
        id: images_trrm_pan6_png_texture
        objectName: "images/trrm_pan6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan6.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_trrm_pan4_png_texture
        objectName: "images/trrm_pan4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan4.png"
    }
    Texture {
        id: images_trrm_pan3_png_texture
        objectName: "images/trrm_pan3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan3.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_steel_png_texture
        objectName: "images/steel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/steel.png"
    }
    Texture {
        id: images_lab5_c2b_png_texture
        objectName: "images/lab5_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2b.png"
    }
    Texture {
        id: images_lab3_w1c_png_texture
        objectName: "images/lab3_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_w1c.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images_lab1_gad3_png_texture
        objectName: "images/lab1_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad3.png"
    }
    Texture {
        id: images_lab1_dr5b_png_texture
        objectName: "images/lab1_dr5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_dr5b.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images_c1a2_c1_png_texture
        objectName: "images/c1a2_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a2_c1.png"
    }
    Texture {
        id: images_c1a0_labw4_png_texture
        objectName: "images/c1a0_labw4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw4.png"
    }
    Texture {
        id: images_c1a0_labglu_png_texture
        objectName: "images/c1a0_labglu.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labglu.png"
    }
    Texture {
        id: images_fifties_dr3b_png_texture
        objectName: "images/fifties_dr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr3b.png"
    }
    Texture {
        id: images_c1a0_labflre_png_texture
        objectName: "images/c1a0_labflre.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflre.png"
    }
    Texture {
        id: images_c1a0b_dr4a_png_texture
        objectName: "images/c1a0b_dr4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4a.png"
    }
    Texture {
        id: images_lab1_w8a2_png_texture
        objectName: "images/lab1_w8a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w8a2.png"
    }
    Texture {
        id: images_c1a0b_dr4_png_texture
        objectName: "images/c1a0b_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4.png"
    }
    Texture {
        id: images_c1a0b_dr1a_png_texture
        objectName: "images/c1a0b_dr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr1a.png"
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
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images_c3a2b_reac_png_texture
        objectName: "images/c3a2b_reac.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_c3a1_gear1_png_texture
        objectName: "images/c3a1_gear1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_gear1.png"
    }
    Texture {
        id: images_c3a2a_w3_png_texture
        objectName: "images/c3a2a_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w3.png"
    }
    Texture {
        id: images_c3a2a_pipe1_png_texture
        objectName: "images/c3a2a_pipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_pipe1.png"
    }
    Texture {
        id: images_c3a2a_w1i_png_texture
        objectName: "images/c3a2a_w1i.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1i.png"
    }
    Texture {
        id: images_c3a2a_w1_png_texture
        objectName: "images/c3a2a_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1.png"
    }
    Texture {
        id: images_c3a2a_w1h_png_texture
        objectName: "images/c3a2a_w1h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1h.png"
    }
    Texture {
        id: images_c2a4e_w1_png_texture
        objectName: "images/c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1.png"
    }
    Texture {
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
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
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model2__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model4__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model6_lab1_comp10f_material
        objectName: "lab1_comp10f"
        frameMaps: [{ colorMap: images_lab1_comp10f_png_texture }]
    }
    BrushMaterial {
        id: model6__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model30_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model30__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model33_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model34_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model36__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model57_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model59__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model60__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model61_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model62_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model63_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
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
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: ca1x_sup5c_material
        objectName: "ca1x_sup5c"
        frameMaps: [{ colorMap: images_ca1x_sup5c_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: ca1x_sup5_material
        objectName: "ca1x_sup5"
        frameMaps: [{ colorMap: images_ca1x_sup5_png_texture }]
    }
    BrushMaterial {
        id: _ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: lab1_w8a2_material
        objectName: "lab1_w8a2"
        frameMaps: [{ colorMap: images_lab1_w8a2_png_texture }]
    }
    BrushMaterial {
        id: glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr3b_material
        objectName: "fifties_dr3b"
        frameMaps: [{ colorMap: images_fifties_dr3b_png_texture }]
    }
    BrushMaterial {
        id: _grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
    }
    BrushMaterial {
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign37_material
        objectName: "c3a2sign37"
        frameMaps: [{ colorMap: images_c3a2sign37_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign32_material
        objectName: "c3a2sign32"
        frameMaps: [{ colorMap: images_c3a2sign32_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1_material
        objectName: "c2a4e_w1"
        frameMaps: [{ colorMap: images_c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: c3a1_gear1_material
        objectName: "c3a1_gear1"
        frameMaps: [{ colorMap: images_c3a1_gear1_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_pipe1_material
        objectName: "c3a2a_pipe1"
        frameMaps: [{ colorMap: images_c3a2a_pipe1_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1_material
        objectName: "c3a2a_w1"
        frameMaps: [{ colorMap: images_c3a2a_w1_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1h_material
        objectName: "c3a2a_w1h"
        frameMaps: [{ colorMap: images_c3a2a_w1h_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1i_material
        objectName: "c3a2a_w1i"
        frameMaps: [{ colorMap: images_c3a2a_w1i_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w3_material
        objectName: "c3a2a_w3"
        frameMaps: [{ colorMap: images_c3a2a_w3_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac_material
        objectName: "c3a2b_reac"
        frameMaps: [{ colorMap: images_c3a2b_reac_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac5_material
        objectName: "c3a2b_reac5"
        frameMaps: [{ colorMap: images_c3a2b_reac5_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign00_material
        objectName: "c3a2sign00"
        frameMaps: [{ colorMap: images_c3a2sign00_png_texture }]
    }
    BrushMaterial {
        id: c1a2_c1_material
        objectName: "c1a2_c1"
        frameMaps: [{ colorMap: images_c1a2_c1_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign33_material
        objectName: "c3a2sign33"
        frameMaps: [{ colorMap: images_c3a2sign33_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign55_material
        objectName: "c3a2sign55"
        frameMaps: [{ colorMap: images_c3a2sign55_png_texture }]
    }
    BrushMaterial {
        id: c3a2_ceil_material
        objectName: "c3a2_ceil"
        frameMaps: [{ colorMap: images_c3a2_ceil_png_texture }]
    }
    BrushMaterial {
        id: c3a2_light_material
        objectName: "c3a2_light"
        frameMaps: [{ colorMap: images_c3a2_light_png_texture }]
    }
    BrushMaterial {
        id: ca1x2b_material
        objectName: "ca1x2b"
        frameMaps: [{ colorMap: images_ca1x2b_png_texture }]
    }
    BrushMaterial {
        id: ca1x_c1a_material
        objectName: "ca1x_c1a"
        frameMaps: [{ colorMap: images_ca1x_c1a_png_texture }]
    }
    BrushMaterial {
        id: ca1x_c1b_material
        objectName: "ca1x_c1b"
        frameMaps: [{ colorMap: images_ca1x_c1b_png_texture }]
    }
    BrushMaterial {
        id: ca1x_c1c_material
        objectName: "ca1x_c1c"
        frameMaps: [{ colorMap: images_ca1x_c1c_png_texture }]
    }
    BrushMaterial {
        id: ca1x_c1d_material
        objectName: "ca1x_c1d"
        frameMaps: [{ colorMap: images_ca1x_c1d_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
    }
    BrushMaterial {
        id: _0_generic65_material
        objectName: "+0~generic65"
        frameMaps: [{ colorMap: images__0_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic65_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _0_light3a_material
        objectName: "+0~light3a"
        frameMaps: [{ colorMap: images__0_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light3a_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: _alab1_w6_material
        objectName: "+alab1_w6"
        frameMaps: [{ colorMap: images__alab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
    }
    BrushMaterial {
        id: _a_fifties_lgt2_material
        objectName: "+a~fifties_lgt2"
        frameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _a_generic65_material
        objectName: "+a~generic65"
        frameMaps: [{ colorMap: images__a_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic65_png_texture }]
    }
    BrushMaterial {
        id: _a_light4a_material
        objectName: "+a~light4a"
        frameMaps: [{ colorMap: images__a_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light4a_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con_material
        objectName: "ca1x_con"
        frameMaps: [{ colorMap: images_ca1x_con_png_texture }]
    }
    BrushMaterial {
        id: ammo02_material
        objectName: "ammo02"
        frameMaps: [{ colorMap: images_ammo02_png_texture }]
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
        id: c1a0b_dr1a_material
        objectName: "c1a0b_dr1a"
        frameMaps: [{ colorMap: images_c1a0b_dr1a_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4_material
        objectName: "c1a0b_dr4"
        frameMaps: [{ colorMap: images_c1a0b_dr4_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4a_material
        objectName: "c1a0b_dr4a"
        frameMaps: [{ colorMap: images_c1a0b_dr4a_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labflre_material
        objectName: "c1a0_labflre"
        frameMaps: [{ colorMap: images_c1a0_labflre_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labglu_material
        objectName: "c1a0_labglu"
        frameMaps: [{ colorMap: images_c1a0_labglu_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw4_material
        objectName: "c1a0_labw4"
        frameMaps: [{ colorMap: images_c1a0_labw4_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3b_material
        objectName: "~lab1_comp3b"
        frameMaps: [{ colorMap: images__lab1_comp3b_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan3_material
        objectName: "trrm_pan3"
        frameMaps: [{ colorMap: images_trrm_pan3_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan4_material
        objectName: "trrm_pan4"
        frameMaps: [{ colorMap: images_trrm_pan4_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan6_material
        objectName: "trrm_pan6"
        frameMaps: [{ colorMap: images_trrm_pan6_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan8_material
        objectName: "trrm_pan8"
        frameMaps: [{ colorMap: images_trrm_pan8_png_texture }]
    }
    BrushMaterial {
        id: white_material
        objectName: "white"
        frameMaps: [{ colorMap: images_white_png_texture }]
    }
    BrushMaterial {
        id: xcrate11a_material
        objectName: "xcrate11a"
        frameMaps: [{ colorMap: images_xcrate11a_png_texture }]
    }
    BrushMaterial {
        id: xcrate11b_material
        objectName: "xcrate11b"
        frameMaps: [{ colorMap: images_xcrate11b_png_texture }]
    }
    BrushMaterial {
        id: xcrate9a_material
        objectName: "xcrate9a"
        frameMaps: [{ colorMap: images_xcrate9a_png_texture }]
    }
    BrushMaterial {
        id: xcrate9b_material
        objectName: "xcrate9b"
        frameMaps: [{ colorMap: images_xcrate9b_png_texture }]
    }
    BrushMaterial {
        id: xcrate9d_material
        objectName: "xcrate9d"
        frameMaps: [{ colorMap: images_xcrate9d_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: _light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10f_material
        objectName: "lab1_comp10f"
        frameMaps: [{ colorMap: images_lab1_comp10f_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: ca1x_w1_material
        objectName: "ca1x_w1"
        frameMaps: [{ colorMap: images_ca1x_w1_png_texture }]
    }
    BrushMaterial {
        id: ca1x_w1b_material
        objectName: "ca1x_w1b"
        frameMaps: [{ colorMap: images_ca1x_w1b_png_texture }]
    }
    BrushMaterial {
        id: ca1x_w1c_material
        objectName: "ca1x_w1c"
        frameMaps: [{ colorMap: images_ca1x_w1c_png_texture }]
    }
    BrushMaterial {
        id: ca1x_w1d_material
        objectName: "ca1x_w1d"
        frameMaps: [{ colorMap: images_ca1x_w1d_png_texture }]
    }
    BrushMaterial {
        id: ca1x_w1e_material
        objectName: "ca1x_w1e"
        frameMaps: [{ colorMap: images_ca1x_w1e_png_texture }]
    }
    BrushMaterial {
        id: ca1x_w1f_material
        objectName: "ca1x_w1f"
        frameMaps: [{ colorMap: images_ca1x_w1f_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr4b_material
        objectName: "fifties_dr4b"
        frameMaps: [{ colorMap: images_fifties_dr4b_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5a_material
        objectName: "fifties_dsk5a"
        frameMaps: [{ colorMap: images_fifties_dsk5a_png_texture }]
    }
    BrushMaterial {
        id: lab10_tnk2_material
        objectName: "lab10_tnk2"
        frameMaps: [{ colorMap: images_lab10_tnk2_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac1_material
        objectName: "c3a2b_reac1"
        frameMaps: [{ colorMap: images_c3a2b_reac1_png_texture }]
    }
    BrushMaterial {
        id: lab1_c4d2_material
        objectName: "lab1_c4d2"
        frameMaps: [{ colorMap: images_lab1_c4d2_png_texture }]
    }
    BrushMaterial {
        id: lab1_door2a_material
        objectName: "lab1_door2a"
        frameMaps: [{ colorMap: images_lab1_door2a_png_texture }]
    }
    BrushMaterial {
        id: lab1_dr5b_material
        objectName: "lab1_dr5b"
        frameMaps: [{ colorMap: images_lab1_dr5b_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad3_material
        objectName: "lab1_gad3"
        frameMaps: [{ colorMap: images_lab1_gad3_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: lab3_w1c_material
        objectName: "lab3_w1c"
        frameMaps: [{ colorMap: images_lab3_w1c_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2b_material
        objectName: "lab5_c2b"
        frameMaps: [{ colorMap: images_lab5_c2b_png_texture }]
    }
    BrushMaterial {
        id: steel_material
        objectName: "steel"
        frameMaps: [{ colorMap: images_steel_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c3a2d_root
        objectName: "c3a2d_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c3a2d_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c3a2d
                castsShadows: false
                objectName: "c3a2d"
                source: "meshes/c3a2d_mesh.mesh"
                materials: [
                    _0_fifties_lgt2_material,
                    _0_generic65_material,
                    _0_generic86r_material,
                    _0_light3a_material,
                    _0_light4a_material,
                    _0_light5a_material,
                    _alab1_w6_material,
                    _a_fifties_lgt2_material,
                    _a_generic65_material,
                    _a_light4a_material,
                    ammo01_material,
                    ammo02_material,
                    ammo03_material,
                    ammo04_material,
                    c1a0b_dr1a_material,
                    c1a0b_dr4_material,
                    c1a0b_dr4a_material,
                    c1a0_labflre_material,
                    c1a0_labglu_material,
                    c1a0_labw4_material,
                    c1a2_c1_material,
                    c2a4e_w1_material,
                    c3a1_gear1_material,
                    c3a2a_pipe1_material,
                    c3a2a_w1_material,
                    c3a2a_w1h_material,
                    c3a2a_w1i_material,
                    c3a2a_w3_material,
                    c3a2b_reac_material,
                    c3a2b_reac5_material,
                    c3a2sign00_material,
                    c3a2sign32_material,
                    c3a2sign33_material,
                    c3a2sign55_material,
                    c3a2_ceil_material,
                    c3a2_light_material,
                    ca1x2b_material,
                    ca1x_c1a_material,
                    ca1x_c1b_material,
                    ca1x_c1c_material,
                    ca1x_c1d_material,
                    ca1x_con_material,
                    ca1x_w1_material,
                    ca1x_w1b_material,
                    ca1x_w1c_material,
                    ca1x_w1d_material,
                    ca1x_w1e_material,
                    ca1x_w1f_material,
                    fifties_dr4b_material,
                    fifties_dsk5a_material,
                    lab10_tnk2_material,
                    lab1_bluxc1_material,
                    lab1_c4d2_material,
                    lab1_door2a_material,
                    lab1_dr5b_material,
                    lab1_gad3_material,
                    lab1_panel1d_material,
                    lab1_stair2b_material,
                    lab3_w1c_material,
                    lab5_c2b_material,
                    steel_material,
                    stripes2_material,
                    trrm_pan3_material,
                    trrm_pan4_material,
                    trrm_pan6_material,
                    trrm_pan8_material,
                    white_material,
                    xcrate11a_material,
                    xcrate11b_material,
                    xcrate9a_material,
                    xcrate9b_material,
                    xcrate9d_material,
                    _lab1_comp3b_material,
                    _light3b_material,
                    black_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: ConvexHullShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    model2__ladder1_material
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
            shape: MeshShape { source: "meshes/_ladder1_mesh165.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh165.mesh"
                castsShadows: false
                materials: [
                    model4__ladder1_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: ConvexHullShape { source: "meshes/_5_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    model6_lab1_comp10f_material,
                    model6__rail1_material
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
                    c3a2b_reac_material,
                    c3a2b_reac1_material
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
                    c3a2b_reac_material,
                    c3a2b_reac1_material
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
                    c3a2b_reac_material,
                    c3a2b_reac1_material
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
                    c3a2b_reac_material,
                    c3a2b_reac1_material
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
                    c3a2b_reac_material,
                    c3a2b_reac1_material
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
                    c3a2b_reac_material,
                    c3a2b_reac1_material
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
                    c3a2b_reac_material,
                    c3a2b_reac1_material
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
                    c3a2b_reac_material,
                    c3a2b_reac1_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            position: Qt.vector3d(2.24, -2.64, -2.32)
            shape: MeshShape { source: "meshes/_15_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_15_mesh.mesh"
                castsShadows: false
                materials: [
                    ca1x_sup5_material,
                    ca1x_sup5c_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            position: Qt.vector3d(2.24, -2.64, 2.32)
            shape: MeshShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    ca1x_sup5_material,
                    ca1x_sup5c_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            position: Qt.vector3d(-2.32, -2.64, 2.24)
            shape: MeshShape { source: "meshes/_17_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_17_mesh.mesh"
                castsShadows: false
                materials: [
                    ca1x_sup5_material,
                    ca1x_sup5c_material,
                    steel_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            position: Qt.vector3d(-2.32, -2.64, -2.24)
            shape: MeshShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    ca1x_sup5_material,
                    ca1x_sup5c_material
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
            shape: MeshShape { source: "meshes/generic028_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh.mesh"
                castsShadows: false
                materials: [
                    generic028_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh211.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh211.mesh"
                castsShadows: false
                materials: [
                    generic028_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh213.mesh"
                castsShadows: false
                materials: [
                    generic028_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh215.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh215.mesh"
                castsShadows: false
                materials: [
                    generic028_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh217.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh217.mesh"
                castsShadows: false
                materials: [
                    generic028_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh219.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh219.mesh"
                castsShadows: false
                materials: [
                    generic028_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh221.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh221.mesh"
                castsShadows: false
                materials: [
                    generic028_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/generic028_mesh223.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028_mesh223.mesh"
                castsShadows: false
                materials: [
                    generic028_material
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
                    c3a2sign55_material,
                    lab1_dr5b_material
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
                    c3a2sign37_material,
                    lab1_dr5b_material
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
                    model30_stripes2_material,
                    model30__ladder3a_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: ConvexHullShape { source: "meshes/_31_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    steel_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model33_glass_med_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh243.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh243.mesh"
                castsShadows: false
                materials: [
                    model34_glass_med_material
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
                    steel_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh.mesh"
                castsShadows: false
                materials: [
                    model36__grate2a_material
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
            shape: MeshShape { source: "meshes/_40_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_40_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_door2a_material,
                    lab1_stair2b_material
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
                    lab1_door2a_material,
                    lab1_stair2b_material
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
                    lab1_door2a_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/lab1_door2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_door2a_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_door2a_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/lab1_door2a_mesh265.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_door2a_mesh265.mesh"
                castsShadows: false
                materials: [
                    lab1_door2a_material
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
            shape: MeshShape { source: "meshes/_51_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_51_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_door2a_material,
                    steel_material,
                    stripes2_material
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
                    lab1_door2a_material,
                    steel_material,
                    stripes2_material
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
            shape: MeshShape { source: "meshes/_56_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_56_mesh.mesh"
                castsShadows: false
                materials: [
                    _ageneric_113_material,
                    c1a0_labglu_material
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
                    model57_aaatrigger_material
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
            shape: MeshShape { source: "meshes/_rail1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1_mesh.mesh"
                castsShadows: false
                materials: [
                    model59__rail1_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: MeshShape { source: "meshes/_rail1_mesh299.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1_mesh299.mesh"
                castsShadows: false
                materials: [
                    model60__rail1_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh301.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh301.mesh"
                castsShadows: false
                materials: [
                    model61_glass_med_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh303.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh303.mesh"
                castsShadows: false
                materials: [
                    model62_glass_med_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh305.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh305.mesh"
                castsShadows: false
                materials: [
                    model63_glass_med_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_gear1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_gear1_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_gear1_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_gear1_mesh309.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_gear1_mesh309.mesh"
                castsShadows: false
                materials: [
                    c3a1_gear1_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_gear1_mesh311.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_gear1_mesh311.mesh"
                castsShadows: false
                materials: [
                    c3a1_gear1_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_gear1_mesh313.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_gear1_mesh313.mesh"
                castsShadows: false
                materials: [
                    c3a1_gear1_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_gear1_mesh315.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_gear1_mesh315.mesh"
                castsShadows: false
                materials: [
                    c3a1_gear1_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_gear1_mesh317.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_gear1_mesh317.mesh"
                castsShadows: false
                materials: [
                    c3a1_gear1_material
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
            shape: ConvexHullShape { source: "meshes/_71_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_71_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            shape: ConvexHullShape { source: "meshes/_72_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_72_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: ConvexHullShape { source: "meshes/_73_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_73_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            position: Qt.vector3d(10.72, -6.59, -4.93)
            shape: MeshShape { source: "meshes/_74_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dr3b_material,
                    lab1_w8a2_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            position: Qt.vector3d(10.72, -6.59, -0.69)
            shape: MeshShape { source: "meshes/_75_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_75_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dr3b_material,
                    lab1_w8a2_material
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
            shape: MeshShape { source: "meshes/_77_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_77_mesh.mesh"
                castsShadows: false
                materials: [
                    _0recharge_material,
                    rechargeedge1_material,
                    black_material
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
                    _0medkit_material,
                    medkitedge1_material,
                    black_material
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
                    c3a1_gear1_material,
                    generic028_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            position: Qt.vector3d(0, -2.8, 0)
            shape: MeshShape { source: "meshes/_80_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_80_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_gear1_material,
                    generic028_material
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
                    _0_fifties_lgt2_material,
                    steel_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _82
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
    }

    // Animations:
}
