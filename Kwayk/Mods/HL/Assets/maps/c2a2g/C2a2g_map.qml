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
    // Resources
    Texture {
        id: images_crate08_png_texture
        objectName: "images/crate08.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate08.png"
    }
    Texture {
        id: images_out_mud1_png_texture
        objectName: "images/out_mud1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_mud1.png"
    }
    Texture {
        id: images_out_pav3_png_texture
        objectName: "images/out_pav3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pav3.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_out_snbag_png_texture
        objectName: "images/out_snbag.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbag.png"
    }
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images_out_snbag2_png_texture
        objectName: "images/out_snbag2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbag2.png"
    }
    Texture {
        id: images_crate06_png_texture
        objectName: "images/crate06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate06.png"
    }
    Texture {
        id: images_out_snbagc_png_texture
        objectName: "images/out_snbagc.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbagc.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_out_wall7_png_texture
        objectName: "images/out_wall7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall7.png"
    }
    Texture {
        id: images_crate05_png_texture
        objectName: "images/crate05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate05.png"
    }
    Texture {
        id: images_pfab_dskdrwr_png_texture
        objectName: "images/pfab_dskdrwr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_dskdrwr.png"
    }
    Texture {
        id: images__light3a_png_texture
        objectName: "images/~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3a.png"
    }
    Texture {
        id: images_silo2_w2b_png_texture
        objectName: "images/silo2_w2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_w2b.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images__lab1_comp3f_png_texture
        objectName: "images/~lab1_comp3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3f.png"
    }
    Texture {
        id: images_steel_png_texture
        objectName: "images/steel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/steel.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images_generic039_png_texture
        objectName: "images/generic039.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic039.png"
    }
    Texture {
        id: images_generic77_png_texture
        objectName: "images/generic77.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic77.png"
    }
    Texture {
        id: images_bcrate18_png_texture
        objectName: "images/bcrate18.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate18.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_lab1_cab2_png_texture
        objectName: "images/lab1_cab2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cab2.png"
    }
    Texture {
        id: images_lab1_stair1b_png_texture
        objectName: "images/lab1_stair1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair1b.png"
    }
    Texture {
        id: images__trn_lt1_png_texture
        objectName: "images/~trn_lt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~trn_lt1.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_crate08b_png_texture
        objectName: "images/crate08b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate08b.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_crate13_png_texture
        objectName: "images/crate13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate13.png"
    }
    Texture {
        id: images_out_boxa_png_texture
        objectName: "images/out_boxa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_boxa.png"
    }
    Texture {
        id: images__tracklite_png_texture
        objectName: "images/~tracklite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~tracklite.png"
    }
    Texture {
        id: images_out_boxb_png_texture
        objectName: "images/out_boxb.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_boxb.png"
    }
    Texture {
        id: images_crate10_png_texture
        objectName: "images/crate10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate10.png"
    }
    Texture {
        id: images_out_boxc_png_texture
        objectName: "images/out_boxc.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_boxc.png"
    }
    Texture {
        id: images_out_boxd_png_texture
        objectName: "images/out_boxd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_boxd.png"
    }
    Texture {
        id: images_generic86_png_texture
        objectName: "images/generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86.png"
    }
    Texture {
        id: images__out_net1b_png_texture
        objectName: "images/_out_net1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_out_net1b.png"
    }
    Texture {
        id: images_tnnl_lgtbrd2_png_texture
        objectName: "images/tnnl_lgtbrd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_lgtbrd2.png"
    }
    Texture {
        id: images_xcrate10b_png_texture
        objectName: "images/xcrate10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10b.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images_crate02_png_texture
        objectName: "images/crate02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate02.png"
    }
    Texture {
        id: images_tnnl_w12b_png_texture
        objectName: "images/tnnl_w12b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12b.png"
    }
    Texture {
        id: images_xcrate10a_png_texture
        objectName: "images/xcrate10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10a.png"
    }
    Texture {
        id: images_tnnl_w14a_png_texture
        objectName: "images/tnnl_w14a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w14a.png"
    }
    Texture {
        id: images_tnnl_flr8_png_texture
        objectName: "images/tnnl_flr8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr8.png"
    }
    Texture {
        id: images_tnnl_w4_png_texture
        objectName: "images/tnnl_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4.png"
    }
    Texture {
        id: images_tnnl_w4a_png_texture
        objectName: "images/tnnl_w4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4a.png"
    }
    Texture {
        id: images_brdly_btile1_png_texture
        objectName: "images/brdly_btile1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/brdly_btile1.png"
    }
    Texture {
        id: images_tnnl_w4b_png_texture
        objectName: "images/tnnl_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4b.png"
    }
    Texture {
        id: images_tnnl_w7b_png_texture
        objectName: "images/tnnl_w7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w7b.png"
    }
    Texture {
        id: images_tnnl_w5a_png_texture
        objectName: "images/tnnl_w5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5a.png"
    }
    Texture {
        id: images_crate02b_png_texture
        objectName: "images/crate02b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate02b.png"
    }
    Texture {
        id: images_tnnl_w7_png_texture
        objectName: "images/tnnl_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w7.png"
    }
    Texture {
        id: images_out_pave2_png_texture
        objectName: "images/out_pave2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pave2.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images__generic87_png_texture
        objectName: "images/~generic87.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~generic87.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_tnnl_c1_png_texture
        objectName: "images/tnnl_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c1.png"
    }
    Texture {
        id: images_out_tnt2_png_texture
        objectName: "images/out_tnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_tnt2.png"
    }
    Texture {
        id: images_tnnl_c3c_png_texture
        objectName: "images/tnnl_c3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c3c.png"
    }
    Texture {
        id: images_xcrate10d_png_texture
        objectName: "images/xcrate10d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10d.png"
    }
    Texture {
        id: images_tnnl_c3d_png_texture
        objectName: "images/tnnl_c3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c3d.png"
    }
    Texture {
        id: images_lab1_brd3_png_texture
        objectName: "images/lab1_brd3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3.png"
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
        id: images_out_pave1_png_texture
        objectName: "images/out_pave1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pave1.png"
    }
    Texture {
        id: images_tnnl_flr6b_png_texture
        objectName: "images/tnnl_flr6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr6b.png"
    }
    Texture {
        id: images_xcrate10c_png_texture
        objectName: "images/xcrate10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10c.png"
    }
    Texture {
        id: images_tnnl_flr7d_png_texture
        objectName: "images/tnnl_flr7d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7d.png"
    }
    Texture {
        id: images_generic028c_png_texture
        objectName: "images/generic028c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028c.png"
    }
    Texture {
        id: images_tnnl_flr7e_png_texture
        objectName: "images/tnnl_flr7e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7e.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_flatbed_hlite2_png_texture
        objectName: "images/flatbed_hlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_hlite2.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images_ammo03_png_texture
        objectName: "images/ammo03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo03.png"
    }
    Texture {
        id: images_flatbed_engine_png_texture
        objectName: "images/flatbed_engine.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_engine.png"
    }
    Texture {
        id: images_ammo04_png_texture
        objectName: "images/ammo04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo04.png"
    }
    Texture {
        id: images_c3a1_nrc2b_png_texture
        objectName: "images/c3a1_nrc2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2b.png"
    }
    Texture {
        id: images_babtech9d_png_texture
        objectName: "images/babtech9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech9d.png"
    }
    Texture {
        id: images_babtech_bordl9_png_texture
        objectName: "images/babtech_bordl9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_bordl9.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images_babtech_dr1c_png_texture
        objectName: "images/babtech_dr1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr1c.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_c1a1_flr1_png_texture
        objectName: "images/c1a1_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr1.png"
    }
    Texture {
        id: images_generic108a_png_texture
        objectName: "images/generic108a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic108a.png"
    }
    Texture {
        id: images_c2a2_dr_png_texture
        objectName: "images/c2a2_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_dr.png"
    }
    Texture {
        id: images_train_und2_png_texture
        objectName: "images/train_und2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/train_und2.png"
    }
    Texture {
        id: images_ca1x_con1b_png_texture
        objectName: "images/ca1x_con1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_con1b.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images__0_tnnl_lgt2_png_texture
        objectName: "images/+0~tnnl_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt2.png"
    }
    Texture {
        id: images_flatbed_top_png_texture
        objectName: "images/flatbed_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_top.png"
    }
    Texture {
        id: images__0_tnnl_lgt3_png_texture
        objectName: "images/+0~tnnl_lgt3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt3.png"
    }
    Texture {
        id: images_c2a2a_sign1_png_texture
        objectName: "images/c2a2a_sign1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2a_sign1.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images_flatbed_tlite2_png_texture
        objectName: "images/flatbed_tlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_tlite2.png"
    }
    Texture {
        id: images__0crete2_flr5_png_texture
        objectName: "images/-0crete2_flr5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0crete2_flr5.png"
    }
    Texture {
        id: images__0out_rk3_png_texture
        objectName: "images/-0out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk3.png"
    }
    Texture {
        id: images_flatbed_pod_png_texture
        objectName: "images/flatbed_pod.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_pod.png"
    }
    Texture {
        id: images__0out_w3_png_texture
        objectName: "images/-0out_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_w3.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_emerglight_png_texture
        objectName: "images/emerglight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/emerglight.png"
    }
    Texture {
        id: images_crete4b1_png_texture
        objectName: "images/crete4b1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4b1.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
    }
    Texture {
        id: images_ngin_front_png_texture
        objectName: "images/ngin_front.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_front.png"
    }
    Texture {
        id: images_crete4_stp01_png_texture
        objectName: "images/crete4_stp01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_stp01.png"
    }
    Texture {
        id: images_crete_bord01_png_texture
        objectName: "images/crete_bord01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete_bord01.png"
    }
    Texture {
        id: images_ngin_door_png_texture
        objectName: "images/ngin_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_door.png"
    }
    Texture {
        id: images_crete_bord04_png_texture
        objectName: "images/crete_bord04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete_bord04.png"
    }
    Texture {
        id: images_generic99c_png_texture
        objectName: "images/generic99c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic99c.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_ngin_cabrear_png_texture
        objectName: "images/ngin_cabrear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_cabrear.png"
    }
    Texture {
        id: images_fifties_ceil01_png_texture
        objectName: "images/fifties_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_ceil01.png"
    }
    Texture {
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images_fifties_ceil03_png_texture
        objectName: "images/fifties_ceil03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_ceil03.png"
    }
    Texture {
        id: images_ngin_cabfr_png_texture
        objectName: "images/ngin_cabfr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_cabfr.png"
    }
    Texture {
        id: images_fifties_cmp4e_png_texture
        objectName: "images/fifties_cmp4e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp4e.png"
    }
    Texture {
        id: images_generic031_png_texture
        objectName: "images/generic031.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_c3a1_nrc2_png_texture
        objectName: "images/c3a1_nrc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2.png"
    }
    Texture {
        id: images_ngin_glue_png_texture
        objectName: "images/ngin_glue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_glue.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_ngin_top_png_texture
        objectName: "images/ngin_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_top.png"
    }
    Texture {
        id: images_crete3_wall02_png_texture
        objectName: "images/crete3_wall02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall02.png"
    }
    Texture {
        id: images__0_lab_crt1_png_texture
        objectName: "images/+0~lab_crt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt1.png"
    }
    Texture {
        id: images_ngin_side_png_texture
        objectName: "images/ngin_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ngin_side.png"
    }
    Texture {
        id: images_crete3_wall01_png_texture
        objectName: "images/crete3_wall01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_wall01.png"
    }
    Texture {
        id: images_crete3_ceil03c_png_texture
        objectName: "images/crete3_ceil03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_ceil03c.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images__a_generic86r_png_texture
        objectName: "images/+a~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86r.png"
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
    BrushMaterial {
        id: model1__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model7__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model19_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model19__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model23_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model24_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model30__out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: model35__out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: model36__out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2_material
        objectName: "c3a1_nrc2"
        frameMaps: [{ colorMap: images_c3a1_nrc2_png_texture }]
    }
    BrushMaterial {
        id: glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: crate02b_material
        objectName: "crate02b"
        frameMaps: [{ colorMap: images_crate02b_png_texture }]
    }
    BrushMaterial {
        id: crate08b_material
        objectName: "crate08b"
        frameMaps: [{ colorMap: images_crate08b_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: crate08_material
        objectName: "crate08"
        frameMaps: [{ colorMap: images_crate08_png_texture }]
    }
    BrushMaterial {
        id: crate02_material
        objectName: "crate02"
        frameMaps: [{ colorMap: images_crate02_png_texture }]
    }
    BrushMaterial {
        id: generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: train_und2_material
        objectName: "train_und2"
        frameMaps: [{ colorMap: images_train_und2_png_texture }]
    }
    BrushMaterial {
        id: bcrate18_material
        objectName: "bcrate18"
        frameMaps: [{ colorMap: images_bcrate18_png_texture }]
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
        id: ngin_door_material
        objectName: "ngin_door"
        frameMaps: [{ colorMap: images_ngin_door_png_texture }]
    }
    BrushMaterial {
        id: ngin_front_material
        objectName: "ngin_front"
        frameMaps: [{ colorMap: images_ngin_front_png_texture }]
    }
    BrushMaterial {
        id: ngin_glue_material
        objectName: "ngin_glue"
        frameMaps: [{ colorMap: images_ngin_glue_png_texture }]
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
        id: flatbed_tlite2_material
        objectName: "flatbed_tlite2"
        frameMaps: [{ colorMap: images_flatbed_tlite2_png_texture }]
    }
    BrushMaterial {
        id: flatbed_top_material
        objectName: "flatbed_top"
        frameMaps: [{ colorMap: images_flatbed_top_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: brdly_btile1_material
        objectName: "brdly_btile1"
        frameMaps: [{ colorMap: images_brdly_btile1_png_texture }]
    }
    BrushMaterial {
        id: generic86_material
        objectName: "generic86"
        frameMaps: [{ colorMap: images_generic86_png_texture }]
    }
    BrushMaterial {
        id: _out_net1b_material
        objectName: "_out_net1b"
        frameMaps: [{ colorMap: images__out_net1b_png_texture }]
    }
    BrushMaterial {
        id: generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: out_pave1_material
        objectName: "out_pave1"
        frameMaps: [{ colorMap: images_out_pave1_png_texture }]
    }
    BrushMaterial {
        id: out_pave2_material
        objectName: "out_pave2"
        frameMaps: [{ colorMap: images_out_pave2_png_texture }]
    }
    BrushMaterial {
        id: out_tnt2_material
        objectName: "out_tnt2"
        frameMaps: [{ colorMap: images_out_tnt2_png_texture }]
    }
    BrushMaterial {
        id: crate05_material
        objectName: "crate05"
        frameMaps: [{ colorMap: images_crate05_png_texture }]
    }
    BrushMaterial {
        id: crate06_material
        objectName: "crate06"
        frameMaps: [{ colorMap: images_crate06_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: crate10_material
        objectName: "crate10"
        frameMaps: [{ colorMap: images_crate10_png_texture }]
    }
    BrushMaterial {
        id: crate13_material
        objectName: "crate13"
        frameMaps: [{ colorMap: images_crate13_png_texture }]
    }
    BrushMaterial {
        id: lab1_cab2_material
        objectName: "lab1_cab2"
        frameMaps: [{ colorMap: images_lab1_cab2_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: crete4_stp01_material
        objectName: "crete4_stp01"
        frameMaps: [{ colorMap: images_crete4_stp01_png_texture }]
    }
    BrushMaterial {
        id: crete_bord01_material
        objectName: "crete_bord01"
        frameMaps: [{ colorMap: images_crete_bord01_png_texture }]
    }
    BrushMaterial {
        id: crete_bord04_material
        objectName: "crete_bord04"
        frameMaps: [{ colorMap: images_crete_bord04_png_texture }]
    }
    BrushMaterial {
        id: emerglight_material
        objectName: "emerglight"
        frameMaps: [{ colorMap: images_emerglight_png_texture }]
    }
    BrushMaterial {
        id: fifties_ceil01_material
        objectName: "fifties_ceil01"
        frameMaps: [{ colorMap: images_fifties_ceil01_png_texture }]
    }
    BrushMaterial {
        id: fifties_ceil03_material
        objectName: "fifties_ceil03"
        frameMaps: [{ colorMap: images_fifties_ceil03_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp4e_material
        objectName: "fifties_cmp4e"
        frameMaps: [{ colorMap: images_fifties_cmp4e_png_texture }]
    }
    BrushMaterial {
        id: generic031_material
        objectName: "generic031"
        frameMaps: [{ colorMap: images_generic031_png_texture }]
    }
    BrushMaterial {
        id: generic039_material
        objectName: "generic039"
        frameMaps: [{ colorMap: images_generic039_png_texture }]
    }
    BrushMaterial {
        id: generic77_material
        objectName: "generic77"
        frameMaps: [{ colorMap: images_generic77_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3_material
        objectName: "lab1_brd3"
        frameMaps: [{ colorMap: images_lab1_brd3_png_texture }]
    }
    BrushMaterial {
        id: crete4b1_material
        objectName: "crete4b1"
        frameMaps: [{ colorMap: images_crete4b1_png_texture }]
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
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: out_boxa_material
        objectName: "out_boxa"
        frameMaps: [{ colorMap: images_out_boxa_png_texture }]
    }
    BrushMaterial {
        id: out_boxb_material
        objectName: "out_boxb"
        frameMaps: [{ colorMap: images_out_boxb_png_texture }]
    }
    BrushMaterial {
        id: out_boxc_material
        objectName: "out_boxc"
        frameMaps: [{ colorMap: images_out_boxc_png_texture }]
    }
    BrushMaterial {
        id: out_boxd_material
        objectName: "out_boxd"
        frameMaps: [{ colorMap: images_out_boxd_png_texture }]
    }
    BrushMaterial {
        id: out_mud1_material
        objectName: "out_mud1"
        frameMaps: [{ colorMap: images_out_mud1_png_texture }]
    }
    BrushMaterial {
        id: out_pav3_material
        objectName: "out_pav3"
        frameMaps: [{ colorMap: images_out_pav3_png_texture }]
    }
    BrushMaterial {
        id: out_snbag_material
        objectName: "out_snbag"
        frameMaps: [{ colorMap: images_out_snbag_png_texture }]
    }
    BrushMaterial {
        id: out_snbag2_material
        objectName: "out_snbag2"
        frameMaps: [{ colorMap: images_out_snbag2_png_texture }]
    }
    BrushMaterial {
        id: out_snbagc_material
        objectName: "out_snbagc"
        frameMaps: [{ colorMap: images_out_snbagc_png_texture }]
    }
    BrushMaterial {
        id: babtech9d_material
        objectName: "babtech9d"
        frameMaps: [{ colorMap: images_babtech9d_png_texture }]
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
        id: _0_tnnl_lgt3_material
        objectName: "+0~tnnl_lgt3"
        frameMaps: [{ colorMap: images__0_tnnl_lgt3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt3_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght5_material
        objectName: "+a~fifts_lght5"
        frameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: _0crete2_flr5_material
        objectName: "-0crete2_flr5"
        frameMaps: [{ colorMap: images__0crete2_flr5_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
    }
    BrushMaterial {
        id: _0out_w3_material
        objectName: "-0out_w3"
        frameMaps: [{ colorMap: images__0out_w3_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
    }
    BrushMaterial {
        id: ammo02_material
        objectName: "ammo02"
        frameMaps: [{ colorMap: images_ammo02_png_texture }]
    }
    BrushMaterial {
        id: ammo03_material
        objectName: "ammo03"
        frameMaps: [{ colorMap: images_ammo03_png_texture }]
    }
    BrushMaterial {
        id: ammo04_material
        objectName: "ammo04"
        frameMaps: [{ colorMap: images_ammo04_png_texture }]
    }
    BrushMaterial {
        id: out_wall7_material
        objectName: "out_wall7"
        frameMaps: [{ colorMap: images_out_wall7_png_texture }]
    }
    BrushMaterial {
        id: babtech_bordl9_material
        objectName: "babtech_bordl9"
        frameMaps: [{ colorMap: images_babtech_bordl9_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr1c_material
        objectName: "babtech_dr1c"
        frameMaps: [{ colorMap: images_babtech_dr1c_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr1_material
        objectName: "c1a1_flr1"
        frameMaps: [{ colorMap: images_c1a1_flr1_png_texture }]
    }
    BrushMaterial {
        id: c2a2a_sign1_material
        objectName: "c2a2a_sign1"
        frameMaps: [{ colorMap: images_c2a2a_sign1_png_texture }]
    }
    BrushMaterial {
        id: c2a2_dr_material
        objectName: "c2a2_dr"
        frameMaps: [{ colorMap: images_c2a2_dr_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con1b_material
        objectName: "ca1x_con1b"
        frameMaps: [{ colorMap: images_ca1x_con1b_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: crete3_ceil03c_material
        objectName: "crete3_ceil03c"
        frameMaps: [{ colorMap: images_crete3_ceil03c_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall01_material
        objectName: "crete3_wall01"
        frameMaps: [{ colorMap: images_crete3_wall01_png_texture }]
    }
    BrushMaterial {
        id: crete3_wall02_material
        objectName: "crete3_wall02"
        frameMaps: [{ colorMap: images_crete3_wall02_png_texture }]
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
        id: xcrate10d_material
        objectName: "xcrate10d"
        frameMaps: [{ colorMap: images_xcrate10d_png_texture }]
    }
    BrushMaterial {
        id: _generic87_material
        objectName: "~generic87"
        frameMaps: [{ colorMap: images__generic87_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3f_material
        objectName: "~lab1_comp3f"
        frameMaps: [{ colorMap: images__lab1_comp3f_png_texture }]
    }
    BrushMaterial {
        id: _light3a_material
        objectName: "~light3a"
        frameMaps: [{ colorMap: images__light3a_png_texture }]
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
        id: _tracklite_material
        objectName: "~tracklite"
        frameMaps: [{ colorMap: images__tracklite_png_texture }]
    }
    BrushMaterial {
        id: _trn_lt1_material
        objectName: "~trn_lt1"
        frameMaps: [{ colorMap: images__trn_lt1_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: xcrate10a_material
        objectName: "xcrate10a"
        frameMaps: [{ colorMap: images_xcrate10a_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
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
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: generic108a_material
        objectName: "generic108a"
        frameMaps: [{ colorMap: images_generic108a_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: _a_generic86b_material
        objectName: "+a~generic86b"
        frameMaps: [{ colorMap: images__a_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic86b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7d_material
        objectName: "tnnl_flr7d"
        frameMaps: [{ colorMap: images_tnnl_flr7d_png_texture }]
    }
    BrushMaterial {
        id: pfab_dskdrwr_material
        objectName: "pfab_dskdrwr"
        frameMaps: [{ colorMap: images_pfab_dskdrwr_png_texture }]
    }
    BrushMaterial {
        id: silo2_w2b_material
        objectName: "silo2_w2b"
        frameMaps: [{ colorMap: images_silo2_w2b_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: steel_material
        objectName: "steel"
        frameMaps: [{ colorMap: images_steel_png_texture }]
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
        id: tnnl_c1_material
        objectName: "tnnl_c1"
        frameMaps: [{ colorMap: images_tnnl_c1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c3c_material
        objectName: "tnnl_c3c"
        frameMaps: [{ colorMap: images_tnnl_c3c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c3d_material
        objectName: "tnnl_c3d"
        frameMaps: [{ colorMap: images_tnnl_c3d_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr2_material
        objectName: "tnnl_flr2"
        frameMaps: [{ colorMap: images_tnnl_flr2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr6b_material
        objectName: "tnnl_flr6b"
        frameMaps: [{ colorMap: images_tnnl_flr6b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7e_material
        objectName: "tnnl_flr7e"
        frameMaps: [{ colorMap: images_tnnl_flr7e_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr8_material
        objectName: "tnnl_flr8"
        frameMaps: [{ colorMap: images_tnnl_flr8_png_texture }]
    }
    BrushMaterial {
        id: tnnl_lgtbrd2_material
        objectName: "tnnl_lgtbrd2"
        frameMaps: [{ colorMap: images_tnnl_lgtbrd2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12b_material
        objectName: "tnnl_w12b"
        frameMaps: [{ colorMap: images_tnnl_w12b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w14a_material
        objectName: "tnnl_w14a"
        frameMaps: [{ colorMap: images_tnnl_w14a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4_material
        objectName: "tnnl_w4"
        frameMaps: [{ colorMap: images_tnnl_w4_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4a_material
        objectName: "tnnl_w4a"
        frameMaps: [{ colorMap: images_tnnl_w4a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4b_material
        objectName: "tnnl_w4b"
        frameMaps: [{ colorMap: images_tnnl_w4b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5a_material
        objectName: "tnnl_w5a"
        frameMaps: [{ colorMap: images_tnnl_w5a_png_texture }]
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
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a2g_root
        objectName: "c2a2g_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a2g_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a2g
                castsShadows: false
                objectName: "c2a2g"
                source: "meshes/c2a2g_mesh.mesh"
                materials: [
                    _0_fifts_lght5_material,
                    _0_light6a_material,
                    _0_tnnl_lgt1_material,
                    _0_tnnl_lgt2_material,
                    _0_tnnl_lgt3_material,
                    _a_fifts_lght5_material,
                    _0crete2_flr5_material,
                    _0out_rk3_material,
                    _0out_w3_material,
                    ammo01_material,
                    ammo02_material,
                    ammo03_material,
                    ammo04_material,
                    babtech9d_material,
                    babtech_bordl9_material,
                    babtech_dr1c_material,
                    babtech_dr4c_material,
                    c1a1_flr1_material,
                    c2a2a_sign1_material,
                    c2a2_dr_material,
                    ca1x_con1b_material,
                    con1_wall01p_material,
                    crete3_ceil03c_material,
                    crete3_flr04_material,
                    crete3_wall01_material,
                    crete3_wall02_material,
                    crete4b1_material,
                    crete4_flr01_material,
                    crete4_stp01_material,
                    crete_bord01_material,
                    crete_bord04_material,
                    emerglight_material,
                    fifties_ceil01_material,
                    fifties_ceil03_material,
                    fifties_cmp4e_material,
                    generic031_material,
                    generic039_material,
                    generic77_material,
                    lab1_brd3_material,
                    lab1_cab2_material,
                    lab1_stair1b_material,
                    lab1_stair2b_material,
                    lab1_trim3_material,
                    out_boxa_material,
                    out_boxb_material,
                    out_boxc_material,
                    out_boxd_material,
                    out_mud1_material,
                    out_pav3_material,
                    out_snbag_material,
                    out_snbag2_material,
                    out_snbagc_material,
                    out_wall7_material,
                    pfab_dskdrwr_material,
                    silo2_w2b_material,
                    sky_material,
                    steel_material,
                    stripes2_material,
                    tnnl_brd1_material,
                    tnnl_c1_material,
                    tnnl_c3c_material,
                    tnnl_c3d_material,
                    tnnl_flr2_material,
                    tnnl_flr4_material,
                    tnnl_flr6b_material,
                    tnnl_flr7d_material,
                    tnnl_flr7e_material,
                    tnnl_flr8_material,
                    tnnl_lgtbrd2_material,
                    tnnl_swrc1_material,
                    tnnl_w12b_material,
                    tnnl_w14a_material,
                    tnnl_w4_material,
                    tnnl_w4a_material,
                    tnnl_w4b_material,
                    tnnl_w5a_material,
                    tnnl_w7_material,
                    tnnl_w7b_material,
                    xcrate10a_material,
                    xcrate10b_material,
                    xcrate10c_material,
                    xcrate10d_material,
                    _generic87_material,
                    _lab1_comp3f_material,
                    _light3a_material,
                    _light3b_material,
                    _light3c_material,
                    _tracklite_material,
                    _trn_lt1_material,
                    black_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_rail1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__rail1_material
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
                    generic77_material,
                    tnnl_lgtbrd2_material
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
                    generic77_material,
                    tnnl_lgtbrd2_material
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
                    _0_lab_crt1_material,
                    crate09b_material,
                    generic108a_material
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
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material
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
            shape: MeshShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    model7__ladder1_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/steel_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/steel_mesh.mesh"
                castsShadows: false
                materials: [
                    steel_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: ConvexHullShape { source: "meshes/_9_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_9_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    _a_generic86b_material,
                    lab1_cab2_material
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
                    _0_generic86r_material,
                    lab1_cab2_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: ConvexHullShape { source: "meshes/_12_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_12_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    c2a2_dr_material,
                    c3a1_nrc2b_material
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
                    c2a2_dr_material,
                    c3a1_nrc2b_material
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
                    c3a1_nrc2_material,
                    lab1_cab2_material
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
            shape: ConvexHullShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    model19_generic99c_material,
                    model19__ladder1_material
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
            shape: MeshShape { source: "meshes/generic039_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic039_mesh.mesh"
                castsShadows: false
                materials: [
                    generic039_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model23_glass_med_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh255.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh255.mesh"
                castsShadows: false
                materials: [
                    model24_glass_med_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            position: Qt.vector3d(14.04, -7.44, -3.84)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-14.04, 7.44, 3.84)
                shape: ConvexHullShape { source: "meshes/_25_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-14.04, 7.44, 3.84)
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            position: Qt.vector3d(13.84, -7.44, -3.12)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-13.84, 7.44, 3.12)
                shape: ConvexHullShape { source: "meshes/_26_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-13.84, 7.44, 3.12)
                source: "meshes/_26_mesh.mesh"
                castsShadows: false
                materials: [
                    crate08_material,
                    crate08b_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            position: Qt.vector3d(10.44, -7.68, 2.4)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.44, 7.68, -2.4)
                shape: ConvexHullShape { source: "meshes/_27_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.44, 7.68, -2.4)
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    crate02_material,
                    crate02b_material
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
            position: Qt.vector3d(20.98, -7.12, 6.02)
            shape: MeshShape { source: "meshes/_29_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    brdly_btile1_material,
                    c3a1_nrc2b_material,
                    crete3_flr04_material,
                    generic86_material,
                    lab1_cab2_material,
                    black_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/_out_net1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_out_net1b_mesh.mesh"
                castsShadows: false
                materials: [
                    model30__out_net1b_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            position: Qt.vector3d(14.28, -4.58, 10.8)
            shape: MeshShape { source: "meshes/_31_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    generic028c_material,
                    out_pave1_material,
                    out_pave2_material,
                    out_tnt2_material,
                    black_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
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
            shape: MeshShape { source: "meshes/_0out_rk3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_0out_rk3_mesh.mesh"
                castsShadows: false
                materials: [
                    _0out_rk3_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/_out_net1b_mesh299.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_out_net1b_mesh299.mesh"
                castsShadows: false
                materials: [
                    model35__out_net1b_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/_out_net1b_mesh301.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_out_net1b_mesh301.mesh"
                castsShadows: false
                materials: [
                    model36__out_net1b_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            position: Qt.vector3d(26.48, -7.36, 4.84)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-26.48, 7.36, -4.84)
                shape: ConvexHullShape { source: "meshes/_37_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-26.48, 7.36, -4.84)
                source: "meshes/_37_mesh.mesh"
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
            id: _38
            objectName: "_38"
            userData: world
            position: Qt.vector3d(27.2, -7.04, 4.48)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-27.2, 7.04, -4.48)
                shape: ConvexHullShape { source: "meshes/_38_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-27.2, 7.04, -4.48)
                source: "meshes/_38_mesh.mesh"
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
                    crate10_material,
                    crate13_material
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
                    c3a1_nrc2_material,
                    lab1_cab2_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            position: Qt.vector3d(10.76, -14.56, -11.32)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-10.76, 14.56, 11.32)
                shape: ConvexHullShape { source: "meshes/bcrate18_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-10.76, 14.56, 11.32)
                source: "meshes/bcrate18_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            position: Qt.vector3d(8.68, -14.56, -8.72)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-8.68, 14.56, 8.72)
                shape: ConvexHullShape { source: "meshes/bcrate18_mesh325.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-8.68, 14.56, 8.72)
                source: "meshes/bcrate18_mesh325.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            position: Qt.vector3d(13.73, -14.56, -8.53)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-13.73, 14.56, 8.53)
                shape: ConvexHullShape { source: "meshes/bcrate18_mesh327.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-13.73, 14.56, 8.53)
                source: "meshes/bcrate18_mesh327.mesh"
                castsShadows: false
                materials: [
                    bcrate18_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            position: Qt.vector3d(-0.64, -0.08, -2.24)
            shape: MeshShape { source: "meshes/_44_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_44_mesh.mesh"
                castsShadows: false
                materials: [
                    ngin_cabfr_material,
                    ngin_cabrear_material,
                    ngin_door_material,
                    ngin_front_material,
                    ngin_glue_material,
                    ngin_side_material,
                    ngin_top_material,
                    train_und2_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            position: Qt.vector3d(-0.64, 0.24, -1.34)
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
            shape: MeshShape { source: "meshes/_46_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_46_mesh.mesh"
                castsShadows: false
                materials: [
                    _0medkit_material,
                    medkitedge1_material,
                    black_material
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
            position: Qt.vector3d(36.66, 1.4, -34.95)
            shape: MeshShape { source: "meshes/_48_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_48_mesh.mesh"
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
            shape: ConvexHullShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
    }

    // Animations:
}
