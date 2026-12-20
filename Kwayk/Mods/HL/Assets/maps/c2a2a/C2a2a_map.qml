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
    // Resources
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images_tnnl_flr7d_png_texture
        objectName: "images/tnnl_flr7d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7d.png"
    }
    Texture {
        id: images__0_drkmtls1_png_texture
        objectName: "images/+0~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls1.png"
    }
    Texture {
        id: images_tnnl_flr5c_png_texture
        objectName: "images/tnnl_flr5c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr5c.png"
    }
    Texture {
        id: images_tnnl_flr2_png_texture
        objectName: "images/tnnl_flr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr2.png"
    }
    Texture {
        id: images_tnnl_flr12a_png_texture
        objectName: "images/tnnl_flr12a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr12a.png"
    }
    Texture {
        id: images_generic006_png_texture
        objectName: "images/generic006.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic006.png"
    }
    Texture {
        id: images_tnnl_c4_png_texture
        objectName: "images/tnnl_c4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c4.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_silo2_wet1_png_texture
        objectName: "images/silo2_wet1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet1.png"
    }
    Texture {
        id: images_silo2_w2b_png_texture
        objectName: "images/silo2_w2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_w2b.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_tnnl_flr8_png_texture
        objectName: "images/tnnl_flr8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr8.png"
    }
    Texture {
        id: images_out_wall4b_png_texture
        objectName: "images/out_wall4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall4b.png"
    }
    Texture {
        id: images_out_rk3_png_texture
        objectName: "images/out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_rk3.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_lab1_stair1b_png_texture
        objectName: "images/lab1_stair1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair1b.png"
    }
    Texture {
        id: images_lab1_cab2_png_texture
        objectName: "images/lab1_cab2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cab2.png"
    }
    Texture {
        id: images_generic_109_png_texture
        objectName: "images/generic_109.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_109.png"
    }
    Texture {
        id: images_generic95c_png_texture
        objectName: "images/generic95c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic95c.png"
    }
    Texture {
        id: images_generic001_png_texture
        objectName: "images/generic001.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic001.png"
    }
    Texture {
        id: images_generic109_png_texture
        objectName: "images/generic109.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic109.png"
    }
    Texture {
        id: images_generic101d_png_texture
        objectName: "images/generic101d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101d.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_generic101c2_png_texture
        objectName: "images/generic101c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101c2.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_out_slat01_png_texture
        objectName: "images/out_slat01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_slat01.png"
    }
    Texture {
        id: images__tracklite_png_texture
        objectName: "images/~tracklite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~tracklite.png"
    }
    Texture {
        id: images__light3f_png_texture
        objectName: "images/~light3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3f.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images_tnnl_w7b_png_texture
        objectName: "images/tnnl_w7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w7b.png"
    }
    Texture {
        id: images_tnnl_w7_png_texture
        objectName: "images/tnnl_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w7.png"
    }
    Texture {
        id: images_tnnl_w6_png_texture
        objectName: "images/tnnl_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w6.png"
    }
    Texture {
        id: images_tnnl_w5g_png_texture
        objectName: "images/tnnl_w5g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5g.png"
    }
    Texture {
        id: images_tnnl_w5f3_png_texture
        objectName: "images/tnnl_w5f3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5f3.png"
    }
    Texture {
        id: images_tnnl_w5f2_png_texture
        objectName: "images/tnnl_w5f2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5f2.png"
    }
    Texture {
        id: images_tnnl_w5f_png_texture
        objectName: "images/tnnl_w5f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5f.png"
    }
    Texture {
        id: images_out_grvl2_png_texture
        objectName: "images/out_grvl2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_grvl2.png"
    }
    Texture {
        id: images_tnnl_w5d_png_texture
        objectName: "images/tnnl_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5d.png"
    }
    Texture {
        id: images_tnnl_w4c_png_texture
        objectName: "images/tnnl_w4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4c.png"
    }
    Texture {
        id: images_c2a2_sig1b_png_texture
        objectName: "images/c2a2_sig1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_sig1b.png"
    }
    Texture {
        id: images_tnnl_w4b_png_texture
        objectName: "images/tnnl_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4b.png"
    }
    Texture {
        id: images_tnnl_w4_png_texture
        objectName: "images/tnnl_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4.png"
    }
    Texture {
        id: images_tnnl_w12a2_png_texture
        objectName: "images/tnnl_w12a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12a2.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images__rail1c_png_texture
        objectName: "images/_rail1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1c.png"
    }
    Texture {
        id: images_tnnl_swr1_png_texture
        objectName: "images/tnnl_swr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swr1.png"
    }
    Texture {
        id: images_tnnl_lgtbrd2_png_texture
        objectName: "images/tnnl_lgtbrd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_lgtbrd2.png"
    }
    Texture {
        id: images_tnnl_gad3_png_texture
        objectName: "images/tnnl_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_gad3.png"
    }
    Texture {
        id: images__0_tnnl_lgt2_png_texture
        objectName: "images/+0~tnnl_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt2.png"
    }
    Texture {
        id: images_bcrate08_png_texture
        objectName: "images/bcrate08.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate08.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_flatbed_top_png_texture
        objectName: "images/flatbed_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_top.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_crete2_flr03c_png_texture
        objectName: "images/crete2_flr03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete2_flr03c.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images_flatbed_tlite2_png_texture
        objectName: "images/flatbed_tlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_tlite2.png"
    }
    Texture {
        id: images_c3a1_nrc2_png_texture
        objectName: "images/c3a1_nrc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2.png"
    }
    Texture {
        id: images__bwater2_png_texture
        objectName: "images/!bwater2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!bwater2.png"
    }
    Texture {
        id: images_c1a1_flr1_png_texture
        objectName: "images/c1a1_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr1.png"
    }
    Texture {
        id: images_flatbed_engine_png_texture
        objectName: "images/flatbed_engine.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_engine.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__0c1a4_fuel_png_texture
        objectName: "images/-0c1a4_fuel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c1a4_fuel.png"
    }
    Texture {
        id: images_babtech9d_png_texture
        objectName: "images/babtech9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech9d.png"
    }
    Texture {
        id: images_flatbed_pod_png_texture
        objectName: "images/flatbed_pod.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_pod.png"
    }
    Texture {
        id: images_flatbed_hlite2_png_texture
        objectName: "images/flatbed_hlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_hlite2.png"
    }
    Texture {
        id: images__0out_crt2b_png_texture
        objectName: "images/-0out_crt2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_crt2b.png"
    }
    Texture {
        id: images__0c1a4_oxy_png_texture
        objectName: "images/-0c1a4_oxy.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c1a4_oxy.png"
    }
    Texture {
        id: images_crete4b1_png_texture
        objectName: "images/crete4b1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4b1.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_generic008_png_texture
        objectName: "images/generic008.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic008.png"
    }
    Texture {
        id: images_generic007_png_texture
        objectName: "images/generic007.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic007.png"
    }
    Texture {
        id: images_duct_wall04_png_texture
        objectName: "images/duct_wall04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall04.png"
    }
    Texture {
        id: images__gwater3_png_texture
        objectName: "images/!gwater3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!gwater3.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images_crete4_stp01_png_texture
        objectName: "images/crete4_stp01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_stp01.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__a_drkmtls1_png_texture
        objectName: "images/+a~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~drkmtls1.png"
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
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images__a_tnnl_lgt1_png_texture
        objectName: "images/+a~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt1.png"
    }
    Texture {
        id: images__a_tnnl_lgt2_png_texture
        objectName: "images/+a~tnnl_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt2.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model11__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model14__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model18__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model21__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model22__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model24__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model26__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model29__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model30__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model33__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    WaterMaterial {
        id: _bwater2_material
        objectName: "!bwater2"
        colorMap: images__bwater2_png_texture
        waterColor: "#252834"
    }
    BrushMaterial {
        id: flatbed_tlite2_material
        objectName: "flatbed_tlite2"
        frameMaps: [{ colorMap: images_flatbed_tlite2_png_texture }]
    }
    BrushMaterial {
        id: c2a2_sig1b_material
        objectName: "c2a2_sig1b"
        frameMaps: [{ colorMap: images_c2a2_sig1b_png_texture }]
    }
    BrushMaterial {
        id: flatbed_top_material
        objectName: "flatbed_top"
        frameMaps: [{ colorMap: images_flatbed_top_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: bcrate08_material
        objectName: "bcrate08"
        frameMaps: [{ colorMap: images_bcrate08_png_texture }]
    }
    BrushMaterial {
        id: generic001_material
        objectName: "generic001"
        frameMaps: [{ colorMap: images_generic001_png_texture }]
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
        id: _rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: generic006_material
        objectName: "generic006"
        frameMaps: [{ colorMap: images_generic006_png_texture }]
    }
    BrushMaterial {
        id: flatbed_engine_material
        objectName: "flatbed_engine"
        frameMaps: [{ colorMap: images_flatbed_engine_png_texture }]
    }
    BrushMaterial {
        id: flatbed_hlite2_material
        objectName: "flatbed_hlite2"
        frameMaps: [{ colorMap: images_flatbed_hlite2_png_texture }]
    }
    BrushMaterial {
        id: flatbed_pod_material
        objectName: "flatbed_pod"
        frameMaps: [{ colorMap: images_flatbed_pod_png_texture }]
    }
    BrushMaterial {
        id: generic101c2_material
        objectName: "generic101c2"
        frameMaps: [{ colorMap: images_generic101c2_png_texture }]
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
        id: crete4_stp01_material
        objectName: "crete4_stp01"
        frameMaps: [{ colorMap: images_crete4_stp01_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: duct_wall04_material
        objectName: "duct_wall04"
        frameMaps: [{ colorMap: images_duct_wall04_png_texture }]
    }
    BrushMaterial {
        id: generic007_material
        objectName: "generic007"
        frameMaps: [{ colorMap: images_generic007_png_texture }]
    }
    BrushMaterial {
        id: generic008_material
        objectName: "generic008"
        frameMaps: [{ colorMap: images_generic008_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: generic101d_material
        objectName: "generic101d"
        frameMaps: [{ colorMap: images_generic101d_png_texture }]
    }
    BrushMaterial {
        id: generic109_material
        objectName: "generic109"
        frameMaps: [{ colorMap: images_generic109_png_texture }]
    }
    BrushMaterial {
        id: generic95c_material
        objectName: "generic95c"
        frameMaps: [{ colorMap: images_generic95c_png_texture }]
    }
    BrushMaterial {
        id: generic_109_material
        objectName: "generic_109"
        frameMaps: [{ colorMap: images_generic_109_png_texture }]
    }
    BrushMaterial {
        id: lab1_cab2_material
        objectName: "lab1_cab2"
        frameMaps: [{ colorMap: images_lab1_cab2_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair1b_material
        objectName: "lab1_stair1b"
        frameMaps: [{ colorMap: images_lab1_stair1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: out_grvl2_material
        objectName: "out_grvl2"
        frameMaps: [{ colorMap: images_out_grvl2_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_oxy_material
        objectName: "-0c1a4_oxy"
        frameMaps: [{ colorMap: images__0c1a4_oxy_png_texture }]
    }
    WaterMaterial {
        id: _gwater3_material
        objectName: "!gwater3"
        colorMap: images__gwater3_png_texture
        waterColor: "#0a1302"
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt2_material
        objectName: "+0~tnnl_lgt2"
        frameMaps: [{ colorMap: images__0_tnnl_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt2_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_fuel_material
        objectName: "-0c1a4_fuel"
        frameMaps: [{ colorMap: images__0c1a4_fuel_png_texture }]
    }
    BrushMaterial {
        id: out_rk3_material
        objectName: "out_rk3"
        frameMaps: [{ colorMap: images_out_rk3_png_texture }]
    }
    BrushMaterial {
        id: _0out_crt2b_material
        objectName: "-0out_crt2b"
        frameMaps: [{ colorMap: images__0out_crt2b_png_texture }]
    }
    BrushMaterial {
        id: babtech9d_material
        objectName: "babtech9d"
        frameMaps: [{ colorMap: images_babtech9d_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr1_material
        objectName: "c1a1_flr1"
        frameMaps: [{ colorMap: images_c1a1_flr1_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2_material
        objectName: "c3a1_nrc2"
        frameMaps: [{ colorMap: images_c3a1_nrc2_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w6_material
        objectName: "tnnl_w6"
        frameMaps: [{ colorMap: images_tnnl_w6_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4_material
        objectName: "tnnl_w4"
        frameMaps: [{ colorMap: images_tnnl_w4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4b_material
        objectName: "tnnl_w4b"
        frameMaps: [{ colorMap: images_tnnl_w4b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4c_material
        objectName: "tnnl_w4c"
        frameMaps: [{ colorMap: images_tnnl_w4c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5d_material
        objectName: "tnnl_w5d"
        frameMaps: [{ colorMap: images_tnnl_w5d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5f_material
        objectName: "tnnl_w5f"
        frameMaps: [{ colorMap: images_tnnl_w5f_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5f2_material
        objectName: "tnnl_w5f2"
        frameMaps: [{ colorMap: images_tnnl_w5f2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5f3_material
        objectName: "tnnl_w5f3"
        frameMaps: [{ colorMap: images_tnnl_w5f3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5g_material
        objectName: "tnnl_w5g"
        frameMaps: [{ colorMap: images_tnnl_w5g_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12a2_material
        objectName: "tnnl_w12a2"
        frameMaps: [{ colorMap: images_tnnl_w12a2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w7_material
        objectName: "tnnl_w7"
        frameMaps: [{ colorMap: images_tnnl_w7_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w7b_material
        objectName: "tnnl_w7b"
        frameMaps: [{ colorMap: images_tnnl_w7b_png_texture }]
    }
    BrushMaterial {
        id: _light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: _light3f_material
        objectName: "~light3f"
        frameMaps: [{ colorMap: images__light3f_png_texture }]
    }
    BrushMaterial {
        id: _tracklite_material
        objectName: "~tracklite"
        frameMaps: [{ colorMap: images__tracklite_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr2_material
        objectName: "tnnl_flr2"
        frameMaps: [{ colorMap: images_tnnl_flr2_png_texture }]
    }
    BrushMaterial {
        id: out_wall4b_material
        objectName: "out_wall4b"
        frameMaps: [{ colorMap: images_out_wall4b_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: silo2_w2b_material
        objectName: "silo2_w2b"
        frameMaps: [{ colorMap: images_silo2_w2b_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet1_material
        objectName: "silo2_wet1"
        frameMaps: [{ colorMap: images_silo2_wet1_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1_material
        objectName: "tnnl_brd1"
        frameMaps: [{ colorMap: images_tnnl_brd1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c4_material
        objectName: "tnnl_c4"
        frameMaps: [{ colorMap: images_tnnl_c4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr12a_material
        objectName: "tnnl_flr12a"
        frameMaps: [{ colorMap: images_tnnl_flr12a_png_texture }]
    }
    BrushMaterial {
        id: out_slat01_material
        objectName: "out_slat01"
        frameMaps: [{ colorMap: images_out_slat01_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr5c_material
        objectName: "tnnl_flr5c"
        frameMaps: [{ colorMap: images_tnnl_flr5c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7d_material
        objectName: "tnnl_flr7d"
        frameMaps: [{ colorMap: images_tnnl_flr7d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr8_material
        objectName: "tnnl_flr8"
        frameMaps: [{ colorMap: images_tnnl_flr8_png_texture }]
    }
    BrushMaterial {
        id: tnnl_gad3_material
        objectName: "tnnl_gad3"
        frameMaps: [{ colorMap: images_tnnl_gad3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_lgtbrd2_material
        objectName: "tnnl_lgtbrd2"
        frameMaps: [{ colorMap: images_tnnl_lgtbrd2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swr1_material
        objectName: "tnnl_swr1"
        frameMaps: [{ colorMap: images_tnnl_swr1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a2a_root
        objectName: "c2a2a_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a2a_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a2a
                castsShadows: false
                objectName: "c2a2a"
                source: "meshes/c2a2a_mesh.mesh"
                materials: [
                    _bwater2_material,
                    _gwater3_material,
                    _0_fifts_lght5_material,
                    _0_generic86_material,
                    _0_generic86b_material,
                    _0_light6a_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt2_material,
                    _0c1a4_fuel_material,
                    _0c1a4_oxy_material,
                    _0out_crt2b_material,
                    babtech9d_material,
                    black_material,
                    c1a1_flr1_material,
                    c3a1_nrc2_material,
                    con1_wall01p_material,
                    crete2_flr03c_material,
                    crete3_flr04_material,
                    crete3_wall02_material,
                    crete4b1_material,
                    crete4_stp01_material,
                    drkmtlt_bord11_material,
                    duct_wall04_material,
                    generic007_material,
                    generic008_material,
                    generic012_material,
                    generic101c2_material,
                    generic101d_material,
                    generic109_material,
                    generic95c_material,
                    generic_109_material,
                    lab1_cab2_material,
                    lab1_stair1b_material,
                    lab1_stair2b_material,
                    out_grvl2_material,
                    out_rk3_material,
                    out_wall4b_material,
                    red_material,
                    silo2_w2b_material,
                    silo2_wet1_material,
                    stripes2_material,
                    tnnl_brd1_material,
                    tnnl_c4_material,
                    tnnl_flr12a_material,
                    tnnl_flr2_material,
                    tnnl_flr5c_material,
                    tnnl_flr7d_material,
                    tnnl_flr8_material,
                    tnnl_gad3_material,
                    tnnl_lgtbrd2_material,
                    tnnl_swr1_material,
                    tnnl_swrc1_material,
                    tnnl_w12a2_material,
                    tnnl_w4_material,
                    tnnl_w4b_material,
                    tnnl_w4c_material,
                    tnnl_w5d_material,
                    tnnl_w5f_material,
                    tnnl_w5f2_material,
                    tnnl_w5f3_material,
                    tnnl_w5g_material,
                    tnnl_w6_material,
                    tnnl_w7_material,
                    tnnl_w7b_material,
                    _light3b_material,
                    _light3c_material,
                    _light3f_material,
                    _tracklite_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh145.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh145.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh147.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh147.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh149.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh149.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh151.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh151.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh153.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh155.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh157.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh157.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh159.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh159.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh161.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh161.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model11__grate4a_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            position: Qt.vector3d(-11.48, 0.86, 1.7)
            shape: MeshShape { source: "meshes/_12_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_12_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a2_sig1b_material,
                    tnnl_lgtbrd2_material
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
            shape: MeshShape { source: "meshes/_rail1c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh.mesh"
                castsShadows: false
                materials: [
                    model14__rail1c_material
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
                    _0c1a4_fuel_material,
                    _0c1a4_oxy_material,
                    tnnl_lgtbrd2_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/babtech9d_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/babtech9d_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech9d_material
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
            shape: MeshShape { source: "meshes/_rail1c_mesh185.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh185.mesh"
                castsShadows: false
                materials: [
                    model18__rail1c_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            position: Qt.vector3d(-6.86, 3.04, 26.75)
            shape: MeshShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    _0_drkmtls1_material,
                    drkmtlt_bord11_material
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
                    c1a1_flr1_material,
                    generic006_material,
                    tnnl_lgtbrd2_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh195.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh195.mesh"
                castsShadows: false
                materials: [
                    model21__rail1c_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    model22__ladder1_material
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
            shape: MeshShape { source: "meshes/_ladder1_mesh203.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh203.mesh"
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
            shape: ConvexHullShape { source: "meshes/_25_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh207.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh207.mesh"
                castsShadows: false
                materials: [
                    model26__ladder1_material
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
            shape: MeshShape { source: "meshes/_ladder1_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh213.mesh"
                castsShadows: false
                materials: [
                    model29__ladder1_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh215.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh215.mesh"
                castsShadows: false
                materials: [
                    model30__ladder1_material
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
            position: Qt.vector3d(-0.78, 1.82, 24.36)
            shape: MeshShape { source: "meshes/_32_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a2_sig1b_material,
                    tnnl_lgtbrd2_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh221.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh221.mesh"
                castsShadows: false
                materials: [
                    model33__rail1c_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: ConvexHullShape { source: "meshes/_34_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_34_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/generic001_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic001_mesh.mesh"
                castsShadows: false
                materials: [
                    generic001_material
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
            shape: MeshShape { source: "meshes/out_slat01_mesh241.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh241.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh243.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh243.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            position: Qt.vector3d(22.92, 1.52, 17.24)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-22.92, -1.52, -17.24)
                shape: ConvexHullShape { source: "meshes/bcrate08_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-22.92, -1.52, -17.24)
                source: "meshes/bcrate08_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            position: Qt.vector3d(22.92, 1.52, 18.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-22.92, -1.52, -18.04)
                shape: ConvexHullShape { source: "meshes/bcrate08_mesh249.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-22.92, -1.52, -18.04)
                source: "meshes/bcrate08_mesh249.mesh"
                castsShadows: false
                materials: [
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            position: Qt.vector3d(-23, 1.16, 6.72)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(23, -1.16, -6.72)
                shape: ConvexHullShape { source: "meshes/bcrate08_mesh251.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(23, -1.16, -6.72)
                source: "meshes/bcrate08_mesh251.mesh"
                castsShadows: false
                materials: [
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            position: Qt.vector3d(-22.72, 1.16, 6.08)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(22.72, -1.16, -6.08)
                shape: ConvexHullShape { source: "meshes/bcrate08_mesh253.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(22.72, -1.16, -6.08)
                source: "meshes/bcrate08_mesh253.mesh"
                castsShadows: false
                materials: [
                    bcrate08_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            position: Qt.vector3d(-7.24, 3.12, 25.64)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(7.24, -3.12, -25.64)
                shape: ConvexHullShape { source: "meshes/bcrate08_mesh255.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(7.24, -3.12, -25.64)
                source: "meshes/bcrate08_mesh255.mesh"
                castsShadows: false
                materials: [
                    bcrate08_material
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
            shape: ConvexHullShape { source: "meshes/_48_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_48_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            position: Qt.vector3d(36.66, 1.4, -34.95)
            shape: MeshShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    flatbed_engine_material,
                    flatbed_hlite2_material,
                    flatbed_pod_material,
                    flatbed_tlite2_material,
                    flatbed_top_material,
                    generic012_material,
                    lab1_trim3_material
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
            shape: ConvexHullShape { source: "meshes/_gwater3_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_gwater3_mesh.mesh"
                castsShadows: false
                materials: [
                    _gwater3_material
                ]
            }
        }
    }

    // Animations:
}
