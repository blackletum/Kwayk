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
    // Resources
    Texture {
        id: images_tnnl_c1_png_texture
        objectName: "images/tnnl_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c1.png"
    }
    Texture {
        id: images_c1a4_silo1_png_texture
        objectName: "images/c1a4_silo1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo1.png"
    }
    Texture {
        id: images_c1a4_silo2_png_texture
        objectName: "images/c1a4_silo2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo2.png"
    }
    Texture {
        id: images_c1a4_silo3_png_texture
        objectName: "images/c1a4_silo3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo3.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
    }
    Texture {
        id: images_drkmtlt_wall010_png_texture
        objectName: "images/drkmtlt_wall010.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_wall010.png"
    }
    Texture {
        id: images_elev2_flr_png_texture
        objectName: "images/elev2_flr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_flr.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_generic015v3_png_texture
        objectName: "images/generic015v3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v3.png"
    }
    Texture {
        id: images_generic036_png_texture
        objectName: "images/generic036.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic036.png"
    }
    Texture {
        id: images_generic111b_png_texture
        objectName: "images/generic111b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic111b.png"
    }
    Texture {
        id: images_out_w4b_png_texture
        objectName: "images/out_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w4b.png"
    }
    Texture {
        id: images_sign68_png_texture
        objectName: "images/sign68.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign68.png"
    }
    Texture {
        id: images_sign79_png_texture
        objectName: "images/sign79.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign79.png"
    }
    Texture {
        id: images_steel_png_texture
        objectName: "images/steel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/steel.png"
    }
    Texture {
        id: images_stripes3_png_texture
        objectName: "images/stripes3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes3.png"
    }
    Texture {
        id: images_tnnl_flr7c_png_texture
        objectName: "images/tnnl_flr7c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7c.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images_tnnl_w2c_png_texture
        objectName: "images/tnnl_w2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w2c.png"
    }
    Texture {
        id: images_trrm_pan6_png_texture
        objectName: "images/trrm_pan6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan6.png"
    }
    Texture {
        id: images_trrm_pan7_png_texture
        objectName: "images/trrm_pan7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan7.png"
    }
    Texture {
        id: images__rail1c_png_texture
        objectName: "images/_rail1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1c.png"
    }
    Texture {
        id: images__ladder2_png_texture
        objectName: "images/_ladder2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder2.png"
    }
    Texture {
        id: images_trrm_pan8_png_texture
        objectName: "images/trrm_pan8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan8.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_chromebar_png_texture
        objectName: "images/chromebar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chromebar.png"
    }
    Texture {
        id: images__grid2_png_texture
        objectName: "images/_grid2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grid2.png"
    }
    Texture {
        id: images_tnnl_lgtbrd2_png_texture
        objectName: "images/tnnl_lgtbrd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_lgtbrd2.png"
    }
    Texture {
        id: images_generic91b_png_texture
        objectName: "images/generic91b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic91b.png"
    }
    Texture {
        id: images__grate3a_png_texture
        objectName: "images/_grate3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3a.png"
    }
    Texture {
        id: images_c1a4b_w3b_png_texture
        objectName: "images/c1a4b_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3b.png"
    }
    Texture {
        id: images__0_drkmtls1_png_texture
        objectName: "images/+0~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls1.png"
    }
    Texture {
        id: images__1lab3_w6_png_texture
        objectName: "images/-1lab3_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1lab3_w6.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images_c1a4b_w2_png_texture
        objectName: "images/c1a4b_w2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w2.png"
    }
    Texture {
        id: images__0silo2_p2b_png_texture
        objectName: "images/-0silo2_p2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2b.png"
    }
    Texture {
        id: images__0_lab1_gad2_png_texture
        objectName: "images/+0~lab1_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_gad2.png"
    }
    Texture {
        id: images__0babtech_flr10_png_texture
        objectName: "images/-0babtech_flr10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0babtech_flr10.png"
    }
    Texture {
        id: images__0fifties_case2_png_texture
        objectName: "images/-0fifties_case2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_case2.png"
    }
    Texture {
        id: images_c1a4tnnl1_png_texture
        objectName: "images/c1a4tnnl1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4tnnl1.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images_c1a4tnnl1c_png_texture
        objectName: "images/c1a4tnnl1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4tnnl1c.png"
    }
    Texture {
        id: images__toxicgrn2_png_texture
        objectName: "images/!toxicgrn2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!toxicgrn2.png"
    }
    Texture {
        id: images__a_drkmtls1_png_texture
        objectName: "images/+a~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~drkmtls1.png"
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
        id: images__a_lab1_gad2_png_texture
        objectName: "images/+a~lab1_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~lab1_gad2.png"
    }
    Texture {
        id: images__a_tnnl_lgt1_png_texture
        objectName: "images/+a~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt1.png"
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
        id: model7__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model8__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model9_c1a4b_w2_material
        objectName: "c1a4b_w2"
        frameMaps: [{ colorMap: images_c1a4b_w2_png_texture }]
    }
    BrushMaterial {
        id: model9__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model11__ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: model27_chromebar_material
        objectName: "chromebar"
        frameMaps: [{ colorMap: images_chromebar_png_texture }]
    }
    BrushMaterial {
        id: model27__grid2_material
        objectName: "_grid2"
        frameMaps: [{ colorMap: images__grid2_png_texture }]
    }
    BrushMaterial {
        id: model32__0babtech_flr10_material
        objectName: "-0babtech_flr10"
        frameMaps: [{ colorMap: images__0babtech_flr10_png_texture }]
    }
    BrushMaterial {
        id: model32_c1a4_silo2_material
        objectName: "c1a4_silo2"
        frameMaps: [{ colorMap: images_c1a4_silo2_png_texture }]
    }
    BrushMaterial {
        id: model32_crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: model32_tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: model33__0babtech_flr10_material
        objectName: "-0babtech_flr10"
        frameMaps: [{ colorMap: images__0babtech_flr10_png_texture }]
    }
    BrushMaterial {
        id: model33_c1a4_silo2_material
        objectName: "c1a4_silo2"
        frameMaps: [{ colorMap: images_c1a4_silo2_png_texture }]
    }
    BrushMaterial {
        id: model33_crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: model33_tnnl_c1_material
        objectName: "tnnl_c1"
        frameMaps: [{ colorMap: images_tnnl_c1_png_texture }]
    }
    BrushMaterial {
        id: model33_tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: model53__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: _0_lab1_gad2_material
        objectName: "+0~lab1_gad2"
        frameMaps: [{ colorMap: images__0_lab1_gad2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_lab1_gad2_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan8_material
        objectName: "trrm_pan8"
        frameMaps: [{ colorMap: images_trrm_pan8_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: _ladder2_material
        objectName: "_ladder2"
        frameMaps: [{ colorMap: images__ladder2_png_texture }]
    }
    BrushMaterial {
        id: _grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
    }
    BrushMaterial {
        id: generic91b_material
        objectName: "generic91b"
        frameMaps: [{ colorMap: images_generic91b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_lgtbrd2_material
        objectName: "tnnl_lgtbrd2"
        frameMaps: [{ colorMap: images_tnnl_lgtbrd2_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _grid2_material
        objectName: "_grid2"
        frameMaps: [{ colorMap: images__grid2_png_texture }]
    }
    BrushMaterial {
        id: chromebar_material
        objectName: "chromebar"
        frameMaps: [{ colorMap: images_chromebar_png_texture }]
    }
    BrushMaterial {
        id: generic036_material
        objectName: "generic036"
        frameMaps: [{ colorMap: images_generic036_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2b_material
        objectName: "-0silo2_p2b"
        frameMaps: [{ colorMap: images__0silo2_p2b_png_texture }]
    }
    BrushMaterial {
        id: stripes3_material
        objectName: "stripes3"
        frameMaps: [{ colorMap: images_stripes3_png_texture }]
    }
    BrushMaterial {
        id: steel_material
        objectName: "steel"
        frameMaps: [{ colorMap: images_steel_png_texture }]
    }
    BrushMaterial {
        id: _1lab3_w6_material
        objectName: "-1lab3_w6"
        frameMaps: [{ colorMap: images__1lab3_w6_png_texture }]
    }
    BrushMaterial {
        id: sign79_material
        objectName: "sign79"
        frameMaps: [{ colorMap: images_sign79_png_texture }]
    }
    BrushMaterial {
        id: sign68_material
        objectName: "sign68"
        frameMaps: [{ colorMap: images_sign68_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: out_w4b_material
        objectName: "out_w4b"
        frameMaps: [{ colorMap: images_out_w4b_png_texture }]
    }
    BrushMaterial {
        id: generic111b_material
        objectName: "generic111b"
        frameMaps: [{ colorMap: images_generic111b_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w2_material
        objectName: "c1a4b_w2"
        frameMaps: [{ colorMap: images_c1a4b_w2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c1_material
        objectName: "tnnl_c1"
        frameMaps: [{ colorMap: images_tnnl_c1_png_texture }]
    }
    BrushMaterial {
        id: generic015v3_material
        objectName: "generic015v3"
        frameMaps: [{ colorMap: images_generic015v3_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3b_material
        objectName: "c1a4b_w3b"
        frameMaps: [{ colorMap: images_c1a4b_w3b_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: elev2_flr_material
        objectName: "elev2_flr"
        frameMaps: [{ colorMap: images_elev2_flr_png_texture }]
    }
    BrushMaterial {
        id: c1a4tnnl1_material
        objectName: "c1a4tnnl1"
        frameMaps: [{ colorMap: images_c1a4tnnl1_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_wall010_material
        objectName: "drkmtlt_wall010"
        frameMaps: [{ colorMap: images_drkmtlt_wall010_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: c1a4tnnl1c_material
        objectName: "c1a4tnnl1c"
        frameMaps: [{ colorMap: images_c1a4tnnl1c_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo3_material
        objectName: "c1a4_silo3"
        frameMaps: [{ colorMap: images_c1a4_silo3_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo2_material
        objectName: "c1a4_silo2"
        frameMaps: [{ colorMap: images_c1a4_silo2_png_texture }]
    }
    BrushMaterial {
        id: _rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo1_material
        objectName: "c1a4_silo1"
        frameMaps: [{ colorMap: images_c1a4_silo1_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan7_material
        objectName: "trrm_pan7"
        frameMaps: [{ colorMap: images_trrm_pan7_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan6_material
        objectName: "trrm_pan6"
        frameMaps: [{ colorMap: images_trrm_pan6_png_texture }]
    }
    BrushMaterial {
        id: _0babtech_flr10_material
        objectName: "-0babtech_flr10"
        frameMaps: [{ colorMap: images__0babtech_flr10_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w2c_material
        objectName: "tnnl_w2c"
        frameMaps: [{ colorMap: images_tnnl_w2c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    WaterMaterial {
        id: _toxicgrn2_material
        objectName: "!toxicgrn2"
        colorMap: images__toxicgrn2_png_texture
        waterColor: "#7ba56b"
    }
    BrushMaterial {
        id: tnnl_flr7c_material
        objectName: "tnnl_flr7c"
        frameMaps: [{ colorMap: images_tnnl_flr7c_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_case2_material
        objectName: "-0fifties_case2"
        frameMaps: [{ colorMap: images__0fifties_case2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a4k_root
        objectName: "c1a4k_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a4k_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a4k
                castsShadows: false
                objectName: "c1a4k"
                source: "meshes/c1a4k_mesh.mesh"
                materials: [
                    _toxicgrn2_material,
                    _0_drkmtls1_material,
                    _0_generic86r_material,
                    _0_lab1_gad2_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt4_material,
                    _0babtech_flr10_material,
                    _0fifties_case2_material,
                    _0silo2_p2b_material,
                    _1lab3_w6_material,
                    black_material,
                    c1a4b_w2_material,
                    c1a4b_w3b_material,
                    c1a4tnnl1_material,
                    c1a4tnnl1c_material,
                    c1a4_silo1_material,
                    c1a4_silo2_material,
                    c1a4_silo3_material,
                    crete3_wall02_material,
                    drkmtlt_wall010_material,
                    elev2_flr_material,
                    generic012_material,
                    generic015v3_material,
                    generic036_material,
                    generic111b_material,
                    out_w4b_material,
                    sign68_material,
                    sign79_material,
                    steel_material,
                    stripes3_material,
                    tnnl_c1_material,
                    tnnl_flr4_material,
                    tnnl_flr7c_material,
                    tnnl_swrc1_material,
                    tnnl_w2c_material,
                    trrm_pan6_material,
                    trrm_pan7_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh81.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh81.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh83.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh83.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh85.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh85.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh87.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh87.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh89.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh89.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh.mesh"
                castsShadows: false
                materials: [
                    model7__rail1c_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh95.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh95.mesh"
                castsShadows: false
                materials: [
                    model8__rail1c_material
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
                    model9_c1a4b_w2_material,
                    model9__rail1c_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh99.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh99.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/_ladder2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder2_mesh.mesh"
                castsShadows: false
                materials: [
                    model11__ladder2_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder2_mesh105.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder2_mesh105.mesh"
                castsShadows: false
                materials: [
                    _ladder2_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh107.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh107.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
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
                    stripes3_material,
                    trrm_pan7_material,
                    trrm_pan8_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh113.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh113.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_0silo2_p2b_mesh115.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0silo2_p2b_mesh115.mesh"
                castsShadows: false
                materials: [
                    _0silo2_p2b_material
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
                    _0_tnnl_lgt1_material,
                    generic036_material,
                    tnnl_flr7c_material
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
                    _0_tnnl_lgt1_material,
                    generic036_material,
                    tnnl_flr7c_material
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
                    c1a4_silo1_material,
                    c1a4_silo3_material,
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
                    _0_fifties_lgt2_material,
                    tnnl_c1_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/trrm_pan6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/trrm_pan6_mesh.mesh"
                castsShadows: false
                materials: [
                    trrm_pan6_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/black_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/black_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material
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
            shape: MeshShape { source: "meshes/chromebar_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/chromebar_mesh.mesh"
                castsShadows: false
                materials: [
                    chromebar_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/chromebar_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/chromebar_mesh139.mesh"
                castsShadows: false
                materials: [
                    chromebar_material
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
                    _0_lab1_gad2_material,
                    steel_material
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
                    model27_chromebar_material,
                    model27__grid2_material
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
            shape: MeshShape { source: "meshes/tnnl_lgtbrd2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_lgtbrd2_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_lgtbrd2_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_lgtbrd2_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_lgtbrd2_mesh153.mesh"
                castsShadows: false
                materials: [
                    tnnl_lgtbrd2_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/trrm_pan6_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/trrm_pan6_mesh155.mesh"
                castsShadows: false
                materials: [
                    trrm_pan6_material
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
                    model32__0babtech_flr10_material,
                    model32_c1a4_silo2_material,
                    model32_crete3_wall02_material,
                    model32_tnnl_flr4_material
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
                    model33__0babtech_flr10_material,
                    model33_c1a4_silo2_material,
                    model33_crete3_wall02_material,
                    model33_tnnl_c1_material,
                    model33_tnnl_flr4_material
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
                    c1a4b_w2_material,
                    steel_material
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
                    sign79_material,
                    steel_material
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
            shape: ConvexHullShape { source: "meshes/_42_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_42_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/generic91b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic91b_mesh.mesh"
                castsShadows: false
                materials: [
                    generic91b_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/generic91b_mesh193.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic91b_mesh193.mesh"
                castsShadows: false
                materials: [
                    generic91b_material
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
                    c1a4b_w2_material,
                    steel_material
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
            shape: ConvexHullShape { source: "meshes/_52_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_52_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _53
            objectName: "_53"
            userData: world
            shape: MeshShape { source: "meshes/_grate3a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3a_mesh.mesh"
                castsShadows: false
                materials: [
                    model53__grate3a_material
                ]
            }
        }
    }

    // Animations:
}
