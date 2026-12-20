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

    // Resources
    Texture {
        id: images_fifties_wall12d_png_texture
        objectName: "images/fifties_wall12d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_wall12d.png"
    }
    Texture {
        id: images_c1a1_locker_png_texture
        objectName: "images/c1a1_locker.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_locker.png"
    }
    Texture {
        id: images_fifties_flr5_png_texture
        objectName: "images/fifties_flr5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_flr5.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_c2a4_h2c_png_texture
        objectName: "images/c2a4_h2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_h2c.png"
    }
    Texture {
        id: images_fifties_wall14t_png_texture
        objectName: "images/fifties_wall14t.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_wall14t.png"
    }
    Texture {
        id: images_sign4_png_texture
        objectName: "images/sign4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign4.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images_c2a4_brd2a_png_texture
        objectName: "images/c2a4_brd2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd2a.png"
    }
    Texture {
        id: images_litepanel1_png_texture
        objectName: "images/litepanel1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/litepanel1.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_c1a0b_dr4a_png_texture
        objectName: "images/c1a0b_dr4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4a.png"
    }
    Texture {
        id: images_out_dmplid_png_texture
        objectName: "images/out_dmplid.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmplid.png"
    }
    Texture {
        id: images_c1a0_labw6_png_texture
        objectName: "images/c1a0_labw6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw6.png"
    }
    Texture {
        id: images__gratestep2_png_texture
        objectName: "images/_gratestep2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_gratestep2.png"
    }
    Texture {
        id: images_metal_bord05_png_texture
        objectName: "images/metal_bord05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/metal_bord05.png"
    }
    Texture {
        id: images_metal_bord07c_png_texture
        objectName: "images/metal_bord07c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/metal_bord07c.png"
    }
    Texture {
        id: images_fifties_wall14a_png_texture
        objectName: "images/fifties_wall14a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_wall14a.png"
    }
    Texture {
        id: images_c1a0b_dr4b_png_texture
        objectName: "images/c1a0b_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4b.png"
    }
    Texture {
        id: images_duct_wall02_png_texture
        objectName: "images/duct_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall02.png"
    }
    Texture {
        id: images__light5f_png_texture
        objectName: "images/~light5f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light5f.png"
    }
    Texture {
        id: images_c1a1_names10_png_texture
        objectName: "images/c1a1_names10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names10.png"
    }
    Texture {
        id: images_c1a1_names5_png_texture
        objectName: "images/c1a1_names5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names5.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_c1a1_names7_png_texture
        objectName: "images/c1a1_names7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names7.png"
    }
    Texture {
        id: images_c1a1_names17_png_texture
        objectName: "images/c1a1_names17.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names17.png"
    }
    Texture {
        id: images__0button1_png_texture
        objectName: "images/+0button1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button1.png"
    }
    Texture {
        id: images_c1a0_c1_png_texture
        objectName: "images/c1a0_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_c1.png"
    }
    Texture {
        id: images_c1a0_w1d1_png_texture
        objectName: "images/c1a0_w1d1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_w1d1.png"
    }
    Texture {
        id: images__rail3_png_texture
        objectName: "images/_rail3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail3.png"
    }
    Texture {
        id: images_c1a0_w1d5_png_texture
        objectName: "images/c1a0_w1d5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_w1d5.png"
    }
    Texture {
        id: images_fifties_dr4b_png_texture
        objectName: "images/fifties_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr4b.png"
    }
    Texture {
        id: images_c1a0b_dr4_png_texture
        objectName: "images/c1a0b_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4.png"
    }
    Texture {
        id: images__0buttonsuit_png_texture
        objectName: "images/+0buttonsuit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0buttonsuit.png"
    }
    Texture {
        id: images_c1a0_labw7_png_texture
        objectName: "images/c1a0_labw7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw7.png"
    }
    Texture {
        id: images_c1a0_labw7b_png_texture
        objectName: "images/c1a0_labw7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw7b.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__0_fifts_lght3_png_texture
        objectName: "images/+0~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght3.png"
    }
    Texture {
        id: images_c1a0_labglu_png_texture
        objectName: "images/c1a0_labglu.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labglu.png"
    }
    Texture {
        id: images__0_generic85_png_texture
        objectName: "images/+0~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic85.png"
    }
    Texture {
        id: images_lab5_c2b_png_texture
        objectName: "images/lab5_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2b.png"
    }
    Texture {
        id: images_sign49_03_png_texture
        objectName: "images/sign49_03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign49_03.png"
    }
    Texture {
        id: images_generic69_png_texture
        objectName: "images/generic69.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic69.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images_c2a4x_c3_png_texture
        objectName: "images/c2a4x_c3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_c3.png"
    }
    Texture {
        id: images_c3a2a_pipe2_png_texture
        objectName: "images/c3a2a_pipe2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_pipe2.png"
    }
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images_c1a1_w1b5_png_texture
        objectName: "images/c1a1_w1b5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1b5.png"
    }
    Texture {
        id: images__2lab3_w6_png_texture
        objectName: "images/-2lab3_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2lab3_w6.png"
    }
    Texture {
        id: images_poster14_png_texture
        objectName: "images/poster14.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster14.png"
    }
    Texture {
        id: images_pfab_bks1a_png_texture
        objectName: "images/pfab_bks1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks1a.png"
    }
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images__abuttonsuit_png_texture
        objectName: "images/+abuttonsuit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abuttonsuit.png"
    }
    Texture {
        id: images_c1a1_w1i_png_texture
        objectName: "images/c1a1_w1i.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1i.png"
    }
    Texture {
        id: images_pfab_trsh1d_png_texture
        objectName: "images/pfab_trsh1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1d.png"
    }
    Texture {
        id: images_pfab_trsh1c_png_texture
        objectName: "images/pfab_trsh1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1c.png"
    }
    Texture {
        id: images_pfab_trsh1a_png_texture
        objectName: "images/pfab_trsh1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1a.png"
    }
    Texture {
        id: images_paper1_png_texture
        objectName: "images/paper1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper1.png"
    }
    Texture {
        id: images_pfab_trsh1b_png_texture
        objectName: "images/pfab_trsh1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_trsh1b.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_pfab_bks1b_png_texture
        objectName: "images/pfab_bks1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks1b.png"
    }
    Texture {
        id: images_c3a1_gear1_png_texture
        objectName: "images/c3a1_gear1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_gear1.png"
    }
    Texture {
        id: images_lab10_tnk2_png_texture
        objectName: "images/lab10_tnk2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab10_tnk2.png"
    }
    Texture {
        id: images__abutton1_png_texture
        objectName: "images/+abutton1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton1.png"
    }
    Texture {
        id: images_lab3_w1c_png_texture
        objectName: "images/lab3_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_w1c.png"
    }
    Texture {
        id: images__0buttonlite_png_texture
        objectName: "images/+0buttonlite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0buttonlite.png"
    }
    Texture {
        id: images_generic031b_png_texture
        objectName: "images/generic031b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031b.png"
    }
    Texture {
        id: images_generic105c_png_texture
        objectName: "images/generic105c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic105c.png"
    }
    Texture {
        id: images_generic105a_png_texture
        objectName: "images/generic105a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic105a.png"
    }
    Texture {
        id: images_generic106b_png_texture
        objectName: "images/generic106b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic106b.png"
    }
    Texture {
        id: images_generic105_png_texture
        objectName: "images/generic105.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic105.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_generic106_png_texture
        objectName: "images/generic106.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic106.png"
    }
    Texture {
        id: images_generic105b_png_texture
        objectName: "images/generic105b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic105b.png"
    }
    Texture {
        id: images_freezer_bx9_png_texture
        objectName: "images/freezer_bx9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezer_bx9.png"
    }
    Texture {
        id: images_generic106a_png_texture
        objectName: "images/generic106a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic106a.png"
    }
    Texture {
        id: images_c1a1_names11_png_texture
        objectName: "images/c1a1_names11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names11.png"
    }
    Texture {
        id: images_generic67_png_texture
        objectName: "images/generic67.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic67.png"
    }
    Texture {
        id: images_c1a1_names16_png_texture
        objectName: "images/c1a1_names16.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names16.png"
    }
    Texture {
        id: images_c1a1_names4_png_texture
        objectName: "images/c1a1_names4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names4.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images_c1a1_names8_png_texture
        objectName: "images/c1a1_names8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names8.png"
    }
    Texture {
        id: images_c1a1_names6_png_texture
        objectName: "images/c1a1_names6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names6.png"
    }
    Texture {
        id: images_c1a1_names15_png_texture
        objectName: "images/c1a1_names15.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names15.png"
    }
    Texture {
        id: images_c1a1_names9_png_texture
        objectName: "images/c1a1_names9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names9.png"
    }
    Texture {
        id: images_c1a1_names3_png_texture
        objectName: "images/c1a1_names3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names3.png"
    }
    Texture {
        id: images_c1a1_names12_png_texture
        objectName: "images/c1a1_names12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names12.png"
    }
    Texture {
        id: images_c1a1_names2_png_texture
        objectName: "images/c1a1_names2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names2.png"
    }
    Texture {
        id: images_c1a1_names1_png_texture
        objectName: "images/c1a1_names1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names1.png"
    }
    Texture {
        id: images_water4b_png_texture
        objectName: "images/water4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water4b.png"
    }
    Texture {
        id: images_lab3_w9_png_texture
        objectName: "images/lab3_w9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_w9.png"
    }
    Texture {
        id: images_lab1_stair2a_png_texture
        objectName: "images/lab1_stair2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2a.png"
    }
    Texture {
        id: images_lab1_brd3g_png_texture
        objectName: "images/lab1_brd3g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3g.png"
    }
    Texture {
        id: images_c2a4c2_png_texture
        objectName: "images/c2a4c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4c2.png"
    }
    Texture {
        id: images_lab3_w1e_png_texture
        objectName: "images/lab3_w1e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_w1e.png"
    }
    Texture {
        id: images_sign6_png_texture
        objectName: "images/sign6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign6.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_poster13_png_texture
        objectName: "images/poster13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster13.png"
    }
    Texture {
        id: images_generic45_png_texture
        objectName: "images/generic45.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic45.png"
    }
    Texture {
        id: images_c2a4_brd2b_png_texture
        objectName: "images/c2a4_brd2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd2b.png"
    }
    Texture {
        id: images__lab1_comp3e_png_texture
        objectName: "images/~lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3e.png"
    }
    Texture {
        id: images__lab1_comp3d_png_texture
        objectName: "images/~lab1_comp3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3d.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images_c1a0_w1d3_png_texture
        objectName: "images/c1a0_w1d3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_w1d3.png"
    }
    Texture {
        id: images_generic015v2_png_texture
        objectName: "images/generic015v2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v2.png"
    }
    Texture {
        id: images_c1a1_w1b_png_texture
        objectName: "images/c1a1_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1b.png"
    }
    Texture {
        id: images_fifties_flr03_png_texture
        objectName: "images/fifties_flr03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_flr03.png"
    }
    Texture {
        id: images_table2_png_texture
        objectName: "images/table2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/table2.png"
    }
    Texture {
        id: images_generic108a_png_texture
        objectName: "images/generic108a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic108a.png"
    }
    Texture {
        id: images_c1a1w1d_png_texture
        objectName: "images/c1a1w1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1d.png"
    }
    Texture {
        id: images_generic108_png_texture
        objectName: "images/generic108.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic108.png"
    }
    Texture {
        id: images_lab1_b4_png_texture
        objectName: "images/lab1_b4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_b4.png"
    }
    Texture {
        id: images__abuttonlite_png_texture
        objectName: "images/+abuttonlite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abuttonlite.png"
    }
    Texture {
        id: images_c1a0_w1d2_png_texture
        objectName: "images/c1a0_w1d2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_w1d2.png"
    }
    Texture {
        id: images__1c2a4e_w1_png_texture
        objectName: "images/-1c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1c2a4e_w1.png"
    }
    Texture {
        id: images__0_lab1_cmp2_png_texture
        objectName: "images/+0~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_cmp2.png"
    }
    Texture {
        id: images_lab1_comp3d_png_texture
        objectName: "images/lab1_comp3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3d.png"
    }
    Texture {
        id: images_c2a4x_glu_png_texture
        objectName: "images/c2a4x_glu.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_glu.png"
    }
    Texture {
        id: images_paper8_png_texture
        objectName: "images/paper8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper8.png"
    }
    Texture {
        id: images__lab1_comp3f_png_texture
        objectName: "images/~lab1_comp3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3f.png"
    }
    Texture {
        id: images_lab1_comp3e_png_texture
        objectName: "images/lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3e.png"
    }
    Texture {
        id: images__lab1_comp8b_png_texture
        objectName: "images/~lab1_comp8b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp8b.png"
    }
    Texture {
        id: images_lab1_comp3a_png_texture
        objectName: "images/lab1_comp3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3a.png"
    }
    Texture {
        id: images_picture5_png_texture
        objectName: "images/picture5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/picture5.png"
    }
    Texture {
        id: images__0_lab1_cmp1_png_texture
        objectName: "images/+0~lab1_cmp1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_cmp1.png"
    }
    Texture {
        id: images_drkmtlt_ceil01b_png_texture
        objectName: "images/drkmtlt_ceil01b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_ceil01b.png"
    }
    Texture {
        id: images_generic71_png_texture
        objectName: "images/generic71.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic71.png"
    }
    Texture {
        id: images__0c2a4e_w1_png_texture
        objectName: "images/-0c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4e_w1.png"
    }
    Texture {
        id: images_c1a1_laidlaw2_png_texture
        objectName: "images/c1a1_laidlaw2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_laidlaw2.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_c1a0_labw5_png_texture
        objectName: "images/c1a0_labw5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw5.png"
    }
    Texture {
        id: images_c1a1_laidlaw1_png_texture
        objectName: "images/c1a1_laidlaw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_laidlaw1.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_c1a0_wx_png_texture
        objectName: "images/c1a0_wx.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_wx.png"
    }
    Texture {
        id: images_prefabbook3_png_texture
        objectName: "images/prefabbook3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/prefabbook3.png"
    }
    Texture {
        id: images_c1a0_w1d4_png_texture
        objectName: "images/c1a0_w1d4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_w1d4.png"
    }
    Texture {
        id: images_c1a0_labflre_png_texture
        objectName: "images/c1a0_labflre.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflre.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_picture12_png_texture
        objectName: "images/picture12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/picture12.png"
    }
    Texture {
        id: images_c1a1_flr2a_png_texture
        objectName: "images/c1a1_flr2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr2a.png"
    }
    Texture {
        id: images_lab1_flr10_png_texture
        objectName: "images/lab1_flr10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_flr10.png"
    }
    Texture {
        id: images_c1a1_w1_png_texture
        objectName: "images/c1a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images_fifties_dsk5a_png_texture
        objectName: "images/fifties_dsk5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5a.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_lab1_gad2_png_texture
        objectName: "images/lab1_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad2.png"
    }
    Texture {
        id: images_lab1_comp3_png_texture
        objectName: "images/lab1_comp3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3.png"
    }
    Texture {
        id: images__lab_crt9b_png_texture
        objectName: "images/~lab_crt9b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt9b.png"
    }
    Texture {
        id: images_duct_vnt_png_texture
        objectName: "images/duct_vnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt.png"
    }
    Texture {
        id: images__lab_crt9c_png_texture
        objectName: "images/~lab_crt9c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt9c.png"
    }
    Texture {
        id: images__lab_crt9a_png_texture
        objectName: "images/~lab_crt9a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt9a.png"
    }
    Texture {
        id: images_c2a4e_w1b_png_texture
        objectName: "images/c2a4e_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1b.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images_generic015v_png_texture
        objectName: "images/generic015v.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v.png"
    }
    Texture {
        id: images_c1a0_labw7c_png_texture
        objectName: "images/c1a0_labw7c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw7c.png"
    }
    Texture {
        id: images_xcrate8c_png_texture
        objectName: "images/xcrate8c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate8c.png"
    }
    Texture {
        id: images__0_c2a4_wav_png_texture
        objectName: "images/+0~c2a4_wav.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~c2a4_wav.png"
    }
    Texture {
        id: images_lab1_comp10f_png_texture
        objectName: "images/lab1_comp10f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10f.png"
    }
    Texture {
        id: images_fifties_mon1b_png_texture
        objectName: "images/fifties_mon1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_mon1b.png"
    }
    Texture {
        id: images_lab1_comp7_png_texture
        objectName: "images/lab1_comp7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp7.png"
    }
    Texture {
        id: images_c1a0_labw4_png_texture
        objectName: "images/c1a0_labw4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labw4.png"
    }
    Texture {
        id: images_c1a1_names14_png_texture
        objectName: "images/c1a1_names14.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_names14.png"
    }
    Texture {
        id: images_fifties_ceil01_png_texture
        objectName: "images/fifties_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_ceil01.png"
    }
    Texture {
        id: images_fifties_dsk1_png_texture
        objectName: "images/fifties_dsk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk1.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__a_generic85_png_texture
        objectName: "images/+a~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic85.png"
    }
    Texture {
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images__a_fifts_lght3_png_texture
        objectName: "images/+a~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght3.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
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
        id: model8_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model11_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model12_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model15_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model18_generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: model18_generic108_material
        objectName: "generic108"
        frameMaps: [{ colorMap: images_generic108_png_texture }]
    }
    BrushMaterial {
        id: model19_lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: model19_lab1_brd3g_material
        objectName: "lab1_brd3g"
        frameMaps: [{ colorMap: images_lab1_brd3g_png_texture }]
    }
    BrushMaterial {
        id: model20_generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: model20_lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: model20_lab1_brd3g_material
        objectName: "lab1_brd3g"
        frameMaps: [{ colorMap: images_lab1_brd3g_png_texture }]
    }
    BrushMaterial {
        id: model21_lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: model21_lab1_brd3g_material
        objectName: "lab1_brd3g"
        frameMaps: [{ colorMap: images_lab1_brd3g_png_texture }]
    }
    BrushMaterial {
        id: model22_lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: model23_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model24_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model25_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model26_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model27_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model38__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model40__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model41__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model42__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model43__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model44__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model49_water4b_material
        objectName: "water4b"
        frameMaps: [{ colorMap: images_water4b_png_texture }]
    }
    BrushMaterial {
        id: model55_table2_material
        objectName: "table2"
        frameMaps: [{ colorMap: images_table2_png_texture }]
    }
    BrushMaterial {
        id: model56_table2_material
        objectName: "table2"
        frameMaps: [{ colorMap: images_table2_png_texture }]
    }
    BrushMaterial {
        id: model58_basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: model58__rail3_material
        objectName: "_rail3"
        frameMaps: [{ colorMap: images__rail3_png_texture }]
    }
    BrushMaterial {
        id: model60_basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: model60__rail3_material
        objectName: "_rail3"
        frameMaps: [{ colorMap: images__rail3_png_texture }]
    }
    BrushMaterial {
        id: model71_table2_material
        objectName: "table2"
        frameMaps: [{ colorMap: images_table2_png_texture }]
    }
    BrushMaterial {
        id: model92_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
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
        id: poster13_material
        objectName: "poster13"
        frameMaps: [{ colorMap: images_poster13_png_texture }]
    }
    BrushMaterial {
        id: _0button1_material
        objectName: "+0button1"
        frameMaps: [{ colorMap: images__0button1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton1_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks1b_material
        objectName: "pfab_bks1b"
        frameMaps: [{ colorMap: images_pfab_bks1b_png_texture }]
    }
    BrushMaterial {
        id: generic71_material
        objectName: "generic71"
        frameMaps: [{ colorMap: images_generic71_png_texture }]
    }
    BrushMaterial {
        id: generic106_material
        objectName: "generic106"
        frameMaps: [{ colorMap: images_generic106_png_texture }]
    }
    BrushMaterial {
        id: generic106b_material
        objectName: "generic106b"
        frameMaps: [{ colorMap: images_generic106b_png_texture }]
    }
    BrushMaterial {
        id: c1a1_laidlaw2_material
        objectName: "c1a1_laidlaw2"
        frameMaps: [{ colorMap: images_c1a1_laidlaw2_png_texture }]
    }
    BrushMaterial {
        id: generic031b_material
        objectName: "generic031b"
        frameMaps: [{ colorMap: images_generic031b_png_texture }]
    }
    BrushMaterial {
        id: c1a1_laidlaw1_material
        objectName: "c1a1_laidlaw1"
        frameMaps: [{ colorMap: images_c1a1_laidlaw1_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks1a_material
        objectName: "pfab_bks1a"
        frameMaps: [{ colorMap: images_pfab_bks1a_png_texture }]
    }
    BrushMaterial {
        id: prefabbook3_material
        objectName: "prefabbook3"
        frameMaps: [{ colorMap: images_prefabbook3_png_texture }]
    }
    BrushMaterial {
        id: _0buttonsuit_material
        objectName: "+0buttonsuit"
        frameMaps: [{ colorMap: images__0buttonsuit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abuttonsuit_png_texture }]
    }
    BrushMaterial {
        id: paper1_material
        objectName: "paper1"
        frameMaps: [{ colorMap: images_paper1_png_texture }]
    }
    BrushMaterial {
        id: picture12_material
        objectName: "picture12"
        frameMaps: [{ colorMap: images_picture12_png_texture }]
    }
    BrushMaterial {
        id: paper8_material
        objectName: "paper8"
        frameMaps: [{ colorMap: images_paper8_png_texture }]
    }
    BrushMaterial {
        id: _abuttonlite_material
        objectName: "+abuttonlite"
        frameMaps: [{ colorMap: images__abuttonlite_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0buttonlite_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4b_material
        objectName: "c1a0b_dr4b"
        frameMaps: [{ colorMap: images_c1a0b_dr4b_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4a_material
        objectName: "c1a0b_dr4a"
        frameMaps: [{ colorMap: images_c1a0b_dr4a_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk1_material
        objectName: "fifties_dsk1"
        frameMaps: [{ colorMap: images_fifties_dsk1_png_texture }]
    }
    BrushMaterial {
        id: poster14_material
        objectName: "poster14"
        frameMaps: [{ colorMap: images_poster14_png_texture }]
    }
    BrushMaterial {
        id: picture5_material
        objectName: "picture5"
        frameMaps: [{ colorMap: images_picture5_png_texture }]
    }
    BrushMaterial {
        id: xcrate8c_material
        objectName: "xcrate8c"
        frameMaps: [{ colorMap: images_xcrate8c_png_texture }]
    }
    BrushMaterial {
        id: _a_light3a_material
        objectName: "+a~light3a"
        frameMaps: [{ colorMap: images__a_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light3a_png_texture }]
    }
    BrushMaterial {
        id: generic67_material
        objectName: "generic67"
        frameMaps: [{ colorMap: images_generic67_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names14_material
        objectName: "c1a1_names14"
        frameMaps: [{ colorMap: images_c1a1_names14_png_texture }]
    }
    BrushMaterial {
        id: fifties_mon1b_material
        objectName: "fifties_mon1b"
        frameMaps: [{ colorMap: images_fifties_mon1b_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw4_material
        objectName: "c1a0_labw4"
        frameMaps: [{ colorMap: images_c1a0_labw4_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw7c_material
        objectName: "c1a0_labw7c"
        frameMaps: [{ colorMap: images_c1a0_labw7c_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: _0_c2a4_wav_material
        objectName: "+0~c2a4_wav"
        frameMaps: [{ colorMap: images__0_c2a4_wav_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: _lab_crt9a_material
        objectName: "~lab_crt9a"
        frameMaps: [{ colorMap: images__lab_crt9a_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt9b_material
        objectName: "~lab_crt9b"
        frameMaps: [{ colorMap: images__lab_crt9b_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt9c_material
        objectName: "~lab_crt9c"
        frameMaps: [{ colorMap: images__lab_crt9c_png_texture }]
    }
    BrushMaterial {
        id: fifties_ceil01_material
        objectName: "fifties_ceil01"
        frameMaps: [{ colorMap: images_fifties_ceil01_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt_material
        objectName: "duct_vnt"
        frameMaps: [{ colorMap: images_duct_vnt_png_texture }]
    }
    BrushMaterial {
        id: generic015v_material
        objectName: "generic015v"
        frameMaps: [{ colorMap: images_generic015v_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10f_material
        objectName: "lab1_comp10f"
        frameMaps: [{ colorMap: images_lab1_comp10f_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp7_material
        objectName: "lab1_comp7"
        frameMaps: [{ colorMap: images_lab1_comp7_png_texture }]
    }
    BrushMaterial {
        id: _0_lab1_cmp1_material
        objectName: "+0~lab1_cmp1"
        frameMaps: [{ colorMap: images__0_lab1_cmp1_png_texture }]
        frameCount: 8
        frameDuration: 100
    }
    BrushMaterial {
        id: lab1_comp3a_material
        objectName: "lab1_comp3a"
        frameMaps: [{ colorMap: images_lab1_comp3a_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp8b_material
        objectName: "~lab1_comp8b"
        frameMaps: [{ colorMap: images__lab1_comp8b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: generic69_material
        objectName: "generic69"
        frameMaps: [{ colorMap: images_generic69_png_texture }]
    }
    BrushMaterial {
        id: sign49_03_material
        objectName: "sign49_03"
        frameMaps: [{ colorMap: images_sign49_03_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2b_material
        objectName: "lab5_c2b"
        frameMaps: [{ colorMap: images_lab5_c2b_png_texture }]
    }
    BrushMaterial {
        id: _0_generic85_material
        objectName: "+0~generic85"
        frameMaps: [{ colorMap: images__0_generic85_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic85_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labglu_material
        objectName: "c1a0_labglu"
        frameMaps: [{ colorMap: images_c1a0_labglu_png_texture }]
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
        id: lab1_comp3e_material
        objectName: "lab1_comp3e"
        frameMaps: [{ colorMap: images_lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw7b_material
        objectName: "c1a0_labw7b"
        frameMaps: [{ colorMap: images_c1a0_labw7b_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw7_material
        objectName: "c1a0_labw7"
        frameMaps: [{ colorMap: images_c1a0_labw7_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4_material
        objectName: "c1a0b_dr4"
        frameMaps: [{ colorMap: images_c1a0b_dr4_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr4b_material
        objectName: "fifties_dr4b"
        frameMaps: [{ colorMap: images_fifties_dr4b_png_texture }]
    }
    BrushMaterial {
        id: c1a0_w1d5_material
        objectName: "c1a0_w1d5"
        frameMaps: [{ colorMap: images_c1a0_w1d5_png_texture }]
    }
    BrushMaterial {
        id: c1a0_w1d1_material
        objectName: "c1a0_w1d1"
        frameMaps: [{ colorMap: images_c1a0_w1d1_png_texture }]
    }
    BrushMaterial {
        id: c1a0_c1_material
        objectName: "c1a0_c1"
        frameMaps: [{ colorMap: images_c1a0_c1_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3_material
        objectName: "lab1_comp3"
        frameMaps: [{ colorMap: images_lab1_comp3_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad2_material
        objectName: "lab1_gad2"
        frameMaps: [{ colorMap: images_lab1_gad2_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5a_material
        objectName: "fifties_dsk5a"
        frameMaps: [{ colorMap: images_fifties_dsk5a_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1_material
        objectName: "c1a1_w1"
        frameMaps: [{ colorMap: images_c1a1_w1_png_texture }]
    }
    BrushMaterial {
        id: lab1_flr10_material
        objectName: "lab1_flr10"
        frameMaps: [{ colorMap: images_lab1_flr10_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr2a_material
        objectName: "c1a1_flr2a"
        frameMaps: [{ colorMap: images_c1a1_flr2a_png_texture }]
    }
    BrushMaterial {
        id: _1c2a4e_w1_material
        objectName: "-1c2a4e_w1"
        frameMaps: [{ colorMap: images__1c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labflre_material
        objectName: "c1a0_labflre"
        frameMaps: [{ colorMap: images_c1a0_labflre_png_texture }]
    }
    BrushMaterial {
        id: c1a0_w1d4_material
        objectName: "c1a0_w1d4"
        frameMaps: [{ colorMap: images_c1a0_w1d4_png_texture }]
    }
    BrushMaterial {
        id: c1a0_wx_material
        objectName: "c1a0_wx"
        frameMaps: [{ colorMap: images_c1a0_wx_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw5_material
        objectName: "c1a0_labw5"
        frameMaps: [{ colorMap: images_c1a0_labw5_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4e_w1_material
        objectName: "-0c2a4e_w1"
        frameMaps: [{ colorMap: images__0c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: generic108_material
        objectName: "generic108"
        frameMaps: [{ colorMap: images_generic108_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3f_material
        objectName: "~lab1_comp3f"
        frameMaps: [{ colorMap: images__lab1_comp3f_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_glu_material
        objectName: "c2a4x_glu"
        frameMaps: [{ colorMap: images_c2a4x_glu_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3d_material
        objectName: "lab1_comp3d"
        frameMaps: [{ colorMap: images_lab1_comp3d_png_texture }]
    }
    BrushMaterial {
        id: _0_lab1_cmp2_material
        objectName: "+0~lab1_cmp2"
        frameMaps: [{ colorMap: images__0_lab1_cmp2_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: c1a0_w1d2_material
        objectName: "c1a0_w1d2"
        frameMaps: [{ colorMap: images_c1a0_w1d2_png_texture }]
    }
    BrushMaterial {
        id: lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_c3_material
        objectName: "c2a4x_c3"
        frameMaps: [{ colorMap: images_c2a4x_c3_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: table2_material
        objectName: "table2"
        frameMaps: [{ colorMap: images_table2_png_texture }]
    }
    BrushMaterial {
        id: fifties_flr03_material
        objectName: "fifties_flr03"
        frameMaps: [{ colorMap: images_fifties_flr03_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1b_material
        objectName: "c1a1_w1b"
        frameMaps: [{ colorMap: images_c1a1_w1b_png_texture }]
    }
    BrushMaterial {
        id: generic015v2_material
        objectName: "generic015v2"
        frameMaps: [{ colorMap: images_generic015v2_png_texture }]
    }
    BrushMaterial {
        id: c1a0_w1d3_material
        objectName: "c1a0_w1d3"
        frameMaps: [{ colorMap: images_c1a0_w1d3_png_texture }]
    }
    BrushMaterial {
        id: lab3_w1e_material
        objectName: "lab3_w1e"
        frameMaps: [{ colorMap: images_lab3_w1e_png_texture }]
    }
    BrushMaterial {
        id: _light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: _abutton1_material
        objectName: "+abutton1"
        frameMaps: [{ colorMap: images__abutton1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0button1_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3d_material
        objectName: "~lab1_comp3d"
        frameMaps: [{ colorMap: images__lab1_comp3d_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3e_material
        objectName: "~lab1_comp3e"
        frameMaps: [{ colorMap: images__lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd2b_material
        objectName: "c2a4_brd2b"
        frameMaps: [{ colorMap: images_c2a4_brd2b_png_texture }]
    }
    BrushMaterial {
        id: generic45_material
        objectName: "generic45"
        frameMaps: [{ colorMap: images_generic45_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: sign6_material
        objectName: "sign6"
        frameMaps: [{ colorMap: images_sign6_png_texture }]
    }
    BrushMaterial {
        id: _abuttonsuit_material
        objectName: "+abuttonsuit"
        frameMaps: [{ colorMap: images__abuttonsuit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0buttonsuit_png_texture }]
    }
    BrushMaterial {
        id: c2a4c2_material
        objectName: "c2a4c2"
        frameMaps: [{ colorMap: images_c2a4c2_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2a_material
        objectName: "lab1_stair2a"
        frameMaps: [{ colorMap: images_lab1_stair2a_png_texture }]
    }
    BrushMaterial {
        id: lab3_w9_material
        objectName: "lab3_w9"
        frameMaps: [{ colorMap: images_lab3_w9_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names11_material
        objectName: "c1a1_names11"
        frameMaps: [{ colorMap: images_c1a1_names11_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names1_material
        objectName: "c1a1_names1"
        frameMaps: [{ colorMap: images_c1a1_names1_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names2_material
        objectName: "c1a1_names2"
        frameMaps: [{ colorMap: images_c1a1_names2_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names12_material
        objectName: "c1a1_names12"
        frameMaps: [{ colorMap: images_c1a1_names12_png_texture }]
    }
    BrushMaterial {
        id: lab10_tnk2_material
        objectName: "lab10_tnk2"
        frameMaps: [{ colorMap: images_lab10_tnk2_png_texture }]
    }
    BrushMaterial {
        id: freezer_bx9_material
        objectName: "freezer_bx9"
        frameMaps: [{ colorMap: images_freezer_bx9_png_texture }]
    }
    BrushMaterial {
        id: generic105b_material
        objectName: "generic105b"
        frameMaps: [{ colorMap: images_generic105b_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: generic105_material
        objectName: "generic105"
        frameMaps: [{ colorMap: images_generic105_png_texture }]
    }
    BrushMaterial {
        id: generic105a_material
        objectName: "generic105a"
        frameMaps: [{ colorMap: images_generic105a_png_texture }]
    }
    BrushMaterial {
        id: generic105c_material
        objectName: "generic105c"
        frameMaps: [{ colorMap: images_generic105c_png_texture }]
    }
    BrushMaterial {
        id: _0buttonlite_material
        objectName: "+0buttonlite"
        frameMaps: [{ colorMap: images__0buttonlite_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abuttonlite_png_texture }]
    }
    BrushMaterial {
        id: lab3_w1c_material
        objectName: "lab3_w1c"
        frameMaps: [{ colorMap: images_lab3_w1c_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names3_material
        objectName: "c1a1_names3"
        frameMaps: [{ colorMap: images_c1a1_names3_png_texture }]
    }
    BrushMaterial {
        id: c3a1_gear1_material
        objectName: "c3a1_gear1"
        frameMaps: [{ colorMap: images_c3a1_gear1_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1b_material
        objectName: "pfab_trsh1b"
        frameMaps: [{ colorMap: images_pfab_trsh1b_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1a_material
        objectName: "pfab_trsh1a"
        frameMaps: [{ colorMap: images_pfab_trsh1a_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1c_material
        objectName: "pfab_trsh1c"
        frameMaps: [{ colorMap: images_pfab_trsh1c_png_texture }]
    }
    BrushMaterial {
        id: pfab_trsh1d_material
        objectName: "pfab_trsh1d"
        frameMaps: [{ colorMap: images_pfab_trsh1d_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1i_material
        objectName: "c1a1_w1i"
        frameMaps: [{ colorMap: images_c1a1_w1i_png_texture }]
    }
    BrushMaterial {
        id: c2a4_h2c_material
        objectName: "c2a4_h2c"
        frameMaps: [{ colorMap: images_c2a4_h2c_png_texture }]
    }
    BrushMaterial {
        id: out_dmplid_material
        objectName: "out_dmplid"
        frameMaps: [{ colorMap: images_out_dmplid_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: litepanel1_material
        objectName: "litepanel1"
        frameMaps: [{ colorMap: images_litepanel1_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd2a_material
        objectName: "c2a4_brd2a"
        frameMaps: [{ colorMap: images_c2a4_brd2a_png_texture }]
    }
    BrushMaterial {
        id: _0_generic65_material
        objectName: "+0~generic65"
        frameMaps: [{ colorMap: images__0_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic65_png_texture }]
    }
    BrushMaterial {
        id: sign4_material
        objectName: "sign4"
        frameMaps: [{ colorMap: images_sign4_png_texture }]
    }
    BrushMaterial {
        id: fifties_wall14t_material
        objectName: "fifties_wall14t"
        frameMaps: [{ colorMap: images_fifties_wall14t_png_texture }]
    }
    BrushMaterial {
        id: fifties_wall12d_material
        objectName: "fifties_wall12d"
        frameMaps: [{ colorMap: images_fifties_wall12d_png_texture }]
    }
    BrushMaterial {
        id: fifties_flr5_material
        objectName: "fifties_flr5"
        frameMaps: [{ colorMap: images_fifties_flr5_png_texture }]
    }
    BrushMaterial {
        id: c1a1_locker_material
        objectName: "c1a1_locker"
        frameMaps: [{ colorMap: images_c1a1_locker_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labw6_material
        objectName: "c1a0_labw6"
        frameMaps: [{ colorMap: images_c1a0_labw6_png_texture }]
    }
    BrushMaterial {
        id: _2lab3_w6_material
        objectName: "-2lab3_w6"
        frameMaps: [{ colorMap: images__2lab3_w6_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1b5_material
        objectName: "c1a1_w1b5"
        frameMaps: [{ colorMap: images_c1a1_w1b5_png_texture }]
    }
    BrushMaterial {
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_pipe2_material
        objectName: "c3a2a_pipe2"
        frameMaps: [{ colorMap: images_c3a2a_pipe2_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names7_material
        objectName: "c1a1_names7"
        frameMaps: [{ colorMap: images_c1a1_names7_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names9_material
        objectName: "c1a1_names9"
        frameMaps: [{ colorMap: images_c1a1_names9_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names15_material
        objectName: "c1a1_names15"
        frameMaps: [{ colorMap: images_c1a1_names15_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names6_material
        objectName: "c1a1_names6"
        frameMaps: [{ colorMap: images_c1a1_names6_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names8_material
        objectName: "c1a1_names8"
        frameMaps: [{ colorMap: images_c1a1_names8_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names4_material
        objectName: "c1a1_names4"
        frameMaps: [{ colorMap: images_c1a1_names4_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names16_material
        objectName: "c1a1_names16"
        frameMaps: [{ colorMap: images_c1a1_names16_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght3_material
        objectName: "+0~fifts_lght3"
        frameMaps: [{ colorMap: images__0_fifts_lght3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght3_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names17_material
        objectName: "c1a1_names17"
        frameMaps: [{ colorMap: images_c1a1_names17_png_texture }]
    }
    BrushMaterial {
        id: generic106a_material
        objectName: "generic106a"
        frameMaps: [{ colorMap: images_generic106a_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names5_material
        objectName: "c1a1_names5"
        frameMaps: [{ colorMap: images_c1a1_names5_png_texture }]
    }
    BrushMaterial {
        id: c1a1_names10_material
        objectName: "c1a1_names10"
        frameMaps: [{ colorMap: images_c1a1_names10_png_texture }]
    }
    BrushMaterial {
        id: _light5f_material
        objectName: "~light5f"
        frameMaps: [{ colorMap: images__light5f_png_texture }]
    }
    BrushMaterial {
        id: duct_wall02_material
        objectName: "duct_wall02"
        frameMaps: [{ colorMap: images_duct_wall02_png_texture }]
    }
    BrushMaterial {
        id: fifties_wall14a_material
        objectName: "fifties_wall14a"
        frameMaps: [{ colorMap: images_fifties_wall14a_png_texture }]
    }
    BrushMaterial {
        id: metal_bord07c_material
        objectName: "metal_bord07c"
        frameMaps: [{ colorMap: images_metal_bord07c_png_texture }]
    }
    BrushMaterial {
        id: metal_bord05_material
        objectName: "metal_bord05"
        frameMaps: [{ colorMap: images_metal_bord05_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a0d_root
        objectName: "c1a0d_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a0d_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a0d
                castsShadows: false
                objectName: "c1a0d"
                source: "meshes/c1a0d_mesh.mesh"
                materials: [
                    generic71_material,
                    _0c2a4e_w1_material,
                    lab1_stair2b_material,
                    c1a0_labw5_material,
                    stripes2_material,
                    c1a0_wx_material,
                    c1a0_w1d4_material,
                    c1a0_labflre_material,
                    drkmtlt_ceil01b_material,
                    c1a1_flr2a_material,
                    lab1_flr10_material,
                    c1a1_w1_material,
                    fifties_dsk5a_material,
                    basetrim02_material,
                    drkmtlt_bord11_material,
                    lab1_gad2_material,
                    lab1_comp3_material,
                    _1c2a4e_w1_material,
                    c1a0_w1d3_material,
                    generic015v2_material,
                    c1a1_w1b_material,
                    fifties_flr03_material,
                    table2_material,
                    generic108a_material,
                    c1a1w1d_material,
                    generic108_material,
                    _light3c_material,
                    lab1_b4_material,
                    c1a0_w1d2_material,
                    tnnl_flr1a_material,
                    _0_lab1_cmp2_material,
                    lab1_comp3d_material,
                    c2a4x_glu_material,
                    _lab1_comp3f_material,
                    lab1_comp3e_material,
                    _lab1_comp8b_material,
                    lab1_comp3a_material,
                    _0_lab1_cmp1_material,
                    lab1_comp7_material,
                    lab1_comp10f_material,
                    generic015v_material,
                    duct_vnt_material,
                    fifties_mon1b_material,
                    _lab_crt9c_material,
                    _lab_crt9b_material,
                    _lab_crt9a_material,
                    _0_c2a4_wav_material,
                    glass_med_material,
                    c2a4e_w1b_material,
                    c1a0_labw7c_material,
                    c1a0_labw4_material,
                    fifties_ceil01_material,
                    c1a0_c1_material,
                    c1a0_w1d1_material,
                    c1a0_w1d5_material,
                    fifties_dr4b_material,
                    c1a0b_dr4_material,
                    c1a0_labw7_material,
                    c1a0_labw7b_material,
                    _0_fifts_lght01_material,
                    _a_fifties_lgt2_material,
                    _0_fifties_lgt2_material,
                    c1a0_labglu_material,
                    _0_generic85_material,
                    lab5_c2b_material,
                    sign49_03_material,
                    generic69_material,
                    _spotyellow_material,
                    c2a4x_c3_material,
                    c3a2a_pipe2_material,
                    _spotblue_material,
                    c1a1_w1b5_material,
                    _2lab3_w6_material,
                    c1a0_labw6_material,
                    c1a1_locker_material,
                    fifties_flr5_material,
                    c2a4_h2c_material,
                    fifties_wall14t_material,
                    sign4_material,
                    _0_generic65_material,
                    c2a4_brd2a_material,
                    litepanel1_material,
                    _0_fifts_lght5_material,
                    generic028_material,
                    out_dmplid_material,
                    fifties_wall12d_material,
                    metal_bord05_material,
                    metal_bord07c_material,
                    fifties_wall14a_material,
                    duct_wall02_material,
                    _light5f_material,
                    c1a1_names10_material,
                    c1a1_names5_material,
                    c1a1_names7_material,
                    c1a1_names17_material,
                    _0_fifts_lght3_material,
                    c1a1_names16_material,
                    c1a1_names4_material,
                    c1a1_names8_material,
                    c1a1_names6_material,
                    c1a1_names15_material,
                    c1a1_names9_material,
                    c1a1_names3_material,
                    c1a1_names12_material,
                    c1a1_names2_material,
                    c1a1_names1_material,
                    c1a1_names11_material,
                    lab3_w9_material,
                    lab1_stair2a_material,
                    c2a4c2_material,
                    lab3_w1e_material,
                    sign6_material,
                    generic46_material,
                    generic45_material,
                    c2a4_brd2b_material,
                    _lab1_comp3e_material,
                    _lab1_comp3d_material,
                    _abutton1_material,
                    _light3b_material,
                    _abuttonsuit_material,
                    c1a1_w1i_material,
                    pfab_trsh1d_material,
                    pfab_trsh1c_material,
                    pfab_trsh1a_material,
                    pfab_trsh1b_material,
                    medkitedge1_material,
                    c3a1_gear1_material,
                    lab10_tnk2_material,
                    lab3_w1c_material,
                    _0buttonlite_material,
                    generic105c_material,
                    generic105a_material,
                    generic105_material,
                    black_material,
                    generic105b_material,
                    freezer_bx9_material,
                    generic106a_material,
                    generic106_material,
                    generic106b_material,
                    generic031b_material,
                    pfab_bks1a_material,
                    pfab_bks1b_material,
                    paper1_material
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
            shape: ConvexHullShape { source: "meshes/_2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_2_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/_7_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_7_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model8_glass_med_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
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
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh311.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh311.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh313.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh313.mesh"
                castsShadows: false
                materials: [
                    model11_glass_med_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh315.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh315.mesh"
                castsShadows: false
                materials: [
                    model12_glass_med_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh317.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh317.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh319.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh319.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh321.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh321.mesh"
                castsShadows: false
                materials: [
                    model15_glass_med_material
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
                    c1a1w1d_material,
                    poster13_material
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
            shape: MeshShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    model18_generic108a_material,
                    model18_generic108_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            position: Qt.vector3d(-12.35, -2.5, 21.61)
            shape: MeshShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    model19_lab1_b4_material,
                    model19_lab1_brd3g_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            position: Qt.vector3d(-12.35, -2.5, 21.61)
            shape: MeshShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    model20_generic108a_material,
                    model20_lab1_b4_material,
                    model20_lab1_brd3g_material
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
                    model21_lab1_b4_material,
                    model21_lab1_brd3g_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/lab1_b4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_b4_mesh.mesh"
                castsShadows: false
                materials: [
                    model22_lab1_b4_material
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
                    model23_aaatrigger_material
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
                    model24_aaatrigger_material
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
                    model25_aaatrigger_material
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
                    model26_aaatrigger_material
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
                    model27_aaatrigger_material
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
                    drkmtlt_bord11_material,
                    glass_med_material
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
                    drkmtlt_bord11_material,
                    glass_med_material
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
                    drkmtlt_bord11_material,
                    glass_med_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh359.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh359.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/_a_light3a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_a_light3a_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_light3a_material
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
                    generic46_material,
                    generic67_material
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
                    medkitedge1_material,
                    black_material,
                    _0medkit_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/c1a0b_dr4b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a0b_dr4b_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a0b_dr4b_material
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
            shape: MeshShape { source: "meshes/_gratestep2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh.mesh"
                castsShadows: false
                materials: [
                    model38__gratestep2_material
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
                    fifties_dr4b_material,
                    c1a0b_dr4b_material,
                    c1a0b_dr4a_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh387.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh387.mesh"
                castsShadows: false
                materials: [
                    model40__gratestep2_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh389.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh389.mesh"
                castsShadows: false
                materials: [
                    model41__gratestep2_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh391.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh391.mesh"
                castsShadows: false
                materials: [
                    model42__gratestep2_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh393.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh393.mesh"
                castsShadows: false
                materials: [
                    model43__gratestep2_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model44__grate4a_material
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
                    drkmtlt_bord11_material,
                    generic108a_material,
                    generic028_material,
                    fifties_wall12d_material,
                    metal_bord07c_material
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
                    c1a1w1d_material,
                    poster14_material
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
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/water4b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/water4b_mesh.mesh"
                castsShadows: false
                materials: [
                    model49_water4b_material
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
                    lab1_b4_material,
                    fifties_wall14a_material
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
                    medkitedge1_material,
                    black_material,
                    _0medkit_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            shape: MeshShape { source: "meshes/c1a1w1d_mesh417.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a1w1d_mesh417.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material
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
                    lab1_b4_material,
                    fifties_wall14a_material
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
                    drkmtlt_bord11_material,
                    _0button1_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            shape: MeshShape { source: "meshes/table2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh.mesh"
                castsShadows: false
                materials: [
                    model55_table2_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/table2_mesh427.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh427.mesh"
                castsShadows: false
                materials: [
                    model56_table2_material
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
                    drkmtlt_bord11_material,
                    _0buttonsuit_material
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
                    model58_basetrim02_material,
                    model58__rail3_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            position: Qt.vector3d(-14.44, -2.28, 32.78)
            shape: MeshShape { source: "meshes/_59_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1_flr2a_material,
                    c1a1_locker_material,
                    c1a1_names14_material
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
                    model60_basetrim02_material,
                    model60__rail3_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/fifties_ceil01_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_ceil01_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_ceil01_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/fifties_ceil01_mesh445.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_ceil01_mesh445.mesh"
                castsShadows: false
                materials: [
                    fifties_ceil01_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: MeshShape { source: "meshes/fifties_ceil01_mesh447.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_ceil01_mesh447.mesh"
                castsShadows: false
                materials: [
                    fifties_ceil01_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            shape: MeshShape { source: "meshes/fifties_ceil01_mesh449.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_ceil01_mesh449.mesh"
                castsShadows: false
                materials: [
                    fifties_ceil01_material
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
                    lab1_b4_material,
                    xcrate8c_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/lab1_b4_mesh455.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_b4_mesh455.mesh"
                castsShadows: false
                materials: [
                    lab1_b4_material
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
                    fifties_dsk5a_material,
                    lab1_b4_material,
                    generic46_material,
                    fifties_dsk1_material,
                    medkitedge1_material,
                    picture5_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            shape: MeshShape { source: "meshes/paper8_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/paper8_mesh.mesh"
                castsShadows: false
                materials: [
                    paper8_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/picture5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/picture5_mesh.mesh"
                castsShadows: false
                materials: [
                    picture5_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: ConvexHullShape { source: "meshes/lab1_b4_mesh469.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/lab1_b4_mesh469.mesh"
                castsShadows: false
                materials: [
                    lab1_b4_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/table2_mesh471.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/table2_mesh471.mesh"
                castsShadows: false
                materials: [
                    model71_table2_material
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
                    c1a1w1d_material,
                    _abuttonlite_material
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
            shape: ConvexHullShape { source: "meshes/_74_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/fifties_dsk1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_dsk1_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk1_material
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
            shape: MeshShape { source: "meshes/generic105_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic105_mesh.mesh"
                castsShadows: false
                materials: [
                    generic105_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            shape: MeshShape { source: "meshes/generic105_mesh491.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic105_mesh491.mesh"
                castsShadows: false
                materials: [
                    generic105_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            shape: MeshShape { source: "meshes/generic105_mesh493.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic105_mesh493.mesh"
                castsShadows: false
                materials: [
                    generic105_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            shape: MeshShape { source: "meshes/generic105_mesh495.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic105_mesh495.mesh"
                castsShadows: false
                materials: [
                    generic105_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/generic105_mesh497.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic105_mesh497.mesh"
                castsShadows: false
                materials: [
                    generic105_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh.mesh"
                castsShadows: false
                materials: [
                    generic106_material
                ]
            }
        }
        Body {
            id: _85
            objectName: "_85"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh501.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh501.mesh"
                castsShadows: false
                materials: [
                    generic106_material
                ]
            }
        }
        Body {
            id: _86
            objectName: "_86"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh503.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh503.mesh"
                castsShadows: false
                materials: [
                    generic106_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh505.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh505.mesh"
                castsShadows: false
                materials: [
                    generic106_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh507.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh507.mesh"
                castsShadows: false
                materials: [
                    generic106_material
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
                    fifties_dsk5a_material,
                    lab1_b4_material,
                    generic46_material,
                    fifties_dsk1_material,
                    picture5_material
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
                    c1a1_w1_material,
                    drkmtlt_bord11_material,
                    glass_med_material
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
                    c1a0_labglu_material,
                    black_material,
                    _ageneric_113_material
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
                    model92_aaatrigger_material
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
                    fifties_dsk1_material,
                    picture12_material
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
                    picture5_material,
                    prefabbook3_material,
                    c1a1_laidlaw1_material,
                    c1a1_laidlaw2_material
                ]
            }
        }
    }

    // Animations:
}
