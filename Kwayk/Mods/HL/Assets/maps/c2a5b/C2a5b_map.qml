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
    // Resources
    Texture {
        id: images_out_snd2b_png_texture
        objectName: "images/out_snd2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snd2b.png"
    }
    Texture {
        id: images_tanktrak_png_texture
        objectName: "images/tanktrak.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tanktrak.png"
    }
    Texture {
        id: images_tanktop_png_texture
        objectName: "images/tanktop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tanktop.png"
    }
    Texture {
        id: images_tankside_png_texture
        objectName: "images/tankside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tankside.png"
    }
    Texture {
        id: images_tankrear_png_texture
        objectName: "images/tankrear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tankrear.png"
    }
    Texture {
        id: images_xcrate12a_png_texture
        objectName: "images/xcrate12a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate12a.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_silo2_wetdr_png_texture
        objectName: "images/silo2_wetdr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wetdr.png"
    }
    Texture {
        id: images_silo2_c1c_png_texture
        objectName: "images/silo2_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1c.png"
    }
    Texture {
        id: images_out_w6b_png_texture
        objectName: "images/out_w6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w6b.png"
    }
    Texture {
        id: images_out_tnt2_png_texture
        objectName: "images/out_tnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_tnt2.png"
    }
    Texture {
        id: images_out_snd2c_png_texture
        objectName: "images/out_snd2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snd2c.png"
    }
    Texture {
        id: images_tnnl_brd1b_png_texture
        objectName: "images/tnnl_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1b.png"
    }
    Texture {
        id: images_out_snbagc_png_texture
        objectName: "images/out_snbagc.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbagc.png"
    }
    Texture {
        id: images_crate02b_png_texture
        objectName: "images/crate02b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate02b.png"
    }
    Texture {
        id: images_out_snbag_png_texture
        objectName: "images/out_snbag.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbag.png"
    }
    Texture {
        id: images_out_pave2_png_texture
        objectName: "images/out_pave2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pave2.png"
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
        id: images_crate05_png_texture
        objectName: "images/crate05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate05.png"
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
        id: images_generic_113a_png_texture
        objectName: "images/generic_113a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_113a.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_crate22_png_texture
        objectName: "images/crate22.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate22.png"
    }
    Texture {
        id: images_crate03_png_texture
        objectName: "images/crate03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate03.png"
    }
    Texture {
        id: images_crate06_png_texture
        objectName: "images/crate06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate06.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_lab1_brd3_png_texture
        objectName: "images/lab1_brd3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3.png"
    }
    Texture {
        id: images_generic45_png_texture
        objectName: "images/generic45.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic45.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images__0_lab1_gad3_png_texture
        objectName: "images/+0~lab1_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_gad3.png"
    }
    Texture {
        id: images_crate25_png_texture
        objectName: "images/crate25.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate25.png"
    }
    Texture {
        id: images_tanktur_png_texture
        objectName: "images/tanktur.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tanktur.png"
    }
    Texture {
        id: images_bcrate09a_png_texture
        objectName: "images/bcrate09a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09a.png"
    }
    Texture {
        id: images__rustyrungs_png_texture
        objectName: "images/_rustyrungs.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rustyrungs.png"
    }
    Texture {
        id: images_bcrate09b_png_texture
        objectName: "images/bcrate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09b.png"
    }
    Texture {
        id: images_bcrate09c_png_texture
        objectName: "images/bcrate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09c.png"
    }
    Texture {
        id: images__ladder3b_png_texture
        objectName: "images/_ladder3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder3b.png"
    }
    Texture {
        id: images_water4b_png_texture
        objectName: "images/water4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water4b.png"
    }
    Texture {
        id: images__out_net1b_png_texture
        objectName: "images/_out_net1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_out_net1b.png"
    }
    Texture {
        id: images_generic007_png_texture
        objectName: "images/generic007.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic007.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images__0out_rk3_png_texture
        objectName: "images/-0out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk3.png"
    }
    Texture {
        id: images_lab1_brd1_png_texture
        objectName: "images/lab1_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd1.png"
    }
    Texture {
        id: images_elev1_trim_png_texture
        objectName: "images/elev1_trim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_trim.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images_bcrate16_png_texture
        objectName: "images/bcrate16.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate16.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_con1_bord03_png_texture
        objectName: "images/con1_bord03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_bord03.png"
    }
    Texture {
        id: images__0out_rk4_png_texture
        objectName: "images/-0out_rk4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk4.png"
    }
    Texture {
        id: images_c3a1_w5d_png_texture
        objectName: "images/c3a1_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5d.png"
    }
    Texture {
        id: images_brdly2_back1_png_texture
        objectName: "images/brdly2_back1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/brdly2_back1.png"
    }
    Texture {
        id: images_c3a1_w5b_png_texture
        objectName: "images/c3a1_w5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5b.png"
    }
    Texture {
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images_brdly2_side1_png_texture
        objectName: "images/brdly2_side1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/brdly2_side1.png"
    }
    Texture {
        id: images_brdly2_btile1_png_texture
        objectName: "images/brdly2_btile1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/brdly2_btile1.png"
    }
    Texture {
        id: images_brdly2_frnt1_png_texture
        objectName: "images/brdly2_frnt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/brdly2_frnt1.png"
    }
    Texture {
        id: images_brdly2_top1_png_texture
        objectName: "images/brdly2_top1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/brdly2_top1.png"
    }
    Texture {
        id: images_generic104_png_texture
        objectName: "images/generic104.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images__0_tnnl_lgt3_png_texture
        objectName: "images/+0~tnnl_lgt3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt3.png"
    }
    Texture {
        id: images_generic104b_png_texture
        objectName: "images/generic104b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104b.png"
    }
    Texture {
        id: images_generic104a_png_texture
        objectName: "images/generic104a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104a.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images_generic101b2_png_texture
        objectName: "images/generic101b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101b2.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
    }
    Texture {
        id: images__a_lab1_gad3_png_texture
        objectName: "images/+a~lab1_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~lab1_gad3.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images__a_tnnl_lgt3_png_texture
        objectName: "images/+a~tnnl_lgt3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt3.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    WaterMaterial {
        id: model1_water4b_material
        objectName: "water4b"
        colorMap: images_water4b_png_texture
        waterColor: "#215a73"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model2__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model6__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model6__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model7__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model7__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model11__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model11__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model13__ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: model13__rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: model37_crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: model37__out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: model38_tankside_material
        objectName: "tankside"
        frameMaps: [{ colorMap: images_tankside_png_texture }]
    }
    BrushMaterial {
        id: model54_crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: model54__out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: model66_out_w6b_material
        objectName: "out_w6b"
        frameMaps: [{ colorMap: images_out_w6b_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: tanktur_material
        objectName: "tanktur"
        frameMaps: [{ colorMap: images_tanktur_png_texture }]
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: bcrate09a_material
        objectName: "bcrate09a"
        frameMaps: [{ colorMap: images_bcrate09a_png_texture }]
    }
    BrushMaterial {
        id: generic007_material
        objectName: "generic007"
        frameMaps: [{ colorMap: images_generic007_png_texture }]
    }
    BrushMaterial {
        id: crate06_material
        objectName: "crate06"
        frameMaps: [{ colorMap: images_crate06_png_texture }]
    }
    BrushMaterial {
        id: bcrate09b_material
        objectName: "bcrate09b"
        frameMaps: [{ colorMap: images_bcrate09b_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: crate25_material
        objectName: "crate25"
        frameMaps: [{ colorMap: images_crate25_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd1_material
        objectName: "lab1_brd1"
        frameMaps: [{ colorMap: images_lab1_brd1_png_texture }]
    }
    BrushMaterial {
        id: crate22_material
        objectName: "crate22"
        frameMaps: [{ colorMap: images_crate22_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: crate02b_material
        objectName: "crate02b"
        frameMaps: [{ colorMap: images_crate02b_png_texture }]
    }
    BrushMaterial {
        id: crate05_material
        objectName: "crate05"
        frameMaps: [{ colorMap: images_crate05_png_texture }]
    }
    BrushMaterial {
        id: brdly2_top1_material
        objectName: "brdly2_top1"
        frameMaps: [{ colorMap: images_brdly2_top1_png_texture }]
    }
    BrushMaterial {
        id: _out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: _a_generic65_material
        objectName: "+a~generic65"
        frameMaps: [{ colorMap: images__a_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic65_png_texture }]
    }
    BrushMaterial {
        id: bcrate09c_material
        objectName: "bcrate09c"
        frameMaps: [{ colorMap: images_bcrate09c_png_texture }]
    }
    BrushMaterial {
        id: xcrate12a_material
        objectName: "xcrate12a"
        frameMaps: [{ colorMap: images_xcrate12a_png_texture }]
    }
    BrushMaterial {
        id: out_pave2_material
        objectName: "out_pave2"
        frameMaps: [{ colorMap: images_out_pave2_png_texture }]
    }
    BrushMaterial {
        id: generic104_material
        objectName: "generic104"
        frameMaps: [{ colorMap: images_generic104_png_texture }]
    }
    BrushMaterial {
        id: generic104a_material
        objectName: "generic104a"
        frameMaps: [{ colorMap: images_generic104a_png_texture }]
    }
    BrushMaterial {
        id: generic104b_material
        objectName: "generic104b"
        frameMaps: [{ colorMap: images_generic104b_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: generic_113a_material
        objectName: "generic_113a"
        frameMaps: [{ colorMap: images_generic_113a_png_texture }]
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
        id: out_pave1_material
        objectName: "out_pave1"
        frameMaps: [{ colorMap: images_out_pave1_png_texture }]
    }
    BrushMaterial {
        id: generic101b2_material
        objectName: "generic101b2"
        frameMaps: [{ colorMap: images_generic101b2_png_texture }]
    }
    BrushMaterial {
        id: out_snbag_material
        objectName: "out_snbag"
        frameMaps: [{ colorMap: images_out_snbag_png_texture }]
    }
    BrushMaterial {
        id: out_snbagc_material
        objectName: "out_snbagc"
        frameMaps: [{ colorMap: images_out_snbagc_png_texture }]
    }
    BrushMaterial {
        id: out_snd2b_material
        objectName: "out_snd2b"
        frameMaps: [{ colorMap: images_out_snd2b_png_texture }]
    }
    BrushMaterial {
        id: out_snd2c_material
        objectName: "out_snd2c"
        frameMaps: [{ colorMap: images_out_snd2c_png_texture }]
    }
    BrushMaterial {
        id: out_tnt2_material
        objectName: "out_tnt2"
        frameMaps: [{ colorMap: images_out_tnt2_png_texture }]
    }
    BrushMaterial {
        id: out_w6b_material
        objectName: "out_w6b"
        frameMaps: [{ colorMap: images_out_w6b_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: silo2_wetdr_material
        objectName: "silo2_wetdr"
        frameMaps: [{ colorMap: images_silo2_wetdr_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: brdly2_side1_material
        objectName: "brdly2_side1"
        frameMaps: [{ colorMap: images_brdly2_side1_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt3_material
        objectName: "+0~tnnl_lgt3"
        frameMaps: [{ colorMap: images__0_tnnl_lgt3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt3_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk4_material
        objectName: "-0out_rk4"
        frameMaps: [{ colorMap: images__0out_rk4_png_texture }]
    }
    BrushMaterial {
        id: bcrate16_material
        objectName: "bcrate16"
        frameMaps: [{ colorMap: images_bcrate16_png_texture }]
    }
    BrushMaterial {
        id: brdly2_back1_material
        objectName: "brdly2_back1"
        frameMaps: [{ colorMap: images_brdly2_back1_png_texture }]
    }
    BrushMaterial {
        id: brdly2_btile1_material
        objectName: "brdly2_btile1"
        frameMaps: [{ colorMap: images_brdly2_btile1_png_texture }]
    }
    BrushMaterial {
        id: brdly2_frnt1_material
        objectName: "brdly2_frnt1"
        frameMaps: [{ colorMap: images_brdly2_frnt1_png_texture }]
    }
    BrushMaterial {
        id: tankrear_material
        objectName: "tankrear"
        frameMaps: [{ colorMap: images_tankrear_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5b_material
        objectName: "c3a1_w5b"
        frameMaps: [{ colorMap: images_c3a1_w5b_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5d_material
        objectName: "c3a1_w5d"
        frameMaps: [{ colorMap: images_c3a1_w5d_png_texture }]
    }
    BrushMaterial {
        id: con1_bord03_material
        objectName: "con1_bord03"
        frameMaps: [{ colorMap: images_con1_bord03_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: elev1_trim_material
        objectName: "elev1_trim"
        frameMaps: [{ colorMap: images_elev1_trim_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3_material
        objectName: "lab1_brd3"
        frameMaps: [{ colorMap: images_lab1_brd3_png_texture }]
    }
    BrushMaterial {
        id: _0_lab1_gad3_material
        objectName: "+0~lab1_gad3"
        frameMaps: [{ colorMap: images__0_lab1_gad3_png_texture }]
        frameCount: 2
        alternateFrameMaps: [{ colorMap: images__a_lab1_gad3_png_texture }]
        frameDuration: 100
    }
    BrushMaterial {
        id: generic45_material
        objectName: "generic45"
        frameMaps: [{ colorMap: images_generic45_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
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
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: tankside_material
        objectName: "tankside"
        frameMaps: [{ colorMap: images_tankside_png_texture }]
    }
    BrushMaterial {
        id: tanktop_material
        objectName: "tanktop"
        frameMaps: [{ colorMap: images_tanktop_png_texture }]
    }
    BrushMaterial {
        id: tanktrak_material
        objectName: "tanktrak"
        frameMaps: [{ colorMap: images_tanktrak_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1b_material
        objectName: "tnnl_brd1b"
        frameMaps: [{ colorMap: images_tnnl_brd1b_png_texture }]
    }
    BrushMaterial {
        id: water4b_material
        objectName: "water4b"
        frameMaps: [{ colorMap: images_water4b_png_texture }]
    }
    BrushMaterial {
        id: _ladder3b_material
        objectName: "_ladder3b"
        frameMaps: [{ colorMap: images__ladder3b_png_texture }]
    }
    BrushMaterial {
        id: crate03_material
        objectName: "crate03"
        frameMaps: [{ colorMap: images_crate03_png_texture }]
    }
    BrushMaterial {
        id: _rustyrungs_material
        objectName: "_rustyrungs"
        frameMaps: [{ colorMap: images__rustyrungs_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a5b_root
        objectName: "c2a5b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a5b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a5b
                castsShadows: false
                objectName: "c2a5b"
                source: "meshes/c2a5b_mesh.mesh"
                materials: [
                    _0lab1_w6_material,
                    _0_generic86r_material,
                    _0_light6a_material,
                    _0_tnnl_lgt3_material,
                    _0out_rk3_material,
                    _0out_rk4_material,
                    bcrate16_material,
                    brdly2_back1_material,
                    brdly2_btile1_material,
                    brdly2_frnt1_material,
                    brdly2_side1_material,
                    c3a1_w5b_material,
                    c3a1_w5d_material,
                    con1_bord03_material,
                    crate09b_material,
                    crete4_flr01_material,
                    elev1_trim_material,
                    fifties_cmp3b_material,
                    generic012_material,
                    generic101b2_material,
                    generic104_material,
                    generic104a_material,
                    generic104b_material,
                    generic46_material,
                    generic_113a_material,
                    lab1_trim3_material,
                    out_galv1_material,
                    out_grnd2_material,
                    out_pave1_material,
                    out_pave2_material,
                    out_snbag_material,
                    out_snbagc_material,
                    out_snd2b_material,
                    out_snd2c_material,
                    out_tnt2_material,
                    out_w6b_material,
                    silo2_c1c_material,
                    silo2_wetdr_material,
                    sky_material,
                    tankrear_material,
                    tankside_material,
                    tanktop_material,
                    tanktrak_material,
                    tnnl_brd1b_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: ConvexHullShape { source: "meshes/water4b_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water4b_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_water4b_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_ladder3b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3b_mesh.mesh"
                castsShadows: false
                materials: [
                    model2__ladder3b_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder3b_mesh101.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder3b_mesh101.mesh"
                castsShadows: false
                materials: [
                    _ladder3b_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: ConvexHullShape { source: "meshes/fifties_cmp3b_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_cmp3b_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: ConvexHullShape { source: "meshes/fifties_cmp3b_mesh105.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_cmp3b_mesh105.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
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
                    model6__ladder3b_material,
                    model6__rustyrungs_material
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
                    model7__ladder3b_material,
                    model7__rustyrungs_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_w5b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_w5b_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w5b_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_w5b_mesh115.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_w5b_mesh115.mesh"
                castsShadows: false
                materials: [
                    c3a1_w5b_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: ConvexHullShape { source: "meshes/fifties_cmp3b_mesh117.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_cmp3b_mesh117.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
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
                    model11__ladder3b_material,
                    model11__rustyrungs_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: ConvexHullShape { source: "meshes/fifties_cmp3b_mesh121.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/fifties_cmp3b_mesh121.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material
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
                    model13__ladder3b_material,
                    model13__rustyrungs_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_w5b_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_w5b_mesh125.mesh"
                castsShadows: false
                materials: [
                    c3a1_w5b_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/c3a1_w5b_mesh127.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_w5b_mesh127.mesh"
                castsShadows: false
                materials: [
                    c3a1_w5b_material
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
                    _0_lab1_gad3_material,
                    fifties_cmp3b_material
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
                    generic45_material,
                    generic46_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_brd3_material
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
                    fifties_cmp3b_material,
                    generic101b2_material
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
                    _0_light4a_material,
                    fifties_cmp3b_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: ConvexHullShape { source: "meshes/_21_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_25_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            position: Qt.vector3d(8.48, 0.32, -7.68)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-8.48, -0.32, 7.68)
                shape: ConvexHullShape { source: "meshes/_30_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-8.48, -0.32, 7.68)
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    crate22_material,
                    crate25_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            position: Qt.vector3d(8.48, 0.32, -6.88)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-8.48, -0.32, 6.88)
                shape: ConvexHullShape { source: "meshes/_31_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-8.48, -0.32, 6.88)
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    crate22_material,
                    crate25_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            position: Qt.vector3d(8.44, 0.9, 0.2)
            shape: MeshShape { source: "meshes/_32_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    tanktop_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            position: Qt.vector3d(8.44, 1.56, 0.2)
            shape: MeshShape { source: "meshes/_33_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    tankside_material,
                    tanktur_material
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
            shape: MeshShape { source: "meshes/_35_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_35_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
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
                    model37_crate09b_material,
                    model37__out_net1b_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/tankside_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tankside_mesh.mesh"
                castsShadows: false
                materials: [
                    model38_tankside_material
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
                    black_material,
                    tankside_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/xcrate12a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xcrate12a_mesh.mesh"
                castsShadows: false
                materials: [
                    xcrate12a_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate02b_material,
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate02b_material,
                    crate05_material,
                    crate06_material,
                    generic014h_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    model54_crate09b_material,
                    model54__out_net1b_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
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
            id: _63
            objectName: "_63"
            userData: world
            shape: ConvexHullShape { source: "meshes/_63_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_63_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            position: Qt.vector3d(-21.12, 0, 11)
            shape: MeshShape { source: "meshes/_65_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_65_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_generic65_material,
                    brdly2_btile1_material,
                    brdly2_side1_material,
                    brdly2_top1_material,
                    generic007_material,
                    lab1_brd1_material
                ]
            }
        }
        Body {
            id: _66
            objectName: "_66"
            userData: world
            shape: MeshShape { source: "meshes/out_w6b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_w6b_mesh.mesh"
                castsShadows: false
                materials: [
                    model66_out_w6b_material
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
                    black_material,
                    brdly2_frnt1_material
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
                    fifties_cmp3b_material,
                    generic101b2_material
                ]
            }
        }
    }

    // Animations:
}
