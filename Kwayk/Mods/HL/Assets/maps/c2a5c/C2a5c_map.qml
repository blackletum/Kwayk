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
    // Resources
    Texture {
        id: images_glassblue2_png_texture
        objectName: "images/glassblue2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glassblue2.png"
    }
    Texture {
        id: images_sign47_png_texture
        objectName: "images/sign47.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign47.png"
    }
    Texture {
        id: images__2silo2_p2_png_texture
        objectName: "images/-2silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2silo2_p2.png"
    }
    Texture {
        id: images_out_wall7f_png_texture
        objectName: "images/out_wall7f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall7f.png"
    }
    Texture {
        id: images_out_wall7a_png_texture
        objectName: "images/out_wall7a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall7a.png"
    }
    Texture {
        id: images_c2a4_lasgun_png_texture
        objectName: "images/c2a4_lasgun.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_lasgun.png"
    }
    Texture {
        id: images_out_wall4b_png_texture
        objectName: "images/out_wall4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall4b.png"
    }
    Texture {
        id: images_out_wall4a_png_texture
        objectName: "images/out_wall4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall4a.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_out_wall2c_png_texture
        objectName: "images/out_wall2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall2c.png"
    }
    Texture {
        id: images_out_w8dr1_png_texture
        objectName: "images/out_w8dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w8dr1.png"
    }
    Texture {
        id: images_sign59_png_texture
        objectName: "images/sign59.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign59.png"
    }
    Texture {
        id: images_out_w6b_png_texture
        objectName: "images/out_w6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w6b.png"
    }
    Texture {
        id: images_out_post_png_texture
        objectName: "images/out_post.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_post.png"
    }
    Texture {
        id: images_out_pave2_png_texture
        objectName: "images/out_pave2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pave2.png"
    }
    Texture {
        id: images_c4a2_shell1_png_texture
        objectName: "images/c4a2_shell1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a2_shell1.png"
    }
    Texture {
        id: images_out_pave1_png_texture
        objectName: "images/out_pave1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pave1.png"
    }
    Texture {
        id: images_out_grnd2_png_texture
        objectName: "images/out_grnd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_grnd2.png"
    }
    Texture {
        id: images_c4a2_shell1b_png_texture
        objectName: "images/c4a2_shell1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a2_shell1b.png"
    }
    Texture {
        id: images_out_galv1_png_texture
        objectName: "images/out_galv1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_galv1.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_lab1_gdpnl5_png_texture
        objectName: "images/lab1_gdpnl5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gdpnl5.png"
    }
    Texture {
        id: images_barreltop_png_texture
        objectName: "images/barreltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barreltop.png"
    }
    Texture {
        id: images__razor2_png_texture
        objectName: "images/_razor2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_razor2.png"
    }
    Texture {
        id: images__tension4_png_texture
        objectName: "images/_tension4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension4.png"
    }
    Texture {
        id: images_out_roof1_png_texture
        objectName: "images/out_roof1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof1.png"
    }
    Texture {
        id: images_out_wall3b_png_texture
        objectName: "images/out_wall3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3b.png"
    }
    Texture {
        id: images_out_wall3c_png_texture
        objectName: "images/out_wall3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3c.png"
    }
    Texture {
        id: images_bcrate08_png_texture
        objectName: "images/bcrate08.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate08.png"
    }
    Texture {
        id: images_bcrate04_png_texture
        objectName: "images/bcrate04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate04.png"
    }
    Texture {
        id: images_out_wall3a_png_texture
        objectName: "images/out_wall3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3a.png"
    }
    Texture {
        id: images_barrel3_png_texture
        objectName: "images/barrel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel3.png"
    }
    Texture {
        id: images__grate2_png_texture
        objectName: "images/_grate2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images_drkmtlt_bord12_png_texture
        objectName: "images/drkmtlt_bord12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord12.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images__chainlink_png_texture
        objectName: "images/_chainlink.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_chainlink.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_trk_bed_png_texture
        objectName: "images/trk_bed.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_bed.png"
    }
    Texture {
        id: images__out_net1b_png_texture
        objectName: "images/_out_net1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_out_net1b.png"
    }
    Texture {
        id: images_tnnl_w5_png_texture
        objectName: "images/tnnl_w5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images__0crete2_flr5_png_texture
        objectName: "images/-0crete2_flr5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0crete2_flr5.png"
    }
    Texture {
        id: images_out_tnt2_png_texture
        objectName: "images/out_tnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_tnt2.png"
    }
    Texture {
        id: images_c3a1_w5d_png_texture
        objectName: "images/c3a1_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5d.png"
    }
    Texture {
        id: images_c3a1_w5a_png_texture
        objectName: "images/c3a1_w5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5a.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
    }
    Texture {
        id: images_c1a3_sign2_png_texture
        objectName: "images/c1a3_sign2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3_sign2.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images_c2a5_sign2_png_texture
        objectName: "images/c2a5_sign2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5_sign2.png"
    }
    Texture {
        id: images_duct_vnt2_png_texture
        objectName: "images/duct_vnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt2.png"
    }
    Texture {
        id: images_c2a5_dest1_png_texture
        objectName: "images/c2a5_dest1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5_dest1.png"
    }
    Texture {
        id: images_duct_wall03_png_texture
        objectName: "images/duct_wall03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall03.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images_basetrim02_png_texture
        objectName: "images/basetrim02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/basetrim02.png"
    }
    Texture {
        id: images_c1a4tnnl1_png_texture
        objectName: "images/c1a4tnnl1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4tnnl1.png"
    }
    Texture {
        id: images_fifties_dsk2_png_texture
        objectName: "images/fifties_dsk2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk2.png"
    }
    Texture {
        id: images_generic028c_png_texture
        objectName: "images/generic028c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028c.png"
    }
    Texture {
        id: images_generic68_png_texture
        objectName: "images/generic68.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic68.png"
    }
    Texture {
        id: images_generic_111c_png_texture
        objectName: "images/generic_111c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_111c.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_generic95_png_texture
        objectName: "images/generic95.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic95.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1__chainlink_material
        objectName: "_chainlink"
        frameMaps: [{ colorMap: images__chainlink_png_texture }]
    }
    BrushMaterial {
        id: model2__chainlink_material
        objectName: "_chainlink"
        frameMaps: [{ colorMap: images__chainlink_png_texture }]
    }
    BrushMaterial {
        id: model5__grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: model13_out_w8dr1_material
        objectName: "out_w8dr1"
        frameMaps: [{ colorMap: images_out_w8dr1_png_texture }]
    }
    BrushMaterial {
        id: model15__razor2_material
        objectName: "_razor2"
        frameMaps: [{ colorMap: images__razor2_png_texture }]
    }
    BrushMaterial {
        id: model16__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model17__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model26__razor2_material
        objectName: "_razor2"
        frameMaps: [{ colorMap: images__razor2_png_texture }]
    }
    BrushMaterial {
        id: model28_c2a5_dest1_material
        objectName: "c2a5_dest1"
        frameMaps: [{ colorMap: images_c2a5_dest1_png_texture }]
    }
    BrushMaterial {
        id: model28_out_pave2_material
        objectName: "out_pave2"
        frameMaps: [{ colorMap: images_out_pave2_png_texture }]
    }
    BrushMaterial {
        id: model28_out_wall7f_material
        objectName: "out_wall7f"
        frameMaps: [{ colorMap: images_out_wall7f_png_texture }]
    }
    BrushMaterial {
        id: model30_c2a5_dest1_material
        objectName: "c2a5_dest1"
        frameMaps: [{ colorMap: images_c2a5_dest1_png_texture }]
    }
    BrushMaterial {
        id: model34_c2a5_dest1_material
        objectName: "c2a5_dest1"
        frameMaps: [{ colorMap: images_c2a5_dest1_png_texture }]
    }
    BrushMaterial {
        id: model37__out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: model38__0crete2_flr5_material
        objectName: "-0crete2_flr5"
        frameMaps: [{ colorMap: images__0crete2_flr5_png_texture }]
    }
    BrushMaterial {
        id: model38__2silo2_p2_material
        objectName: "-2silo2_p2"
        frameMaps: [{ colorMap: images__2silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: model38_c2a4_lasgun_material
        objectName: "c2a4_lasgun"
        frameMaps: [{ colorMap: images_c2a4_lasgun_png_texture }]
    }
    BrushMaterial {
        id: model38_crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: model38_glassblue2_material
        objectName: "glassblue2"
        frameMaps: [{ colorMap: images_glassblue2_png_texture }]
    }
    BrushMaterial {
        id: model39_c4a2_shell1_material
        objectName: "c4a2_shell1"
        frameMaps: [{ colorMap: images_c4a2_shell1_png_texture }]
    }
    BrushMaterial {
        id: model39_c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: model42__razor2_material
        objectName: "_razor2"
        frameMaps: [{ colorMap: images__razor2_png_texture }]
    }
    BrushMaterial {
        id: model43__razor2_material
        objectName: "_razor2"
        frameMaps: [{ colorMap: images__razor2_png_texture }]
    }
    BrushMaterial {
        id: model44__razor2_material
        objectName: "_razor2"
        frameMaps: [{ colorMap: images__razor2_png_texture }]
    }
    BrushMaterial {
        id: model46_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model48_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model50_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model52_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model54_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model56_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model60__out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: model62__razor2_material
        objectName: "_razor2"
        frameMaps: [{ colorMap: images__razor2_png_texture }]
    }
    BrushMaterial {
        id: model63_crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: model63__razor2_material
        objectName: "_razor2"
        frameMaps: [{ colorMap: images__razor2_png_texture }]
    }
    BrushMaterial {
        id: model68_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model70_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model72_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: barrel3_material
        objectName: "barrel3"
        frameMaps: [{ colorMap: images_barrel3_png_texture }]
    }
    BrushMaterial {
        id: c2a5_sign2_material
        objectName: "c2a5_sign2"
        frameMaps: [{ colorMap: images_c2a5_sign2_png_texture }]
    }
    BrushMaterial {
        id: barreltop_material
        objectName: "barreltop"
        frameMaps: [{ colorMap: images_barreltop_png_texture }]
    }
    BrushMaterial {
        id: c1a3_sign2_material
        objectName: "c1a3_sign2"
        frameMaps: [{ colorMap: images_c1a3_sign2_png_texture }]
    }
    BrushMaterial {
        id: out_wall3c_material
        objectName: "out_wall3c"
        frameMaps: [{ colorMap: images_out_wall3c_png_texture }]
    }
    BrushMaterial {
        id: out_wall3b_material
        objectName: "out_wall3b"
        frameMaps: [{ colorMap: images_out_wall3b_png_texture }]
    }
    BrushMaterial {
        id: out_roof1_material
        objectName: "out_roof1"
        frameMaps: [{ colorMap: images_out_roof1_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: _tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: c2a4_lasgun_material
        objectName: "c2a4_lasgun"
        frameMaps: [{ colorMap: images_c2a4_lasgun_png_texture }]
    }
    BrushMaterial {
        id: generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: c4a2_shell1b_material
        objectName: "c4a2_shell1b"
        frameMaps: [{ colorMap: images_c4a2_shell1b_png_texture }]
    }
    BrushMaterial {
        id: c4a2_shell1_material
        objectName: "c4a2_shell1"
        frameMaps: [{ colorMap: images_c4a2_shell1_png_texture }]
    }
    BrushMaterial {
        id: out_tnt2_material
        objectName: "out_tnt2"
        frameMaps: [{ colorMap: images_out_tnt2_png_texture }]
    }
    BrushMaterial {
        id: glassblue2_material
        objectName: "glassblue2"
        frameMaps: [{ colorMap: images_glassblue2_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: _2silo2_p2_material
        objectName: "-2silo2_p2"
        frameMaps: [{ colorMap: images__2silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: _0crete2_flr5_material
        objectName: "-0crete2_flr5"
        frameMaps: [{ colorMap: images__0crete2_flr5_png_texture }]
    }
    BrushMaterial {
        id: _out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: out_pave1_material
        objectName: "out_pave1"
        frameMaps: [{ colorMap: images_out_pave1_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk2_material
        objectName: "fifties_dsk2"
        frameMaps: [{ colorMap: images_fifties_dsk2_png_texture }]
    }
    BrushMaterial {
        id: generic68_material
        objectName: "generic68"
        frameMaps: [{ colorMap: images_generic68_png_texture }]
    }
    BrushMaterial {
        id: generic95_material
        objectName: "generic95"
        frameMaps: [{ colorMap: images_generic95_png_texture }]
    }
    BrushMaterial {
        id: generic_111c_material
        objectName: "generic_111c"
        frameMaps: [{ colorMap: images_generic_111c_png_texture }]
    }
    BrushMaterial {
        id: lab1_gdpnl5_material
        objectName: "lab1_gdpnl5"
        frameMaps: [{ colorMap: images_lab1_gdpnl5_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: out_galv1_material
        objectName: "out_galv1"
        frameMaps: [{ colorMap: images_out_galv1_png_texture }]
    }
    BrushMaterial {
        id: out_grnd2_material
        objectName: "out_grnd2"
        frameMaps: [{ colorMap: images_out_grnd2_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: out_pave2_material
        objectName: "out_pave2"
        frameMaps: [{ colorMap: images_out_pave2_png_texture }]
    }
    BrushMaterial {
        id: out_post_material
        objectName: "out_post"
        frameMaps: [{ colorMap: images_out_post_png_texture }]
    }
    BrushMaterial {
        id: out_w6b_material
        objectName: "out_w6b"
        frameMaps: [{ colorMap: images_out_w6b_png_texture }]
    }
    BrushMaterial {
        id: out_w8dr1_material
        objectName: "out_w8dr1"
        frameMaps: [{ colorMap: images_out_w8dr1_png_texture }]
    }
    BrushMaterial {
        id: out_wall2c_material
        objectName: "out_wall2c"
        frameMaps: [{ colorMap: images_out_wall2c_png_texture }]
    }
    BrushMaterial {
        id: out_wall4a_material
        objectName: "out_wall4a"
        frameMaps: [{ colorMap: images_out_wall4a_png_texture }]
    }
    BrushMaterial {
        id: out_wall4b_material
        objectName: "out_wall4b"
        frameMaps: [{ colorMap: images_out_wall4b_png_texture }]
    }
    BrushMaterial {
        id: out_wall7a_material
        objectName: "out_wall7a"
        frameMaps: [{ colorMap: images_out_wall7a_png_texture }]
    }
    BrushMaterial {
        id: duct_wall03_material
        objectName: "duct_wall03"
        frameMaps: [{ colorMap: images_duct_wall03_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt2_material
        objectName: "duct_vnt2"
        frameMaps: [{ colorMap: images_duct_vnt2_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5d_material
        objectName: "c3a1_w5d"
        frameMaps: [{ colorMap: images_c3a1_w5d_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5a_material
        objectName: "c3a1_w5a"
        frameMaps: [{ colorMap: images_c3a1_w5a_png_texture }]
    }
    BrushMaterial {
        id: c2a5_dest1_material
        objectName: "c2a5_dest1"
        frameMaps: [{ colorMap: images_c2a5_dest1_png_texture }]
    }
    BrushMaterial {
        id: c1a4tnnl1_material
        objectName: "c1a4tnnl1"
        frameMaps: [{ colorMap: images_c1a4tnnl1_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: basetrim02_material
        objectName: "basetrim02"
        frameMaps: [{ colorMap: images_basetrim02_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: _razor2_material
        objectName: "_razor2"
        frameMaps: [{ colorMap: images__razor2_png_texture }]
    }
    BrushMaterial {
        id: bcrate08_material
        objectName: "bcrate08"
        frameMaps: [{ colorMap: images_bcrate08_png_texture }]
    }
    BrushMaterial {
        id: bcrate04_material
        objectName: "bcrate04"
        frameMaps: [{ colorMap: images_bcrate04_png_texture }]
    }
    BrushMaterial {
        id: out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: _grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord12_material
        objectName: "drkmtlt_bord12"
        frameMaps: [{ colorMap: images_drkmtlt_bord12_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: _chainlink_material
        objectName: "_chainlink"
        frameMaps: [{ colorMap: images__chainlink_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: trk_bed_material
        objectName: "trk_bed"
        frameMaps: [{ colorMap: images_trk_bed_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5_material
        objectName: "tnnl_w5"
        frameMaps: [{ colorMap: images_tnnl_w5_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: sign59_material
        objectName: "sign59"
        frameMaps: [{ colorMap: images_sign59_png_texture }]
    }
    BrushMaterial {
        id: sign47_material
        objectName: "sign47"
        frameMaps: [{ colorMap: images_sign47_png_texture }]
    }
    BrushMaterial {
        id: out_wall7f_material
        objectName: "out_wall7f"
        frameMaps: [{ colorMap: images_out_wall7f_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a5c_root
        objectName: "c2a5c_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a5c_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a5c
                castsShadows: false
                objectName: "c2a5c"
                source: "meshes/c2a5c_mesh.mesh"
                materials: [
                    _0lab1_w6_material,
                    _0_light4a_material,
                    _0_light5a_material,
                    _0_light6a_material,
                    babtech_ceil01_material,
                    basetrim02_material,
                    black_material,
                    c1a4tnnl1_material,
                    c2a5_dest1_material,
                    c3a1_w5a_material,
                    c3a1_w5d_material,
                    crate09b_material,
                    crete3_wall02_material,
                    crete4_flr01_material,
                    duct_vnt2_material,
                    duct_wall03_material,
                    fifties_cmp3b_material,
                    fifties_dsk2_material,
                    generic68_material,
                    generic95_material,
                    generic_111c_material,
                    lab1_gdpnl5_material,
                    lab1_trim3_material,
                    out_galv1_material,
                    out_grnd2_material,
                    out_pave1_material,
                    out_pave2_material,
                    out_post_material,
                    out_w6b_material,
                    out_w8dr1_material,
                    out_wall2c_material,
                    out_wall4a_material,
                    out_wall4b_material,
                    out_wall7a_material,
                    out_wall7f_material,
                    sign47_material,
                    sign59_material,
                    tnnl_flr1a_material,
                    tnnl_w5_material,
                    trk_bed_material,
                    sky_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_chainlink_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_chainlink_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__chainlink_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_chainlink_mesh91.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_chainlink_mesh91.mesh"
                castsShadows: false
                materials: [
                    model2__chainlink_material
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
                    fifties_cmp3b_material,
                    out_w8dr1_material,
                    out_wall7a_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(0, -0.9, -6.28)
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr4c_material,
                    drkmtlt_bord12_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/_grate2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2_mesh.mesh"
                castsShadows: false
                materials: [
                    model5__grate2_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: ConvexHullShape { source: "meshes/out_wall3a_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/out_wall3a_mesh.mesh"
                castsShadows: false
                materials: [
                    out_wall3a_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(7.51, -3.12, 1.34)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-7.51, 3.12, -1.34)
                shape: ConvexHullShape { source: "meshes/_7_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-7.51, 3.12, -1.34)
                source: "meshes/_7_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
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
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            position: Qt.vector3d(6.72, -3.04, 0.25)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.72, 3.04, -0.25)
                shape: ConvexHullShape { source: "meshes/_9_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.72, 3.04, -0.25)
                source: "meshes/_9_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            position: Qt.vector3d(6.08, -2.8, 0.25)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.08, 2.8, -0.25)
                shape: ConvexHullShape { source: "meshes/_10_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.08, 2.8, -0.25)
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            position: Qt.vector3d(6.08, -3.04, 0.81)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.08, 3.04, -0.81)
                shape: ConvexHullShape { source: "meshes/_11_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.08, 3.04, -0.81)
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            position: Qt.vector3d(5.88, -3.08, 1.58)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.88, 3.08, -1.58)
                shape: ConvexHullShape { source: "meshes/_12_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.88, 3.08, -1.58)
                source: "meshes/_12_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate04_material,
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/out_w8dr1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_w8dr1_mesh.mesh"
                castsShadows: false
                materials: [
                    model13_out_w8dr1_material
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
                    fifties_cmp3b_material,
                    out_w8dr1_material,
                    out_wall7a_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_razor2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_razor2_mesh.mesh"
                castsShadows: false
                materials: [
                    model15__razor2_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh.mesh"
                castsShadows: false
                materials: [
                    model16__tension4_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh137.mesh"
                castsShadows: false
                materials: [
                    model17__tension4_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/lab1_gdpnl5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_gdpnl5_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_gdpnl5_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/lab1_gdpnl5_mesh141.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_gdpnl5_mesh141.mesh"
                castsShadows: false
                materials: [
                    lab1_gdpnl5_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: ConvexHullShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    out_roof1_material,
                    out_wall3a_material,
                    out_wall3b_material,
                    out_wall3c_material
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
                    out_roof1_material,
                    out_wall3a_material,
                    out_wall3b_material,
                    out_wall3c_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(6.8, -3.2, -0.72)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.8, 3.2, 0.72)
                shape: ConvexHullShape { source: "meshes/_23_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.8, 3.2, 0.72)
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            position: Qt.vector3d(6.32, -3.2, -1.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.32, 3.2, 1.04)
                shape: ConvexHullShape { source: "meshes/_24_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.32, 3.2, 1.04)
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(6.8, -3.2, -1.2)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-6.8, 3.2, 1.2)
                shape: ConvexHullShape { source: "meshes/_25_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-6.8, 3.2, 1.2)
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/_razor2_mesh167.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_razor2_mesh167.mesh"
                castsShadows: false
                materials: [
                    model26__razor2_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: ConvexHullShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    model28_c2a5_dest1_material,
                    model28_out_pave2_material,
                    model28_out_wall7f_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: ConvexHullShape { source: "meshes/_29_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/c2a5_dest1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a5_dest1_mesh.mesh"
                castsShadows: false
                materials: [
                    model30_c2a5_dest1_material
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
            shape: ConvexHullShape { source: "meshes/_32_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: ConvexHullShape { source: "meshes/_33_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/c2a5_dest1_mesh183.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a5_dest1_mesh183.mesh"
                castsShadows: false
                materials: [
                    model34_c2a5_dest1_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: ConvexHullShape { source: "meshes/_35_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_35_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: ConvexHullShape { source: "meshes/_36_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_36_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/_out_net1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_out_net1b_mesh.mesh"
                castsShadows: false
                materials: [
                    model37__out_net1b_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            position: Qt.vector3d(33.2, 8.08, -5.93)
            shape: MeshShape { source: "meshes/_38_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_38_mesh.mesh"
                castsShadows: false
                materials: [
                    model38__0crete2_flr5_material,
                    model38__2silo2_p2_material,
                    model38_c2a4_lasgun_material,
                    model38_crete3_flr04_material,
                    model38_glassblue2_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            position: Qt.vector3d(34.07, 3.36, 11.47)
            shape: MeshShape { source: "meshes/_39_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_39_mesh.mesh"
                castsShadows: false
                materials: [
                    model39_c4a2_shell1_material,
                    model39_c4a2_shell1b_material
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
            shape: MeshShape { source: "meshes/_razor2_mesh215.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_razor2_mesh215.mesh"
                castsShadows: false
                materials: [
                    model42__razor2_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/_razor2_mesh217.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_razor2_mesh217.mesh"
                castsShadows: false
                materials: [
                    model43__razor2_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/_razor2_mesh219.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_razor2_mesh219.mesh"
                castsShadows: false
                materials: [
                    model44__razor2_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            position: Qt.vector3d(-10.14, -1.06, 5.62)
            shape: MeshShape { source: "meshes/_45_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_45_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    generic028c_material,
                    out_pave1_material,
                    out_pave2_material,
                    out_tnt2_material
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
            shape: MeshShape { source: "meshes/_48_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_48_mesh.mesh"
                castsShadows: false
                materials: [
                    model48_aaatrigger_material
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
            shape: MeshShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    model50_aaatrigger_material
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
                    model52_aaatrigger_material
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
            shape: MeshShape { source: "meshes/_54_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    model54_aaatrigger_material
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
                    model56_aaatrigger_material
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
            position: Qt.vector3d(9.44, -1.26, 3.54)
            shape: MeshShape { source: "meshes/_58_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_58_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    generic028c_material,
                    out_pave1_material,
                    out_pave2_material,
                    out_tnt2_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/out_pave2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_pave2_mesh.mesh"
                castsShadows: false
                materials: [
                    out_pave2_material
                ]
            }
        }
        Body {
            id: _60
            objectName: "_60"
            userData: world
            shape: MeshShape { source: "meshes/_out_net1b_mesh255.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_out_net1b_mesh255.mesh"
                castsShadows: false
                materials: [
                    model60__out_net1b_material
                ]
            }
        }
        Body {
            id: _61
            objectName: "_61"
            userData: world
            shape: MeshShape { source: "meshes/out_pave2_mesh257.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_pave2_mesh257.mesh"
                castsShadows: false
                materials: [
                    out_pave2_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/_razor2_mesh259.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_razor2_mesh259.mesh"
                castsShadows: false
                materials: [
                    model62__razor2_material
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
                    model63_crate09b_material,
                    model63__razor2_material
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
            shape: MeshShape { source: "meshes/out_galv1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_galv1_mesh.mesh"
                castsShadows: false
                materials: [
                    out_galv1_material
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
                    model68_aaatrigger_material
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
            shape: MeshShape { source: "meshes/_70_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_70_mesh.mesh"
                castsShadows: false
                materials: [
                    model70_aaatrigger_material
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
            shape: MeshShape { source: "meshes/_72_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_72_mesh.mesh"
                castsShadows: false
                materials: [
                    model72_aaatrigger_material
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
            shape: MeshShape { source: "meshes/c2a5_sign2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a5_sign2_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a5_sign2_material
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
                    c1a3_sign2_material,
                    c2a5_sign2_material
                ]
            }
        }
        Body {
            id: _76
            objectName: "_76"
            userData: world
            shape: MeshShape { source: "meshes/c2a5_sign2_mesh291.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a5_sign2_mesh291.mesh"
                castsShadows: false
                materials: [
                    c2a5_sign2_material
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
    }

    // Animations:
}
