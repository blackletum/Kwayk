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
    // Resources
    Texture {
        id: images_out_boxc_png_texture
        objectName: "images/out_boxc.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_boxc.png"
    }
    Texture {
        id: images_silo2_w2b_png_texture
        objectName: "images/silo2_w2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_w2b.png"
    }
    Texture {
        id: images_silo2_gad4_png_texture
        objectName: "images/silo2_gad4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_gad4.png"
    }
    Texture {
        id: images_silo2_cor_png_texture
        objectName: "images/silo2_cor.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_cor.png"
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
        id: images_sign68_png_texture
        objectName: "images/sign68.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign68.png"
    }
    Texture {
        id: images_sign62_png_texture
        objectName: "images/sign62.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign62.png"
    }
    Texture {
        id: images_scroll_conv3_png_texture
        objectName: "images/scroll_conv3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scroll_conv3.png"
    }
    Texture {
        id: images_out_wall2c_png_texture
        objectName: "images/out_wall2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall2c.png"
    }
    Texture {
        id: images_stairsrt_png_texture
        objectName: "images/stairsrt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stairsrt.png"
    }
    Texture {
        id: images_out_boxa_png_texture
        objectName: "images/out_boxa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_boxa.png"
    }
    Texture {
        id: images_lab1_slot6_png_texture
        objectName: "images/lab1_slot6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot6.png"
    }
    Texture {
        id: images_generic80_png_texture
        objectName: "images/generic80.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic80.png"
    }
    Texture {
        id: images_generic102b_png_texture
        objectName: "images/generic102b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic102b.png"
    }
    Texture {
        id: images_generic015v6_png_texture
        objectName: "images/generic015v6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v6.png"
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
        id: images_crete_bord04_png_texture
        objectName: "images/crete_bord04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete_bord04.png"
    }
    Texture {
        id: images_crete3_flr05_png_texture
        objectName: "images/crete3_flr05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr05.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images__gwater5_png_texture
        objectName: "images/!gwater5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!gwater5.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_out_w8dr1_png_texture
        objectName: "images/out_w8dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w8dr1.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images__grate1_png_texture
        objectName: "images/_grate1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate1.png"
    }
    Texture {
        id: images__ladder3b_png_texture
        objectName: "images/_ladder3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder3b.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_c2a3turbine4_png_texture
        objectName: "images/c2a3turbine4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine4.png"
    }
    Texture {
        id: images_c2a4_conv2_png_texture
        objectName: "images/c2a4_conv2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_conv2.png"
    }
    Texture {
        id: images_lab1_brd3c_png_texture
        objectName: "images/lab1_brd3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3c.png"
    }
    Texture {
        id: images__toxicgrn_png_texture
        objectName: "images/!toxicgrn.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!toxicgrn.png"
    }
    Texture {
        id: images_xcrate1d_png_texture
        objectName: "images/xcrate1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate1d.png"
    }
    Texture {
        id: images_xcrate1b_png_texture
        objectName: "images/xcrate1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate1b.png"
    }
    Texture {
        id: images_tnnl_w5d_png_texture
        objectName: "images/tnnl_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5d.png"
    }
    Texture {
        id: images_tnnl_w5a_png_texture
        objectName: "images/tnnl_w5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5a.png"
    }
    Texture {
        id: images_tnnl_w5_png_texture
        objectName: "images/tnnl_w5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5.png"
    }
    Texture {
        id: images_tnnl_w1b_png_texture
        objectName: "images/tnnl_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w1b.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images_tnnl_brd1b_png_texture
        objectName: "images/tnnl_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1b.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images__0silo2_c1_png_texture
        objectName: "images/-0silo2_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_c1.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_c2a4_conv1_png_texture
        objectName: "images/c2a4_conv1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_conv1.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_c2a4_vat1_png_texture
        objectName: "images/c2a4_vat1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_vat1.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_c2a4_vat4_png_texture
        objectName: "images/c2a4_vat4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_vat4.png"
    }
    Texture {
        id: images__0silo2_pan2_png_texture
        objectName: "images/-0silo2_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_pan2.png"
    }
    Texture {
        id: images_c2a4_vat5_png_texture
        objectName: "images/c2a4_vat5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_vat5.png"
    }
    Texture {
        id: images__0_fifts_lght3_png_texture
        objectName: "images/+0~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght3.png"
    }
    Texture {
        id: images__0silo2_p3_png_texture
        objectName: "images/-0silo2_p3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p3.png"
    }
    Texture {
        id: images_c3a1_w3b_png_texture
        objectName: "images/c3a1_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w3b.png"
    }
    Texture {
        id: images__0silo2_p2_png_texture
        objectName: "images/-0silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2.png"
    }
    Texture {
        id: images_c1a3floor02_png_texture
        objectName: "images/c1a3floor02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3floor02.png"
    }
    Texture {
        id: images__0silo2_p2b_png_texture
        objectName: "images/-0silo2_p2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2b.png"
    }
    Texture {
        id: images_crete2_flr03c_png_texture
        objectName: "images/crete2_flr03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03c.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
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
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__a_fifts_lght3_png_texture
        objectName: "images/+a~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght3.png"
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
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model7_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model7_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model7_generic80_material
        objectName: "generic80"
        frameMaps: [{ colorMap: images_generic80_png_texture }]
    }
    BrushMaterial {
        id: model7_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model8_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model8_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model8_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model9_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model9_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model9_generic80_material
        objectName: "generic80"
        frameMaps: [{ colorMap: images_generic80_png_texture }]
    }
    BrushMaterial {
        id: model9_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model10_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model10_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model10_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model11_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model11_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model11_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model12_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model12_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model12_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model13_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model13_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model13_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model14_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model14_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model14_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model15_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model15_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model15_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model16_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model16_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model16_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model17_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model17_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model17_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model18_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model18_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model18_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model19_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model19_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model19_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model20_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model20_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model20_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model21_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model21_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model21_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model22_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model22_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model22_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model23_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model23_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model23_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model24_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model24_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model24_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model25_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model25_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model25_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model26_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model26_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model26_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model27_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model27_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model27_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model28_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model28_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model28_scroll_conv3_material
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
        id: model37_scroll_conv3_material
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
        id: model44_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model47_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model47_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model47_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model47_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model48_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model48_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model48_generic015h_material
        objectName: "generic015h"
        frameMaps: [{ colorMap: images_generic015h_png_texture }]
    }
    BrushMaterial {
        id: model48_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model49_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model49_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model49_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model49_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model50_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model50_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model50_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model50_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model51_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model51_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model51_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model51_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model52_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model52_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model52_generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: model52_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model53__grate1_material
        objectName: "_grate1"
        frameMaps: [{ colorMap: images__grate1_png_texture }]
    }
    BrushMaterial {
        id: model55_c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: model55_c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: model55_scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: model56__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model57__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model58__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model59__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model59__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model62__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model72__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model73__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model74__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model75__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model90__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model90__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine4_material
        objectName: "c2a3turbine4"
        frameMaps: [{ colorMap: images_c2a3turbine4_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: out_w8dr1_material
        objectName: "out_w8dr1"
        frameMaps: [{ colorMap: images_out_w8dr1_png_texture }]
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
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    WaterMaterial {
        id: _toxicgrn_material
        objectName: "!toxicgrn"
        colorMap: images__toxicgrn_png_texture
        waterColor: "#7ba56b"
    }
    BrushMaterial {
        id: _ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght3_material
        objectName: "+0~fifts_lght3"
        frameMaps: [{ colorMap: images__0_fifts_lght3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght3_png_texture }]
    }
    BrushMaterial {
        id: _grate1_material
        objectName: "_grate1"
        frameMaps: [{ colorMap: images__grate1_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: sign62_material
        objectName: "sign62"
        frameMaps: [{ colorMap: images_sign62_png_texture }]
    }
    BrushMaterial {
        id: sign68_material
        objectName: "sign68"
        frameMaps: [{ colorMap: images_sign68_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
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
        id: c1a3floor02_material
        objectName: "c1a3floor02"
        frameMaps: [{ colorMap: images_c1a3floor02_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1b_material
        objectName: "silo2_brd1b"
        frameMaps: [{ colorMap: images_silo2_brd1b_png_texture }]
    }
    BrushMaterial {
        id: scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: silo2_cor_material
        objectName: "silo2_cor"
        frameMaps: [{ colorMap: images_silo2_cor_png_texture }]
    }
    BrushMaterial {
        id: silo2_gad4_material
        objectName: "silo2_gad4"
        frameMaps: [{ colorMap: images_silo2_gad4_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: silo2_w2b_material
        objectName: "silo2_w2b"
        frameMaps: [{ colorMap: images_silo2_w2b_png_texture }]
    }
    BrushMaterial {
        id: stairsrt_material
        objectName: "stairsrt"
        frameMaps: [{ colorMap: images_stairsrt_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_pan2_material
        objectName: "-0silo2_pan2"
        frameMaps: [{ colorMap: images__0silo2_pan2_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: c2a4_vat5_material
        objectName: "c2a4_vat5"
        frameMaps: [{ colorMap: images_c2a4_vat5_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr05_material
        objectName: "crete3_flr05"
        frameMaps: [{ colorMap: images_crete3_flr05_png_texture }]
    }
    BrushMaterial {
        id: crete_bord04_material
        objectName: "crete_bord04"
        frameMaps: [{ colorMap: images_crete_bord04_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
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
        id: c3a1_w3b_material
        objectName: "c3a1_w3b"
        frameMaps: [{ colorMap: images_c3a1_w3b_png_texture }]
    }
    BrushMaterial {
        id: generic015v6_material
        objectName: "generic015v6"
        frameMaps: [{ colorMap: images_generic015v6_png_texture }]
    }
    BrushMaterial {
        id: generic102b_material
        objectName: "generic102b"
        frameMaps: [{ colorMap: images_generic102b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1b_material
        objectName: "tnnl_brd1b"
        frameMaps: [{ colorMap: images_tnnl_brd1b_png_texture }]
    }
    BrushMaterial {
        id: generic80_material
        objectName: "generic80"
        frameMaps: [{ colorMap: images_generic80_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot6_material
        objectName: "lab1_slot6"
        frameMaps: [{ colorMap: images_lab1_slot6_png_texture }]
    }
    BrushMaterial {
        id: c2a4_vat4_material
        objectName: "c2a4_vat4"
        frameMaps: [{ colorMap: images_c2a4_vat4_png_texture }]
    }
    BrushMaterial {
        id: out_boxa_material
        objectName: "out_boxa"
        frameMaps: [{ colorMap: images_out_boxa_png_texture }]
    }
    BrushMaterial {
        id: out_boxc_material
        objectName: "out_boxc"
        frameMaps: [{ colorMap: images_out_boxc_png_texture }]
    }
    BrushMaterial {
        id: c2a4_vat1_material
        objectName: "c2a4_vat1"
        frameMaps: [{ colorMap: images_c2a4_vat1_png_texture }]
    }
    BrushMaterial {
        id: out_wall2c_material
        objectName: "out_wall2c"
        frameMaps: [{ colorMap: images_out_wall2c_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3c_material
        objectName: "lab1_brd3c"
        frameMaps: [{ colorMap: images_lab1_brd3c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5d_material
        objectName: "tnnl_w5d"
        frameMaps: [{ colorMap: images_tnnl_w5d_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p3_material
        objectName: "-0silo2_p3"
        frameMaps: [{ colorMap: images__0silo2_p3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2b_material
        objectName: "-0silo2_p2b"
        frameMaps: [{ colorMap: images__0silo2_p2b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w1b_material
        objectName: "tnnl_w1b"
        frameMaps: [{ colorMap: images_tnnl_w1b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5_material
        objectName: "tnnl_w5"
        frameMaps: [{ colorMap: images_tnnl_w5_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2_material
        objectName: "-0silo2_p2"
        frameMaps: [{ colorMap: images__0silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5a_material
        objectName: "tnnl_w5a"
        frameMaps: [{ colorMap: images_tnnl_w5a_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_c1_material
        objectName: "-0silo2_c1"
        frameMaps: [{ colorMap: images__0silo2_c1_png_texture }]
    }
    BrushMaterial {
        id: xcrate1b_material
        objectName: "xcrate1b"
        frameMaps: [{ colorMap: images_xcrate1b_png_texture }]
    }
    BrushMaterial {
        id: xcrate1d_material
        objectName: "xcrate1d"
        frameMaps: [{ colorMap: images_xcrate1d_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    WaterMaterial {
        id: _gwater5_material
        objectName: "!gwater5"
        colorMap: images__gwater5_png_texture
        waterColor: "#070d06"
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a4c
        objectName: "c2a4c"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a4c_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a4c2
                castsShadows: false
                objectName: "c2a4c"
                source: "meshes/c2a4c_mesh.mesh"
                materials: [
                    _toxicgrn_material,
                    _0_fifties_lgt2_material,
                    _0_fifts_lght01_material,
                    _0_fifts_lght3_material,
                    _0_generic86_material,
                    _0_generic86r_material,
                    _0_light4a_material,
                    _0silo2_c1_material,
                    _0silo2_p2_material,
                    _0silo2_p2b_material,
                    _0silo2_p3_material,
                    _0silo2_pan2_material,
                    babtech_ceil01_material,
                    black_material,
                    c1a3floor02_material,
                    c2a3turbine2_material,
                    c2a4_conv1_material,
                    c2a4_vat1_material,
                    c2a4_vat4_material,
                    c2a4_vat5_material,
                    c3a1_w3b_material,
                    crete2_flr03c_material,
                    crete3_flr04_material,
                    crete3_flr05_material,
                    crete_bord04_material,
                    generic009_material,
                    generic015h_material,
                    generic015v6_material,
                    generic102b_material,
                    generic80_material,
                    lab1_slot6_material,
                    out_boxa_material,
                    out_boxc_material,
                    out_wall2c_material,
                    scroll_conv3_material,
                    sign62_material,
                    sign68_material,
                    sign81_material,
                    silo2_brd1a_material,
                    silo2_brd1b_material,
                    silo2_c1c_material,
                    silo2_cor_material,
                    silo2_gad4_material,
                    silo2_w2b_material,
                    stairsrt_material,
                    stripes2_material,
                    tnnl_brd1b_material,
                    tnnl_flr1a_material,
                    tnnl_swrc1_material,
                    tnnl_w1b_material,
                    tnnl_w5_material,
                    tnnl_w5a_material,
                    tnnl_w5d_material,
                    xcrate1b_material,
                    xcrate1d_material,
                    _gwater5_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: ConvexHullShape { source: "meshes/_0silo2_p2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_0silo2_p2_mesh.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2_material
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
                    crete3_flr04_material,
                    lab1_brd3c_material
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
                    crete3_flr04_material,
                    lab1_brd3c_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3c_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_brd3c_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3c_mesh127.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3c_mesh127.mesh"
                castsShadows: false
                materials: [
                    lab1_brd3c_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3c_mesh129.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3c_mesh129.mesh"
                castsShadows: false
                materials: [
                    lab1_brd3c_material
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
                    model7_c2a4_conv1_material,
                    model7_c2a4_conv2_material,
                    model7_generic80_material,
                    model7_scroll_conv3_material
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
                    model8_c2a4_conv1_material,
                    model8_c2a4_conv2_material,
                    model8_scroll_conv3_material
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
                    model9_c2a4_conv1_material,
                    model9_c2a4_conv2_material,
                    model9_generic80_material,
                    model9_scroll_conv3_material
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
                    model10_c2a4_conv1_material,
                    model10_c2a4_conv2_material,
                    model10_scroll_conv3_material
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
                    model11_c2a4_conv1_material,
                    model11_c2a4_conv2_material,
                    model11_scroll_conv3_material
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
                    model12_c2a4_conv1_material,
                    model12_c2a4_conv2_material,
                    model12_scroll_conv3_material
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
                    model13_c2a4_conv1_material,
                    model13_c2a4_conv2_material,
                    model13_scroll_conv3_material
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
                    model14_c2a4_conv1_material,
                    model14_c2a4_conv2_material,
                    model14_scroll_conv3_material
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
                    model15_c2a4_conv1_material,
                    model15_c2a4_conv2_material,
                    model15_scroll_conv3_material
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
                    model16_c2a4_conv1_material,
                    model16_c2a4_conv2_material,
                    model16_scroll_conv3_material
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
                    model17_c2a4_conv1_material,
                    model17_c2a4_conv2_material,
                    model17_scroll_conv3_material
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
                    model18_c2a4_conv1_material,
                    model18_c2a4_conv2_material,
                    model18_scroll_conv3_material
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
                    model19_c2a4_conv1_material,
                    model19_c2a4_conv2_material,
                    model19_scroll_conv3_material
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
                    model20_c2a4_conv1_material,
                    model20_c2a4_conv2_material,
                    model20_scroll_conv3_material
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
                    model21_c2a4_conv1_material,
                    model21_c2a4_conv2_material,
                    model21_scroll_conv3_material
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
                    model22_c2a4_conv1_material,
                    model22_c2a4_conv2_material,
                    model22_scroll_conv3_material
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
                    model23_c2a4_conv1_material,
                    model23_c2a4_conv2_material,
                    model23_scroll_conv3_material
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
                    model24_c2a4_conv1_material,
                    model24_c2a4_conv2_material,
                    model24_scroll_conv3_material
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
                    model25_c2a4_conv1_material,
                    model25_c2a4_conv2_material,
                    model25_scroll_conv3_material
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
                    model26_c2a4_conv1_material,
                    model26_c2a4_conv2_material,
                    model26_scroll_conv3_material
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
                    model27_c2a4_conv1_material,
                    model27_c2a4_conv2_material,
                    model27_scroll_conv3_material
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
                    model28_c2a4_conv1_material,
                    model28_c2a4_conv2_material,
                    model28_scroll_conv3_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            position: Qt.vector3d(8.56, -11.44, -12.8)
            shape: MeshShape { source: "meshes/_29_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material,
                    c2a3turbine4_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            position: Qt.vector3d(11.28, -11.44, -10.24)
            shape: MeshShape { source: "meshes/_30_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material,
                    c2a3turbine4_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            position: Qt.vector3d(11.28, -11.44, -16)
            shape: MeshShape { source: "meshes/_31_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material,
                    c2a3turbine4_material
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
                    c2a3turbine2_material,
                    crete3_flr04_material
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
                    c2a3turbine2_material,
                    crete3_flr04_material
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
            shape: ConvexHullShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    _ladder1_material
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
                    model44_scroll_conv3_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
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
                    crete3_flr04_material,
                    lab1_brd3c_material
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
                    model47_c2a4_conv1_material,
                    model47_c2a4_conv2_material,
                    model47_generic009_material,
                    model47_scroll_conv3_material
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
                    model48_c2a4_conv1_material,
                    model48_generic009_material,
                    model48_generic015h_material,
                    model48_scroll_conv3_material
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
                    model49_c2a4_conv1_material,
                    model49_c2a4_conv2_material,
                    model49_generic009_material,
                    model49_scroll_conv3_material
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
                    model50_c2a4_conv1_material,
                    model50_c2a4_conv2_material,
                    model50_generic009_material,
                    model50_scroll_conv3_material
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
                    model51_c2a4_conv1_material,
                    model51_c2a4_conv2_material,
                    model51_generic009_material,
                    model51_scroll_conv3_material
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
                    model52_c2a4_conv1_material,
                    model52_c2a4_conv2_material,
                    model52_generic009_material,
                    model52_scroll_conv3_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: MeshShape { source: "meshes/_grate1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate1_mesh.mesh"
                castsShadows: false
                materials: [
                    model53__grate1_material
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
            shape: MeshShape { source: "meshes/_55_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    model55_c2a4_conv1_material,
                    model55_c2a4_conv2_material,
                    model55_scroll_conv3_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model56__grate4a_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh245.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh245.mesh"
                castsShadows: false
                materials: [
                    model57__grate4a_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh247.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh247.mesh"
                castsShadows: false
                materials: [
                    model58__grate4a_material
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
                    model59__ladder1_material,
                    model59__ladder3b_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            position: Qt.vector3d(7.56, -14.72, -15.04)
            shape: MeshShape { source: "meshes/_60_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_60_mesh.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2_material,
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: ConvexHullShape { source: "meshes/out_w8dr1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/out_w8dr1_mesh.mesh"
                castsShadows: false
                materials: [
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/_ladder3b_mesh257.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3b_mesh257.mesh"
                castsShadows: false
                materials: [
                    model62__ladder3b_material
                ]
            }
        }
        Body {
            id: _63
            objectName: "_63"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder3b_mesh259.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder3b_mesh259.mesh"
                castsShadows: false
                materials: [
                    _ladder3b_material
                ]
            }
        }
        Body {
            id: _64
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
            shape: MeshShape { source: "meshes/_ladder3b_mesh277.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3b_mesh277.mesh"
                castsShadows: false
                materials: [
                    model72__ladder3b_material
                ]
            }
        }
        Body {
            id: _73
            objectName: "_73"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh279.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh279.mesh"
                castsShadows: false
                materials: [
                    model73__grate4a_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh281.mesh"
                castsShadows: false
                materials: [
                    model74__grate4a_material
                ]
            }
        }
        Body {
            id: _75
            objectName: "_75"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh283.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh283.mesh"
                castsShadows: false
                materials: [
                    model75__grate4a_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/_76_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_76_mesh.mesh"
                castsShadows: false
                materials: [
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
            shape: ConvexHullShape { source: "meshes/_86_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
            position: Qt.vector3d(-8.52, -9.76, -10.24)
            shape: MeshShape { source: "meshes/out_w8dr1_mesh311.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_w8dr1_mesh311.mesh"
                castsShadows: false
                materials: [
                    out_w8dr1_material
                ]
            }
        }
        Body {
            id: _88
            objectName: "_88"
            userData: world
            shape: ConvexHullShape { source: "meshes/_88_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_88_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _89
            objectName: "_89"
            userData: world
            shape: ConvexHullShape { source: "meshes/_89_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_89_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    model90__ladder1_material,
                    model90__ladder3b_material
                ]
            }
        }
        Body {
            id: _91
            objectName: "_91"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder1_mesh319.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder1_mesh319.mesh"
                castsShadows: false
                materials: [
                    _ladder1_material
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
            shape: ConvexHullShape { source: "meshes/_93_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_93_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _94
            objectName: "_94"
            userData: world
            shape: ConvexHullShape { source: "meshes/_94_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_94_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
    }

    // Animations:
}
