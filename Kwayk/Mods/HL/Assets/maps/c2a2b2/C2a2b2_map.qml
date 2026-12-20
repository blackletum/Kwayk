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
    // Resources
    Texture {
        id: images_tnnl_flr8_png_texture
        objectName: "images/tnnl_flr8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr8.png"
    }
    Texture {
        id: images_stripes5_png_texture
        objectName: "images/stripes5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes5.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_tnnl_c4_png_texture
        objectName: "images/tnnl_c4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c4.png"
    }
    Texture {
        id: images_tnnl_flr12a_png_texture
        objectName: "images/tnnl_flr12a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr12a.png"
    }
    Texture {
        id: images_tnnl_flr2_png_texture
        objectName: "images/tnnl_flr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr2.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_tnnl_flr4b_png_texture
        objectName: "images/tnnl_flr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4b.png"
    }
    Texture {
        id: images_tnnl_flr7d_png_texture
        objectName: "images/tnnl_flr7d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7d.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_tnnl_lgtbrd2_png_texture
        objectName: "images/tnnl_lgtbrd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_lgtbrd2.png"
    }
    Texture {
        id: images_tnnl_swr1_png_texture
        objectName: "images/tnnl_swr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swr1.png"
    }
    Texture {
        id: images_tnnl_swr2_png_texture
        objectName: "images/tnnl_swr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swr2.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images_tnnl_w12a2_png_texture
        objectName: "images/tnnl_w12a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12a2.png"
    }
    Texture {
        id: images_tnnl_w4_png_texture
        objectName: "images/tnnl_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4.png"
    }
    Texture {
        id: images_tnnl_w4b_png_texture
        objectName: "images/tnnl_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4b.png"
    }
    Texture {
        id: images_tnnl_w5a_png_texture
        objectName: "images/tnnl_w5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5a.png"
    }
    Texture {
        id: images_rocketpayload_png_texture
        objectName: "images/rocketpayload.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketpayload.png"
    }
    Texture {
        id: images_lab1_gad2b_png_texture
        objectName: "images/lab1_gad2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad2b.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_rocketbottom_png_texture
        objectName: "images/rocketbottom.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketbottom.png"
    }
    Texture {
        id: images_rocketendet_png_texture
        objectName: "images/rocketendet.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketendet.png"
    }
    Texture {
        id: images_rocketennoz_png_texture
        objectName: "images/rocketennoz.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketennoz.png"
    }
    Texture {
        id: images_rocketmain_png_texture
        objectName: "images/rocketmain.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketmain.png"
    }
    Texture {
        id: images_rocketnose_png_texture
        objectName: "images/rocketnose.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketnose.png"
    }
    Texture {
        id: images_tnnl_w5d_png_texture
        objectName: "images/tnnl_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5d.png"
    }
    Texture {
        id: images_rocketsep_png_texture
        objectName: "images/rocketsep.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketsep.png"
    }
    Texture {
        id: images_rocketstage1_png_texture
        objectName: "images/rocketstage1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketstage1.png"
    }
    Texture {
        id: images_scroll_conv3_png_texture
        objectName: "images/scroll_conv3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scroll_conv3.png"
    }
    Texture {
        id: images_silo2_brd1b_png_texture
        objectName: "images/silo2_brd1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_brd1b.png"
    }
    Texture {
        id: images_silo2_c1_png_texture
        objectName: "images/silo2_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1.png"
    }
    Texture {
        id: images_silo2_w2b_png_texture
        objectName: "images/silo2_w2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_w2b.png"
    }
    Texture {
        id: images_silo2_wet1_png_texture
        objectName: "images/silo2_wet1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet1.png"
    }
    Texture {
        id: images_silo2_wetdr_png_texture
        objectName: "images/silo2_wetdr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wetdr.png"
    }
    Texture {
        id: images_out_slat01_png_texture
        objectName: "images/out_slat01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_slat01.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__grate3b_png_texture
        objectName: "images/_grate3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3b.png"
    }
    Texture {
        id: images_nwbarrel_png_texture
        objectName: "images/nwbarrel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/nwbarrel.png"
    }
    Texture {
        id: images__tension3_png_texture
        objectName: "images/_tension3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension3.png"
    }
    Texture {
        id: images__rail1b_png_texture
        objectName: "images/_rail1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1b.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_c2a2_dr_png_texture
        objectName: "images/c2a2_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_dr.png"
    }
    Texture {
        id: images_barrel4_png_texture
        objectName: "images/barrel4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel4.png"
    }
    Texture {
        id: images__tracklite_png_texture
        objectName: "images/~tracklite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~tracklite.png"
    }
    Texture {
        id: images__gwater2_png_texture
        objectName: "images/!gwater2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!gwater2.png"
    }
    Texture {
        id: images_crate08_png_texture
        objectName: "images/crate08.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate08.png"
    }
    Texture {
        id: images_crate08b_png_texture
        objectName: "images/crate08b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate08b.png"
    }
    Texture {
        id: images_flatbed_engine_png_texture
        objectName: "images/flatbed_engine.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_engine.png"
    }
    Texture {
        id: images_flatbed_hlite2_png_texture
        objectName: "images/flatbed_hlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_hlite2.png"
    }
    Texture {
        id: images_flatbed_pod_png_texture
        objectName: "images/flatbed_pod.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_pod.png"
    }
    Texture {
        id: images_flatbed_tlite2_png_texture
        objectName: "images/flatbed_tlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_tlite2.png"
    }
    Texture {
        id: images_flatbed_top_png_texture
        objectName: "images/flatbed_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_top.png"
    }
    Texture {
        id: images_xcrate10b_png_texture
        objectName: "images/xcrate10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10b.png"
    }
    Texture {
        id: images_tnnl_w5f_png_texture
        objectName: "images/tnnl_w5f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5f.png"
    }
    Texture {
        id: images_tnnl_w5f3_png_texture
        objectName: "images/tnnl_w5f3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5f3.png"
    }
    Texture {
        id: images_tnnl_w5g_png_texture
        objectName: "images/tnnl_w5g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5g.png"
    }
    Texture {
        id: images_tnnl_w6_png_texture
        objectName: "images/tnnl_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w6.png"
    }
    Texture {
        id: images_tnnl_w6_2_png_texture
        objectName: "images/tnnl_w6_2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w6_2.png"
    }
    Texture {
        id: images_tnnl_w7_png_texture
        objectName: "images/tnnl_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w7.png"
    }
    Texture {
        id: images_tnnl_w7b_png_texture
        objectName: "images/tnnl_w7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w7b.png"
    }
    Texture {
        id: images_xcrate10a_png_texture
        objectName: "images/xcrate10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10a.png"
    }
    Texture {
        id: images__gwater3_png_texture
        objectName: "images/!gwater3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/!gwater3.png"
    }
    Texture {
        id: images_xcrate10c_png_texture
        objectName: "images/xcrate10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10c.png"
    }
    Texture {
        id: images_xcrate10d_png_texture
        objectName: "images/xcrate10d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10d.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images__light3e_png_texture
        objectName: "images/~light3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3e.png"
    }
    Texture {
        id: images__light3f_png_texture
        objectName: "images/~light3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3f.png"
    }
    Texture {
        id: images__light5b_png_texture
        objectName: "images/~light5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light5b.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images_crete4b1_png_texture
        objectName: "images/crete4b1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4b1.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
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
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_con1_bord02_png_texture
        objectName: "images/con1_bord02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_bord02.png"
    }
    Texture {
        id: images_c3a1_nrc2b_png_texture
        objectName: "images/c3a1_nrc2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2b.png"
    }
    Texture {
        id: images_c2a4_conv2_png_texture
        objectName: "images/c2a4_conv2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_conv2.png"
    }
    Texture {
        id: images_c2a4_conv1_png_texture
        objectName: "images/c2a4_conv1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_conv1.png"
    }
    Texture {
        id: images_c1a1_flr1_png_texture
        objectName: "images/c1a1_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr1.png"
    }
    Texture {
        id: images_babtech9d_png_texture
        objectName: "images/babtech9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech9d.png"
    }
    Texture {
        id: images_ammo04_png_texture
        objectName: "images/ammo04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo04.png"
    }
    Texture {
        id: images_ammo03_png_texture
        objectName: "images/ammo03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo03.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images_lab1_cab2_png_texture
        objectName: "images/lab1_cab2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cab2.png"
    }
    Texture {
        id: images__0silo2_p2_png_texture
        objectName: "images/-0silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2.png"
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
        id: images__0c1a4_fuel_png_texture
        objectName: "images/-0c1a4_fuel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c1a4_fuel.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images__0_tnnl_lgt2_png_texture
        objectName: "images/+0~tnnl_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt2.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images__0_metalstch2_png_texture
        objectName: "images/+0~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~metalstch2.png"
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
        id: images__0_generic85_png_texture
        objectName: "images/+0~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic85.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images_generic001_png_texture
        objectName: "images/generic001.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic001.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_fifties_ceil01_png_texture
        objectName: "images/fifties_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_ceil01.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_elev2_dr_png_texture
        objectName: "images/elev2_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_dr.png"
    }
    Texture {
        id: images_crete4_stp01_png_texture
        objectName: "images/crete4_stp01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_stp01.png"
    }
    Texture {
        id: images__a_generic85_png_texture
        objectName: "images/+a~generic85.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic85.png"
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
        id: images__a_metalstch2_png_texture
        objectName: "images/+a~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~metalstch2.png"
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
        id: model1__grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    BrushMaterial {
        id: model2__grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    BrushMaterial {
        id: model6__tension3_material
        objectName: "_tension3"
        frameMaps: [{ colorMap: images__tension3_png_texture }]
    }
    BrushMaterial {
        id: model7__tension3_material
        objectName: "_tension3"
        frameMaps: [{ colorMap: images__tension3_png_texture }]
    }
    BrushMaterial {
        id: model8__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model9__tension3_material
        objectName: "_tension3"
        frameMaps: [{ colorMap: images__tension3_png_texture }]
    }
    BrushMaterial {
        id: model10__tension3_material
        objectName: "_tension3"
        frameMaps: [{ colorMap: images__tension3_png_texture }]
    }
    BrushMaterial {
        id: model11__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model12__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model13__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model15__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: _rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: rocketbottom_material
        objectName: "rocketbottom"
        frameMaps: [{ colorMap: images_rocketbottom_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: _0_metalstch2_material
        objectName: "+0~metalstch2"
        frameMaps: [{ colorMap: images__0_metalstch2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_metalstch2_png_texture }]
    }
    BrushMaterial {
        id: c2a2_dr_material
        objectName: "c2a2_dr"
        frameMaps: [{ colorMap: images_c2a2_dr_png_texture }]
    }
    BrushMaterial {
        id: barrel4_material
        objectName: "barrel4"
        frameMaps: [{ colorMap: images_barrel4_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght5_material
        objectName: "+a~fifts_lght5"
        frameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: rocketendet_material
        objectName: "rocketendet"
        frameMaps: [{ colorMap: images_rocketendet_png_texture }]
    }
    BrushMaterial {
        id: _grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt2_material
        objectName: "+0~tnnl_lgt2"
        frameMaps: [{ colorMap: images__0_tnnl_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt2_png_texture }]
    }
    BrushMaterial {
        id: nwbarrel_material
        objectName: "nwbarrel"
        frameMaps: [{ colorMap: images_nwbarrel_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: _tension3_material
        objectName: "_tension3"
        frameMaps: [{ colorMap: images__tension3_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: flatbed_hlite2_material
        objectName: "flatbed_hlite2"
        frameMaps: [{ colorMap: images_flatbed_hlite2_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: crate08_material
        objectName: "crate08"
        frameMaps: [{ colorMap: images_crate08_png_texture }]
    }
    BrushMaterial {
        id: lab1_cab2_material
        objectName: "lab1_cab2"
        frameMaps: [{ colorMap: images_lab1_cab2_png_texture }]
    }
    BrushMaterial {
        id: crate08b_material
        objectName: "crate08b"
        frameMaps: [{ colorMap: images_crate08b_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: flatbed_engine_material
        objectName: "flatbed_engine"
        frameMaps: [{ colorMap: images_flatbed_engine_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    WaterMaterial {
        id: _gwater2_material
        objectName: "!gwater2"
        colorMap: images__gwater2_png_texture
        waterColor: "#182608"
    }
    BrushMaterial {
        id: _0_generic85_material
        objectName: "+0~generic85"
        frameMaps: [{ colorMap: images__0_generic85_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic85_png_texture }]
    }
    BrushMaterial {
        id: flatbed_pod_material
        objectName: "flatbed_pod"
        frameMaps: [{ colorMap: images_flatbed_pod_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad2b_material
        objectName: "lab1_gad2b"
        frameMaps: [{ colorMap: images_lab1_gad2b_png_texture }]
    }
    BrushMaterial {
        id: flatbed_tlite2_material
        objectName: "flatbed_tlite2"
        frameMaps: [{ colorMap: images_flatbed_tlite2_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: flatbed_top_material
        objectName: "flatbed_top"
        frameMaps: [{ colorMap: images_flatbed_top_png_texture }]
    }
    WaterMaterial {
        id: _gwater3_material
        objectName: "!gwater3"
        colorMap: images__gwater3_png_texture
        waterColor: "#0a1302"
    }
    BrushMaterial {
        id: _light5b_material
        objectName: "~light5b"
        frameMaps: [{ colorMap: images__light5b_png_texture }]
    }
    BrushMaterial {
        id: out_slat01_material
        objectName: "out_slat01"
        frameMaps: [{ colorMap: images_out_slat01_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swr2_material
        objectName: "tnnl_swr2"
        frameMaps: [{ colorMap: images_tnnl_swr2_png_texture }]
    }
    BrushMaterial {
        id: elev2_dr_material
        objectName: "elev2_dr"
        frameMaps: [{ colorMap: images_elev2_dr_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7d_material
        objectName: "tnnl_flr7d"
        frameMaps: [{ colorMap: images_tnnl_flr7d_png_texture }]
    }
    BrushMaterial {
        id: con1_bord02_material
        objectName: "con1_bord02"
        frameMaps: [{ colorMap: images_con1_bord02_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr8_material
        objectName: "tnnl_flr8"
        frameMaps: [{ colorMap: images_tnnl_flr8_png_texture }]
    }
    BrushMaterial {
        id: scroll_conv3_material
        objectName: "scroll_conv3"
        frameMaps: [{ colorMap: images_scroll_conv3_png_texture }]
        scroll: true
        textureWidth: 128
    }
    BrushMaterial {
        id: tnnl_lgtbrd2_material
        objectName: "tnnl_lgtbrd2"
        frameMaps: [{ colorMap: images_tnnl_lgtbrd2_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swr1_material
        objectName: "tnnl_swr1"
        frameMaps: [{ colorMap: images_tnnl_swr1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4b_material
        objectName: "tnnl_flr4b"
        frameMaps: [{ colorMap: images_tnnl_flr4b_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    BrushMaterial {
        id: rocketstage1_material
        objectName: "rocketstage1"
        frameMaps: [{ colorMap: images_rocketstage1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12a2_material
        objectName: "tnnl_w12a2"
        frameMaps: [{ colorMap: images_tnnl_w12a2_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4_material
        objectName: "tnnl_w4"
        frameMaps: [{ colorMap: images_tnnl_w4_png_texture }]
    }
    BrushMaterial {
        id: fifties_ceil01_material
        objectName: "fifties_ceil01"
        frameMaps: [{ colorMap: images_fifties_ceil01_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4b_material
        objectName: "tnnl_w4b"
        frameMaps: [{ colorMap: images_tnnl_w4b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1_material
        objectName: "tnnl_brd1"
        frameMaps: [{ colorMap: images_tnnl_brd1_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet1_material
        objectName: "silo2_wet1"
        frameMaps: [{ colorMap: images_silo2_wet1_png_texture }]
    }
    BrushMaterial {
        id: crete4b1_material
        objectName: "crete4b1"
        frameMaps: [{ colorMap: images_crete4b1_png_texture }]
    }
    BrushMaterial {
        id: silo2_wetdr_material
        objectName: "silo2_wetdr"
        frameMaps: [{ colorMap: images_silo2_wetdr_png_texture }]
    }
    BrushMaterial {
        id: crete4_stp01_material
        objectName: "crete4_stp01"
        frameMaps: [{ colorMap: images_crete4_stp01_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
    }
    BrushMaterial {
        id: stripes5_material
        objectName: "stripes5"
        frameMaps: [{ colorMap: images_stripes5_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1_material
        objectName: "silo2_c1"
        frameMaps: [{ colorMap: images_silo2_c1_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr1_material
        objectName: "c1a1_flr1"
        frameMaps: [{ colorMap: images_c1a1_flr1_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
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
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr2_material
        objectName: "tnnl_flr2"
        frameMaps: [{ colorMap: images_tnnl_flr2_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1b_material
        objectName: "silo2_brd1b"
        frameMaps: [{ colorMap: images_silo2_brd1b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: _light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
    }
    BrushMaterial {
        id: xcrate10b_material
        objectName: "xcrate10b"
        frameMaps: [{ colorMap: images_xcrate10b_png_texture }]
    }
    BrushMaterial {
        id: xcrate10c_material
        objectName: "xcrate10c"
        frameMaps: [{ colorMap: images_xcrate10c_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2_material
        objectName: "-0silo2_p2"
        frameMaps: [{ colorMap: images__0silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: xcrate10d_material
        objectName: "xcrate10d"
        frameMaps: [{ colorMap: images_xcrate10d_png_texture }]
    }
    BrushMaterial {
        id: rocketmain_material
        objectName: "rocketmain"
        frameMaps: [{ colorMap: images_rocketmain_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: _0out_crt2b_material
        objectName: "-0out_crt2b"
        frameMaps: [{ colorMap: images__0out_crt2b_png_texture }]
    }
    BrushMaterial {
        id: xcrate10a_material
        objectName: "xcrate10a"
        frameMaps: [{ colorMap: images_xcrate10a_png_texture }]
    }
    BrushMaterial {
        id: generic001_material
        objectName: "generic001"
        frameMaps: [{ colorMap: images_generic001_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_oxy_material
        objectName: "-0c1a4_oxy"
        frameMaps: [{ colorMap: images__0c1a4_oxy_png_texture }]
    }
    BrushMaterial {
        id: _light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: rocketennoz_material
        objectName: "rocketennoz"
        frameMaps: [{ colorMap: images_rocketennoz_png_texture }]
    }
    BrushMaterial {
        id: _light3f_material
        objectName: "~light3f"
        frameMaps: [{ colorMap: images__light3f_png_texture }]
    }
    BrushMaterial {
        id: _0c1a4_fuel_material
        objectName: "-0c1a4_fuel"
        frameMaps: [{ colorMap: images__0c1a4_fuel_png_texture }]
    }
    BrushMaterial {
        id: silo2_w2b_material
        objectName: "silo2_w2b"
        frameMaps: [{ colorMap: images_silo2_w2b_png_texture }]
    }
    BrushMaterial {
        id: rocketpayload_material
        objectName: "rocketpayload"
        frameMaps: [{ colorMap: images_rocketpayload_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5a_material
        objectName: "tnnl_w5a"
        frameMaps: [{ colorMap: images_tnnl_w5a_png_texture }]
    }
    BrushMaterial {
        id: rocketsep_material
        objectName: "rocketsep"
        frameMaps: [{ colorMap: images_rocketsep_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5d_material
        objectName: "tnnl_w5d"
        frameMaps: [{ colorMap: images_tnnl_w5d_png_texture }]
    }
    BrushMaterial {
        id: babtech9d_material
        objectName: "babtech9d"
        frameMaps: [{ colorMap: images_babtech9d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5f_material
        objectName: "tnnl_w5f"
        frameMaps: [{ colorMap: images_tnnl_w5f_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5f3_material
        objectName: "tnnl_w5f3"
        frameMaps: [{ colorMap: images_tnnl_w5f3_png_texture }]
    }
    BrushMaterial {
        id: ammo04_material
        objectName: "ammo04"
        frameMaps: [{ colorMap: images_ammo04_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5g_material
        objectName: "tnnl_w5g"
        frameMaps: [{ colorMap: images_tnnl_w5g_png_texture }]
    }
    BrushMaterial {
        id: _tracklite_material
        objectName: "~tracklite"
        frameMaps: [{ colorMap: images__tracklite_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w6_material
        objectName: "tnnl_w6"
        frameMaps: [{ colorMap: images_tnnl_w6_png_texture }]
    }
    BrushMaterial {
        id: ammo03_material
        objectName: "ammo03"
        frameMaps: [{ colorMap: images_ammo03_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w6_2_material
        objectName: "tnnl_w6_2"
        frameMaps: [{ colorMap: images_tnnl_w6_2_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w7_material
        objectName: "tnnl_w7"
        frameMaps: [{ colorMap: images_tnnl_w7_png_texture }]
    }
    BrushMaterial {
        id: ammo02_material
        objectName: "ammo02"
        frameMaps: [{ colorMap: images_ammo02_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w7b_material
        objectName: "tnnl_w7b"
        frameMaps: [{ colorMap: images_tnnl_w7b_png_texture }]
    }
    BrushMaterial {
        id: rocketnose_material
        objectName: "rocketnose"
        frameMaps: [{ colorMap: images_rocketnose_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a2b2_root
        objectName: "c2a2b2_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a2b2_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a2b2
                castsShadows: false
                objectName: "c2a2b2"
                source: "meshes/c2a2b2_mesh.mesh"
                materials: [
                    _gwater3_material,
                    _0_fifts_lght5_material,
                    _0_generic85_material,
                    _0_generic86_material,
                    _0_generic86b_material,
                    _0_generic86r_material,
                    _0_metalstch2_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt2_material,
                    _a_fifts_lght5_material,
                    _0c1a4_fuel_material,
                    _0c1a4_oxy_material,
                    _0out_crt2b_material,
                    _0silo2_p2_material,
                    ammo01_material,
                    ammo02_material,
                    ammo03_material,
                    ammo04_material,
                    babtech9d_material,
                    c1a1_flr1_material,
                    c2a4_conv1_material,
                    c2a4_conv2_material,
                    c3a1_nrc2b_material,
                    con1_bord02_material,
                    con1_wall01p_material,
                    crete2_flr03c_material,
                    crete3_flr04_material,
                    crete3_wall02_material,
                    crete4b1_material,
                    crete4_stp01_material,
                    elev2_dr_material,
                    fifties_ceil01_material,
                    fifties_cmp3b_material,
                    generic001_material,
                    generic012_material,
                    lab1_cab2_material,
                    lab1_gad2b_material,
                    lab1_stair2b_material,
                    lab1_trim3_material,
                    rocketbottom_material,
                    rocketendet_material,
                    rocketennoz_material,
                    rocketmain_material,
                    rocketnose_material,
                    rocketpayload_material,
                    rocketsep_material,
                    rocketstage1_material,
                    scroll_conv3_material,
                    silo2_brd1b_material,
                    silo2_c1_material,
                    silo2_w2b_material,
                    silo2_wet1_material,
                    silo2_wetdr_material,
                    stripes2_material,
                    stripes5_material,
                    tnnl_brd1_material,
                    tnnl_c4_material,
                    tnnl_flr12a_material,
                    tnnl_flr2_material,
                    tnnl_flr4_material,
                    tnnl_flr4b_material,
                    tnnl_flr7d_material,
                    tnnl_flr8_material,
                    tnnl_lgtbrd2_material,
                    tnnl_swr1_material,
                    tnnl_swr2_material,
                    tnnl_swrc1_material,
                    tnnl_w12a2_material,
                    tnnl_w4_material,
                    tnnl_w4b_material,
                    tnnl_w5a_material,
                    tnnl_w5d_material,
                    tnnl_w5f_material,
                    tnnl_w5f3_material,
                    tnnl_w5g_material,
                    tnnl_w6_material,
                    tnnl_w6_2_material,
                    tnnl_w7_material,
                    tnnl_w7b_material,
                    xcrate10a_material,
                    xcrate10b_material,
                    xcrate10c_material,
                    xcrate10d_material,
                    _ladder1_material,
                    _light3b_material,
                    _light3c_material,
                    _light3e_material,
                    _light3f_material,
                    _light5b_material,
                    _tracklite_material,
                    black_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_grate3b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3b_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__grate3b_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_grate3b_mesh191.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate3b_mesh191.mesh"
                castsShadows: false
                materials: [
                    model2__grate3b_material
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
                    stripes2_material,
                    tnnl_flr12a_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_cmp3b_material,
                    stripes2_material,
                    tnnl_flr12a_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/nwbarrel_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/nwbarrel_mesh.mesh"
                castsShadows: false
                materials: [
                    nwbarrel_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_tension3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension3_mesh.mesh"
                castsShadows: false
                materials: [
                    model6__tension3_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/_tension3_mesh205.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension3_mesh205.mesh"
                castsShadows: false
                materials: [
                    model7__tension3_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh.mesh"
                castsShadows: false
                materials: [
                    model8__rail1b_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/_tension3_mesh211.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension3_mesh211.mesh"
                castsShadows: false
                materials: [
                    model9__tension3_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/_tension3_mesh213.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension3_mesh213.mesh"
                castsShadows: false
                materials: [
                    model10__tension3_material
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
            shape: MeshShape { source: "meshes/_grate4a_mesh219.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh219.mesh"
                castsShadows: false
                materials: [
                    model12__grate4a_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    model13__ladder1_material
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
            shape: MeshShape { source: "meshes/_grate4a_mesh227.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh227.mesh"
                castsShadows: false
                materials: [
                    model15__grate4a_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/c2a2_dr_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a2_dr_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a2_dr_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/c2a2_dr_mesh233.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a2_dr_mesh233.mesh"
                castsShadows: false
                materials: [
                    c2a2_dr_material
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
                    barrel4_material,
                    fifties_cmp3b_material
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
                    barrel4_material,
                    fifties_cmp3b_material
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
                    barrel4_material,
                    fifties_cmp3b_material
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
                    barrel4_material,
                    fifties_cmp3b_material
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
                    barrel4_material,
                    fifties_cmp3b_material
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
                    barrel4_material,
                    fifties_cmp3b_material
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
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh255.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh255.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh257.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh257.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh259.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh259.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh261.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh261.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh263.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh263.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh265.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh265.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh267.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh267.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh269.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh269.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/out_slat01_mesh271.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/out_slat01_mesh271.mesh"
                castsShadows: false
                materials: [
                    out_slat01_material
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
            shape: ConvexHullShape { source: "meshes/_gwater2_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/_gwater2_mesh.mesh"
                castsShadows: false
                materials: [
                    _gwater2_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            position: Qt.vector3d(15.04, 2.36, -13.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-15.04, -2.36, 13.04)
                shape: ConvexHullShape { source: "meshes/_40_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-15.04, -2.36, 13.04)
                source: "meshes/_40_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            position: Qt.vector3d(15.52, 2.36, -13.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-15.52, -2.36, 13.04)
                shape: ConvexHullShape { source: "meshes/_41_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-15.52, -2.36, 13.04)
                source: "meshes/_41_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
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
            position: Qt.vector3d(36.66, 1.4, -34.95)
            shape: MeshShape { source: "meshes/_43_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_43_mesh.mesh"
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
    }

    // Animations:
}
