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

    // Resources
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_tnnl_w4a_png_texture
        objectName: "images/tnnl_w4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4a.png"
    }
    Texture {
        id: images_ngin_top_png_texture
        objectName: "images/ngin_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_top.png"
    }
    Texture {
        id: images_tnnl_w4_png_texture
        objectName: "images/tnnl_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4.png"
    }
    Texture {
        id: images_tnnl_gad3_png_texture
        objectName: "images/tnnl_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_gad3.png"
    }
    Texture {
        id: images_train_und2_png_texture
        objectName: "images/train_und2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/train_und2.png"
    }
    Texture {
        id: images_tnnl_flr7d_png_texture
        objectName: "images/tnnl_flr7d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7d.png"
    }
    Texture {
        id: images_tnnl_c3c_png_texture
        objectName: "images/tnnl_c3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c3c.png"
    }
    Texture {
        id: images_stripes5_png_texture
        objectName: "images/stripes5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes5.png"
    }
    Texture {
        id: images_stripes3_png_texture
        objectName: "images/stripes3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes3.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_silo2_brd1a_png_texture
        objectName: "images/silo2_brd1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_brd1a.png"
    }
    Texture {
        id: images__tracklite_png_texture
        objectName: "images/~tracklite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~tracklite.png"
    }
    Texture {
        id: images_sign1b_png_texture
        objectName: "images/sign1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign1b.png"
    }
    Texture {
        id: images_out_w8dr1_png_texture
        objectName: "images/out_w8dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w8dr1.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_lab3_w9_png_texture
        objectName: "images/lab3_w9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_w9.png"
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
        id: images_generic45_png_texture
        objectName: "images/generic45.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic45.png"
    }
    Texture {
        id: images_generic039_png_texture
        objectName: "images/generic039.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic039.png"
    }
    Texture {
        id: images_generic034_png_texture
        objectName: "images/generic034.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic034.png"
    }
    Texture {
        id: images_generic015k_png_texture
        objectName: "images/generic015k.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015k.png"
    }
    Texture {
        id: images_generic034a_png_texture
        objectName: "images/generic034a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic034a.png"
    }
    Texture {
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images_generic77_png_texture
        objectName: "images/generic77.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic77.png"
    }
    Texture {
        id: images__tension6_png_texture
        objectName: "images/_tension6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension6.png"
    }
    Texture {
        id: images_barrel4_png_texture
        objectName: "images/barrel4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel4.png"
    }
    Texture {
        id: images_barreltop_png_texture
        objectName: "images/barreltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barreltop.png"
    }
    Texture {
        id: images_fill2_png_texture
        objectName: "images/fill2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fill2.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images_fill1_png_texture
        objectName: "images/fill1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fill1.png"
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
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images__fence3_png_texture
        objectName: "images/_fence3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_fence3.png"
    }
    Texture {
        id: images_ngin_cabfr_png_texture
        objectName: "images/ngin_cabfr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_cabfr.png"
    }
    Texture {
        id: images_ngin_cabrear_png_texture
        objectName: "images/ngin_cabrear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_cabrear.png"
    }
    Texture {
        id: images_ngin_door_png_texture
        objectName: "images/ngin_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_door.png"
    }
    Texture {
        id: images_ngin_front_png_texture
        objectName: "images/ngin_front.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_front.png"
    }
    Texture {
        id: images_c2a3_crane3_png_texture
        objectName: "images/c2a3_crane3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3_crane3.png"
    }
    Texture {
        id: images_c2a3_crane2_png_texture
        objectName: "images/c2a3_crane2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3_crane2.png"
    }
    Texture {
        id: images_ngin_glue_png_texture
        objectName: "images/ngin_glue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_glue.png"
    }
    Texture {
        id: images__gwater6_png_texture
        objectName: "images/!gwater6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!gwater6.png"
    }
    Texture {
        id: images_ngin_side_png_texture
        objectName: "images/ngin_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_side.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_c2a3_door_png_texture
        objectName: "images/c2a3_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3_door.png"
    }
    Texture {
        id: images_c2a3_crane1_png_texture
        objectName: "images/c2a3_crane1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3_crane1.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images_c2a1_w1_png_texture
        objectName: "images/c2a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a1_w1.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_basetrim01_png_texture
        objectName: "images/basetrim01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim01.png"
    }
    Texture {
        id: images_bcrate18_png_texture
        objectName: "images/bcrate18.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate18.png"
    }
    Texture {
        id: images_generic015a_png_texture
        objectName: "images/generic015a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015a.png"
    }
    Texture {
        id: images__0silo2_wall3_png_texture
        objectName: "images/-0silo2_wall3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_wall3.png"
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
        id: images__0crete2_flr5_png_texture
        objectName: "images/-0crete2_flr5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0crete2_flr5.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images_bcrate26_png_texture
        objectName: "images/bcrate26.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate26.png"
    }
    Texture {
        id: images__0_tnnl_lgt3_png_texture
        objectName: "images/+0~tnnl_lgt3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt3.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_generic009_png_texture
        objectName: "images/generic009.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic009.png"
    }
    Texture {
        id: images__ladder1b_png_texture
        objectName: "images/_ladder1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1b.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_crete4b1_png_texture
        objectName: "images/crete4b1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4b1.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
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
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_tnnl_lgt1_png_texture
        objectName: "images/+a~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt1.png"
    }
    Texture {
        id: images__a_tnnl_lgt3_png_texture
        objectName: "images/+a~tnnl_lgt3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt3.png"
    }
    BrushMaterial {
        id: model24_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model25_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model26_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model27_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model28_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model29_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model30_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model31_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model32_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model33_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model34_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model35_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model36_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model45_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model45__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model46_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model46__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model47_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model47__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model48_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model48__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model49_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model49__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model50_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model50__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model51__tension6_material
        objectName: "_tension6"
        frameMaps: [{ colorMap: images__tension6_png_texture }]
    }
    BrushMaterial {
        id: model52__tension6_material
        objectName: "_tension6"
        frameMaps: [{ colorMap: images__tension6_png_texture }]
    }
    BrushMaterial {
        id: model53__tension6_material
        objectName: "_tension6"
        frameMaps: [{ colorMap: images__tension6_png_texture }]
    }
    BrushMaterial {
        id: model54__tension6_material
        objectName: "_tension6"
        frameMaps: [{ colorMap: images__tension6_png_texture }]
    }
    BrushMaterial {
        id: model60_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model61_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model73__fence3_material
        objectName: "_fence3"
        frameMaps: [{ colorMap: images__fence3_png_texture }]
    }
    BrushMaterial {
        id: model83_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model84_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model94_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model94__ladder1b_material
        objectName: "_ladder1b"
        frameMaps: [{ colorMap: images__ladder1b_png_texture }]
    }
    BrushMaterial {
        id: model96_generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: model96__ladder1b_material
        objectName: "_ladder1b"
        frameMaps: [{ colorMap: images__ladder1b_png_texture }]
    }
    BrushMaterial {
        id: model99_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model102_fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: model103_fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: model105_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model106_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: bcrate26_material
        objectName: "bcrate26"
        frameMaps: [{ colorMap: images_bcrate26_png_texture }]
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
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _tension6_material
        objectName: "_tension6"
        frameMaps: [{ colorMap: images__tension6_png_texture }]
    }
    BrushMaterial {
        id: barrel4_material
        objectName: "barrel4"
        frameMaps: [{ colorMap: images_barrel4_png_texture }]
    }
    BrushMaterial {
        id: barreltop_material
        objectName: "barreltop"
        frameMaps: [{ colorMap: images_barreltop_png_texture }]
    }
    BrushMaterial {
        id: _ladder1b_material
        objectName: "_ladder1b"
        frameMaps: [{ colorMap: images__ladder1b_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: ngin_side_material
        objectName: "ngin_side"
        frameMaps: [{ colorMap: images_ngin_side_png_texture }]
    }
    BrushMaterial {
        id: ngin_top_material
        objectName: "ngin_top"
        frameMaps: [{ colorMap: images_ngin_top_png_texture }]
    }
    BrushMaterial {
        id: train_und2_material
        objectName: "train_und2"
        frameMaps: [{ colorMap: images_train_und2_png_texture }]
    }
    BrushMaterial {
        id: bcrate18_material
        objectName: "bcrate18"
        frameMaps: [{ colorMap: images_bcrate18_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: _fence3_material
        objectName: "_fence3"
        frameMaps: [{ colorMap: images__fence3_png_texture }]
    }
    BrushMaterial {
        id: ngin_cabfr_material
        objectName: "ngin_cabfr"
        frameMaps: [{ colorMap: images_ngin_cabfr_png_texture }]
    }
    BrushMaterial {
        id: ngin_cabrear_material
        objectName: "ngin_cabrear"
        frameMaps: [{ colorMap: images_ngin_cabrear_png_texture }]
    }
    BrushMaterial {
        id: ngin_door_material
        objectName: "ngin_door"
        frameMaps: [{ colorMap: images_ngin_door_png_texture }]
    }
    BrushMaterial {
        id: ngin_front_material
        objectName: "ngin_front"
        frameMaps: [{ colorMap: images_ngin_front_png_texture }]
    }
    BrushMaterial {
        id: ngin_glue_material
        objectName: "ngin_glue"
        frameMaps: [{ colorMap: images_ngin_glue_png_texture }]
    }
    BrushMaterial {
        id: stripes5_material
        objectName: "stripes5"
        frameMaps: [{ colorMap: images_stripes5_png_texture }]
    }
    BrushMaterial {
        id: generic034_material
        objectName: "generic034"
        frameMaps: [{ colorMap: images_generic034_png_texture }]
    }
    BrushMaterial {
        id: generic039_material
        objectName: "generic039"
        frameMaps: [{ colorMap: images_generic039_png_texture }]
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
        id: generic86d_material
        objectName: "generic86d"
        frameMaps: [{ colorMap: images_generic86d_png_texture }]
    }
    BrushMaterial {
        id: lab3_w9_material
        objectName: "lab3_w9"
        frameMaps: [{ colorMap: images_lab3_w9_png_texture }]
    }
    BrushMaterial {
        id: out_w8dr1_material
        objectName: "out_w8dr1"
        frameMaps: [{ colorMap: images_out_w8dr1_png_texture }]
    }
    BrushMaterial {
        id: sign1b_material
        objectName: "sign1b"
        frameMaps: [{ colorMap: images_sign1b_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1a_material
        objectName: "silo2_brd1a"
        frameMaps: [{ colorMap: images_silo2_brd1a_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: stripes3_material
        objectName: "stripes3"
        frameMaps: [{ colorMap: images_stripes3_png_texture }]
    }
    BrushMaterial {
        id: generic015k_material
        objectName: "generic015k"
        frameMaps: [{ colorMap: images_generic015k_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c3c_material
        objectName: "tnnl_c3c"
        frameMaps: [{ colorMap: images_tnnl_c3c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7d_material
        objectName: "tnnl_flr7d"
        frameMaps: [{ colorMap: images_tnnl_flr7d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_gad3_material
        objectName: "tnnl_gad3"
        frameMaps: [{ colorMap: images_tnnl_gad3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4_material
        objectName: "tnnl_w4"
        frameMaps: [{ colorMap: images_tnnl_w4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4a_material
        objectName: "tnnl_w4a"
        frameMaps: [{ colorMap: images_tnnl_w4a_png_texture }]
    }
    BrushMaterial {
        id: _tracklite_material
        objectName: "~tracklite"
        frameMaps: [{ colorMap: images__tracklite_png_texture }]
    }
    WaterMaterial {
        id: _gwater6_material
        objectName: "!gwater6"
        colorMap: images__gwater6_png_texture
        waterColor: "#0d1006"
    }
    BrushMaterial {
        id: c2a3_crane2_material
        objectName: "c2a3_crane2"
        frameMaps: [{ colorMap: images_c2a3_crane2_png_texture }]
    }
    BrushMaterial {
        id: c2a3_crane3_material
        objectName: "c2a3_crane3"
        frameMaps: [{ colorMap: images_c2a3_crane3_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt3_material
        objectName: "+0~tnnl_lgt3"
        frameMaps: [{ colorMap: images__0_tnnl_lgt3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt3_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght5_material
        objectName: "+a~fifts_lght5"
        frameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: _0crete2_flr5_material
        objectName: "-0crete2_flr5"
        frameMaps: [{ colorMap: images__0crete2_flr5_png_texture }]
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
        id: _0silo2_wall3_material
        objectName: "-0silo2_wall3"
        frameMaps: [{ colorMap: images__0silo2_wall3_png_texture }]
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
        id: c2a1_w1_material
        objectName: "c2a1_w1"
        frameMaps: [{ colorMap: images_c2a1_w1_png_texture }]
    }
    BrushMaterial {
        id: c2a3_crane1_material
        objectName: "c2a3_crane1"
        frameMaps: [{ colorMap: images_c2a3_crane1_png_texture }]
    }
    BrushMaterial {
        id: c2a3_door_material
        objectName: "c2a3_door"
        frameMaps: [{ colorMap: images_c2a3_door_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: crete4b1_material
        objectName: "crete4b1"
        frameMaps: [{ colorMap: images_crete4b1_png_texture }]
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
        id: fill1_material
        objectName: "fill1"
        frameMaps: [{ colorMap: images_fill1_png_texture }]
    }
    BrushMaterial {
        id: fill2_material
        objectName: "fill2"
        frameMaps: [{ colorMap: images_fill2_png_texture }]
    }
    BrushMaterial {
        id: generic77_material
        objectName: "generic77"
        frameMaps: [{ colorMap: images_generic77_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: generic034a_material
        objectName: "generic034a"
        frameMaps: [{ colorMap: images_generic034a_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a3_root
        objectName: "c2a3_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a3_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a3
                castsShadows: false
                objectName: "c2a3"
                source: "meshes/c2a3_mesh.mesh"
                materials: [
                    _0_generic86r_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt3_material,
                    _a_fifts_lght5_material,
                    _0crete2_flr5_material,
                    _0out_dirt2_material,
                    _0silo2_p2_material,
                    _0silo2_wall3_material,
                    babtech_dr4c_material,
                    basetrim01_material,
                    black_material,
                    c2a1_w1_material,
                    c2a3turbine2_material,
                    c2a3_crane1_material,
                    c2a3_door_material,
                    con1_wall01p_material,
                    crete3_flr04_material,
                    crete3_wall02_material,
                    crete4b1_material,
                    generic009_material,
                    generic012_material,
                    generic014h_material,
                    generic015a_material,
                    generic015k_material,
                    generic034_material,
                    generic039_material,
                    generic45_material,
                    generic46_material,
                    generic86d_material,
                    lab3_w9_material,
                    out_w8dr1_material,
                    sign1b_material,
                    silo2_brd1a_material,
                    stripes2_material,
                    stripes3_material,
                    stripes5_material,
                    tnnl_c3c_material,
                    tnnl_flr7d_material,
                    tnnl_gad3_material,
                    tnnl_w4_material,
                    tnnl_w4a_material,
                    _tracklite_material,
                    _gwater6_material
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
                    c2a3_crane1_material,
                    c2a3_crane2_material,
                    c2a3_crane3_material,
                    con1_wall01p_material,
                    generic012_material,
                    stripes2_material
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
                    generic014h_material,
                    generic015a_material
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
                    c2a3_crane1_material,
                    con1_wall01p_material,
                    generic012_material,
                    generic039_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/c2a3_crane1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3_crane1_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3_crane1_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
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
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/c2a3_crane1_mesh105.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3_crane1_mesh105.mesh"
                castsShadows: false
                materials: [
                    c2a3_crane1_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh107.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh107.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh109.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh109.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh111.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh111.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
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
                    generic009_material,
                    generic014h_material,
                    generic015a_material,
                    stripes3_material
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
                    generic009_material,
                    generic014h_material,
                    generic015a_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            position: Qt.vector3d(3.77, 7.03, 10.83)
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
                    generic009_material,
                    generic014h_material,
                    generic015a_material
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
                    generic014h_material,
                    generic015a_material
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
                    generic009_material,
                    generic014h_material,
                    generic015a_material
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
                    generic014h_material,
                    generic015a_material,
                    stripes3_material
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
                    generic014h_material,
                    generic015a_material,
                    stripes3_material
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
                    c2a3turbine2_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            position: Qt.vector3d(3.4, 6.73, 4.2)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-3.4, -6.73, -4.2)
                shape: ConvexHullShape { source: "meshes/_19_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-3.4, -6.73, -4.2)
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            position: Qt.vector3d(3.04, 6.73, 5.12)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-3.04, -6.73, -5.12)
                shape: ConvexHullShape { source: "meshes/_20_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-3.04, -6.73, -5.12)
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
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
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh139.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(3.81, 6.66, 4.67)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-3.81, -6.66, -4.67)
                shape: ConvexHullShape { source: "meshes/_23_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-3.81, -6.66, -4.67)
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    generic034_material,
                    generic034a_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh.mesh"
                castsShadows: false
                materials: [
                    model24_fill1_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh147.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh147.mesh"
                castsShadows: false
                materials: [
                    model25_fill1_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh149.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh149.mesh"
                castsShadows: false
                materials: [
                    model26_fill1_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh151.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh151.mesh"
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
            shape: MeshShape { source: "meshes/fill1_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh153.mesh"
                castsShadows: false
                materials: [
                    model28_fill1_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh155.mesh"
                castsShadows: false
                materials: [
                    model29_fill1_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh.mesh"
                castsShadows: false
                materials: [
                    model30_fill2_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh161.mesh"
                castsShadows: false
                materials: [
                    model31_fill2_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh163.mesh"
                castsShadows: false
                materials: [
                    model32_fill2_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh165.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh165.mesh"
                castsShadows: false
                materials: [
                    model33_fill1_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh167.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh167.mesh"
                castsShadows: false
                materials: [
                    model34_fill1_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh169.mesh"
                castsShadows: false
                materials: [
                    model35_fill1_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh171.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh171.mesh"
                castsShadows: false
                materials: [
                    model36_fill2_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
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
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh177.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh177.mesh"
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
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh179.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh179.mesh"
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
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh181.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh181.mesh"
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
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh183.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh183.mesh"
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
            id: _43
            objectName: "_43"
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
            id: _44
            objectName: "_44"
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
                    model45_generic46_material,
                    model45__rail1_material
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
                    model46_generic46_material,
                    model46__rail1_material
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
                    model47_generic46_material,
                    model47__rail1_material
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
                    model48_generic46_material,
                    model48__rail1_material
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
                    model49_generic46_material,
                    model49__rail1_material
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
                    model50_generic46_material,
                    model50__rail1_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            position: Qt.vector3d(3.91, 7.03, 10.83)
            shape: MeshShape { source: "meshes/_tension6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension6_mesh.mesh"
                castsShadows: false
                materials: [
                    model51__tension6_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            shape: MeshShape { source: "meshes/_tension6_mesh209.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension6_mesh209.mesh"
                castsShadows: false
                materials: [
                    model52__tension6_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: MeshShape { source: "meshes/_tension6_mesh211.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension6_mesh211.mesh"
                castsShadows: false
                materials: [
                    model53__tension6_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: MeshShape { source: "meshes/_tension6_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension6_mesh213.mesh"
                castsShadows: false
                materials: [
                    model54__tension6_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            position: Qt.vector3d(5.08, 6.63, 11.16)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.08, -6.63, -11.16)
                shape: ConvexHullShape { source: "meshes/_55_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.08, -6.63, -11.16)
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel4_material,
                    barreltop_material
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
            shape: MeshShape { source: "meshes/_57_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_57_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_fifties_lgt2_material,
                    babtech_dr4c_material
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
                    _0_fifts_lght5_material,
                    babtech_dr4c_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/_59_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh239.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh239.mesh"
                castsShadows: false
                materials: [
                    model60_fill1_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh241.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh241.mesh"
                castsShadows: false
                materials: [
                    model61_fill1_material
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
                    _0_fifties_lgt2_material,
                    babtech_dr4c_material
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
                    _0_fifties_lgt2_material,
                    babtech_dr4c_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/con1_wall01p_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/con1_wall01p_mesh.mesh"
                castsShadows: false
                materials: [
                    con1_wall01p_material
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
                    con1_wall01p_material,
                    crete4b1_material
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
                    con1_wall01p_material,
                    crete4b1_material,
                    generic012_material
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
            shape: MeshShape { source: "meshes/_fence3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_fence3_mesh.mesh"
                castsShadows: false
                materials: [
                    model73__fence3_material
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
            position: Qt.vector3d(4.28, 6.63, 11.28)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-4.28, -6.63, -11.28)
                shape: ConvexHullShape { source: "meshes/_77_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-4.28, -6.63, -11.28)
                source: "meshes/_77_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel4_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _78
            objectName: "_78"
            userData: world
            position: Qt.vector3d(3.44, 6.63, 11.24)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-3.44, -6.63, -11.24)
                shape: ConvexHullShape { source: "meshes/_78_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-3.44, -6.63, -11.24)
                source: "meshes/_78_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel4_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            position: Qt.vector3d(2.68, 6.63, 11.2)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-2.68, -6.63, -11.2)
                shape: ConvexHullShape { source: "meshes/_79_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-2.68, -6.63, -11.2)
                source: "meshes/_79_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel4_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            position: Qt.vector3d(-0.64, -0.08, -2.24)
            shape: MeshShape { source: "meshes/_80_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_80_mesh.mesh"
                castsShadows: false
                materials: [
                    ngin_cabfr_material,
                    ngin_cabrear_material,
                    ngin_door_material,
                    ngin_front_material,
                    ngin_glue_material,
                    ngin_side_material,
                    ngin_top_material,
                    train_und2_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            position: Qt.vector3d(-0.64, 0.24, -1.34)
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
            objectName: "_83"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh303.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh303.mesh"
                castsShadows: false
                materials: [
                    model83_fill1_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh305.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh305.mesh"
                castsShadows: false
                materials: [
                    model84_fill1_material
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
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    generic009_material,
                    tnnl_gad3_material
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
                    generic009_material,
                    tnnl_gad3_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh319.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh319.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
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
            position: Qt.vector3d(3.42, 13.35, 20.74)
            shape: MeshShape { source: "meshes/_0out_dirt2_mesh323.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_dirt2_mesh323.mesh"
                castsShadows: false
                materials: [
                    _0out_dirt2_material
                ]
            }
        }
        Body {
            id: _92
            objectName: "_92"
            userData: world
            shape: MeshShape { source: "meshes/generic46_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic46_mesh.mesh"
                castsShadows: false
                materials: [
                    generic46_material
                ]
            }
        }
        Body {
            id: _93
            objectName: "_93"
            userData: world
            shape: MeshShape { source: "meshes/generic46_mesh327.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic46_mesh327.mesh"
                castsShadows: false
                materials: [
                    generic46_material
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
                    model94_generic46_material,
                    model94__ladder1b_material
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
            shape: MeshShape { source: "meshes/_96_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_96_mesh.mesh"
                castsShadows: false
                materials: [
                    model96_generic46_material,
                    model96__ladder1b_material
                ]
            }
        }
        Body {
            id: _97
            objectName: "_97"
            userData: world
            shape: MeshShape { source: "meshes/generic46_mesh337.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic46_mesh337.mesh"
                castsShadows: false
                materials: [
                    generic46_material
                ]
            }
        }
        Body {
            id: _98
            objectName: "_98"
            userData: world
            shape: MeshShape { source: "meshes/generic46_mesh339.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic46_mesh339.mesh"
                castsShadows: false
                materials: [
                    generic46_material
                ]
            }
        }
        Body {
            id: _99
            objectName: "_99"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh341.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh341.mesh"
                castsShadows: false
                materials: [
                    model99_fill1_material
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
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material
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
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material
                ]
            }
        }
        Body {
            id: _102
            objectName: "_102"
            userData: world
            shape: MeshShape { source: "meshes/fill1_mesh347.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill1_mesh347.mesh"
                castsShadows: false
                materials: [
                    model102_fill1_material
                ]
            }
        }
        Body {
            id: _103
            objectName: "_103"
            userData: world
            shape: MeshShape { source: "meshes/fill2_mesh349.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fill2_mesh349.mesh"
                castsShadows: false
                materials: [
                    model103_fill2_material
                ]
            }
        }
        Body {
            id: _104
            objectName: "_104"
            userData: world
            position: Qt.vector3d(8.6, 13.33, 8.18)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-8.6, -13.33, -8.18)
                shape: ConvexHullShape { source: "meshes/bcrate18_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-8.6, -13.33, -8.18)
                source: "meshes/bcrate18_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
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
                    model105_aaatrigger_material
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
            position: Qt.vector3d(0.44, 15.72, 3.96)
            shape: MeshShape { source: "meshes/_107_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_107_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material,
                    out_w8dr1_material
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
            shape: ConvexHullShape { source: "meshes/_109_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_109_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _112
            objectName: "_112"
            userData: world
            position: Qt.vector3d(-3.08, 9, 3.78)
            shape: MeshShape { source: "meshes/_112_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_112_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material,
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _113
            objectName: "_113"
            userData: world
            position: Qt.vector3d(-2.92, 9, 10.92)
            shape: MeshShape { source: "meshes/_113_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_113_mesh.mesh"
                castsShadows: false
                materials: [
                    generic012_material,
                    out_w8dr1_material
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
            position: Qt.vector3d(-2.56, 10.4, 4)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(2.56, -10.4, -4)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(2.56, -10.4, -4)
                source: "meshes/bcrate26_mesh.mesh"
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
            position: Qt.vector3d(3.2, 13.33, 7.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-3.2, -13.33, -7.04)
                shape: ConvexHullShape { source: "meshes/bcrate18_mesh379.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-3.2, -13.33, -7.04)
                source: "meshes/bcrate18_mesh379.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
                ]
            }
        }
        Body {
            id: _117
            objectName: "_117"
            userData: world
            position: Qt.vector3d(7.44, 11.09, 9.84)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-7.44, -11.09, -9.84)
                shape: ConvexHullShape { source: "meshes/bcrate18_mesh381.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-7.44, -11.09, -9.84)
                source: "meshes/bcrate18_mesh381.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
                ]
            }
        }
    }

    // Animations:
}
