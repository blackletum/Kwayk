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
    // Resources
    Texture {
        id: images_sign86_png_texture
        objectName: "images/sign86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign86.png"
    }
    Texture {
        id: images_fifties_cmp2c_png_texture
        objectName: "images/fifties_cmp2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp2c.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_fifties_cmp3c_png_texture
        objectName: "images/fifties_cmp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3c.png"
    }
    Texture {
        id: images_generic101b2_png_texture
        objectName: "images/generic101b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101b2.png"
    }
    Texture {
        id: images_lab1_flr4c_png_texture
        objectName: "images/lab1_flr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_flr4c.png"
    }
    Texture {
        id: images_out_mud1_png_texture
        objectName: "images/out_mud1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_mud1.png"
    }
    Texture {
        id: images_bcrate09c_png_texture
        objectName: "images/bcrate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09c.png"
    }
    Texture {
        id: images_out_pav3_png_texture
        objectName: "images/out_pav3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pav3.png"
    }
    Texture {
        id: images_out_wall2c_png_texture
        objectName: "images/out_wall2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall2c.png"
    }
    Texture {
        id: images_bcrate09b_png_texture
        objectName: "images/bcrate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09b.png"
    }
    Texture {
        id: images_out_wall3a_png_texture
        objectName: "images/out_wall3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3a.png"
    }
    Texture {
        id: images_out_wall3b_png_texture
        objectName: "images/out_wall3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall3b.png"
    }
    Texture {
        id: images_bcrate09a_png_texture
        objectName: "images/bcrate09a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate09a.png"
    }
    Texture {
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
    }
    Texture {
        id: images_silo2_wet6_png_texture
        objectName: "images/silo2_wet6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet6.png"
    }
    Texture {
        id: images_tnnl_w4c_png_texture
        objectName: "images/tnnl_w4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4c.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images__alab1_w6_png_texture
        objectName: "images/+alab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w6.png"
    }
    Texture {
        id: images_glassblue1_png_texture
        objectName: "images/glassblue1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glassblue1.png"
    }
    Texture {
        id: images__grass2_png_texture
        objectName: "images/_grass2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grass2.png"
    }
    Texture {
        id: images__chainlink_png_texture
        objectName: "images/_chainlink.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_chainlink.png"
    }
    Texture {
        id: images_c2a4xc2_png_texture
        objectName: "images/c2a4xc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4xc2.png"
    }
    Texture {
        id: images_c2a4x_dr4_png_texture
        objectName: "images/c2a4x_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_dr4.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images_glassgreen_png_texture
        objectName: "images/glassgreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glassgreen.png"
    }
    Texture {
        id: images_c2a4e_w1c_png_texture
        objectName: "images/c2a4e_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1c.png"
    }
    Texture {
        id: images_elev1_trim_png_texture
        objectName: "images/elev1_trim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_trim.png"
    }
    Texture {
        id: images__0c2a4_pan2_png_texture
        objectName: "images/-0c2a4_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4_pan2.png"
    }
    Texture {
        id: images__alab1_w7_png_texture
        objectName: "images/+alab1_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w7.png"
    }
    Texture {
        id: images__0out_rk3_png_texture
        objectName: "images/-0out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk3.png"
    }
    Texture {
        id: images__2lab3_flr1b_png_texture
        objectName: "images/-2lab3_flr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2lab3_flr1b.png"
    }
    Texture {
        id: images_c2a4e_w1b_png_texture
        objectName: "images/c2a4e_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1b.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images_c2a4x_glu_png_texture
        objectName: "images/c2a4x_glu.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_glu.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_c2a4x_pan3_png_texture
        objectName: "images/c2a4x_pan3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_pan3.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_c2a4_pan2_png_texture
        objectName: "images/c2a4_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_pan2.png"
    }
    Texture {
        id: images__0button4_png_texture
        objectName: "images/+0button4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button4.png"
    }
    Texture {
        id: images_crete2_flr01_png_texture
        objectName: "images/crete2_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr01.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images__0lab1_w6_png_texture
        objectName: "images/+0lab1_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w6.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images__abutton4_png_texture
        objectName: "images/+abutton4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton4.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images__0lab1_w7_png_texture
        objectName: "images/+0lab1_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w7.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model2_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model3_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model4_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model5_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model6_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model7_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model8_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model9_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model10_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model17_glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: model20_glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    BrushMaterial {
        id: model21__chainlink_material
        objectName: "_chainlink"
        frameMaps: [{ colorMap: images__chainlink_png_texture }]
    }
    BrushMaterial {
        id: model22__chainlink_material
        objectName: "_chainlink"
        frameMaps: [{ colorMap: images__chainlink_png_texture }]
    }
    BrushMaterial {
        id: model23__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model24__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model25__grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: model35__0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: _0generic_113_material
        objectName: "+0generic_113"
        frameMaps: [{ colorMap: images__0generic_113_png_texture }]
        frameCount: 2
        alternateFrameMaps: [{ colorMap: images__ageneric_113_png_texture }]
        frameDuration: 100
    }
    BrushMaterial {
        id: _grass2_material
        objectName: "_grass2"
        frameMaps: [{ colorMap: images__grass2_png_texture }]
    }
    BrushMaterial {
        id: _0button4_material
        objectName: "+0button4"
        frameMaps: [{ colorMap: images__0button4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton4_png_texture }]
    }
    BrushMaterial {
        id: _chainlink_material
        objectName: "_chainlink"
        frameMaps: [{ colorMap: images__chainlink_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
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
        id: bcrate09c_material
        objectName: "bcrate09c"
        frameMaps: [{ colorMap: images_bcrate09c_png_texture }]
    }
    BrushMaterial {
        id: bcrate09b_material
        objectName: "bcrate09b"
        frameMaps: [{ colorMap: images_bcrate09b_png_texture }]
    }
    BrushMaterial {
        id: bcrate09a_material
        objectName: "bcrate09a"
        frameMaps: [{ colorMap: images_bcrate09a_png_texture }]
    }
    BrushMaterial {
        id: _alab1_w6_material
        objectName: "+alab1_w6"
        frameMaps: [{ colorMap: images__alab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: out_wall3b_material
        objectName: "out_wall3b"
        frameMaps: [{ colorMap: images_out_wall3b_png_texture }]
    }
    BrushMaterial {
        id: out_wall3a_material
        objectName: "out_wall3a"
        frameMaps: [{ colorMap: images_out_wall3a_png_texture }]
    }
    BrushMaterial {
        id: out_wall2c_material
        objectName: "out_wall2c"
        frameMaps: [{ colorMap: images_out_wall2c_png_texture }]
    }
    BrushMaterial {
        id: out_pav3_material
        objectName: "out_pav3"
        frameMaps: [{ colorMap: images_out_pav3_png_texture }]
    }
    BrushMaterial {
        id: out_mud1_material
        objectName: "out_mud1"
        frameMaps: [{ colorMap: images_out_mud1_png_texture }]
    }
    BrushMaterial {
        id: lab1_flr4c_material
        objectName: "lab1_flr4c"
        frameMaps: [{ colorMap: images_lab1_flr4c_png_texture }]
    }
    BrushMaterial {
        id: generic101b2_material
        objectName: "generic101b2"
        frameMaps: [{ colorMap: images_generic101b2_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3c_material
        objectName: "fifties_cmp3c"
        frameMaps: [{ colorMap: images_fifties_cmp3c_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp2c_material
        objectName: "fifties_cmp2c"
        frameMaps: [{ colorMap: images_fifties_cmp2c_png_texture }]
    }
    BrushMaterial {
        id: elev1_trim_material
        objectName: "elev1_trim"
        frameMaps: [{ colorMap: images_elev1_trim_png_texture }]
    }
    BrushMaterial {
        id: sign86_material
        objectName: "sign86"
        frameMaps: [{ colorMap: images_sign86_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr01_material
        objectName: "crete2_flr01"
        frameMaps: [{ colorMap: images_crete2_flr01_png_texture }]
    }
    BrushMaterial {
        id: c2a4_pan2_material
        objectName: "c2a4_pan2"
        frameMaps: [{ colorMap: images_c2a4_pan2_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_pan3_material
        objectName: "c2a4x_pan3"
        frameMaps: [{ colorMap: images_c2a4x_pan3_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_glu_material
        objectName: "c2a4x_glu"
        frameMaps: [{ colorMap: images_c2a4x_glu_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: _2lab3_flr1b_material
        objectName: "-2lab3_flr1b"
        frameMaps: [{ colorMap: images__2lab3_flr1b_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4_pan2_material
        objectName: "-0c2a4_pan2"
        frameMaps: [{ colorMap: images__0c2a4_pan2_png_texture }]
    }
    BrushMaterial {
        id: _alab1_w7_material
        objectName: "+alab1_w7"
        frameMaps: [{ colorMap: images__alab1_w7_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0lab1_w7_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w6_material
        objectName: "+0lab1_w6"
        frameMaps: [{ colorMap: images__0lab1_w6_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w6_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1c_material
        objectName: "c2a4e_w1c"
        frameMaps: [{ colorMap: images_c2a4e_w1c_png_texture }]
    }
    BrushMaterial {
        id: _a_generic86_material
        objectName: "+a~generic86"
        frameMaps: [{ colorMap: images__a_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic86_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_dr4_material
        objectName: "c2a4x_dr4"
        frameMaps: [{ colorMap: images_c2a4x_dr4_png_texture }]
    }
    BrushMaterial {
        id: c2a4xc2_material
        objectName: "c2a4xc2"
        frameMaps: [{ colorMap: images_c2a4xc2_png_texture }]
    }
    BrushMaterial {
        id: glassblue1_material
        objectName: "glassblue1"
        frameMaps: [{ colorMap: images_glassblue1_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: tnnl_w4c_material
        objectName: "tnnl_w4c"
        frameMaps: [{ colorMap: images_tnnl_w4c_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet6_material
        objectName: "silo2_wet6"
        frameMaps: [{ colorMap: images_silo2_wet6_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a4g_root
        objectName: "c2a4g_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a4g_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a4g
                castsShadows: false
                objectName: "c2a4g"
                source: "meshes/c2a4g_mesh.mesh"
                materials: [
                    _0generic_113_material,
                    _0lab1_w6_material,
                    _0_fifties_lgt2_material,
                    _alab1_w7_material,
                    _0c2a4_pan2_material,
                    _0out_rk3_material,
                    _2lab3_flr1b_material,
                    c2a4e_w1b_material,
                    c2a4x_glu_material,
                    c2a4x_pan3_material,
                    c2a4_pan2_material,
                    crete2_flr01_material,
                    crete3_flr04_material,
                    elev1_trim_material,
                    fifties_cmp2c_material,
                    fifties_cmp3b_material,
                    fifties_cmp3c_material,
                    generic101b2_material,
                    lab1_flr4c_material,
                    out_mud1_material,
                    out_pav3_material,
                    out_wall2c_material,
                    out_wall3a_material,
                    out_wall3b_material,
                    sign86_material,
                    silo2_wet6_material,
                    tnnl_w4c_material,
                    sky_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_glassblue1_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh65.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh65.mesh"
                castsShadows: false
                materials: [
                    model2_glassblue1_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh67.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh67.mesh"
                castsShadows: false
                materials: [
                    model3_glassblue1_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh69.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh69.mesh"
                castsShadows: false
                materials: [
                    model4_glassblue1_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh71.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh71.mesh"
                castsShadows: false
                materials: [
                    model5_glassblue1_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh73.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh73.mesh"
                castsShadows: false
                materials: [
                    model6_glassblue1_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh75.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh75.mesh"
                castsShadows: false
                materials: [
                    model7_glassblue1_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh77.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh77.mesh"
                castsShadows: false
                materials: [
                    model8_glassblue1_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh79.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh79.mesh"
                castsShadows: false
                materials: [
                    model9_glassblue1_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh81.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh81.mesh"
                castsShadows: false
                materials: [
                    model10_glassblue1_material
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
                    c2a4xc2_material,
                    c2a4x_dr4_material,
                    c2a4x_glu_material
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
                    c2a4xc2_material,
                    c2a4x_dr4_material,
                    c2a4x_glu_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            position: Qt.vector3d(10.88, 1.68, 0)
            shape: MeshShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    _a_generic86_material,
                    _2lab3_flr1b_material,
                    c2a4e_w1c_material,
                    out_wall2c_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: ConvexHullShape { source: "meshes/_14_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_14_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: ConvexHullShape { source: "meshes/_15_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_15_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: ConvexHullShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            position: Qt.vector3d(10.88, 1.98, 0)
            shape: MeshShape { source: "meshes/glassgreen_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassgreen_mesh.mesh"
                castsShadows: false
                materials: [
                    model17_glassgreen_material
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
                    c2a4xc2_material,
                    c2a4x_dr4_material,
                    c2a4x_glu_material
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
                    c2a4xc2_material,
                    c2a4x_dr4_material,
                    c2a4x_glu_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/glassblue1_mesh113.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassblue1_mesh113.mesh"
                castsShadows: false
                materials: [
                    model20_glassblue1_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/_chainlink_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_chainlink_mesh.mesh"
                castsShadows: false
                materials: [
                    model21__chainlink_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_chainlink_mesh119.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_chainlink_mesh119.mesh"
                castsShadows: false
                materials: [
                    model22__chainlink_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/_grass2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grass2_mesh.mesh"
                castsShadows: false
                materials: [
                    model23__grass2_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/_grass2_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grass2_mesh125.mesh"
                castsShadows: false
                materials: [
                    model24__grass2_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/_grass2_mesh127.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grass2_mesh127.mesh"
                castsShadows: false
                materials: [
                    model25__grass2_material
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
            shape: MeshShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material,
                    generic101b2_material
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
                    fifties_cmp3c_material,
                    generic101b2_material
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
                    _alab1_w6_material,
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/fifties_cmp3c_mesh141.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/fifties_cmp3c_mesh141.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3c_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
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
                    bcrate09a_material,
                    bcrate09b_material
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
                    bcrate09a_material,
                    bcrate09b_material,
                    bcrate09c_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/_0out_rk3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_rk3_mesh.mesh"
                castsShadows: false
                materials: [
                    model35__0out_rk3_material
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
                    bcrate09b_material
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
                    bcrate09a_material,
                    bcrate09b_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    crate09_material,
                    crate09b_material,
                    crate09c_material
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
                    _0button4_material,
                    fifties_cmp3b_material
                ]
            }
        }
    }

    // Animations:
}
