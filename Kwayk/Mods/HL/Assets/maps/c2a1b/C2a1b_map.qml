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
    // Resources
    Texture {
        id: images_sign62_png_texture
        objectName: "images/sign62.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign62.png"
    }
    Texture {
        id: images_drkmtlt_ceil01b_png_texture
        objectName: "images/drkmtlt_ceil01b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_ceil01b.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_tnnl_w1b_png_texture
        objectName: "images/tnnl_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w1b.png"
    }
    Texture {
        id: images_tnnl_w12d4_png_texture
        objectName: "images/tnnl_w12d4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12d4.png"
    }
    Texture {
        id: images_tnnl_w12c2b_png_texture
        objectName: "images/tnnl_w12c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c2b.png"
    }
    Texture {
        id: images_tnnl_w12c2_png_texture
        objectName: "images/tnnl_w12c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c2.png"
    }
    Texture {
        id: images_tnnl_flr5c_png_texture
        objectName: "images/tnnl_flr5c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr5c.png"
    }
    Texture {
        id: images_tnnl_brd1b_png_texture
        objectName: "images/tnnl_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1b.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_silo2_wetdr_png_texture
        objectName: "images/silo2_wetdr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wetdr.png"
    }
    Texture {
        id: images_silo2_wet4c_png_texture
        objectName: "images/silo2_wet4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet4c.png"
    }
    Texture {
        id: images_sign46_png_texture
        objectName: "images/sign46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign46.png"
    }
    Texture {
        id: images_sign56b_png_texture
        objectName: "images/sign56b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign56b.png"
    }
    Texture {
        id: images_sign56a_png_texture
        objectName: "images/sign56a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign56a.png"
    }
    Texture {
        id: images_sign55d_png_texture
        objectName: "images/sign55d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign55d.png"
    }
    Texture {
        id: images_sign43_png_texture
        objectName: "images/sign43.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign43.png"
    }
    Texture {
        id: images_sign41_png_texture
        objectName: "images/sign41.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign41.png"
    }
    Texture {
        id: images_sign1_png_texture
        objectName: "images/sign1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign1.png"
    }
    Texture {
        id: images_metal_bord07_png_texture
        objectName: "images/metal_bord07.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/metal_bord07.png"
    }
    Texture {
        id: images_generic86_png_texture
        objectName: "images/generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86.png"
    }
    Texture {
        id: images_generic80b_png_texture
        objectName: "images/generic80b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic80b.png"
    }
    Texture {
        id: images_generic76_png_texture
        objectName: "images/generic76.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic76.png"
    }
    Texture {
        id: images_paper2_png_texture
        objectName: "images/paper2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper2.png"
    }
    Texture {
        id: images_generic108a_png_texture
        objectName: "images/generic108a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic108a.png"
    }
    Texture {
        id: images__0_lab_crt1_png_texture
        objectName: "images/+0~lab_crt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt1.png"
    }
    Texture {
        id: images_tnnl_map_png_texture
        objectName: "images/tnnl_map.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_map.png"
    }
    Texture {
        id: images_barreltop_png_texture
        objectName: "images/barreltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barreltop.png"
    }
    Texture {
        id: images_barrel3_png_texture
        objectName: "images/barrel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel3.png"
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
        id: images_paper6_png_texture
        objectName: "images/paper6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper6.png"
    }
    Texture {
        id: images_paper5_png_texture
        objectName: "images/paper5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper5.png"
    }
    Texture {
        id: images_paper4_png_texture
        objectName: "images/paper4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper4.png"
    }
    Texture {
        id: images_paper3_png_texture
        objectName: "images/paper3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper3.png"
    }
    Texture {
        id: images__0_fifts_lght3_png_texture
        objectName: "images/+0~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght3.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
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
        id: images_crate08b_png_texture
        objectName: "images/crate08b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate08b.png"
    }
    Texture {
        id: images_crate25_png_texture
        objectName: "images/crate25.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate25.png"
    }
    Texture {
        id: images__toxicgrn_png_texture
        objectName: "images/!toxicgrn.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!toxicgrn.png"
    }
    Texture {
        id: images_fifties_dr3b_png_texture
        objectName: "images/fifties_dr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr3b.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_babtech_dr1c_png_texture
        objectName: "images/babtech_dr1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr1c.png"
    }
    Texture {
        id: images_sign65_png_texture
        objectName: "images/sign65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign65.png"
    }
    Texture {
        id: images_c3a1_w3c_png_texture
        objectName: "images/c3a1_w3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w3c.png"
    }
    Texture {
        id: images_fifties_cmp3a_png_texture
        objectName: "images/fifties_cmp3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3a.png"
    }
    Texture {
        id: images_duct_vnt2_png_texture
        objectName: "images/duct_vnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt2.png"
    }
    Texture {
        id: images_crete_bord04_png_texture
        objectName: "images/crete_bord04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete_bord04.png"
    }
    Texture {
        id: images_crete4_stp01_png_texture
        objectName: "images/crete4_stp01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_stp01.png"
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
        id: images_crete2_flr03c_png_texture
        objectName: "images/crete2_flr03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03c.png"
    }
    Texture {
        id: images_crete2_flr03a_png_texture
        objectName: "images/crete2_flr03a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03a.png"
    }
    Texture {
        id: images_generic64b_png_texture
        objectName: "images/generic64b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic64b.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images__0genpipe1_png_texture
        objectName: "images/-0genpipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0genpipe1.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images_fifties_cmp4e_png_texture
        objectName: "images/fifties_cmp4e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp4e.png"
    }
    Texture {
        id: images_fifties_cmp3b2_png_texture
        objectName: "images/fifties_cmp3b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b2.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_generic031_png_texture
        objectName: "images/generic031.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__a_fifts_lght3_png_texture
        objectName: "images/+a~fifts_lght3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght3.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model7_drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: model8_drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: model9_drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: model10_drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: model13_drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: model14_drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: model18_drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: model23__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model24__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model25__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model40_black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: model40_metal_bord07_material
        objectName: "metal_bord07"
        frameMaps: [{ colorMap: images_metal_bord07_png_texture }]
    }
    BrushMaterial {
        id: model41_black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: model41_metal_bord07_material
        objectName: "metal_bord07"
        frameMaps: [{ colorMap: images_metal_bord07_png_texture }]
    }
    BrushMaterial {
        id: model42_tnnl_w12d4_material
        objectName: "tnnl_w12d4"
        frameMaps: [{ colorMap: images_tnnl_w12d4_png_texture }]
    }
    BrushMaterial {
        id: model62_drkmtlt_ceil01b_material
        objectName: "drkmtlt_ceil01b"
        frameMaps: [{ colorMap: images_drkmtlt_ceil01b_png_texture }]
    }
    BrushMaterial {
        id: generic86_material
        objectName: "generic86"
        frameMaps: [{ colorMap: images_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0genpipe1_material
        objectName: "-0genpipe1"
        frameMaps: [{ colorMap: images__0genpipe1_png_texture }]
    }
    BrushMaterial {
        id: paper3_material
        objectName: "paper3"
        frameMaps: [{ colorMap: images_paper3_png_texture }]
    }
    BrushMaterial {
        id: paper4_material
        objectName: "paper4"
        frameMaps: [{ colorMap: images_paper4_png_texture }]
    }
    BrushMaterial {
        id: _a_fifties_lgt2_material
        objectName: "+a~fifties_lgt2"
        frameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: paper5_material
        objectName: "paper5"
        frameMaps: [{ colorMap: images_paper5_png_texture }]
    }
    BrushMaterial {
        id: paper6_material
        objectName: "paper6"
        frameMaps: [{ colorMap: images_paper6_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: generic64b_material
        objectName: "generic64b"
        frameMaps: [{ colorMap: images_generic64b_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: paper2_material
        objectName: "paper2"
        frameMaps: [{ colorMap: images_paper2_png_texture }]
    }
    BrushMaterial {
        id: metal_bord07_material
        objectName: "metal_bord07"
        frameMaps: [{ colorMap: images_metal_bord07_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: crate08b_material
        objectName: "crate08b"
        frameMaps: [{ colorMap: images_crate08b_png_texture }]
    }
    BrushMaterial {
        id: sign1_material
        objectName: "sign1"
        frameMaps: [{ colorMap: images_sign1_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght3_material
        objectName: "+0~fifts_lght3"
        frameMaps: [{ colorMap: images__0_fifts_lght3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght3_png_texture }]
    }
    BrushMaterial {
        id: generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: _0_lab_crt1_material
        objectName: "+0~lab_crt1"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0_lab_crt1_png_texture }]
        frameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: generic76_material
        objectName: "generic76"
        frameMaps: [{ colorMap: images_generic76_png_texture }]
    }
    BrushMaterial {
        id: tnnl_map_material
        objectName: "tnnl_map"
        frameMaps: [{ colorMap: images_tnnl_map_png_texture }]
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
        id: barreltop_material
        objectName: "barreltop"
        frameMaps: [{ colorMap: images_barreltop_png_texture }]
    }
    BrushMaterial {
        id: generic80b_material
        objectName: "generic80b"
        frameMaps: [{ colorMap: images_generic80b_png_texture }]
    }
    BrushMaterial {
        id: barrel3_material
        objectName: "barrel3"
        frameMaps: [{ colorMap: images_barrel3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c2b_material
        objectName: "tnnl_w12c2b"
        frameMaps: [{ colorMap: images_tnnl_w12c2b_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: sign43_material
        objectName: "sign43"
        frameMaps: [{ colorMap: images_sign43_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr05_material
        objectName: "crete3_flr05"
        frameMaps: [{ colorMap: images_crete3_flr05_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w1b_material
        objectName: "tnnl_w1b"
        frameMaps: [{ colorMap: images_tnnl_w1b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12d4_material
        objectName: "tnnl_w12d4"
        frameMaps: [{ colorMap: images_tnnl_w12d4_png_texture }]
    }
    BrushMaterial {
        id: crete4_stp01_material
        objectName: "crete4_stp01"
        frameMaps: [{ colorMap: images_crete4_stp01_png_texture }]
    }
    BrushMaterial {
        id: sign55d_material
        objectName: "sign55d"
        frameMaps: [{ colorMap: images_sign55d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c2_material
        objectName: "tnnl_w12c2"
        frameMaps: [{ colorMap: images_tnnl_w12c2_png_texture }]
    }
    BrushMaterial {
        id: crete_bord04_material
        objectName: "crete_bord04"
        frameMaps: [{ colorMap: images_crete_bord04_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr5c_material
        objectName: "tnnl_flr5c"
        frameMaps: [{ colorMap: images_tnnl_flr5c_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp4e_material
        objectName: "fifties_cmp4e"
        frameMaps: [{ colorMap: images_fifties_cmp4e_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1b_material
        objectName: "tnnl_brd1b"
        frameMaps: [{ colorMap: images_tnnl_brd1b_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt2_material
        objectName: "duct_vnt2"
        frameMaps: [{ colorMap: images_duct_vnt2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1_material
        objectName: "tnnl_brd1"
        frameMaps: [{ colorMap: images_tnnl_brd1_png_texture }]
    }
    BrushMaterial {
        id: sign56a_material
        objectName: "sign56a"
        frameMaps: [{ colorMap: images_sign56a_png_texture }]
    }
    BrushMaterial {
        id: silo2_wetdr_material
        objectName: "silo2_wetdr"
        frameMaps: [{ colorMap: images_silo2_wetdr_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3a_material
        objectName: "fifties_cmp3a"
        frameMaps: [{ colorMap: images_fifties_cmp3a_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet4c_material
        objectName: "silo2_wet4c"
        frameMaps: [{ colorMap: images_silo2_wet4c_png_texture }]
    }
    BrushMaterial {
        id: sign62_material
        objectName: "sign62"
        frameMaps: [{ colorMap: images_sign62_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b2_material
        objectName: "fifties_cmp3b2"
        frameMaps: [{ colorMap: images_fifties_cmp3b2_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: sign56b_material
        objectName: "sign56b"
        frameMaps: [{ colorMap: images_sign56b_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w3c_material
        objectName: "c3a1_w3c"
        frameMaps: [{ colorMap: images_c3a1_w3c_png_texture }]
    }
    WaterMaterial {
        id: _toxicgrn_material
        objectName: "!toxicgrn"
        colorMap: images__toxicgrn_png_texture
        waterColor: "#7ba56b"
    }
    BrushMaterial {
        id: fifties_dr3b_material
        objectName: "fifties_dr3b"
        frameMaps: [{ colorMap: images_fifties_dr3b_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03a_material
        objectName: "crete2_flr03a"
        frameMaps: [{ colorMap: images_crete2_flr03a_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: sign41_material
        objectName: "sign41"
        frameMaps: [{ colorMap: images_sign41_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr1c_material
        objectName: "babtech_dr1c"
        frameMaps: [{ colorMap: images_babtech_dr1c_png_texture }]
    }
    BrushMaterial {
        id: crate25_material
        objectName: "crate25"
        frameMaps: [{ colorMap: images_crate25_png_texture }]
    }
    BrushMaterial {
        id: sign65_material
        objectName: "sign65"
        frameMaps: [{ colorMap: images_sign65_png_texture }]
    }
    BrushMaterial {
        id: generic031_material
        objectName: "generic031"
        frameMaps: [{ colorMap: images_generic031_png_texture }]
    }
    BrushMaterial {
        id: sign46_material
        objectName: "sign46"
        frameMaps: [{ colorMap: images_sign46_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a1b_root
        objectName: "c2a1b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a1b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a1b
                castsShadows: false
                objectName: "c2a1b"
                source: "meshes/c2a1b_mesh.mesh"
                materials: [
                    _0_fifts_lght3_material,
                    _0_fifts_lght5_material,
                    _0_generic86_material,
                    _0_generic86b_material,
                    _0_generic86r_material,
                    _a_fifties_lgt2_material,
                    _0genpipe1_material,
                    babtech_ceil01_material,
                    black_material,
                    c3a1_w3c_material,
                    crete2_flr03a_material,
                    crete2_flr03c_material,
                    crete3_flr04_material,
                    crete3_flr05_material,
                    crete4_stp01_material,
                    crete_bord04_material,
                    duct_vnt2_material,
                    fifties_cmp3a_material,
                    fifties_cmp3b2_material,
                    fifties_cmp4e_material,
                    generic031_material,
                    generic46_material,
                    generic64b_material,
                    generic76_material,
                    generic80b_material,
                    generic86_material,
                    metal_bord07_material,
                    sign1_material,
                    sign41_material,
                    sign43_material,
                    sign55d_material,
                    sign56a_material,
                    sign56b_material,
                    sign62_material,
                    silo2_wet4c_material,
                    silo2_wetdr_material,
                    tnnl_brd1_material,
                    tnnl_brd1b_material,
                    tnnl_flr5c_material,
                    tnnl_w12c2_material,
                    tnnl_w12c2b_material,
                    tnnl_w12d4_material,
                    tnnl_w1b_material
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
                    crete2_flr03c_material,
                    crete3_flr04_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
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
            id: _3
            objectName: "_3"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder1_mesh97.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder1_mesh97.mesh"
                castsShadows: false
                materials: [
                    _ladder1_material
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
            shape: MeshShape { source: "meshes/_5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    generic031_material,
                    tnnl_flr5c_material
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
                    generic031_material,
                    tnnl_flr5c_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh.mesh"
                castsShadows: false
                materials: [
                    model7_drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh111.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh111.mesh"
                castsShadows: false
                materials: [
                    model8_drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh113.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh113.mesh"
                castsShadows: false
                materials: [
                    model9_drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh115.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh115.mesh"
                castsShadows: false
                materials: [
                    model10_drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_flr5c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_flr5c_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr5c_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_flr5c_mesh119.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_flr5c_mesh119.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr5c_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh121.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh121.mesh"
                castsShadows: false
                materials: [
                    model13_drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh123.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh123.mesh"
                castsShadows: false
                materials: [
                    model14_drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_flr5c_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_flr5c_mesh125.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr5c_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_flr5c_mesh127.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_flr5c_mesh127.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr5c_material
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
                    crete2_flr03c_material,
                    crete3_flr04_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh131.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh131.mesh"
                castsShadows: false
                materials: [
                    model18_drkmtlt_ceil01b_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder1_mesh133.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder1_mesh133.mesh"
                castsShadows: false
                materials: [
                    _ladder1_material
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
                    sign46_material,
                    sign65_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            position: Qt.vector3d(-12.41, -1.43, -4.71)
            shape: MeshShape { source: "meshes/_21_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr1c_material,
                    drkmtlt_bord11_material,
                    fifties_dr3b_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            position: Qt.vector3d(-8.79, -1.27, -6.18)
            shape: MeshShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_dr1c_material,
                    drkmtlt_bord11_material,
                    fifties_dr3b_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh151.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh151.mesh"
                castsShadows: false
                materials: [
                    model23__ladder1_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh153.mesh"
                castsShadows: false
                materials: [
                    model24__ladder1_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh155.mesh"
                castsShadows: false
                materials: [
                    model25__ladder1_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: ConvexHullShape { source: "meshes/_toxicgrn_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_toxicgrn_mesh.mesh"
                castsShadows: false
                materials: [
                    _toxicgrn_material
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
            shape: MeshShape { source: "meshes/crate25_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate25_mesh.mesh"
                castsShadows: false
                materials: [
                    crate25_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/crate25_mesh167.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate25_mesh167.mesh"
                castsShadows: false
                materials: [
                    crate25_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/crate25_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate25_mesh169.mesh"
                castsShadows: false
                materials: [
                    crate25_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            position: Qt.vector3d(-11.2, 3.68, -3.36)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(11.2, -3.68, 3.36)
                shape: ConvexHullShape { source: "meshes/_31_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(11.2, -3.68, 3.36)
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08b_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            position: Qt.vector3d(-12.24, 3.68, -3.2)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(12.24, -3.68, 3.2)
                shape: ConvexHullShape { source: "meshes/_32_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(12.24, -3.68, 3.2)
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08b_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            position: Qt.vector3d(-12.96, 3.68, -3.12)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(12.96, -3.68, 3.12)
                shape: ConvexHullShape { source: "meshes/_33_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(12.96, -3.68, 3.12)
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08b_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            position: Qt.vector3d(-6.08, 3.68, -1.2)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(6.08, -3.68, 1.2)
                shape: ConvexHullShape { source: "meshes/_34_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(6.08, -3.68, 1.2)
                source: "meshes/_34_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08b_material,
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
            shape: MeshShape { source: "meshes/_36_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_36_mesh.mesh"
                castsShadows: false
                materials: [
                    crate09b_material,
                    paper2_material,
                    paper3_material,
                    paper4_material,
                    paper5_material,
                    paper6_material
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
                    crate09b_material,
                    paper3_material,
                    paper4_material,
                    paper5_material,
                    paper6_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    model40_black_material,
                    model40_metal_bord07_material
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
                    model41_black_material,
                    model41_metal_bord07_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_w12d4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_w12d4_mesh.mesh"
                castsShadows: false
                materials: [
                    model42_tnnl_w12d4_material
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
            position: Qt.vector3d(-13.04, -1.6, -1.36)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(13.04, 1.6, 1.36)
                shape: ConvexHullShape { source: "meshes/_48_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(13.04, 1.6, 1.36)
                source: "meshes/_48_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _49
            visible: false
            simulationEnabled: false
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
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _50
            visible: false
            simulationEnabled: false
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
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _51
            visible: false
            simulationEnabled: false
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
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _52
            objectName: "_52"
            userData: world
            position: Qt.vector3d(-13.6, -1.6, -0.8)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(13.6, 1.6, 0.8)
                shape: ConvexHullShape { source: "meshes/_52_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(13.6, 1.6, 0.8)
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
            visible: false
            simulationEnabled: false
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
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _54
            visible: false
            simulationEnabled: false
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
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _55
            visible: false
            simulationEnabled: false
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
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _56
            visible: false
            simulationEnabled: false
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
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _57
            objectName: "_57"
            userData: world
            position: Qt.vector3d(-13.04, -1.6, -0.48)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(13.04, 1.6, 0.48)
                shape: ConvexHullShape { source: "meshes/_57_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(13.04, 1.6, 0.48)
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
            position: Qt.vector3d(-12.88, -1.6, -2)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(12.88, 1.6, 2)
                shape: ConvexHullShape { source: "meshes/_58_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(12.88, 1.6, 2)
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
            position: Qt.vector3d(-12.64, -1.6, -1.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(12.64, 1.6, 1.04)
                shape: ConvexHullShape { source: "meshes/_59_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(12.64, 1.6, 1.04)
                source: "meshes/_59_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _60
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
                    c3a1_w3c_material,
                    crete3_flr04_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            shape: MeshShape { source: "meshes/drkmtlt_ceil01b_mesh259.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/drkmtlt_ceil01b_mesh259.mesh"
                castsShadows: false
                materials: [
                    model62_drkmtlt_ceil01b_material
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
                    crate09b_material,
                    tnnl_map_material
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
                    _0_lab_crt1_material,
                    crate09b_material,
                    generic108a_material
                ]
            }
        }
    }

    // Animations:
}
