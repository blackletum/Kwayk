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
    // Resources
    Texture {
        id: images_c3a2sign42_png_texture
        objectName: "images/c3a2sign42.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign42.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images_lab1_dr5b_png_texture
        objectName: "images/lab1_dr5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_dr5b.png"
    }
    Texture {
        id: images_lab1_c4003_png_texture
        objectName: "images/lab1_c4003.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_c4003.png"
    }
    Texture {
        id: images_lab1_brd10_png_texture
        objectName: "images/lab1_brd10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd10.png"
    }
    Texture {
        id: images_lab1_bluxflr1b_png_texture
        objectName: "images/lab1_bluxflr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_bluxflr1b.png"
    }
    Texture {
        id: images_lab1_bluxc1_png_texture
        objectName: "images/lab1_bluxc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_bluxc1.png"
    }
    Texture {
        id: images_generic027_png_texture
        objectName: "images/generic027.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic027.png"
    }
    Texture {
        id: images_generic015_png_texture
        objectName: "images/generic015.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015.png"
    }
    Texture {
        id: images_c3a2_telepad_png_texture
        objectName: "images/c3a2_telepad.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_telepad.png"
    }
    Texture {
        id: images_c3a2_light2_png_texture
        objectName: "images/c3a2_light2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_light2.png"
    }
    Texture {
        id: images_c3a2_ceil_png_texture
        objectName: "images/c3a2_ceil.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_ceil.png"
    }
    Texture {
        id: images_lab1_stair1b_png_texture
        objectName: "images/lab1_stair1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair1b.png"
    }
    Texture {
        id: images_c3a2sign35_png_texture
        objectName: "images/c3a2sign35.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign35.png"
    }
    Texture {
        id: images_c3a2sign30_png_texture
        objectName: "images/c3a2sign30.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign30.png"
    }
    Texture {
        id: images_c3a2sign26_png_texture
        objectName: "images/c3a2sign26.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign26.png"
    }
    Texture {
        id: images_c3a2sign25_png_texture
        objectName: "images/c3a2sign25.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign25.png"
    }
    Texture {
        id: images_c3a2sign24_png_texture
        objectName: "images/c3a2sign24.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign24.png"
    }
    Texture {
        id: images_c3a2b_reac4_png_texture
        objectName: "images/c3a2b_reac4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac4.png"
    }
    Texture {
        id: images_c3a2b_reac3b_png_texture
        objectName: "images/c3a2b_reac3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac3b.png"
    }
    Texture {
        id: images_c3a2b_reac3_png_texture
        objectName: "images/c3a2b_reac3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac3.png"
    }
    Texture {
        id: images_c3a2b_reac2e2_png_texture
        objectName: "images/c3a2b_reac2e2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac2e2.png"
    }
    Texture {
        id: images_c3a2b_reac2c_png_texture
        objectName: "images/c3a2b_reac2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac2c.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images__ac3a2status_png_texture
        objectName: "images/+ac3a2status.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ac3a2status.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images__ladder2_png_texture
        objectName: "images/_ladder2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2.png"
    }
    Texture {
        id: images__grate2a_png_texture
        objectName: "images/_grate2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2a.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_c3a2a_tnk3b_png_texture
        objectName: "images/c3a2a_tnk3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_tnk3b.png"
    }
    Texture {
        id: images_c1a1w1d_png_texture
        objectName: "images/c1a1w1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1d.png"
    }
    Texture {
        id: images_lab1_dr5a_png_texture
        objectName: "images/lab1_dr5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_dr5a.png"
    }
    Texture {
        id: images__grate3b_png_texture
        objectName: "images/_grate3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3b.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images__waterblue_png_texture
        objectName: "images/!waterblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!waterblue.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__spotblue_png_texture
        objectName: "images/~spotblue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotblue.png"
    }
    Texture {
        id: images_white_png_texture
        objectName: "images/white.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/white.png"
    }
    Texture {
        id: images_stripes5_png_texture
        objectName: "images/stripes5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes5.png"
    }
    Texture {
        id: images_stripes4_png_texture
        objectName: "images/stripes4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes4.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_lab1_w8a2_png_texture
        objectName: "images/lab1_w8a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w8a2.png"
    }
    Texture {
        id: images_lab1_w4_png_texture
        objectName: "images/lab1_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w4.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_c3a2b_reac1_png_texture
        objectName: "images/c3a2b_reac1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac1.png"
    }
    Texture {
        id: images_c3a1_gear1_png_texture
        objectName: "images/c3a1_gear1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_gear1.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images_c2a4e_w1_png_texture
        objectName: "images/c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1.png"
    }
    Texture {
        id: images_c3a2a_pipe2_png_texture
        objectName: "images/c3a2a_pipe2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_pipe2.png"
    }
    Texture {
        id: images_c3a2a_w1_png_texture
        objectName: "images/c3a2a_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1.png"
    }
    Texture {
        id: images_c1a1w1n_png_texture
        objectName: "images/c1a1w1n.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1n.png"
    }
    Texture {
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images_c3a2a_w1g_png_texture
        objectName: "images/c3a2a_w1g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1g.png"
    }
    Texture {
        id: images_c1a0_labflrd_png_texture
        objectName: "images/c1a0_labflrd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflrd.png"
    }
    Texture {
        id: images_c3a2b_reac_png_texture
        objectName: "images/c3a2b_reac.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac.png"
    }
    Texture {
        id: images__0_metalstch2_png_texture
        objectName: "images/+0~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~metalstch2.png"
    }
    Texture {
        id: images_air_c1_png_texture
        objectName: "images/air_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/air_c1.png"
    }
    Texture {
        id: images_c3a2b_reac1b_png_texture
        objectName: "images/c3a2b_reac1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac1b.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images_c3a2b_reac2b_png_texture
        objectName: "images/c3a2b_reac2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac2b.png"
    }
    Texture {
        id: images_c3a2b_reac1c_png_texture
        objectName: "images/c3a2b_reac1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac1c.png"
    }
    Texture {
        id: images__0lab3_w6_png_texture
        objectName: "images/-0lab3_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0lab3_w6.png"
    }
    Texture {
        id: images_c3a2b_reac2_png_texture
        objectName: "images/c3a2b_reac2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac2.png"
    }
    Texture {
        id: images_c3a2b_reac1d_png_texture
        objectName: "images/c3a2b_reac1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2b_reac1d.png"
    }
    Texture {
        id: images__2lab3_w6_png_texture
        objectName: "images/-2lab3_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2lab3_w6.png"
    }
    Texture {
        id: images__1lab3_w6_png_texture
        objectName: "images/-1lab3_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1lab3_w6.png"
    }
    Texture {
        id: images__0c3a2status_png_texture
        objectName: "images/+0c3a2status.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0c3a2status.png"
    }
    Texture {
        id: images__arecharge_png_texture
        objectName: "images/+arecharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+arecharge.png"
    }
    Texture {
        id: images__a_light5a_png_texture
        objectName: "images/+a~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light5a.png"
    }
    Texture {
        id: images__a_metalstch2_png_texture
        objectName: "images/+a~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~metalstch2.png"
    }
    Texture {
        id: images__a_tnnl_lgt4_png_texture
        objectName: "images/+a~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt4.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model8_lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: model8__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model9_lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: model9__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model10__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model11_lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: model11__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model12_lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: model12__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model15__grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    BrushMaterial {
        id: model16__grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    BrushMaterial {
        id: model21__0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: model24_c3a2a_tnk3b_material
        objectName: "c3a2a_tnk3b"
        frameMaps: [{ colorMap: images_c3a2a_tnk3b_png_texture }]
    }
    BrushMaterial {
        id: model25_c3a2a_tnk3b_material
        objectName: "c3a2a_tnk3b"
        frameMaps: [{ colorMap: images_c3a2a_tnk3b_png_texture }]
    }
    BrushMaterial {
        id: model28__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model34_c3a2a_tnk3b_material
        objectName: "c3a2a_tnk3b"
        frameMaps: [{ colorMap: images_c3a2a_tnk3b_png_texture }]
    }
    BrushMaterial {
        id: model36_c3a2a_tnk3b_material
        objectName: "c3a2a_tnk3b"
        frameMaps: [{ colorMap: images_c3a2a_tnk3b_png_texture }]
    }
    BrushMaterial {
        id: model37_c3a2a_tnk3b_material
        objectName: "c3a2a_tnk3b"
        frameMaps: [{ colorMap: images_c3a2a_tnk3b_png_texture }]
    }
    BrushMaterial {
        id: model40__0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: model40_c3a2a_w1_material
        objectName: "c3a2a_w1"
        frameMaps: [{ colorMap: images_c3a2a_w1_png_texture }]
    }
    BrushMaterial {
        id: model40_lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: model40_lab1_brd10_material
        objectName: "lab1_brd10"
        frameMaps: [{ colorMap: images_lab1_brd10_png_texture }]
    }
    BrushMaterial {
        id: model40_lab1_c4003_material
        objectName: "lab1_c4003"
        frameMaps: [{ colorMap: images_lab1_c4003_png_texture }]
    }
    BrushMaterial {
        id: model40_lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: model40_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model40__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model42_lab1_brd10_material
        objectName: "lab1_brd10"
        frameMaps: [{ colorMap: images_lab1_brd10_png_texture }]
    }
    BrushMaterial {
        id: model42__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model44_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: _a_generic65_material
        objectName: "+a~generic65"
        frameMaps: [{ colorMap: images__a_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic65_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_tnk3b_material
        objectName: "c3a2a_tnk3b"
        frameMaps: [{ colorMap: images_c3a2a_tnk3b_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: _grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    BrushMaterial {
        id: _0lab3_w6_material
        objectName: "-0lab3_w6"
        frameMaps: [{ colorMap: images__0lab3_w6_png_texture }]
    }
    BrushMaterial {
        id: lab1_dr5a_material
        objectName: "lab1_dr5a"
        frameMaps: [{ colorMap: images_lab1_dr5a_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac2c_material
        objectName: "c3a2b_reac2c"
        frameMaps: [{ colorMap: images_c3a2b_reac2c_png_texture }]
    }
    BrushMaterial {
        id: _0_generic65_material
        objectName: "+0~generic65"
        frameMaps: [{ colorMap: images__0_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic65_png_texture }]
    }
    BrushMaterial {
        id: _ac3a2status_material
        objectName: "+ac3a2status"
        frameMaps: [{ colorMap: images__ac3a2status_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0c3a2status_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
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
        id: _0_metalstch2_material
        objectName: "+0~metalstch2"
        frameMaps: [{ colorMap: images__0_metalstch2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_metalstch2_png_texture }]
    }
    BrushMaterial {
        id: glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: _ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: _grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign35_material
        objectName: "c3a2sign35"
        frameMaps: [{ colorMap: images_c3a2sign35_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1_material
        objectName: "c3a2a_w1"
        frameMaps: [{ colorMap: images_c3a2a_w1_png_texture }]
    }
    BrushMaterial {
        id: lab1_bluxflr1b_material
        objectName: "lab1_bluxflr1b"
        frameMaps: [{ colorMap: images_lab1_bluxflr1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1g_material
        objectName: "c3a2a_w1g"
        frameMaps: [{ colorMap: images_c3a2a_w1g_png_texture }]
    }
    BrushMaterial {
        id: generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: generic015_material
        objectName: "generic015"
        frameMaps: [{ colorMap: images_generic015_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac_material
        objectName: "c3a2b_reac"
        frameMaps: [{ colorMap: images_c3a2b_reac_png_texture }]
    }
    BrushMaterial {
        id: c3a2_telepad_material
        objectName: "c3a2_telepad"
        frameMaps: [{ colorMap: images_c3a2_telepad_png_texture }]
    }
    BrushMaterial {
        id: c3a2_light2_material
        objectName: "c3a2_light2"
        frameMaps: [{ colorMap: images_c3a2_light2_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac1_material
        objectName: "c3a2b_reac1"
        frameMaps: [{ colorMap: images_c3a2b_reac1_png_texture }]
    }
    BrushMaterial {
        id: c3a2_ceil_material
        objectName: "c3a2_ceil"
        frameMaps: [{ colorMap: images_c3a2_ceil_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign42_material
        objectName: "c3a2sign42"
        frameMaps: [{ colorMap: images_c3a2sign42_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac1b_material
        objectName: "c3a2b_reac1b"
        frameMaps: [{ colorMap: images_c3a2b_reac1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd10_material
        objectName: "lab1_brd10"
        frameMaps: [{ colorMap: images_lab1_brd10_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign30_material
        objectName: "c3a2sign30"
        frameMaps: [{ colorMap: images_c3a2sign30_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac1c_material
        objectName: "c3a2b_reac1c"
        frameMaps: [{ colorMap: images_c3a2b_reac1c_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign26_material
        objectName: "c3a2sign26"
        frameMaps: [{ colorMap: images_c3a2sign26_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign25_material
        objectName: "c3a2sign25"
        frameMaps: [{ colorMap: images_c3a2sign25_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac1d_material
        objectName: "c3a2b_reac1d"
        frameMaps: [{ colorMap: images_c3a2b_reac1d_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign24_material
        objectName: "c3a2sign24"
        frameMaps: [{ colorMap: images_c3a2sign24_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac4_material
        objectName: "c3a2b_reac4"
        frameMaps: [{ colorMap: images_c3a2b_reac4_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac2_material
        objectName: "c3a2b_reac2"
        frameMaps: [{ colorMap: images_c3a2b_reac2_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac3b_material
        objectName: "c3a2b_reac3b"
        frameMaps: [{ colorMap: images_c3a2b_reac3b_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac3_material
        objectName: "c3a2b_reac3"
        frameMaps: [{ colorMap: images_c3a2b_reac3_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac2b_material
        objectName: "c3a2b_reac2b"
        frameMaps: [{ colorMap: images_c3a2b_reac2b_png_texture }]
    }
    BrushMaterial {
        id: c3a2b_reac2e2_material
        objectName: "c3a2b_reac2e2"
        frameMaps: [{ colorMap: images_c3a2b_reac2e2_png_texture }]
    }
    BrushMaterial {
        id: stripes4_material
        objectName: "stripes4"
        frameMaps: [{ colorMap: images_stripes4_png_texture }]
    }
    BrushMaterial {
        id: _1lab3_w6_material
        objectName: "-1lab3_w6"
        frameMaps: [{ colorMap: images__1lab3_w6_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    WaterMaterial {
        id: _waterblue_material
        objectName: "!waterblue"
        colorMap: images__waterblue_png_texture
        waterColor: "#3d626e"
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
        id: _spotblue_material
        objectName: "~spotblue"
        frameMaps: [{ colorMap: images__spotblue_png_texture }]
    }
    BrushMaterial {
        id: air_c1_material
        objectName: "air_c1"
        frameMaps: [{ colorMap: images_air_c1_png_texture }]
    }
    BrushMaterial {
        id: white_material
        objectName: "white"
        frameMaps: [{ colorMap: images_white_png_texture }]
    }
    BrushMaterial {
        id: stripes5_material
        objectName: "stripes5"
        frameMaps: [{ colorMap: images_stripes5_png_texture }]
    }
    BrushMaterial {
        id: c1a0_labflrd_material
        objectName: "c1a0_labflrd"
        frameMaps: [{ colorMap: images_c1a0_labflrd_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1n_material
        objectName: "c1a1w1n"
        frameMaps: [{ colorMap: images_c1a1w1n_png_texture }]
    }
    BrushMaterial {
        id: lab1_w8a2_material
        objectName: "lab1_w8a2"
        frameMaps: [{ colorMap: images_lab1_w8a2_png_texture }]
    }
    BrushMaterial {
        id: lab1_w4_material
        objectName: "lab1_w4"
        frameMaps: [{ colorMap: images_lab1_w4_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1_material
        objectName: "c2a4e_w1"
        frameMaps: [{ colorMap: images_c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair1b_material
        objectName: "lab1_stair1b"
        frameMaps: [{ colorMap: images_lab1_stair1b_png_texture }]
    }
    BrushMaterial {
        id: c3a1_gear1_material
        objectName: "c3a1_gear1"
        frameMaps: [{ colorMap: images_c3a1_gear1_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: lab1_dr5b_material
        objectName: "lab1_dr5b"
        frameMaps: [{ colorMap: images_lab1_dr5b_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_pipe2_material
        objectName: "c3a2a_pipe2"
        frameMaps: [{ colorMap: images_c3a2a_pipe2_png_texture }]
    }
    BrushMaterial {
        id: lab1_c4003_material
        objectName: "lab1_c4003"
        frameMaps: [{ colorMap: images_lab1_c4003_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c3a2b_root
        objectName: "c3a2b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c3a2b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c3a2b
                castsShadows: false
                objectName: "c3a2b"
                source: "meshes/c3a2b_mesh.mesh"
                materials: [
                    _0_generic65_material,
                    _0_light5a_material,
                    _0_metalstch2_material,
                    _0_tnnl_lgt4_material,
                    _a_generic65_material,
                    _0lab3_w6_material,
                    _1lab3_w6_material,
                    _2lab3_w6_material,
                    air_c1_material,
                    c1a0_labflrd_material,
                    c1a1w1n_material,
                    c2a4e_w1_material,
                    c3a1_gear1_material,
                    c3a2a_pipe2_material,
                    c3a2a_w1_material,
                    c3a2a_w1g_material,
                    c3a2b_reac_material,
                    c3a2b_reac1_material,
                    c3a2b_reac1b_material,
                    c3a2b_reac1c_material,
                    c3a2b_reac1d_material,
                    c3a2b_reac2_material,
                    c3a2b_reac2b_material,
                    c3a2b_reac2c_material,
                    c3a2b_reac2e2_material,
                    c3a2b_reac3_material,
                    c3a2b_reac3b_material,
                    c3a2b_reac4_material,
                    c3a2sign24_material,
                    c3a2sign25_material,
                    c3a2sign26_material,
                    c3a2sign30_material,
                    c3a2sign35_material,
                    c3a2sign42_material,
                    c3a2_ceil_material,
                    c3a2_light2_material,
                    c3a2_telepad_material,
                    generic015_material,
                    generic027_material,
                    lab1_bluxc1_material,
                    lab1_bluxflr1b_material,
                    lab1_brd10_material,
                    lab1_c4003_material,
                    lab1_dr5b_material,
                    lab1_panel1d_material,
                    lab1_stair1b_material,
                    lab1_stair2b_material,
                    lab1_w4_material,
                    lab1_w8a2_material,
                    stripes2_material,
                    stripes4_material,
                    stripes5_material,
                    white_material,
                    _spotblue_material,
                    black_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: ConvexHullShape { source: "meshes/_waterblue_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_waterblue_mesh.mesh"
                castsShadows: false
                materials: [
                    _waterblue_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: ConvexHullShape { source: "meshes/_waterblue_mesh119.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_waterblue_mesh119.mesh"
                castsShadows: false
                materials: [
                    _waterblue_material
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
            shape: MeshShape { source: "meshes/_8_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_8_mesh.mesh"
                castsShadows: false
                materials: [
                    model8_lab1_bluxc1_material,
                    model8__ladder1_material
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
                    model9_lab1_bluxc1_material,
                    model9__ladder1_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    model10__ladder1_material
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
                    model11_lab1_bluxc1_material,
                    model11__ladder1_material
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
                    model12_lab1_bluxc1_material,
                    model12__ladder1_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: ConvexHullShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: ConvexHullShape { source: "meshes/_waterblue_mesh147.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_waterblue_mesh147.mesh"
                castsShadows: false
                materials: [
                    _waterblue_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_grate3b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3b_mesh.mesh"
                castsShadows: false
                materials: [
                    model15__grate3b_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_grate3b_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3b_mesh153.mesh"
                castsShadows: false
                materials: [
                    model16__grate3b_material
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
                    lab1_dr5a_material,
                    lab1_w8a2_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            position: Qt.vector3d(0, -3.52, 0)
            shape: MeshShape { source: "meshes/c3a2b_reac_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a2b_reac_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a2b_reac_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            position: Qt.vector3d(0, -3.52, 0)
            shape: MeshShape { source: "meshes/c3a2b_reac_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a2b_reac_mesh163.mesh"
                castsShadows: false
                materials: [
                    c3a2b_reac_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/_0_tnnl_lgt4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0_tnnl_lgt4_mesh.mesh"
                castsShadows: false
                materials: [
                    model21__0_tnnl_lgt4_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            position: Qt.vector3d(2.97, -4.55, 0.45)
            shape: MeshShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material,
                    c3a2a_tnk3b_material,
                    drkmtlt_bord11_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(-2.97, -4.55, 0.45)
            shape: MeshShape { source: "meshes/_23_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a1w1d_material,
                    c3a2a_tnk3b_material,
                    drkmtlt_bord11_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            position: Qt.vector3d(-1.52, 1.6, 1.44)
            shape: MeshShape { source: "meshes/c3a2a_tnk3b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a2a_tnk3b_mesh.mesh"
                castsShadows: false
                materials: [
                    model24_c3a2a_tnk3b_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(-1.52, 6.72, -0.32)
            shape: MeshShape { source: "meshes/c3a2a_tnk3b_mesh179.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a2a_tnk3b_mesh179.mesh"
                castsShadows: false
                materials: [
                    model25_c3a2a_tnk3b_material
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
            shape: MeshShape { source: "meshes/_grate2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh.mesh"
                castsShadows: false
                materials: [
                    model28__grate2a_material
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
            shape: MeshShape { source: "meshes/_30_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a2_ceil_material,
                    lab1_bluxc1_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: ConvexHullShape { source: "meshes/_waterblue_mesh193.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_waterblue_mesh193.mesh"
                castsShadows: false
                materials: [
                    _waterblue_material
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
                    aaatrigger_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            position: Qt.vector3d(-2.48, 6.72, -0.32)
            shape: MeshShape { source: "meshes/c3a2a_tnk3b_mesh199.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a2a_tnk3b_mesh199.mesh"
                castsShadows: false
                materials: [
                    model34_c3a2a_tnk3b_material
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
                    lab1_dr5b_material,
                    lab1_w4_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            position: Qt.vector3d(-1.52, 6.72, 0.56)
            shape: MeshShape { source: "meshes/c3a2a_tnk3b_mesh203.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a2a_tnk3b_mesh203.mesh"
                castsShadows: false
                materials: [
                    model36_c3a2a_tnk3b_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            position: Qt.vector3d(-2.48, 6.72, 0.56)
            shape: MeshShape { source: "meshes/c3a2a_tnk3b_mesh205.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c3a2a_tnk3b_mesh205.mesh"
                castsShadows: false
                materials: [
                    model37_c3a2a_tnk3b_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: ConvexHullShape { source: "meshes/_38_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
                    model40__0_light5a_material,
                    model40_c3a2a_w1_material,
                    model40_lab1_bluxc1_material,
                    model40_lab1_brd10_material,
                    model40_lab1_c4003_material,
                    model40_lab1_stair2b_material,
                    model40_stripes2_material,
                    model40__grate2a_material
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
            shape: MeshShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    model42_lab1_brd10_material,
                    model42__ladder2_material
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
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model44_glass_med_material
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
            shape: MeshShape { source: "meshes/_48_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_48_mesh.mesh"
                castsShadows: false
                materials: [
                    _0recharge_material,
                    rechargeedge1_material,
                    black_material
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
                    c3a2b_reac_material,
                    c3a2b_reac2b_material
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
                    c3a2b_reac_material,
                    c3a2b_reac2b_material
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
                    c3a2b_reac_material,
                    c3a2b_reac2b_material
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
                    _ac3a2status_material,
                    generic027_material,
                    lab1_w8a2_material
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
                    _ac3a2status_material,
                    generic027_material,
                    lab1_w8a2_material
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
    }

    // Animations:
}
