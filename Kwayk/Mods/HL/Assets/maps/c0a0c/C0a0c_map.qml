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

    // Resources
    Texture {
        id: images_tnnl_c1_png_texture
        objectName: "images/tnnl_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c1.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_exit1_png_texture
        objectName: "images/exit1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/exit1.png"
    }
    Texture {
        id: images_generic025_png_texture
        objectName: "images/generic025.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic025.png"
    }
    Texture {
        id: images_subwayfloor2_png_texture
        objectName: "images/subwayfloor2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subwayfloor2.png"
    }
    Texture {
        id: images__tension5_png_texture
        objectName: "images/_tension5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension5.png"
    }
    Texture {
        id: images_subway_ceiling_png_texture
        objectName: "images/subway_ceiling.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_ceiling.png"
    }
    Texture {
        id: images_subway_door_png_texture
        objectName: "images/subway_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_door.png"
    }
    Texture {
        id: images_tnnl_w2c_png_texture
        objectName: "images/tnnl_w2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w2c.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_subway_floor1_png_texture
        objectName: "images/subway_floor1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_floor1.png"
    }
    Texture {
        id: images__a_tnnl_lgt4_png_texture
        objectName: "images/+a~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt4.png"
    }
    Texture {
        id: images_stripes3_png_texture
        objectName: "images/stripes3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes3.png"
    }
    Texture {
        id: images_subway_inend_png_texture
        objectName: "images/subway_inend.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inend.png"
    }
    Texture {
        id: images_sign59_png_texture
        objectName: "images/sign59.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign59.png"
    }
    Texture {
        id: images_out_w8dr1_png_texture
        objectName: "images/out_w8dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w8dr1.png"
    }
    Texture {
        id: images_subway_inpanel_png_texture
        objectName: "images/subway_inpanel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inpanel.png"
    }
    Texture {
        id: images_out_pav3_png_texture
        objectName: "images/out_pav3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pav3.png"
    }
    Texture {
        id: images_lab1_w2a_png_texture
        objectName: "images/lab1_w2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w2a.png"
    }
    Texture {
        id: images_subway_lights_png_texture
        objectName: "images/subway_lights.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_lights.png"
    }
    Texture {
        id: images_lab1_w1c_png_texture
        objectName: "images/lab1_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w1c.png"
    }
    Texture {
        id: images_tnnl_gad3_png_texture
        objectName: "images/tnnl_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_gad3.png"
    }
    Texture {
        id: images_trrm_pan5_png_texture
        objectName: "images/trrm_pan5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan5.png"
    }
    Texture {
        id: images_out_wall10_png_texture
        objectName: "images/out_wall10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall10.png"
    }
    Texture {
        id: images_c3a1_w1_png_texture
        objectName: "images/c3a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w1.png"
    }
    Texture {
        id: images_lab1_brd3_png_texture
        objectName: "images/lab1_brd3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3.png"
    }
    Texture {
        id: images_introdr1b_png_texture
        objectName: "images/introdr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/introdr1b.png"
    }
    Texture {
        id: images__spotred_png_texture
        objectName: "images/~spotred.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotred.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images_stripes5_png_texture
        objectName: "images/stripes5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes5.png"
    }
    Texture {
        id: images_introdr1c_png_texture
        objectName: "images/introdr1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/introdr1c.png"
    }
    Texture {
        id: images_ngin_top_png_texture
        objectName: "images/ngin_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_top.png"
    }
    Texture {
        id: images_ngin_side_png_texture
        objectName: "images/ngin_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_side.png"
    }
    Texture {
        id: images_ngin_front_png_texture
        objectName: "images/ngin_front.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_front.png"
    }
    Texture {
        id: images_ngin_cabrear_png_texture
        objectName: "images/ngin_cabrear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_cabrear.png"
    }
    Texture {
        id: images_ngin_cabfr_png_texture
        objectName: "images/ngin_cabfr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_cabfr.png"
    }
    Texture {
        id: images_c1a3yellow_png_texture
        objectName: "images/c1a3yellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3yellow.png"
    }
    Texture {
        id: images_lab1_door2_png_texture
        objectName: "images/lab1_door2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_door2.png"
    }
    Texture {
        id: images_lab1_w1a_png_texture
        objectName: "images/lab1_w1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w1a.png"
    }
    Texture {
        id: images__0_tnnl_lgt3_png_texture
        objectName: "images/+0~tnnl_lgt3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt3.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_c3a1_nrc2b_png_texture
        objectName: "images/c3a1_nrc2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2b.png"
    }
    Texture {
        id: images_c3a1_w5d_png_texture
        objectName: "images/c3a1_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5d.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images_c0a0_track_png_texture
        objectName: "images/c0a0_track.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c0a0_track.png"
    }
    Texture {
        id: images_chromebar_png_texture
        objectName: "images/chromebar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chromebar.png"
    }
    Texture {
        id: images__0out_w3_png_texture
        objectName: "images/-0out_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_w3.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_crate25_png_texture
        objectName: "images/crate25.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate25.png"
    }
    Texture {
        id: images_crate22_png_texture
        objectName: "images/crate22.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate22.png"
    }
    Texture {
        id: images_introdr1a_png_texture
        objectName: "images/introdr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/introdr1a.png"
    }
    Texture {
        id: images_introdr1d_png_texture
        objectName: "images/introdr1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/introdr1d.png"
    }
    Texture {
        id: images_subway_seat_png_texture
        objectName: "images/subway_seat.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat.png"
    }
    Texture {
        id: images_lab1_gdpnl5_png_texture
        objectName: "images/lab1_gdpnl5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gdpnl5.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_lab1_c4003_png_texture
        objectName: "images/lab1_c4003.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_c4003.png"
    }
    Texture {
        id: images_subway_seat2_png_texture
        objectName: "images/subway_seat2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat2.png"
    }
    Texture {
        id: images_introdr1e_png_texture
        objectName: "images/introdr1e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/introdr1e.png"
    }
    Texture {
        id: images__2lab3_w6_png_texture
        objectName: "images/-2lab3_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2lab3_w6.png"
    }
    Texture {
        id: images__0lab1_w7_png_texture
        objectName: "images/+0lab1_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w7.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images__alab1_w7_png_texture
        objectName: "images/+alab1_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w7.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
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
    BrushMaterial {
        id: model1__tension5_material
        objectName: "_tension5"
        frameMaps: [{ colorMap: images__tension5_png_texture }]
    }
    BrushMaterial {
        id: model2_c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: model3_c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: model4_c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: model5_c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: model6_c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: model7_c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: model8_c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: model9_c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: model21_c1a3yellow_material
        objectName: "c1a3yellow"
        frameMaps: [{ colorMap: images_c1a3yellow_png_texture }]
    }
    BrushMaterial {
        id: model23_c1a3yellow_material
        objectName: "c1a3yellow"
        frameMaps: [{ colorMap: images_c1a3yellow_png_texture }]
    }
    BrushMaterial {
        id: model79_c1a3yellow_material
        objectName: "c1a3yellow"
        frameMaps: [{ colorMap: images_c1a3yellow_png_texture }]
    }
    BrushMaterial {
        id: introdr1c_material
        objectName: "introdr1c"
        frameMaps: [{ colorMap: images_introdr1c_png_texture }]
    }
    BrushMaterial {
        id: crate25_material
        objectName: "crate25"
        frameMaps: [{ colorMap: images_crate25_png_texture }]
    }
    BrushMaterial {
        id: subway_seat_material
        objectName: "subway_seat"
        frameMaps: [{ colorMap: images_subway_seat_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w1_material
        objectName: "c3a1_w1"
        frameMaps: [{ colorMap: images_c3a1_w1_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3_material
        objectName: "lab1_brd3"
        frameMaps: [{ colorMap: images_lab1_brd3_png_texture }]
    }
    BrushMaterial {
        id: introdr1b_material
        objectName: "introdr1b"
        frameMaps: [{ colorMap: images_introdr1b_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: subway_door_material
        objectName: "subway_door"
        frameMaps: [{ colorMap: images_subway_door_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: exit1_material
        objectName: "exit1"
        frameMaps: [{ colorMap: images_exit1_png_texture }]
    }
    BrushMaterial {
        id: generic025_material
        objectName: "generic025"
        frameMaps: [{ colorMap: images_generic025_png_texture }]
    }
    BrushMaterial {
        id: subwayfloor2_material
        objectName: "subwayfloor2"
        frameMaps: [{ colorMap: images_subwayfloor2_png_texture }]
    }
    BrushMaterial {
        id: subway_ceiling_material
        objectName: "subway_ceiling"
        frameMaps: [{ colorMap: images_subway_ceiling_png_texture }]
    }
    BrushMaterial {
        id: subway_floor1_material
        objectName: "subway_floor1"
        frameMaps: [{ colorMap: images_subway_floor1_png_texture }]
    }
    BrushMaterial {
        id: subway_inend_material
        objectName: "subway_inend"
        frameMaps: [{ colorMap: images_subway_inend_png_texture }]
    }
    BrushMaterial {
        id: subway_inpanel_material
        objectName: "subway_inpanel"
        frameMaps: [{ colorMap: images_subway_inpanel_png_texture }]
    }
    BrushMaterial {
        id: subway_seat2_material
        objectName: "subway_seat2"
        frameMaps: [{ colorMap: images_subway_seat2_png_texture }]
    }
    BrushMaterial {
        id: subway_lights_material
        objectName: "subway_lights"
        frameMaps: [{ colorMap: images_subway_lights_png_texture }]
    }
    BrushMaterial {
        id: crate22_material
        objectName: "crate22"
        frameMaps: [{ colorMap: images_crate22_png_texture }]
    }
    BrushMaterial {
        id: out_pav3_material
        objectName: "out_pav3"
        frameMaps: [{ colorMap: images_out_pav3_png_texture }]
    }
    BrushMaterial {
        id: out_w8dr1_material
        objectName: "out_w8dr1"
        frameMaps: [{ colorMap: images_out_w8dr1_png_texture }]
    }
    BrushMaterial {
        id: sign59_material
        objectName: "sign59"
        frameMaps: [{ colorMap: images_sign59_png_texture }]
    }
    BrushMaterial {
        id: stripes3_material
        objectName: "stripes3"
        frameMaps: [{ colorMap: images_stripes3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c1_material
        objectName: "tnnl_c1"
        frameMaps: [{ colorMap: images_tnnl_c1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w2c_material
        objectName: "tnnl_w2c"
        frameMaps: [{ colorMap: images_tnnl_w2c_png_texture }]
    }
    BrushMaterial {
        id: lab1_w2a_material
        objectName: "lab1_w2a"
        frameMaps: [{ colorMap: images_lab1_w2a_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5d_material
        objectName: "c3a1_w5d"
        frameMaps: [{ colorMap: images_c3a1_w5d_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w7_material
        objectName: "+0lab1_w7"
        frameMaps: [{ colorMap: images__0lab1_w7_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w7_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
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
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: _0out_w3_material
        objectName: "-0out_w3"
        frameMaps: [{ colorMap: images__0out_w3_png_texture }]
    }
    BrushMaterial {
        id: _2lab3_w6_material
        objectName: "-2lab3_w6"
        frameMaps: [{ colorMap: images__2lab3_w6_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: c0a0_track_material
        objectName: "c0a0_track"
        frameMaps: [{ colorMap: images_c0a0_track_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: chromebar_material
        objectName: "chromebar"
        frameMaps: [{ colorMap: images_chromebar_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: introdr1a_material
        objectName: "introdr1a"
        frameMaps: [{ colorMap: images_introdr1a_png_texture }]
    }
    BrushMaterial {
        id: introdr1d_material
        objectName: "introdr1d"
        frameMaps: [{ colorMap: images_introdr1d_png_texture }]
    }
    BrushMaterial {
        id: introdr1e_material
        objectName: "introdr1e"
        frameMaps: [{ colorMap: images_introdr1e_png_texture }]
    }
    BrushMaterial {
        id: lab1_c4003_material
        objectName: "lab1_c4003"
        frameMaps: [{ colorMap: images_lab1_c4003_png_texture }]
    }
    BrushMaterial {
        id: lab1_gdpnl5_material
        objectName: "lab1_gdpnl5"
        frameMaps: [{ colorMap: images_lab1_gdpnl5_png_texture }]
    }
    BrushMaterial {
        id: lab1_w1a_material
        objectName: "lab1_w1a"
        frameMaps: [{ colorMap: images_lab1_w1a_png_texture }]
    }
    BrushMaterial {
        id: lab1_w1c_material
        objectName: "lab1_w1c"
        frameMaps: [{ colorMap: images_lab1_w1c_png_texture }]
    }
    BrushMaterial {
        id: stripes5_material
        objectName: "stripes5"
        frameMaps: [{ colorMap: images_stripes5_png_texture }]
    }
    BrushMaterial {
        id: tnnl_gad3_material
        objectName: "tnnl_gad3"
        frameMaps: [{ colorMap: images_tnnl_gad3_png_texture }]
    }
    BrushMaterial {
        id: _spotred_material
        objectName: "~spotred"
        frameMaps: [{ colorMap: images__spotred_png_texture }]
    }
    BrushMaterial {
        id: out_wall10_material
        objectName: "out_wall10"
        frameMaps: [{ colorMap: images_out_wall10_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan5_material
        objectName: "trrm_pan5"
        frameMaps: [{ colorMap: images_trrm_pan5_png_texture }]
    }
    BrushMaterial {
        id: lab1_door2_material
        objectName: "lab1_door2"
        frameMaps: [{ colorMap: images_lab1_door2_png_texture }]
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
        id: ngin_front_material
        objectName: "ngin_front"
        frameMaps: [{ colorMap: images_ngin_front_png_texture }]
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
        id: _a_generic86b_material
        objectName: "+a~generic86b"
        frameMaps: [{ colorMap: images__a_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic86b_png_texture }]
    }
    BrushMaterial {
        id: _a_tnnl_lgt4_material
        objectName: "+a~tnnl_lgt4"
        frameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
    }

    // Nodes:
    Node {
        id: c0a0c_root
        objectName: "c0a0c_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c0a0c_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c0a0c
                castsShadows: false
                objectName: "c0a0c"
                source: "meshes/c0a0c_mesh.mesh"
                materials: [
                    _0lab1_w6_material,
                    _0lab1_w7_material,
                    _0_light4a_material,
                    _0_light6a_material,
                    _0_tnnl_lgt3_material,
                    _0_tnnl_lgt4_material,
                    _0out_w3_material,
                    _2lab3_w6_material,
                    black_material,
                    c0a0_track_material,
                    c3a1_nrc2b_material,
                    c3a1_w5d_material,
                    chromebar_material,
                    con1_wall01p_material,
                    introdr1a_material,
                    introdr1d_material,
                    introdr1e_material,
                    lab1_c4003_material,
                    lab1_gdpnl5_material,
                    lab1_w1a_material,
                    lab1_w1c_material,
                    lab1_w2a_material,
                    out_pav3_material,
                    out_w8dr1_material,
                    sign59_material,
                    stripes3_material,
                    tnnl_c1_material,
                    tnnl_flr4_material,
                    tnnl_w2c_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_tension5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension5_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__tension5_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            position: Qt.vector3d(-21.8, 17.28, 26.86)
            shape: MeshShape { source: "meshes/c3a1_nrc2b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_nrc2b_mesh.mesh"
                castsShadows: false
                materials: [
                    model2_c3a1_nrc2b_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            position: Qt.vector3d(-21.8, 17.28, 26.54)
            shape: MeshShape { source: "meshes/c3a1_nrc2b_mesh69.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_nrc2b_mesh69.mesh"
                castsShadows: false
                materials: [
                    model3_c3a1_nrc2b_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(-21.8, 17.28, 26.22)
            shape: MeshShape { source: "meshes/c3a1_nrc2b_mesh71.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_nrc2b_mesh71.mesh"
                castsShadows: false
                materials: [
                    model4_c3a1_nrc2b_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            position: Qt.vector3d(-21.8, 17.28, 25.9)
            shape: MeshShape { source: "meshes/c3a1_nrc2b_mesh73.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_nrc2b_mesh73.mesh"
                castsShadows: false
                materials: [
                    model5_c3a1_nrc2b_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(-21.8, 17.28, 25.58)
            shape: MeshShape { source: "meshes/c3a1_nrc2b_mesh75.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_nrc2b_mesh75.mesh"
                castsShadows: false
                materials: [
                    model6_c3a1_nrc2b_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(-21.8, 17.28, 25.26)
            shape: MeshShape { source: "meshes/c3a1_nrc2b_mesh77.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_nrc2b_mesh77.mesh"
                castsShadows: false
                materials: [
                    model7_c3a1_nrc2b_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            position: Qt.vector3d(-21.8, 17.28, 24.94)
            shape: MeshShape { source: "meshes/c3a1_nrc2b_mesh79.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_nrc2b_mesh79.mesh"
                castsShadows: false
                materials: [
                    model8_c3a1_nrc2b_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            position: Qt.vector3d(-21.8, 17.28, 24.66)
            shape: MeshShape { source: "meshes/c3a1_nrc2b_mesh81.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a1_nrc2b_mesh81.mesh"
                castsShadows: false
                materials: [
                    model9_c3a1_nrc2b_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    lab1_door2_material,
                    lab1_w1a_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/c1a3yellow_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a3yellow_mesh.mesh"
                castsShadows: false
                materials: [
                    model21_c1a3yellow_material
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
                    lab1_door2_material,
                    lab1_w1a_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/c1a3yellow_mesh115.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a3yellow_mesh115.mesh"
                castsShadows: false
                materials: [
                    model23_c1a3yellow_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            position: Qt.vector3d(-8.87, 12.43, -7.59)
            shape: MeshShape { source: "meshes/_24_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    ngin_cabfr_material,
                    ngin_cabrear_material,
                    ngin_front_material,
                    ngin_side_material,
                    ngin_top_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    con1_wall01p_material,
                    introdr1a_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            position: Qt.vector3d(-10.48, 12.66, -21.32)
            shape: MeshShape { source: "meshes/stripes5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/stripes5_mesh.mesh"
                castsShadows: false
                materials: [
                    stripes5_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_gad3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_gad3_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_gad3_material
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
                    _a_generic86b_material,
                    tnnl_gad3_material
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
                    tnnl_gad3_material,
                    _spotred_material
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
                    _a_generic86b_material,
                    tnnl_gad3_material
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
                    tnnl_gad3_material,
                    _spotred_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            position: Qt.vector3d(-7.6, 12.66, -17.23)
            shape: MeshShape { source: "meshes/stripes5_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/stripes5_mesh153.mesh"
                castsShadows: false
                materials: [
                    stripes5_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_gad3_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_gad3_mesh155.mesh"
                castsShadows: false
                materials: [
                    tnnl_gad3_material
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
                    _a_generic86b_material,
                    tnnl_gad3_material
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
                    tnnl_gad3_material,
                    _spotred_material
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
                    _a_generic86b_material,
                    tnnl_gad3_material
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
                    tnnl_gad3_material,
                    _spotred_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            position: Qt.vector3d(-8.87, 12.43, -8.78)
            shape: MeshShape { source: "meshes/_41_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_41_mesh.mesh"
                castsShadows: false
                materials: [
                    chromebar_material,
                    ngin_side_material,
                    out_wall10_material,
                    trrm_pan5_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            position: Qt.vector3d(-8.87, 12.43, -11.29)
            shape: MeshShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    chromebar_material,
                    ngin_side_material,
                    out_wall10_material,
                    trrm_pan5_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: ConvexHullShape { source: "meshes/c3a1_w1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c3a1_w1_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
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
                    c3a1_w1_material,
                    introdr1a_material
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
                    c3a1_w1_material,
                    introdr1a_material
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
                    c3a1_w1_material,
                    introdr1b_material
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
                    crete4_flr01_material,
                    _light3c_material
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
                    crete4_flr01_material,
                    _light3c_material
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
                    crete4_flr01_material,
                    _light3c_material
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
                    crete4_flr01_material,
                    _light3c_material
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
                    c3a1_w1_material,
                    introdr1b_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            position: Qt.vector3d(-5.23, 13.91, -4.48)
            shape: MeshShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    introdr1c_material,
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            position: Qt.vector3d(-2.5, 11.06, -4.49)
            shape: MeshShape { source: "meshes/_54_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    introdr1c_material,
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            position: Qt.vector3d(0.23, 13.91, -4.48)
            shape: MeshShape { source: "meshes/_55_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    introdr1c_material,
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: ConvexHullShape { source: "meshes/c3a1_w1_mesh215.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c3a1_w1_mesh215.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    _a_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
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
                    c3a1_w1_material,
                    introdr1a_material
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
                    c3a1_w1_material,
                    introdr1a_material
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
                    c3a1_w1_material,
                    introdr1b_material
                ]
            }
        }
        Body {
            id: _69
            objectName: "_69"
            userData: world
            shape: MeshShape { source: "meshes/_69_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_69_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    introdr1b_material
                ]
            }
        }
        Body {
            id: _70
            objectName: "_70"
            userData: world
            position: Qt.vector3d(-20.11, 13.91, 36.16)
            shape: MeshShape { source: "meshes/_70_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_70_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    introdr1c_material,
                    introdr1e_material,
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _71
            objectName: "_71"
            userData: world
            position: Qt.vector3d(-20.11, 11.06, 33.43)
            shape: MeshShape { source: "meshes/_71_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_71_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    introdr1c_material,
                    introdr1e_material,
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _72
            objectName: "_72"
            userData: world
            position: Qt.vector3d(-20.11, 13.91, 30.7)
            shape: MeshShape { source: "meshes/_72_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_72_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a1_w1_material,
                    introdr1c_material,
                    introdr1e_material,
                    tnnl_flr4_material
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
                    con1_wall01p_material,
                    introdr1a_material
                ]
            }
        }
        Body {
            id: _74
            objectName: "_74"
            userData: world
            position: Qt.vector3d(26.37, -25.16, 30.54)
            shape: MeshShape { source: "meshes/_74_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_74_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    exit1_material,
                    generic025_material,
                    subwayfloor2_material,
                    subway_ceiling_material,
                    subway_door_material,
                    subway_floor1_material,
                    subway_inend_material,
                    subway_inpanel_material,
                    subway_lights_material,
                    subway_seat_material,
                    subway_seat2_material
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
                    c3a1_w1_material,
                    introdr1a_material,
                    introdr1c_material,
                    introdr1e_material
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
                    c3a1_w1_material,
                    introdr1b_material,
                    introdr1c_material,
                    introdr1e_material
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
                    c3a1_w1_material,
                    introdr1b_material,
                    introdr1c_material,
                    introdr1e_material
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
                    c3a1_w1_material,
                    introdr1a_material,
                    introdr1e_material
                ]
            }
        }
        Body {
            id: _79
            objectName: "_79"
            userData: world
            shape: MeshShape { source: "meshes/c1a3yellow_mesh285.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a3yellow_mesh285.mesh"
                castsShadows: false
                materials: [
                    model79_c1a3yellow_material
                ]
            }
        }
        Body {
            id: _80
            objectName: "_80"
            userData: world
            position: Qt.vector3d(-18.49, 12.36, -18.32)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(18.49, -12.36, 18.32)
                shape: ConvexHullShape { source: "meshes/_80_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(18.49, -12.36, 18.32)
                source: "meshes/_80_mesh.mesh"
                castsShadows: false
                materials: [
                    crate22_material,
                    crate25_material
                ]
            }
        }
        Body {
            id: _81
            objectName: "_81"
            userData: world
            position: Qt.vector3d(-17.81, 12.36, -18.64)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(17.81, -12.36, 18.64)
                shape: ConvexHullShape { source: "meshes/_81_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(17.81, -12.36, 18.64)
                source: "meshes/_81_mesh.mesh"
                castsShadows: false
                materials: [
                    crate22_material,
                    crate25_material
                ]
            }
        }
        Body {
            id: _82
            objectName: "_82"
            userData: world
            position: Qt.vector3d(-18.61, 12.36, -19.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(18.61, -12.36, 19.04)
                shape: ConvexHullShape { source: "meshes/_82_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(18.61, -12.36, 19.04)
                source: "meshes/_82_mesh.mesh"
                castsShadows: false
                materials: [
                    crate22_material,
                    crate25_material
                ]
            }
        }
        Body {
            id: _83
            objectName: "_83"
            userData: world
            position: Qt.vector3d(-18.36, 13.01, -18.6)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(18.36, -13.01, 18.6)
                shape: ConvexHullShape { source: "meshes/_83_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(18.36, -13.01, 18.6)
                source: "meshes/_83_mesh.mesh"
                castsShadows: false
                materials: [
                    crate22_material,
                    crate25_material
                ]
            }
        }
        Body {
            id: _84
            objectName: "_84"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd3_mesh299.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd3_mesh299.mesh"
                castsShadows: false
                materials: [
                    lab1_brd3_material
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
                    _0_tnnl_lgt4_material,
                    chromebar_material,
                    tnnl_flr4_material
                ]
            }
        }
    }

    // Animations:
}
