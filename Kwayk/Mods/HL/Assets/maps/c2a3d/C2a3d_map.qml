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
    // Resources
    Texture {
        id: images_silo2_w3brd_png_texture
        objectName: "images/silo2_w3brd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_w3brd.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images_generic034_png_texture
        objectName: "images/generic034.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic034.png"
    }
    Texture {
        id: images__spotgreen_png_texture
        objectName: "images/~spotgreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotgreen.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images_xcrate10d_png_texture
        objectName: "images/xcrate10d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10d.png"
    }
    Texture {
        id: images_xcrate10c_png_texture
        objectName: "images/xcrate10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10c.png"
    }
    Texture {
        id: images_xcrate10b_png_texture
        objectName: "images/xcrate10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10b.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_xcrate10a_png_texture
        objectName: "images/xcrate10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10a.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_pfab_vent3_png_texture
        objectName: "images/pfab_vent3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent3.png"
    }
    Texture {
        id: images_lab5_c2c_png_texture
        objectName: "images/lab5_c2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2c.png"
    }
    Texture {
        id: images_generic122_png_texture
        objectName: "images/generic122.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic122.png"
    }
    Texture {
        id: images_generic117_png_texture
        objectName: "images/generic117.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic117.png"
    }
    Texture {
        id: images__stairrail2_png_texture
        objectName: "images/_stairrail2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_stairrail2.png"
    }
    Texture {
        id: images_generic109_png_texture
        objectName: "images/generic109.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic109.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_generic015u_png_texture
        objectName: "images/generic015u.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015u.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_crate11_png_texture
        objectName: "images/crate11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate11.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images__spotred_png_texture
        objectName: "images/~spotred.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotred.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images_bcrate18_png_texture
        objectName: "images/bcrate18.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate18.png"
    }
    Texture {
        id: images_crate06_png_texture
        objectName: "images/crate06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate06.png"
    }
    Texture {
        id: images_crate10_png_texture
        objectName: "images/crate10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate10.png"
    }
    Texture {
        id: images_crate03_png_texture
        objectName: "images/crate03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate03.png"
    }
    Texture {
        id: images_stripes5_png_texture
        objectName: "images/stripes5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes5.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images__0_light2a_png_texture
        objectName: "images/+0~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light2a.png"
    }
    Texture {
        id: images__0crete_swtch1a_png_texture
        objectName: "images/+0crete_swtch1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0crete_swtch1a.png"
    }
    Texture {
        id: images_crate13_png_texture
        objectName: "images/crate13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate13.png"
    }
    Texture {
        id: images_fifties_door01_png_texture
        objectName: "images/fifties_door01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_door01.png"
    }
    Texture {
        id: images_crate02b_png_texture
        objectName: "images/crate02b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate02b.png"
    }
    Texture {
        id: images_crate02_png_texture
        objectName: "images/crate02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate02.png"
    }
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images_generic034a_png_texture
        objectName: "images/generic034a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic034a.png"
    }
    Texture {
        id: images__rail2_png_texture
        objectName: "images/_rail2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail2.png"
    }
    Texture {
        id: images__rustyrungs_png_texture
        objectName: "images/_rustyrungs.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rustyrungs.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images__0crete6_png_texture
        objectName: "images/-0crete6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0crete6.png"
    }
    Texture {
        id: images_c1a4_fuel3_png_texture
        objectName: "images/c1a4_fuel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_fuel3.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_c1a4i_c1a_png_texture
        objectName: "images/c1a4i_c1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4i_c1a.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images__0_drkmtls2c_png_texture
        objectName: "images/+0~drkmtls2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls2c.png"
    }
    Texture {
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images_c1a3_w1f_png_texture
        objectName: "images/c1a3_w1f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3_w1f.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images_c1a3_sign5_png_texture
        objectName: "images/c1a3_sign5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3_sign5.png"
    }
    Texture {
        id: images_ammo03_png_texture
        objectName: "images/ammo03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo03.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images_generic009_png_texture
        objectName: "images/generic009.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic009.png"
    }
    Texture {
        id: images_basetrim01_png_texture
        objectName: "images/basetrim01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim01.png"
    }
    Texture {
        id: images__0_gymlight_png_texture
        objectName: "images/+0~gymlight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~gymlight.png"
    }
    Texture {
        id: images_generic77_png_texture
        objectName: "images/generic77.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic77.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images__grate3a_png_texture
        objectName: "images/_grate3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3a.png"
    }
    Texture {
        id: images_frostgrate_png_texture
        objectName: "images/frostgrate.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostgrate.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images_crete4_flr03_png_texture
        objectName: "images/crete4_flr03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr03.png"
    }
    Texture {
        id: images_c3a2a_pipe2_png_texture
        objectName: "images/c3a2a_pipe2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_pipe2.png"
    }
    Texture {
        id: images_babtech9d_png_texture
        objectName: "images/babtech9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech9d.png"
    }
    Texture {
        id: images__0c2a4e_w1_png_texture
        objectName: "images/-0c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4e_w1.png"
    }
    Texture {
        id: images_ammo04_png_texture
        objectName: "images/ammo04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo04.png"
    }
    Texture {
        id: images_c3a2a_pipe1_png_texture
        objectName: "images/c3a2a_pipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_pipe1.png"
    }
    Texture {
        id: images_ca1x_con1b_png_texture
        objectName: "images/ca1x_con1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_con1b.png"
    }
    Texture {
        id: images__0silo2_p2_png_texture
        objectName: "images/-0silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2.png"
    }
    Texture {
        id: images_c3a1_w5b_png_texture
        objectName: "images/c3a1_w5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5b.png"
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
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_gymlight_png_texture
        objectName: "images/+a~gymlight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~gymlight.png"
    }
    Texture {
        id: images__a_light2a_png_texture
        objectName: "images/+a~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light2a.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1_c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: model1__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model30_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model30__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model31_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model31__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model32_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model32__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model33_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model33__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model34_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model34__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model35_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model35__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model36_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model36__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model37_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model37__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model38_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model38__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model38__stairrail2_material
        objectName: "_stairrail2"
        frameMaps: [{ colorMap: images__stairrail2_png_texture }]
    }
    BrushMaterial {
        id: model41_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model41__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model44_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model44__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model44__stairrail2_material
        objectName: "_stairrail2"
        frameMaps: [{ colorMap: images__stairrail2_png_texture }]
    }
    BrushMaterial {
        id: model45_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model45__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model45__stairrail2_material
        objectName: "_stairrail2"
        frameMaps: [{ colorMap: images__stairrail2_png_texture }]
    }
    BrushMaterial {
        id: model46_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model46__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model46__stairrail2_material
        objectName: "_stairrail2"
        frameMaps: [{ colorMap: images__stairrail2_png_texture }]
    }
    BrushMaterial {
        id: model47_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model47__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model47__stairrail2_material
        objectName: "_stairrail2"
        frameMaps: [{ colorMap: images__stairrail2_png_texture }]
    }
    BrushMaterial {
        id: model48_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model48__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model48__stairrail2_material
        objectName: "_stairrail2"
        frameMaps: [{ colorMap: images__stairrail2_png_texture }]
    }
    BrushMaterial {
        id: model49_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model49__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model49__stairrail2_material
        objectName: "_stairrail2"
        frameMaps: [{ colorMap: images__stairrail2_png_texture }]
    }
    BrushMaterial {
        id: model50_babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: model50__rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: model50__stairrail2_material
        objectName: "_stairrail2"
        frameMaps: [{ colorMap: images__stairrail2_png_texture }]
    }
    BrushMaterial {
        id: model55_c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: model55__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model58__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model61__0_drkmtls2c_material
        objectName: "+0~drkmtls2c"
        frameMaps: [{ colorMap: images__0_drkmtls2c_png_texture }]
    }
    BrushMaterial {
        id: model63__0_drkmtls2c_material
        objectName: "+0~drkmtls2c"
        frameMaps: [{ colorMap: images__0_drkmtls2c_png_texture }]
    }
    BrushMaterial {
        id: model65__0_drkmtls2c_material
        objectName: "+0~drkmtls2c"
        frameMaps: [{ colorMap: images__0_drkmtls2c_png_texture }]
    }
    BrushMaterial {
        id: model67__0_drkmtls2c_material
        objectName: "+0~drkmtls2c"
        frameMaps: [{ colorMap: images__0_drkmtls2c_png_texture }]
    }
    BrushMaterial {
        id: model69__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model70__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model71__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model83__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model84_c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: model84_generic015u_material
        objectName: "generic015u"
        frameMaps: [{ colorMap: images_generic015u_png_texture }]
    }
    BrushMaterial {
        id: model84_stripes5_material
        objectName: "stripes5"
        frameMaps: [{ colorMap: images_stripes5_png_texture }]
    }
    BrushMaterial {
        id: model84__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model88__0_drkmtls2c_material
        objectName: "+0~drkmtls2c"
        frameMaps: [{ colorMap: images__0_drkmtls2c_png_texture }]
    }
    BrushMaterial {
        id: _grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: generic034a_material
        objectName: "generic034a"
        frameMaps: [{ colorMap: images_generic034a_png_texture }]
    }
    BrushMaterial {
        id: crate03_material
        objectName: "crate03"
        frameMaps: [{ colorMap: images_crate03_png_texture }]
    }
    BrushMaterial {
        id: crate06_material
        objectName: "crate06"
        frameMaps: [{ colorMap: images_crate06_png_texture }]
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
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2_material
        objectName: "-0silo2_p2"
        frameMaps: [{ colorMap: images__0silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: generic034_material
        objectName: "generic034"
        frameMaps: [{ colorMap: images_generic034_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls2c_material
        objectName: "+0~drkmtls2c"
        frameMaps: [{ colorMap: images__0_drkmtls2c_png_texture }]
    }
    BrushMaterial {
        id: _0_gymlight_material
        objectName: "+0~gymlight"
        frameMaps: [{ colorMap: images__0_gymlight_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_gymlight_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: _a_generic65_material
        objectName: "+a~generic65"
        frameMaps: [{ colorMap: images__a_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic65_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con1b_material
        objectName: "ca1x_con1b"
        frameMaps: [{ colorMap: images_ca1x_con1b_png_texture }]
    }
    BrushMaterial {
        id: _0_generic65_material
        objectName: "+0~generic65"
        frameMaps: [{ colorMap: images__0_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic65_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: stripes5_material
        objectName: "stripes5"
        frameMaps: [{ colorMap: images_stripes5_png_texture }]
    }
    BrushMaterial {
        id: _0crete_swtch1a_material
        objectName: "+0crete_swtch1a"
        frameMaps: [{ colorMap: images__0crete_swtch1a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__acrete_swtch1a_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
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
        id: generic122_material
        objectName: "generic122"
        frameMaps: [{ colorMap: images_generic122_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2c_material
        objectName: "lab5_c2c"
        frameMaps: [{ colorMap: images_lab5_c2c_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent3_material
        objectName: "pfab_vent3"
        frameMaps: [{ colorMap: images_pfab_vent3_png_texture }]
    }
    BrushMaterial {
        id: silo2_w3brd_material
        objectName: "silo2_w3brd"
        frameMaps: [{ colorMap: images_silo2_w3brd_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: xcrate10a_material
        objectName: "xcrate10a"
        frameMaps: [{ colorMap: images_xcrate10a_png_texture }]
    }
    BrushMaterial {
        id: xcrate10b_material
        objectName: "xcrate10b"
        frameMaps: [{ colorMap: images_xcrate10b_png_texture }]
    }
    BrushMaterial {
        id: xcrate10c_material
        objectName: "xcrate10c"
        frameMaps: [{ colorMap: images_xcrate10c_png_texture }]
    }
    BrushMaterial {
        id: xcrate10d_material
        objectName: "xcrate10d"
        frameMaps: [{ colorMap: images_xcrate10d_png_texture }]
    }
    BrushMaterial {
        id: _spotgreen_material
        objectName: "~spotgreen"
        frameMaps: [{ colorMap: images__spotgreen_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: _rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: generic117_material
        objectName: "generic117"
        frameMaps: [{ colorMap: images_generic117_png_texture }]
    }
    BrushMaterial {
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: crate02_material
        objectName: "crate02"
        frameMaps: [{ colorMap: images_crate02_png_texture }]
    }
    BrushMaterial {
        id: crate02b_material
        objectName: "crate02b"
        frameMaps: [{ colorMap: images_crate02b_png_texture }]
    }
    BrushMaterial {
        id: fifties_door01_material
        objectName: "fifties_door01"
        frameMaps: [{ colorMap: images_fifties_door01_png_texture }]
    }
    BrushMaterial {
        id: _0_light2a_material
        objectName: "+0~light2a"
        frameMaps: [{ colorMap: images__0_light2a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light2a_png_texture }]
    }
    BrushMaterial {
        id: c1a3_w1f_material
        objectName: "c1a3_w1f"
        frameMaps: [{ colorMap: images_c1a3_w1f_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4e_w1_material
        objectName: "-0c2a4e_w1"
        frameMaps: [{ colorMap: images__0c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: _0crete6_material
        objectName: "-0crete6"
        frameMaps: [{ colorMap: images__0crete6_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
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
        id: babtech9d_material
        objectName: "babtech9d"
        frameMaps: [{ colorMap: images_babtech9d_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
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
        id: c1a3_sign5_material
        objectName: "c1a3_sign5"
        frameMaps: [{ colorMap: images_c1a3_sign5_png_texture }]
    }
    BrushMaterial {
        id: c1a4i_c1a_material
        objectName: "c1a4i_c1a"
        frameMaps: [{ colorMap: images_c1a4i_c1a_png_texture }]
    }
    BrushMaterial {
        id: c1a4_fuel3_material
        objectName: "c1a4_fuel3"
        frameMaps: [{ colorMap: images_c1a4_fuel3_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5b_material
        objectName: "c3a1_w5b"
        frameMaps: [{ colorMap: images_c3a1_w5b_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_pipe1_material
        objectName: "c3a2a_pipe1"
        frameMaps: [{ colorMap: images_c3a2a_pipe1_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_pipe2_material
        objectName: "c3a2a_pipe2"
        frameMaps: [{ colorMap: images_c3a2a_pipe2_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr03_material
        objectName: "crete4_flr03"
        frameMaps: [{ colorMap: images_crete4_flr03_png_texture }]
    }
    BrushMaterial {
        id: frostgrate_material
        objectName: "frostgrate"
        frameMaps: [{ colorMap: images_frostgrate_png_texture }]
    }
    BrushMaterial {
        id: generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: generic015u_material
        objectName: "generic015u"
        frameMaps: [{ colorMap: images_generic015u_png_texture }]
    }
    BrushMaterial {
        id: generic109_material
        objectName: "generic109"
        frameMaps: [{ colorMap: images_generic109_png_texture }]
    }
    BrushMaterial {
        id: generic77_material
        objectName: "generic77"
        frameMaps: [{ colorMap: images_generic77_png_texture }]
    }
    BrushMaterial {
        id: _stairrail2_material
        objectName: "_stairrail2"
        frameMaps: [{ colorMap: images__stairrail2_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: _spotred_material
        objectName: "~spotred"
        frameMaps: [{ colorMap: images__spotred_png_texture }]
    }
    BrushMaterial {
        id: bcrate18_material
        objectName: "bcrate18"
        frameMaps: [{ colorMap: images_bcrate18_png_texture }]
    }
    BrushMaterial {
        id: crate10_material
        objectName: "crate10"
        frameMaps: [{ colorMap: images_crate10_png_texture }]
    }
    BrushMaterial {
        id: crate11_material
        objectName: "crate11"
        frameMaps: [{ colorMap: images_crate11_png_texture }]
    }
    BrushMaterial {
        id: crate13_material
        objectName: "crate13"
        frameMaps: [{ colorMap: images_crate13_png_texture }]
    }
    BrushMaterial {
        id: _rail2_material
        objectName: "_rail2"
        frameMaps: [{ colorMap: images__rail2_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a3d_root
        objectName: "c2a3d_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a3d_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a3d
                castsShadows: false
                objectName: "c2a3d"
                source: "meshes/c2a3d_mesh.mesh"
                materials: [
                    _0_generic65_material,
                    _0_generic86r_material,
                    _0c2a4e_w1_material,
                    _0crete6_material,
                    ammo01_material,
                    ammo02_material,
                    ammo03_material,
                    ammo04_material,
                    babtech9d_material,
                    babtech_dr4c_material,
                    basetrim01_material,
                    black_material,
                    c1a3_sign5_material,
                    c1a3_w1f_material,
                    c1a4i_c1a_material,
                    c1a4_fuel3_material,
                    c2a3turbine2_material,
                    c3a1_w5b_material,
                    c3a2a_pipe1_material,
                    c3a2a_pipe2_material,
                    crete4_flr03_material,
                    frostgrate_material,
                    generic009_material,
                    generic012_material,
                    generic015u_material,
                    generic109_material,
                    generic117_material,
                    generic122_material,
                    lab5_c2c_material,
                    pfab_vent3_material,
                    silo2_w3brd_material,
                    sky_material,
                    xcrate10a_material,
                    xcrate10b_material,
                    xcrate10c_material,
                    xcrate10d_material,
                    _spotgreen_material,
                    _spotyellow_material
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
                    model1_c2a3turbine2_material,
                    model1__rustyrungs_material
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
            shape: MeshShape { source: "meshes/_3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_3_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material,
                    _spotblue_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(5.28, 8.21, -5)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.28, -8.21, 5)
                shape: ConvexHullShape { source: "meshes/_4_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.28, -8.21, 5)
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    crate02_material,
                    crate02b_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            position: Qt.vector3d(7.13, 8.21, -7.41)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-7.13, -8.21, 7.41)
                shape: ConvexHullShape { source: "meshes/_5_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-7.13, -8.21, 7.41)
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    crate02_material,
                    crate02b_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(6.04, 8.52, -8.34)
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_door01_material,
                    generic012_material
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
                    _0_light2a_material,
                    generic012_material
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
                    _0_light2a_material,
                    generic012_material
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
                    _0_light2a_material,
                    generic012_material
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
                    _0_light2a_material,
                    generic012_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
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
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh117.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh117.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh119.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh119.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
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
                    _0_light2a_material,
                    generic012_material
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
                    _0_light2a_material,
                    generic012_material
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
                    _0_light2a_material,
                    generic012_material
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
                    generic012_material,
                    _spotyellow_material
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
                    generic012_material,
                    _spotgreen_material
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
                    generic012_material,
                    _spotgreen_material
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
                    generic012_material,
                    _spotyellow_material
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
                    generic012_material,
                    _spotred_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            position: Qt.vector3d(13.36, 8.21, 2.98)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-13.36, -8.21, -2.98)
                shape: ConvexHullShape { source: "meshes/bcrate18_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-13.36, -8.21, -2.98)
                source: "meshes/bcrate18_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(14.08, 8.21, 0.82)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-14.08, -8.21, -0.82)
                shape: ConvexHullShape { source: "meshes/bcrate18_mesh143.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-14.08, -8.21, -0.82)
                source: "meshes/bcrate18_mesh143.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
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
                    crate10_material,
                    crate11_material,
                    crate13_material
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
                    crate10_material,
                    crate11_material,
                    crate13_material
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
                    crate10_material,
                    crate11_material,
                    crate13_material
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
                    crate10_material,
                    crate11_material,
                    crate13_material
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
                    crate10_material,
                    crate11_material,
                    crate13_material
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
                    crate10_material,
                    crate11_material,
                    crate13_material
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
                    model30_babtech_dr4c_material,
                    model30__rail2_material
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
                    model31_babtech_dr4c_material,
                    model31__rail2_material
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
                    model32_babtech_dr4c_material,
                    model32__rail2_material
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
                    model33_babtech_dr4c_material,
                    model33__rail2_material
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
                    model34_babtech_dr4c_material,
                    model34__rail2_material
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
                    model35_babtech_dr4c_material,
                    model35__rail2_material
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
                    model36_babtech_dr4c_material,
                    model36__rail2_material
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
                    model37_babtech_dr4c_material,
                    model37__rail2_material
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
                    model38_babtech_dr4c_material,
                    model38__rail2_material,
                    model38__stairrail2_material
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
                    _0_light2a_material,
                    generic012_material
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
                    _0_light2a_material,
                    generic012_material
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
                    model41_babtech_dr4c_material,
                    model41__rail2_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/generic77_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic77_mesh.mesh"
                castsShadows: false
                materials: [
                    generic77_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/generic77_mesh195.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic77_mesh195.mesh"
                castsShadows: false
                materials: [
                    generic77_material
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
                    model44_babtech_dr4c_material,
                    model44__rail2_material,
                    model44__stairrail2_material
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
                    model45_babtech_dr4c_material,
                    model45__rail2_material,
                    model45__stairrail2_material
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
                    model46_babtech_dr4c_material,
                    model46__rail2_material,
                    model46__stairrail2_material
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
                    model47_babtech_dr4c_material,
                    model47__rail2_material,
                    model47__stairrail2_material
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
                    model48_babtech_dr4c_material,
                    model48__rail2_material,
                    model48__stairrail2_material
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
                    model49_babtech_dr4c_material,
                    model49__rail2_material,
                    model49__stairrail2_material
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
                    model50_babtech_dr4c_material,
                    model50__rail2_material,
                    model50__stairrail2_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: MeshShape { source: "meshes/babtech_dr4c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_dr4c_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4c_material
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
                    crete4_flr03_material,
                    generic015u_material,
                    lab5_c2c_material,
                    pfab_vent3_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            position: Qt.vector3d(12.82, 10, 1.94)
            shape: MeshShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4c_material,
                    generic46_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: MeshShape { source: "meshes/babtech_dr4c_mesh219.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech_dr4c_mesh219.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4c_material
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
                    model55_c2a3turbine2_material,
                    model55__rustyrungs_material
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
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh225.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh225.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/_grate3a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3a_mesh.mesh"
                castsShadows: false
                materials: [
                    model58__grate3a_material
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
                    aaatrigger_material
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
                    _0_gymlight_material,
                    generic012_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            position: Qt.vector3d(9.01, 3.98, -15.08)
            shape: MeshShape { source: "meshes/_0_drkmtls2c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_drkmtls2c_mesh.mesh"
                castsShadows: false
                materials: [
                    model61__0_drkmtls2c_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            position: Qt.vector3d(9.01, 3.98, -15.08)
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
            id: _63
            objectName: "_63"
            userData: world
            position: Qt.vector3d(4.67, 3.98, -15.07)
            shape: MeshShape { source: "meshes/_0_drkmtls2c_mesh245.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_drkmtls2c_mesh245.mesh"
                castsShadows: false
                materials: [
                    model63__0_drkmtls2c_material
                ]
            }
        }
        Body {
            id: _64
            objectName: "_64"
            userData: world
            position: Qt.vector3d(4.67, 3.98, -15.07)
            shape: MeshShape { source: "meshes/_0silo2_p2_mesh247.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2_mesh247.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2_material
                ]
            }
        }
        Body {
            id: _65
            objectName: "_65"
            userData: world
            position: Qt.vector3d(-0.07, 3.98, -15.06)
            shape: MeshShape { source: "meshes/_0_drkmtls2c_mesh249.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_drkmtls2c_mesh249.mesh"
                castsShadows: false
                materials: [
                    model65__0_drkmtls2c_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            position: Qt.vector3d(-0.07, 3.98, -15.06)
            shape: MeshShape { source: "meshes/_0silo2_p2_mesh251.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2_mesh251.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2_material
                ]
            }
        }
        Body {
            id: _67
            objectName: "_67"
            userData: world
            position: Qt.vector3d(-3.86, 3.98, -17.05)
            shape: MeshShape { source: "meshes/_0_drkmtls2c_mesh253.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_drkmtls2c_mesh253.mesh"
                castsShadows: false
                materials: [
                    model67__0_drkmtls2c_material
                ]
            }
        }
        Body {
            id: _68
            objectName: "_68"
            userData: world
            position: Qt.vector3d(-3.86, 3.98, -17.05)
            shape: MeshShape { source: "meshes/_0silo2_p2_mesh255.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2_mesh255.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model69__grate4a_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh261.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh261.mesh"
                castsShadows: false
                materials: [
                    model70__grate4a_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh263.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh263.mesh"
                castsShadows: false
                materials: [
                    model71__grate4a_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            position: Qt.vector3d(-0.67, 1.97, -15.59)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(0.67, -1.97, 15.59)
                shape: ConvexHullShape { source: "meshes/_72_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(0.67, -1.97, 15.59)
                source: "meshes/_72_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            position: Qt.vector3d(-1.21, 1.97, -15.43)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(1.21, -1.97, 15.43)
                shape: ConvexHullShape { source: "meshes/_73_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(1.21, -1.97, 15.43)
                source: "meshes/_73_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            position: Qt.vector3d(0.23, 1.97, -15.59)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-0.23, -1.97, 15.59)
                shape: ConvexHullShape { source: "meshes/_74_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-0.23, -1.97, 15.59)
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            position: Qt.vector3d(2.01, 1.97, -14.01)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-2.01, -1.97, 14.01)
                shape: ConvexHullShape { source: "meshes/_75_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-2.01, -1.97, 14.01)
                source: "meshes/_75_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            position: Qt.vector3d(2.61, 1.97, -14.33)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-2.61, -1.97, 14.33)
                shape: ConvexHullShape { source: "meshes/_76_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-2.61, -1.97, 14.33)
                source: "meshes/_76_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _77
            objectName: "_77"
            userData: world
            position: Qt.vector3d(3.21, 1.97, -14.01)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-3.21, -1.97, 14.01)
                shape: ConvexHullShape { source: "meshes/_77_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-3.21, -1.97, 14.01)
                source: "meshes/_77_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh303.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh303.mesh"
                castsShadows: false
                materials: [
                    model83__grate4a_material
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
                    model84_c2a3turbine2_material,
                    model84_generic015u_material,
                    model84_stripes5_material,
                    model84__grate3a_material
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
                    _0crete_swtch1a_material,
                    generic012_material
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
                    _0crete_swtch1a_material,
                    generic012_material
                ]
            }
        }
        Body {
            id: _87
            objectName: "_87"
            userData: world
            position: Qt.vector3d(13.01, 3.98, -15.07)
            shape: MeshShape { source: "meshes/_0silo2_p2_mesh315.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2_mesh315.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            position: Qt.vector3d(13.01, 3.98, -15.07)
            shape: MeshShape { source: "meshes/_0_drkmtls2c_mesh317.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_drkmtls2c_mesh317.mesh"
                castsShadows: false
                materials: [
                    model88__0_drkmtls2c_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: ConvexHullShape { source: "meshes/_92_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_92_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    _0_light2a_material,
                    generic012_material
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
                    _0_light2a_material,
                    generic012_material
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
                    _0recharge_material,
                    black_material,
                    rechargeedge1_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    fifties_door01_material,
                    generic012_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
                ]
            }
        }
        Body {
            id: _100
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
                    _0_fifties_lgt2_material,
                    black_material
                ]
            }
        }
        Body {
            id: _102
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
                    _0_generic86_material,
                    generic012_material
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
                    _0_generic86_material,
                    generic012_material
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
                    _0_generic86_material,
                    generic012_material
                ]
            }
        }
        Body {
            id: _106
            objectName: "_106"
            userData: world
            position: Qt.vector3d(-4.51, 1.97, -27.79)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(4.51, -1.97, 27.79)
                shape: ConvexHullShape { source: "meshes/_106_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(4.51, -1.97, 27.79)
                source: "meshes/_106_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _107
            objectName: "_107"
            userData: world
            position: Qt.vector3d(-5.01, 1.97, -28.91)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(5.01, -1.97, 28.91)
                shape: ConvexHullShape { source: "meshes/_107_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(5.01, -1.97, 28.91)
                source: "meshes/_107_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _108
            objectName: "_108"
            userData: world
            position: Qt.vector3d(-3.65, 1.97, -27.01)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(3.65, -1.97, 27.01)
                shape: ConvexHullShape { source: "meshes/_108_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(3.65, -1.97, 27.01)
                source: "meshes/_108_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _109
            objectName: "_109"
            userData: world
            position: Qt.vector3d(-2.75, 1.97, -27.63)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.75, -1.97, 27.63)
                shape: ConvexHullShape { source: "meshes/_109_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.75, -1.97, 27.63)
                source: "meshes/_109_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _110
            objectName: "_110"
            userData: world
            position: Qt.vector3d(-2.11, 1.97, -28.27)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.11, -1.97, 28.27)
                shape: ConvexHullShape { source: "meshes/_110_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.11, -1.97, 28.27)
                source: "meshes/_110_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _111
            objectName: "_111"
            userData: world
            position: Qt.vector3d(-2.11, 1.97, -27.23)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.11, -1.97, 27.23)
                shape: ConvexHullShape { source: "meshes/_111_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.11, -1.97, 27.23)
                source: "meshes/_111_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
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
                    crate03_material,
                    crate06_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material,
                    generic014h_material
                ]
            }
        }
        Body {
            id: _114
            objectName: "_114"
            userData: world
            position: Qt.vector3d(-3.45, 1.97, -17.67)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(3.45, -1.97, 17.67)
                shape: ConvexHullShape { source: "meshes/_114_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(3.45, -1.97, 17.67)
                source: "meshes/_114_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _115
            objectName: "_115"
            userData: world
            position: Qt.vector3d(-3.43, 1.97, -18.45)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(3.43, -1.97, 18.45)
                shape: ConvexHullShape { source: "meshes/_115_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(3.43, -1.97, 18.45)
                source: "meshes/_115_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _116
            objectName: "_116"
            userData: world
            position: Qt.vector3d(-4.83, 1.97, -14.91)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(4.83, -1.97, 14.91)
                shape: ConvexHullShape { source: "meshes/_116_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(4.83, -1.97, 14.91)
                source: "meshes/_116_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _117
            objectName: "_117"
            userData: world
            position: Qt.vector3d(-4.71, 1.97, -14.17)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(4.71, -1.97, 14.17)
                shape: ConvexHullShape { source: "meshes/_117_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(4.71, -1.97, 14.17)
                source: "meshes/_117_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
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
            shape: MeshShape { source: "meshes/_119_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_119_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_generic65_material,
                    babtech_dr4c_material,
                    ca1x_con1b_material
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
            shape: MeshShape { source: "meshes/_121_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_121_mesh.mesh"
                castsShadows: false
                materials: [
                    _0c2a4e_w1_material,
                    black_material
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
    }

    // Animations:
}
