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
    // Resources
    Texture {
        id: images_lab1_w8ceil1a_png_texture
        objectName: "images/lab1_w8ceil1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w8ceil1a.png"
    }
    Texture {
        id: images__aelev_down_png_texture
        objectName: "images/+aelev_down.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+aelev_down.png"
    }
    Texture {
        id: images_lab1_stair1b_png_texture
        objectName: "images/lab1_stair1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair1b.png"
    }
    Texture {
        id: images_lab1_stair2a_png_texture
        objectName: "images/lab1_stair2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2a.png"
    }
    Texture {
        id: images_elev2_dr_png_texture
        objectName: "images/elev2_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_dr.png"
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
        id: images_lab1_w8ceil1_png_texture
        objectName: "images/lab1_w8ceil1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w8ceil1.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images_lab1_slot4e_png_texture
        objectName: "images/lab1_slot4e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4e.png"
    }
    Texture {
        id: images_lab3_w5_png_texture
        objectName: "images/lab3_w5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_w5.png"
    }
    Texture {
        id: images_lab4_gad3_png_texture
        objectName: "images/lab4_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab4_gad3.png"
    }
    Texture {
        id: images_metal_bord06_png_texture
        objectName: "images/metal_bord06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/metal_bord06.png"
    }
    Texture {
        id: images_out_rk3_png_texture
        objectName: "images/out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_rk3.png"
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
        id: images_silo2_wet4d_png_texture
        objectName: "images/silo2_wet4d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet4d.png"
    }
    Texture {
        id: images_glassgreen_png_texture
        objectName: "images/glassgreen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glassgreen.png"
    }
    Texture {
        id: images_generic104_png_texture
        objectName: "images/generic104.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104.png"
    }
    Texture {
        id: images_generic104a_png_texture
        objectName: "images/generic104a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104a.png"
    }
    Texture {
        id: images_generic104b_png_texture
        objectName: "images/generic104b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104b.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_generic111b_png_texture
        objectName: "images/generic111b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic111b.png"
    }
    Texture {
        id: images_generic86_png_texture
        objectName: "images/generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86.png"
    }
    Texture {
        id: images_generic95c_png_texture
        objectName: "images/generic95c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic95c.png"
    }
    Texture {
        id: images_generic_111c_png_texture
        objectName: "images/generic_111c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_111c.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_lab1_brd10_png_texture
        objectName: "images/lab1_brd10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd10.png"
    }
    Texture {
        id: images_lab1_cab2_png_texture
        objectName: "images/lab1_cab2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cab2.png"
    }
    Texture {
        id: images_lab1_gad2b_png_texture
        objectName: "images/lab1_gad2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad2b.png"
    }
    Texture {
        id: images_lab1_gad4_png_texture
        objectName: "images/lab1_gad4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad4.png"
    }
    Texture {
        id: images_lab1_slot4b_png_texture
        objectName: "images/lab1_slot4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4b.png"
    }
    Texture {
        id: images__aelev_up_png_texture
        objectName: "images/+aelev_up.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+aelev_up.png"
    }
    Texture {
        id: images_lab1_slot4c_png_texture
        objectName: "images/lab1_slot4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4c.png"
    }
    Texture {
        id: images_lab1_slot4d_png_texture
        objectName: "images/lab1_slot4d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4d.png"
    }
    Texture {
        id: images_generic99c_png_texture
        objectName: "images/generic99c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic99c.png"
    }
    Texture {
        id: images_tnnl_lgtbrd2_png_texture
        objectName: "images/tnnl_lgtbrd2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_lgtbrd2.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images_tnnl_w12_png_texture
        objectName: "images/tnnl_w12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12.png"
    }
    Texture {
        id: images_tnnl_w12a2_png_texture
        objectName: "images/tnnl_w12a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12a2.png"
    }
    Texture {
        id: images_tnnl_w12c2b_png_texture
        objectName: "images/tnnl_w12c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12c2b.png"
    }
    Texture {
        id: images__tension3_png_texture
        objectName: "images/_tension3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension3.png"
    }
    Texture {
        id: images_tnnl_w3_png_texture
        objectName: "images/tnnl_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w3.png"
    }
    Texture {
        id: images_tnnl_w4_png_texture
        objectName: "images/tnnl_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4.png"
    }
    Texture {
        id: images_crate03_png_texture
        objectName: "images/crate03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate03.png"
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
        id: images_tech_gen6_png_texture
        objectName: "images/tech_gen6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_gen6.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images__trn_lt1_png_texture
        objectName: "images/~trn_lt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~trn_lt1.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__trn_lt1b_png_texture
        objectName: "images/~trn_lt1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~trn_lt1b.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
    }
    Texture {
        id: images_tankrear_png_texture
        objectName: "images/tankrear.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tankrear.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_tankside_png_texture
        objectName: "images/tankside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tankside.png"
    }
    Texture {
        id: images_tanktop_png_texture
        objectName: "images/tanktop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tanktop.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images_tanktrak_png_texture
        objectName: "images/tanktrak.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tanktrak.png"
    }
    Texture {
        id: images_tanktur_png_texture
        objectName: "images/tanktur.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tanktur.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_lab1_comp7_png_texture
        objectName: "images/lab1_comp7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp7.png"
    }
    Texture {
        id: images_tnnl_flr2_png_texture
        objectName: "images/tnnl_flr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr2.png"
    }
    Texture {
        id: images_crate09_png_texture
        objectName: "images/crate09.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_tnnl_flr4c_png_texture
        objectName: "images/tnnl_flr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4c.png"
    }
    Texture {
        id: images_crate06_png_texture
        objectName: "images/crate06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate06.png"
    }
    Texture {
        id: images_tnnl_flr6b_png_texture
        objectName: "images/tnnl_flr6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr6b.png"
    }
    Texture {
        id: images_tnnl_flr7c_png_texture
        objectName: "images/tnnl_flr7c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7c.png"
    }
    Texture {
        id: images_c3a1_sign1_png_texture
        objectName: "images/c3a1_sign1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_sign1.png"
    }
    Texture {
        id: images_elev2_ciel_png_texture
        objectName: "images/elev2_ciel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_ciel.png"
    }
    Texture {
        id: images_elev1_trim_png_texture
        objectName: "images/elev1_trim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_trim.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_duct_vnt_png_texture
        objectName: "images/duct_vnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt.png"
    }
    Texture {
        id: images__a_generic86_png_texture
        objectName: "images/+a~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86.png"
    }
    Texture {
        id: images_pfab_vent2_png_texture
        objectName: "images/pfab_vent2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent2.png"
    }
    Texture {
        id: images_drkmtlt_wall010_png_texture
        objectName: "images/drkmtlt_wall010.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_wall010.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images_chromebar_png_texture
        objectName: "images/chromebar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chromebar.png"
    }
    Texture {
        id: images__a_tnnl_lgt3_png_texture
        objectName: "images/+a~tnnl_lgt3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt3.png"
    }
    Texture {
        id: images_c3a2_dr1_png_texture
        objectName: "images/c3a2_dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_dr1.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images_elev1_png_texture
        objectName: "images/elev1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1.png"
    }
    Texture {
        id: images__1lab3_w6_png_texture
        objectName: "images/-1lab3_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1lab3_w6.png"
    }
    Texture {
        id: images_babtech_bordl9_png_texture
        objectName: "images/babtech_bordl9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_bordl9.png"
    }
    Texture {
        id: images_c3a1_nrc2b_png_texture
        objectName: "images/c3a1_nrc2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2b.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_c3a1_nrc2_png_texture
        objectName: "images/c3a1_nrc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2.png"
    }
    Texture {
        id: images_barrel2b_png_texture
        objectName: "images/barrel2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel2b.png"
    }
    Texture {
        id: images_c2a4_w1a_png_texture
        objectName: "images/c2a4_w1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_w1a.png"
    }
    Texture {
        id: images__abutton3_png_texture
        objectName: "images/+abutton3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton3.png"
    }
    Texture {
        id: images_c1a1_tnk1_png_texture
        objectName: "images/c1a1_tnk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_tnk1.png"
    }
    Texture {
        id: images_c2a4_brd2b_png_texture
        objectName: "images/c2a4_brd2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd2b.png"
    }
    Texture {
        id: images_c1a1_w1b_png_texture
        objectName: "images/c1a1_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1b.png"
    }
    Texture {
        id: images__0_drkmtls1_png_texture
        objectName: "images/+0~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls1.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_pfab_vent3_png_texture
        objectName: "images/pfab_vent3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent3.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images_generic006_png_texture
        objectName: "images/generic006.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic006.png"
    }
    Texture {
        id: images_xeno_gird2_png_texture
        objectName: "images/xeno_gird2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_gird2.png"
    }
    Texture {
        id: images_elev2_flr_png_texture
        objectName: "images/elev2_flr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_flr.png"
    }
    Texture {
        id: images__0_lab1_cmp2_png_texture
        objectName: "images/+0~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_cmp2.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images_generic007_png_texture
        objectName: "images/generic007.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic007.png"
    }
    Texture {
        id: images__0_elev2_pan_png_texture
        objectName: "images/+0~elev2_pan.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~elev2_pan.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_elev2_ciel2_png_texture
        objectName: "images/elev2_ciel2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_ciel2.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images__0button3_png_texture
        objectName: "images/+0button3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button3.png"
    }
    Texture {
        id: images__0elev_down_png_texture
        objectName: "images/+0elev_down.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0elev_down.png"
    }
    Texture {
        id: images__0elev_up_png_texture
        objectName: "images/+0elev_up.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0elev_up.png"
    }
    Texture {
        id: images__a_drkmtls1_png_texture
        objectName: "images/+a~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~drkmtls1.png"
    }
    Texture {
        id: images__a_elev2_pan_png_texture
        objectName: "images/+a~elev2_pan.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~elev2_pan.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images__a_lab1_cmp2_png_texture
        objectName: "images/+a~lab1_cmp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~lab1_cmp2.png"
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
        id: images__0_tnnl_lgt3_png_texture
        objectName: "images/+0~tnnl_lgt3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt3.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: model2_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model2__tension3_material
        objectName: "_tension3"
        frameMaps: [{ colorMap: images__tension3_png_texture }]
    }
    BrushMaterial {
        id: model3_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model3__tension3_material
        objectName: "_tension3"
        frameMaps: [{ colorMap: images__tension3_png_texture }]
    }
    BrushMaterial {
        id: model4_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model4__tension3_material
        objectName: "_tension3"
        frameMaps: [{ colorMap: images__tension3_png_texture }]
    }
    BrushMaterial {
        id: model13__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model22__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model23__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model24__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model25_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model25__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model27_glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: model28_glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: model29_glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: model30_glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: model31_glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: model38_black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: model61_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model61__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model63_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: tech_gen6_material
        objectName: "tech_gen6"
        frameMaps: [{ colorMap: images_tech_gen6_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: _abutton3_material
        objectName: "+abutton3"
        frameMaps: [{ colorMap: images__abutton3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0button3_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: crate09_material
        objectName: "crate09"
        frameMaps: [{ colorMap: images_crate09_png_texture }]
    }
    BrushMaterial {
        id: xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
    }
    BrushMaterial {
        id: generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent2_material
        objectName: "pfab_vent2"
        frameMaps: [{ colorMap: images_pfab_vent2_png_texture }]
    }
    BrushMaterial {
        id: crate06_material
        objectName: "crate06"
        frameMaps: [{ colorMap: images_crate06_png_texture }]
    }
    BrushMaterial {
        id: _tension3_material
        objectName: "_tension3"
        frameMaps: [{ colorMap: images__tension3_png_texture }]
    }
    BrushMaterial {
        id: crate03_material
        objectName: "crate03"
        frameMaps: [{ colorMap: images_crate03_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent3_material
        objectName: "pfab_vent3"
        frameMaps: [{ colorMap: images_pfab_vent3_png_texture }]
    }
    BrushMaterial {
        id: _aelev_up_material
        objectName: "+aelev_up"
        frameMaps: [{ colorMap: images__aelev_up_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_up_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: elev2_dr_material
        objectName: "elev2_dr"
        frameMaps: [{ colorMap: images_elev2_dr_png_texture }]
    }
    BrushMaterial {
        id: _aelev_down_material
        objectName: "+aelev_down"
        frameMaps: [{ colorMap: images__aelev_down_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_down_png_texture }]
    }
    BrushMaterial {
        id: generic104_material
        objectName: "generic104"
        frameMaps: [{ colorMap: images_generic104_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_wall010_material
        objectName: "drkmtlt_wall010"
        frameMaps: [{ colorMap: images_drkmtlt_wall010_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt_material
        objectName: "duct_vnt"
        frameMaps: [{ colorMap: images_duct_vnt_png_texture }]
    }
    BrushMaterial {
        id: elev1_material
        objectName: "elev1"
        frameMaps: [{ colorMap: images_elev1_png_texture }]
    }
    BrushMaterial {
        id: elev1_trim_material
        objectName: "elev1_trim"
        frameMaps: [{ colorMap: images_elev1_trim_png_texture }]
    }
    BrushMaterial {
        id: elev2_ciel_material
        objectName: "elev2_ciel"
        frameMaps: [{ colorMap: images_elev2_ciel_png_texture }]
    }
    BrushMaterial {
        id: elev2_ciel2_material
        objectName: "elev2_ciel2"
        frameMaps: [{ colorMap: images_elev2_ciel2_png_texture }]
    }
    BrushMaterial {
        id: elev2_flr_material
        objectName: "elev2_flr"
        frameMaps: [{ colorMap: images_elev2_flr_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: generic006_material
        objectName: "generic006"
        frameMaps: [{ colorMap: images_generic006_png_texture }]
    }
    BrushMaterial {
        id: generic007_material
        objectName: "generic007"
        frameMaps: [{ colorMap: images_generic007_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: chromebar_material
        objectName: "chromebar"
        frameMaps: [{ colorMap: images_chromebar_png_texture }]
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
        id: generic111b_material
        objectName: "generic111b"
        frameMaps: [{ colorMap: images_generic111b_png_texture }]
    }
    BrushMaterial {
        id: generic86_material
        objectName: "generic86"
        frameMaps: [{ colorMap: images_generic86_png_texture }]
    }
    BrushMaterial {
        id: generic95c_material
        objectName: "generic95c"
        frameMaps: [{ colorMap: images_generic95c_png_texture }]
    }
    BrushMaterial {
        id: generic_111c_material
        objectName: "generic_111c"
        frameMaps: [{ colorMap: images_generic_111c_png_texture }]
    }
    BrushMaterial {
        id: glassgreen_material
        objectName: "glassgreen"
        frameMaps: [{ colorMap: images_glassgreen_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd10_material
        objectName: "lab1_brd10"
        frameMaps: [{ colorMap: images_lab1_brd10_png_texture }]
    }
    BrushMaterial {
        id: lab1_cab2_material
        objectName: "lab1_cab2"
        frameMaps: [{ colorMap: images_lab1_cab2_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp7_material
        objectName: "lab1_comp7"
        frameMaps: [{ colorMap: images_lab1_comp7_png_texture }]
    }
    BrushMaterial {
        id: babtech_bordl9_material
        objectName: "babtech_bordl9"
        frameMaps: [{ colorMap: images_babtech_bordl9_png_texture }]
    }
    BrushMaterial {
        id: _0_elev2_pan_material
        objectName: "+0~elev2_pan"
        frameMaps: [{ colorMap: images__0_elev2_pan_png_texture }]
        frameCount: 3
        alternateFrameMaps: [{ colorMap: images__a_elev2_pan_png_texture }]
        frameDuration: 100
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
        id: _0_lab1_cmp2_material
        objectName: "+0~lab1_cmp2"
        frameMaps: [{ colorMap: images__0_lab1_cmp2_png_texture }]
        frameCount: 3
        alternateFrameMaps: [{ colorMap: images__a_lab1_cmp2_png_texture }]
        frameDuration: 100
    }
    BrushMaterial {
        id: _0_light3a_material
        objectName: "+0~light3a"
        frameMaps: [{ colorMap: images__0_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light3a_png_texture }]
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
        id: _a_generic86_material
        objectName: "+a~generic86"
        frameMaps: [{ colorMap: images__a_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic86_png_texture }]
    }
    BrushMaterial {
        id: _a_light3a_material
        objectName: "+a~light3a"
        frameMaps: [{ colorMap: images__a_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light3a_png_texture }]
    }
    BrushMaterial {
        id: _a_tnnl_lgt3_material
        objectName: "+a~tnnl_lgt3"
        frameMaps: [{ colorMap: images__a_tnnl_lgt3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_tnnl_lgt3_png_texture }]
    }
    BrushMaterial {
        id: _1lab3_w6_material
        objectName: "-1lab3_w6"
        frameMaps: [{ colorMap: images__1lab3_w6_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad2b_material
        objectName: "lab1_gad2b"
        frameMaps: [{ colorMap: images_lab1_gad2b_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: barrel2b_material
        objectName: "barrel2b"
        frameMaps: [{ colorMap: images_barrel2b_png_texture }]
    }
    BrushMaterial {
        id: c1a1_tnk1_material
        objectName: "c1a1_tnk1"
        frameMaps: [{ colorMap: images_c1a1_tnk1_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1b_material
        objectName: "c1a1_w1b"
        frameMaps: [{ colorMap: images_c1a1_w1b_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd2b_material
        objectName: "c2a4_brd2b"
        frameMaps: [{ colorMap: images_c2a4_brd2b_png_texture }]
    }
    BrushMaterial {
        id: c2a4_w1a_material
        objectName: "c2a4_w1a"
        frameMaps: [{ colorMap: images_c2a4_w1a_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2_material
        objectName: "c3a1_nrc2"
        frameMaps: [{ colorMap: images_c3a1_nrc2_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: c3a1_sign1_material
        objectName: "c3a1_sign1"
        frameMaps: [{ colorMap: images_c3a1_sign1_png_texture }]
    }
    BrushMaterial {
        id: c3a2_dr1_material
        objectName: "c3a2_dr1"
        frameMaps: [{ colorMap: images_c3a2_dr1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12_material
        objectName: "tnnl_w12"
        frameMaps: [{ colorMap: images_tnnl_w12_png_texture }]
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
        id: tanktur_material
        objectName: "tanktur"
        frameMaps: [{ colorMap: images_tanktur_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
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
        id: tnnl_flr4c_material
        objectName: "tnnl_flr4c"
        frameMaps: [{ colorMap: images_tnnl_flr4c_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr6b_material
        objectName: "tnnl_flr6b"
        frameMaps: [{ colorMap: images_tnnl_flr6b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7c_material
        objectName: "tnnl_flr7c"
        frameMaps: [{ colorMap: images_tnnl_flr7c_png_texture }]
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
        id: tankside_material
        objectName: "tankside"
        frameMaps: [{ colorMap: images_tankside_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12a2_material
        objectName: "tnnl_w12a2"
        frameMaps: [{ colorMap: images_tnnl_w12a2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12c2b_material
        objectName: "tnnl_w12c2b"
        frameMaps: [{ colorMap: images_tnnl_w12c2b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w3_material
        objectName: "tnnl_w3"
        frameMaps: [{ colorMap: images_tnnl_w3_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4_material
        objectName: "tnnl_w4"
        frameMaps: [{ colorMap: images_tnnl_w4_png_texture }]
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
        id: _light3e_material
        objectName: "~light3e"
        frameMaps: [{ colorMap: images__light3e_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: _trn_lt1_material
        objectName: "~trn_lt1"
        frameMaps: [{ colorMap: images__trn_lt1_png_texture }]
    }
    BrushMaterial {
        id: _trn_lt1b_material
        objectName: "~trn_lt1b"
        frameMaps: [{ colorMap: images__trn_lt1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_w8ceil1a_material
        objectName: "lab1_w8ceil1a"
        frameMaps: [{ colorMap: images_lab1_w8ceil1a_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad4_material
        objectName: "lab1_gad4"
        frameMaps: [{ colorMap: images_lab1_gad4_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4b_material
        objectName: "lab1_slot4b"
        frameMaps: [{ colorMap: images_lab1_slot4b_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4c_material
        objectName: "lab1_slot4c"
        frameMaps: [{ colorMap: images_lab1_slot4c_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4d_material
        objectName: "lab1_slot4d"
        frameMaps: [{ colorMap: images_lab1_slot4d_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4e_material
        objectName: "lab1_slot4e"
        frameMaps: [{ colorMap: images_lab1_slot4e_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair1b_material
        objectName: "lab1_stair1b"
        frameMaps: [{ colorMap: images_lab1_stair1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2a_material
        objectName: "lab1_stair2a"
        frameMaps: [{ colorMap: images_lab1_stair2a_png_texture }]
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
        id: lab1_w8ceil1_material
        objectName: "lab1_w8ceil1"
        frameMaps: [{ colorMap: images_lab1_w8ceil1_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: lab3_w5_material
        objectName: "lab3_w5"
        frameMaps: [{ colorMap: images_lab3_w5_png_texture }]
    }
    BrushMaterial {
        id: lab4_gad3_material
        objectName: "lab4_gad3"
        frameMaps: [{ colorMap: images_lab4_gad3_png_texture }]
    }
    BrushMaterial {
        id: metal_bord06_material
        objectName: "metal_bord06"
        frameMaps: [{ colorMap: images_metal_bord06_png_texture }]
    }
    BrushMaterial {
        id: out_rk3_material
        objectName: "out_rk3"
        frameMaps: [{ colorMap: images_out_rk3_png_texture }]
    }
    BrushMaterial {
        id: out_w4b_material
        objectName: "out_w4b"
        frameMaps: [{ colorMap: images_out_w4b_png_texture }]
    }
    BrushMaterial {
        id: sign68_material
        objectName: "sign68"
        frameMaps: [{ colorMap: images_sign68_png_texture }]
    }
    BrushMaterial {
        id: sign79_material
        objectName: "sign79"
        frameMaps: [{ colorMap: images_sign79_png_texture }]
    }
    BrushMaterial {
        id: silo2_wet4d_material
        objectName: "silo2_wet4d"
        frameMaps: [{ colorMap: images_silo2_wet4d_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: tankrear_material
        objectName: "tankrear"
        frameMaps: [{ colorMap: images_tankrear_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c3a1b_root
        objectName: "c3a1b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c3a1b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c3a1b
                castsShadows: false
                objectName: "c3a1b"
                source: "meshes/c3a1b_mesh.mesh"
                materials: [
                    _0_drkmtls1_material,
                    _0_elev2_pan_material,
                    _0_fifts_lght5_material,
                    _0_generic86_material,
                    _0_lab1_cmp2_material,
                    _0_light3a_material,
                    _0_light4a_material,
                    _0_light6a_material,
                    _a_generic86_material,
                    _a_light3a_material,
                    _a_tnnl_lgt3_material,
                    _1lab3_w6_material,
                    babtech_bordl9_material,
                    babtech_ceil01_material,
                    barrel2b_material,
                    c1a1_tnk1_material,
                    c1a1_w1b_material,
                    c2a4_brd2b_material,
                    c2a4_w1a_material,
                    c3a1_nrc2_material,
                    c3a1_nrc2b_material,
                    c3a1_sign1_material,
                    c3a2_dr1_material,
                    chromebar_material,
                    drkmtlt_wall010_material,
                    duct_vnt_material,
                    elev1_material,
                    elev1_trim_material,
                    elev2_ciel_material,
                    elev2_ciel2_material,
                    elev2_flr_material,
                    fifties_cmp3b_material,
                    generic006_material,
                    generic007_material,
                    generic012_material,
                    generic104_material,
                    generic104a_material,
                    generic104b_material,
                    generic111b_material,
                    generic86_material,
                    generic95c_material,
                    generic_111c_material,
                    glassgreen_material,
                    lab1_brd10_material,
                    lab1_cab2_material,
                    lab1_comp7_material,
                    lab1_gad2b_material,
                    lab1_gad4_material,
                    lab1_slot4b_material,
                    lab1_slot4c_material,
                    lab1_slot4d_material,
                    lab1_slot4e_material,
                    lab1_stair1b_material,
                    lab1_stair2a_material,
                    lab1_stair2b_material,
                    lab1_trim3_material,
                    lab1_w8ceil1_material,
                    lab1_w8ceil1a_material,
                    lab3_w5_material,
                    lab4_gad3_material,
                    metal_bord06_material,
                    out_rk3_material,
                    out_w4b_material,
                    sign68_material,
                    sign79_material,
                    silo2_wet4d_material,
                    stripes2_material,
                    tankrear_material,
                    tankside_material,
                    tanktop_material,
                    tanktrak_material,
                    tanktur_material,
                    tnnl_flr1a_material,
                    tnnl_flr2_material,
                    tnnl_flr4_material,
                    tnnl_flr4c_material,
                    tnnl_flr6b_material,
                    tnnl_flr7c_material,
                    tnnl_lgtbrd2_material,
                    tnnl_swrc1_material,
                    tnnl_w12_material,
                    tnnl_w12a2_material,
                    tnnl_w12c2b_material,
                    tnnl_w3_material,
                    tnnl_w4_material,
                    _light3b_material,
                    _light3c_material,
                    _light3e_material,
                    _spotyellow_material,
                    _trn_lt1_material,
                    _trn_lt1b_material,
                    black_material,
                    tech_gen6_material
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
                    model1_aaatrigger_material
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
                    model2_generic99c_material,
                    model2__tension3_material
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
                    model3_generic99c_material,
                    model3__tension3_material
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
                    model4_generic99c_material,
                    model4__tension3_material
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
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
                castsShadows: false
                materials: [
                    model13__grate4a_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/elev2_dr_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/elev2_dr_mesh.mesh"
                castsShadows: false
                materials: [
                    elev2_dr_material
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
                    _aelev_down_material,
                    elev1_trim_material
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
                    _aelev_up_material,
                    lab1_gad2b_material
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
                    c3a1_nrc2_material,
                    c3a1_nrc2b_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/generic_111c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_111c_mesh.mesh"
                castsShadows: false
                materials: [
                    generic_111c_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/generic_111c_mesh253.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_111c_mesh253.mesh"
                castsShadows: false
                materials: [
                    generic_111c_material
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
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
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
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh259.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh259.mesh"
                castsShadows: false
                materials: [
                    model22__grate4a_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh261.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh261.mesh"
                castsShadows: false
                materials: [
                    model23__grate4a_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh263.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh263.mesh"
                castsShadows: false
                materials: [
                    model24__grate4a_material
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
                    model25_generic99c_material,
                    model25__ladder1_material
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
            shape: MeshShape { source: "meshes/glassgreen_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassgreen_mesh.mesh"
                castsShadows: false
                materials: [
                    model27_glassgreen_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/glassgreen_mesh273.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassgreen_mesh273.mesh"
                castsShadows: false
                materials: [
                    model28_glassgreen_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/glassgreen_mesh275.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassgreen_mesh275.mesh"
                castsShadows: false
                materials: [
                    model29_glassgreen_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/glassgreen_mesh277.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassgreen_mesh277.mesh"
                castsShadows: false
                materials: [
                    model30_glassgreen_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/glassgreen_mesh279.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glassgreen_mesh279.mesh"
                castsShadows: false
                materials: [
                    model31_glassgreen_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            shape: ConvexHullShape { source: "meshes/glassgreen_mesh281.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/glassgreen_mesh281.mesh"
                castsShadows: false
                materials: [
                    glassgreen_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: ConvexHullShape { source: "meshes/glassgreen_mesh283.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/glassgreen_mesh283.mesh"
                castsShadows: false
                materials: [
                    glassgreen_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: ConvexHullShape { source: "meshes/glassgreen_mesh285.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/glassgreen_mesh285.mesh"
                castsShadows: false
                materials: [
                    glassgreen_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: ConvexHullShape { source: "meshes/glassgreen_mesh287.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/glassgreen_mesh287.mesh"
                castsShadows: false
                materials: [
                    glassgreen_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: ConvexHullShape { source: "meshes/glassgreen_mesh289.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/glassgreen_mesh289.mesh"
                castsShadows: false
                materials: [
                    glassgreen_material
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
            shape: MeshShape { source: "meshes/black_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/black_mesh.mesh"
                castsShadows: false
                materials: [
                    model38_black_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/generic_111c_mesh295.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_111c_mesh295.mesh"
                castsShadows: false
                materials: [
                    generic_111c_material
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
            shape: MeshShape { source: "meshes/generic_111c_mesh301.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_111c_mesh301.mesh"
                castsShadows: false
                materials: [
                    generic_111c_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/generic_111c_mesh303.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic_111c_mesh303.mesh"
                castsShadows: false
                materials: [
                    generic_111c_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/elev2_dr_mesh305.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/elev2_dr_mesh305.mesh"
                castsShadows: false
                materials: [
                    elev2_dr_material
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
            position: Qt.vector3d(10.72, -2.88, 4.36)
            shape: MeshShape { source: "meshes/tnnl_flr4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_flr4_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            position: Qt.vector3d(13.4, -1.28, 4.36)
            shape: MeshShape { source: "meshes/tnnl_flr4_mesh313.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_flr4_mesh313.mesh"
                castsShadows: false
                materials: [
                    tnnl_flr4_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            position: Qt.vector3d(13.62, -3.51, 2.68)
            shape: MeshShape { source: "meshes/_49_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_49_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_w12_material,
                    tnnl_w12a2_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: MeshShape { source: "meshes/tnnl_w12a2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tnnl_w12a2_mesh.mesh"
                castsShadows: false
                materials: [
                    tnnl_w12a2_material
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
                    _abutton3_material,
                    c3a1_nrc2b_material
                ]
            }
        }
        Body {
            id: _55
            objectName: "_55"
            userData: world
            shape: MeshShape { source: "meshes/lab1_cab2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_cab2_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_cab2_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            position: Qt.vector3d(-0.31, -2.39, 2.13)
            shape: MeshShape { source: "meshes/_56_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_56_mesh.mesh"
                castsShadows: false
                materials: [
                    ammo01_material,
                    pfab_vent2_material,
                    pfab_vent3_material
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
            shape: ConvexHullShape { source: "meshes/_58_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_58_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _59
            objectName: "_59"
            userData: world
            shape: MeshShape { source: "meshes/ammo01_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/ammo01_mesh.mesh"
                castsShadows: false
                materials: [
                    ammo01_material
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
                    model61_generic99c_material,
                    model61__ladder1_material
                ]
            }
        }
        Body {
            id: _62
            objectName: "_62"
            userData: world
            position: Qt.vector3d(12.71, -3.08, -4.44)
            shape: MeshShape { source: "meshes/_62_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_62_mesh.mesh"
                castsShadows: false
                materials: [
                    tech_gen6_material,
                    xeno_gird2_material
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
                    model63_aaatrigger_material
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
    }

    // Animations:
}
