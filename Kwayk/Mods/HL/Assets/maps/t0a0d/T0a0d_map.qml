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
    // Resources
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images_freezer_bx7_png_texture
        objectName: "images/freezer_bx7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezer_bx7.png"
    }
    Texture {
        id: images_generic106b_png_texture
        objectName: "images/generic106b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic106b.png"
    }
    Texture {
        id: images_generic106a_png_texture
        objectName: "images/generic106a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic106a.png"
    }
    Texture {
        id: images_generic106_png_texture
        objectName: "images/generic106.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic106.png"
    }
    Texture {
        id: images_generic105c_png_texture
        objectName: "images/generic105c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic105c.png"
    }
    Texture {
        id: images_generic107_png_texture
        objectName: "images/generic107.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic107.png"
    }
    Texture {
        id: images_freezer_bx9_png_texture
        objectName: "images/freezer_bx9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezer_bx9.png"
    }
    Texture {
        id: images_silo2_gad1_png_texture
        objectName: "images/silo2_gad1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_gad1.png"
    }
    Texture {
        id: images_generic107b_png_texture
        objectName: "images/generic107b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic107b.png"
    }
    Texture {
        id: images_generic107a_png_texture
        objectName: "images/generic107a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic107a.png"
    }
    Texture {
        id: images_c2a2_volt_png_texture
        objectName: "images/c2a2_volt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_volt.png"
    }
    Texture {
        id: images_c1a4b_w3_png_texture
        objectName: "images/c1a4b_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_sign6_png_texture
        objectName: "images/sign6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign6.png"
    }
    Texture {
        id: images_silo2_cor_png_texture
        objectName: "images/silo2_cor.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_cor.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_tnnl_swrc1_png_texture
        objectName: "images/tnnl_swrc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swrc1.png"
    }
    Texture {
        id: images_tnnl_w6_png_texture
        objectName: "images/tnnl_w6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w6.png"
    }
    Texture {
        id: images_tnnl_swr1_png_texture
        objectName: "images/tnnl_swr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_swr1.png"
    }
    Texture {
        id: images_babtech9d_png_texture
        objectName: "images/babtech9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech9d.png"
    }
    Texture {
        id: images_tnnl_w4_png_texture
        objectName: "images/tnnl_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4.png"
    }
    Texture {
        id: images_crete3_ceil03c_png_texture
        objectName: "images/crete3_ceil03c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_ceil03c.png"
    }
    Texture {
        id: images_tnnl_w7_png_texture
        objectName: "images/tnnl_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w7.png"
    }
    Texture {
        id: images_tnnl_w5d_png_texture
        objectName: "images/tnnl_w5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5d.png"
    }
    Texture {
        id: images_tnnl_brd1_png_texture
        objectName: "images/tnnl_brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_brd1.png"
    }
    Texture {
        id: images_tnnl_w4b_png_texture
        objectName: "images/tnnl_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w4b.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images__tracklite_png_texture
        objectName: "images/~tracklite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~tracklite.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_generic86_png_texture
        objectName: "images/generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic86.png"
    }
    Texture {
        id: images_elev2_dr_png_texture
        objectName: "images/elev2_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_dr.png"
    }
    Texture {
        id: images__aelev_down_png_texture
        objectName: "images/+aelev_down.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+aelev_down.png"
    }
    Texture {
        id: images_lab1_gad2b_png_texture
        objectName: "images/lab1_gad2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad2b.png"
    }
    Texture {
        id: images__0_lab_crt1_png_texture
        objectName: "images/+0~lab_crt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt1.png"
    }
    Texture {
        id: images_lab3_w9_png_texture
        objectName: "images/lab3_w9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_w9.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_generic007_png_texture
        objectName: "images/generic007.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic007.png"
    }
    Texture {
        id: images_generic012_png_texture
        objectName: "images/generic012.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic012.png"
    }
    Texture {
        id: images_flatbed_bumper_png_texture
        objectName: "images/flatbed_bumper.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_bumper.png"
    }
    Texture {
        id: images_trk_axle_png_texture
        objectName: "images/trk_axle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_axle.png"
    }
    Texture {
        id: images_out_dmplid_png_texture
        objectName: "images/out_dmplid.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_dmplid.png"
    }
    Texture {
        id: images_flatbed_tlite2_png_texture
        objectName: "images/flatbed_tlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_tlite2.png"
    }
    Texture {
        id: images_flatbed_hlite2_png_texture
        objectName: "images/flatbed_hlite2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_hlite2.png"
    }
    Texture {
        id: images_drkmtlt_bord14_png_texture
        objectName: "images/drkmtlt_bord14.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord14.png"
    }
    Texture {
        id: images_steel_png_texture
        objectName: "images/steel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/steel.png"
    }
    Texture {
        id: images_c1a4b_w2_png_texture
        objectName: "images/c1a4b_w2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w2.png"
    }
    Texture {
        id: images_flatbed_pod_png_texture
        objectName: "images/flatbed_pod.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_pod.png"
    }
    Texture {
        id: images_flatbed_engine_png_texture
        objectName: "images/flatbed_engine.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_engine.png"
    }
    Texture {
        id: images_flatbed_top_png_texture
        objectName: "images/flatbed_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_top.png"
    }
    Texture {
        id: images_generic99c_png_texture
        objectName: "images/generic99c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic99c.png"
    }
    Texture {
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images__tension4_png_texture
        objectName: "images/_tension4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension4.png"
    }
    Texture {
        id: images_c1a3secdr02_png_texture
        objectName: "images/c1a3secdr02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3secdr02.png"
    }
    Texture {
        id: images__a_lab1_sw1_png_texture
        objectName: "images/+a~lab1_sw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~lab1_sw1.png"
    }
    Texture {
        id: images__0_lab_crt2_png_texture
        objectName: "images/+0~lab_crt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt2.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_fiftsfile1_png_texture
        objectName: "images/fiftsfile1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile1.png"
    }
    Texture {
        id: images_fiftsfile2b_png_texture
        objectName: "images/fiftsfile2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile2b.png"
    }
    Texture {
        id: images_generic45_png_texture
        objectName: "images/generic45.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic45.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_elev1_trim_png_texture
        objectName: "images/elev1_trim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_trim.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images_poster18_png_texture
        objectName: "images/poster18.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster18.png"
    }
    Texture {
        id: images_lab1_cab2_png_texture
        objectName: "images/lab1_cab2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cab2.png"
    }
    Texture {
        id: images_elev2_flr_png_texture
        objectName: "images/elev2_flr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_flr.png"
    }
    Texture {
        id: images_fifties_dsk5dx_png_texture
        objectName: "images/fifties_dsk5dx.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5dx.png"
    }
    Texture {
        id: images_fifties_dsk5b_png_texture
        objectName: "images/fifties_dsk5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5b.png"
    }
    Texture {
        id: images_elev2_png_texture
        objectName: "images/elev2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_elev2_ciel_png_texture
        objectName: "images/elev2_ciel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_ciel.png"
    }
    Texture {
        id: images_generic115_png_texture
        objectName: "images/generic115.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic115.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images__0_elev2_pan_png_texture
        objectName: "images/+0~elev2_pan.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~elev2_pan.png"
    }
    Texture {
        id: images_genlocker_png_texture
        objectName: "images/genlocker.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/genlocker.png"
    }
    Texture {
        id: images_elev2_ciel2_png_texture
        objectName: "images/elev2_ciel2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev2_ciel2.png"
    }
    Texture {
        id: images_generic100a_png_texture
        objectName: "images/generic100a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic100a.png"
    }
    Texture {
        id: images_crete3_flr04_png_texture
        objectName: "images/crete3_flr04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete3_flr04.png"
    }
    Texture {
        id: images_generic77_png_texture
        objectName: "images/generic77.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic77.png"
    }
    Texture {
        id: images_out_wall4b_png_texture
        objectName: "images/out_wall4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall4b.png"
    }
    Texture {
        id: images_fifties_dr1_png_texture
        objectName: "images/fifties_dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr1.png"
    }
    Texture {
        id: images_fifties_ceil01_png_texture
        objectName: "images/fifties_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_ceil01.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_tnnl_flr8_png_texture
        objectName: "images/tnnl_flr8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr8.png"
    }
    Texture {
        id: images_out_galv1_png_texture
        objectName: "images/out_galv1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_galv1.png"
    }
    Texture {
        id: images_c1a4b_w1_png_texture
        objectName: "images/c1a4b_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w1.png"
    }
    Texture {
        id: images_crete4_flr03_png_texture
        objectName: "images/crete4_flr03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr03.png"
    }
    Texture {
        id: images_c3a1_w5a_png_texture
        objectName: "images/c3a1_w5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w5a.png"
    }
    Texture {
        id: images_c3a2a_w1l_png_texture
        objectName: "images/c3a2a_w1l.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1l.png"
    }
    Texture {
        id: images__a_elev2_pan_png_texture
        objectName: "images/+a~elev2_pan.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~elev2_pan.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__0_lab1_sw1_png_texture
        objectName: "images/+0~lab1_sw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab1_sw1.png"
    }
    Texture {
        id: images__0elev_down_png_texture
        objectName: "images/+0elev_down.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0elev_down.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model16__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model17__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model18__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model20__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model20_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model21__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model22__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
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
        id: model27__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model27_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model28__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model28_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord14_material
        objectName: "drkmtlt_bord14"
        frameMaps: [{ colorMap: images_drkmtlt_bord14_png_texture }]
    }
    BrushMaterial {
        id: flatbed_pod_material
        objectName: "flatbed_pod"
        frameMaps: [{ colorMap: images_flatbed_pod_png_texture }]
    }
    BrushMaterial {
        id: elev2_dr_material
        objectName: "elev2_dr"
        frameMaps: [{ colorMap: images_elev2_dr_png_texture }]
    }
    BrushMaterial {
        id: generic86_material
        objectName: "generic86"
        frameMaps: [{ colorMap: images_generic86_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: steel_material
        objectName: "steel"
        frameMaps: [{ colorMap: images_steel_png_texture }]
    }
    BrushMaterial {
        id: out_wall4b_material
        objectName: "out_wall4b"
        frameMaps: [{ colorMap: images_out_wall4b_png_texture }]
    }
    BrushMaterial {
        id: elev2_ciel2_material
        objectName: "elev2_ciel2"
        frameMaps: [{ colorMap: images_elev2_ciel2_png_texture }]
    }
    BrushMaterial {
        id: flatbed_hlite2_material
        objectName: "flatbed_hlite2"
        frameMaps: [{ colorMap: images_flatbed_hlite2_png_texture }]
    }
    BrushMaterial {
        id: flatbed_tlite2_material
        objectName: "flatbed_tlite2"
        frameMaps: [{ colorMap: images_flatbed_tlite2_png_texture }]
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
        id: out_dmplid_material
        objectName: "out_dmplid"
        frameMaps: [{ colorMap: images_out_dmplid_png_texture }]
    }
    BrushMaterial {
        id: generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: _tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: trk_axle_material
        objectName: "trk_axle"
        frameMaps: [{ colorMap: images_trk_axle_png_texture }]
    }
    BrushMaterial {
        id: fifties_ceil01_material
        objectName: "fifties_ceil01"
        frameMaps: [{ colorMap: images_fifties_ceil01_png_texture }]
    }
    BrushMaterial {
        id: flatbed_top_material
        objectName: "flatbed_top"
        frameMaps: [{ colorMap: images_flatbed_top_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w2_material
        objectName: "c1a4b_w2"
        frameMaps: [{ colorMap: images_c1a4b_w2_png_texture }]
    }
    BrushMaterial {
        id: flatbed_engine_material
        objectName: "flatbed_engine"
        frameMaps: [{ colorMap: images_flatbed_engine_png_texture }]
    }
    BrushMaterial {
        id: _0_lab_crt1_material
        objectName: "+0~lab_crt1"
        frameMaps: [{ colorMap: images__0_lab_crt1_png_texture }]
        frameCount: 2
        frameDuration: 100
        interpolateFrames: false
    }
    BrushMaterial {
        id: elev2_flr_material
        objectName: "elev2_flr"
        frameMaps: [{ colorMap: images_elev2_flr_png_texture }]
    }
    BrushMaterial {
        id: lab3_w9_material
        objectName: "lab3_w9"
        frameMaps: [{ colorMap: images_lab3_w9_png_texture }]
    }
    BrushMaterial {
        id: _aelev_down_material
        objectName: "+aelev_down"
        frameMaps: [{ colorMap: images__aelev_down_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0elev_down_png_texture }]
    }
    BrushMaterial {
        id: elev1_trim_material
        objectName: "elev1_trim"
        frameMaps: [{ colorMap: images_elev1_trim_png_texture }]
    }
    BrushMaterial {
        id: flatbed_bumper_material
        objectName: "flatbed_bumper"
        frameMaps: [{ colorMap: images_flatbed_bumper_png_texture }]
    }
    BrushMaterial {
        id: generic012_material
        objectName: "generic012"
        frameMaps: [{ colorMap: images_generic012_png_texture }]
    }
    BrushMaterial {
        id: elev2_ciel_material
        objectName: "elev2_ciel"
        frameMaps: [{ colorMap: images_elev2_ciel_png_texture }]
    }
    BrushMaterial {
        id: generic007_material
        objectName: "generic007"
        frameMaps: [{ colorMap: images_generic007_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad2b_material
        objectName: "lab1_gad2b"
        frameMaps: [{ colorMap: images_lab1_gad2b_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr03_material
        objectName: "crete4_flr03"
        frameMaps: [{ colorMap: images_crete4_flr03_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: elev2_material
        objectName: "elev2"
        frameMaps: [{ colorMap: images_elev2_png_texture }]
    }
    BrushMaterial {
        id: poster18_material
        objectName: "poster18"
        frameMaps: [{ colorMap: images_poster18_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: silo2_cor_material
        objectName: "silo2_cor"
        frameMaps: [{ colorMap: images_silo2_cor_png_texture }]
    }
    BrushMaterial {
        id: _light3b_material
        objectName: "~light3b"
        frameMaps: [{ colorMap: images__light3b_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3_material
        objectName: "c1a4b_w3"
        frameMaps: [{ colorMap: images_c1a4b_w3_png_texture }]
    }
    BrushMaterial {
        id: _light3c_material
        objectName: "~light3c"
        frameMaps: [{ colorMap: images__light3c_png_texture }]
    }
    BrushMaterial {
        id: c2a2_volt_material
        objectName: "c2a2_volt"
        frameMaps: [{ colorMap: images_c2a2_volt_png_texture }]
    }
    BrushMaterial {
        id: generic107a_material
        objectName: "generic107a"
        frameMaps: [{ colorMap: images_generic107a_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: generic107b_material
        objectName: "generic107b"
        frameMaps: [{ colorMap: images_generic107b_png_texture }]
    }
    BrushMaterial {
        id: silo2_gad1_material
        objectName: "silo2_gad1"
        frameMaps: [{ colorMap: images_silo2_gad1_png_texture }]
    }
    BrushMaterial {
        id: lab1_cab2_material
        objectName: "lab1_cab2"
        frameMaps: [{ colorMap: images_lab1_cab2_png_texture }]
    }
    BrushMaterial {
        id: freezer_bx9_material
        objectName: "freezer_bx9"
        frameMaps: [{ colorMap: images_freezer_bx9_png_texture }]
    }
    BrushMaterial {
        id: generic107_material
        objectName: "generic107"
        frameMaps: [{ colorMap: images_generic107_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5dx_material
        objectName: "fifties_dsk5dx"
        frameMaps: [{ colorMap: images_fifties_dsk5dx_png_texture }]
    }
    BrushMaterial {
        id: generic105c_material
        objectName: "generic105c"
        frameMaps: [{ colorMap: images_generic105c_png_texture }]
    }
    BrushMaterial {
        id: generic106_material
        objectName: "generic106"
        frameMaps: [{ colorMap: images_generic106_png_texture }]
    }
    BrushMaterial {
        id: crete3_ceil03c_material
        objectName: "crete3_ceil03c"
        frameMaps: [{ colorMap: images_crete3_ceil03c_png_texture }]
    }
    BrushMaterial {
        id: _tracklite_material
        objectName: "~tracklite"
        frameMaps: [{ colorMap: images__tracklite_png_texture }]
    }
    BrushMaterial {
        id: generic115_material
        objectName: "generic115"
        frameMaps: [{ colorMap: images_generic115_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4b_material
        objectName: "tnnl_w4b"
        frameMaps: [{ colorMap: images_tnnl_w4b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr8_material
        objectName: "tnnl_flr8"
        frameMaps: [{ colorMap: images_tnnl_flr8_png_texture }]
    }
    BrushMaterial {
        id: tnnl_brd1_material
        objectName: "tnnl_brd1"
        frameMaps: [{ colorMap: images_tnnl_brd1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5d_material
        objectName: "tnnl_w5d"
        frameMaps: [{ colorMap: images_tnnl_w5d_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w5a_material
        objectName: "c3a1_w5a"
        frameMaps: [{ colorMap: images_c3a1_w5a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w7_material
        objectName: "tnnl_w7"
        frameMaps: [{ colorMap: images_tnnl_w7_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5b_material
        objectName: "fifties_dsk5b"
        frameMaps: [{ colorMap: images_fifties_dsk5b_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w1_material
        objectName: "c1a4b_w1"
        frameMaps: [{ colorMap: images_c1a4b_w1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w4_material
        objectName: "tnnl_w4"
        frameMaps: [{ colorMap: images_tnnl_w4_png_texture }]
    }
    BrushMaterial {
        id: babtech9d_material
        objectName: "babtech9d"
        frameMaps: [{ colorMap: images_babtech9d_png_texture }]
    }
    BrushMaterial {
        id: out_galv1_material
        objectName: "out_galv1"
        frameMaps: [{ colorMap: images_out_galv1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swr1_material
        objectName: "tnnl_swr1"
        frameMaps: [{ colorMap: images_tnnl_swr1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w6_material
        objectName: "tnnl_w6"
        frameMaps: [{ colorMap: images_tnnl_w6_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1l_material
        objectName: "c3a2a_w1l"
        frameMaps: [{ colorMap: images_c3a2a_w1l_png_texture }]
    }
    BrushMaterial {
        id: tnnl_swrc1_material
        objectName: "tnnl_swrc1"
        frameMaps: [{ colorMap: images_tnnl_swrc1_png_texture }]
    }
    BrushMaterial {
        id: _a_lab1_sw1_material
        objectName: "+a~lab1_sw1"
        frameMaps: [{ colorMap: images__a_lab1_sw1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_lab1_sw1_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile2b_material
        objectName: "fiftsfile2b"
        frameMaps: [{ colorMap: images_fiftsfile2b_png_texture }]
    }
    BrushMaterial {
        id: generic100a_material
        objectName: "generic100a"
        frameMaps: [{ colorMap: images_generic100a_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile1_material
        objectName: "fiftsfile1"
        frameMaps: [{ colorMap: images_fiftsfile1_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: generic77_material
        objectName: "generic77"
        frameMaps: [{ colorMap: images_generic77_png_texture }]
    }
    BrushMaterial {
        id: _0_lab_crt2_material
        objectName: "+0~lab_crt2"
        frameMaps: [{ colorMap: images__0_lab_crt2_png_texture }]
        frameCount: 4
        frameDuration: 100
        interpolateFrames: false
    }
    BrushMaterial {
        id: fifties_dr1_material
        objectName: "fifties_dr1"
        frameMaps: [{ colorMap: images_fifties_dr1_png_texture }]
    }
    BrushMaterial {
        id: c1a3secdr02_material
        objectName: "c1a3secdr02"
        frameMaps: [{ colorMap: images_c1a3secdr02_png_texture }]
    }
    BrushMaterial {
        id: generic106a_material
        objectName: "generic106a"
        frameMaps: [{ colorMap: images_generic106a_png_texture }]
    }
    BrushMaterial {
        id: generic106b_material
        objectName: "generic106b"
        frameMaps: [{ colorMap: images_generic106b_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: freezer_bx7_material
        objectName: "freezer_bx7"
        frameMaps: [{ colorMap: images_freezer_bx7_png_texture }]
    }
    BrushMaterial {
        id: glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: sign6_material
        objectName: "sign6"
        frameMaps: [{ colorMap: images_sign6_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: genlocker_material
        objectName: "genlocker"
        frameMaps: [{ colorMap: images_genlocker_png_texture }]
    }
    BrushMaterial {
        id: generic45_material
        objectName: "generic45"
        frameMaps: [{ colorMap: images_generic45_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: t0a0d
        objectName: "t0a0d"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/t0a0d_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: t0a0d2
                castsShadows: false
                objectName: "t0a0d"
                source: "meshes/t0a0d_mesh.mesh"
                materials: [
                    c1a4b_w2_material,
                    crete4_flr03_material,
                    elev2_flr_material,
                    elev2_material,
                    elev2_ciel_material,
                    elev1_trim_material,
                    _0_elev2_pan_material,
                    elev2_ciel2_material,
                    crete3_flr04_material,
                    out_wall4b_material,
                    fifties_ceil01_material,
                    drkmtlt_bord11_material,
                    fifties_dr1_material,
                    generic77_material,
                    generic100a_material,
                    genlocker_material,
                    tnnl_flr4_material,
                    lab1_trim3_material,
                    black_material,
                    fifties_dsk5b_material,
                    fifties_dsk5dx_material,
                    lab1_cab2_material,
                    poster18_material,
                    _light3c_material,
                    fifties_cmp3b_material,
                    _0_fifties_lgt2_material,
                    c3a2a_w1l_material,
                    out_galv1_material,
                    c1a4b_w1_material,
                    c3a1_w5a_material,
                    tnnl_flr8_material,
                    generic115_material,
                    con1_wall01p_material,
                    _tracklite_material,
                    stripes2_material,
                    tnnl_w4b_material,
                    tnnl_brd1_material,
                    tnnl_w5d_material,
                    tnnl_w7_material,
                    crete3_ceil03c_material,
                    tnnl_w4_material,
                    babtech9d_material,
                    tnnl_swr1_material,
                    tnnl_w6_material,
                    tnnl_swrc1_material,
                    sky_material,
                    silo2_cor_material,
                    _light3b_material,
                    _0_light6a_material,
                    c1a4b_w3_material,
                    c2a2_volt_material,
                    generic107a_material,
                    generic107b_material,
                    silo2_gad1_material,
                    freezer_bx9_material,
                    generic107_material,
                    generic105c_material,
                    generic106_material,
                    generic106a_material,
                    generic106b_material,
                    freezer_bx7_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_glass_med_material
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
                    lab1_cab2_material,
                    _0_fifts_lght5_material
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
                    black_material,
                    sign6_material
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
                    drkmtlt_bord11_material,
                    _0_fifts_lght01_material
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
                    generic46_material,
                    generic45_material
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
                    fiftsfile2b_material,
                    fiftsfile1_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(7.86, 0.35, 9.34)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-7.86, -0.35, -9.34)
                shape: ConvexHullShape { source: "meshes/_7_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-7.86, -0.35, -9.34)
                source: "meshes/_7_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic028_material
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
                    c1a4b_w2_material,
                    fifties_cmp3b_material,
                    _0_lab_crt2_material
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
                    fifties_cmp3b_material,
                    _a_lab1_sw1_material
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
                    fifties_cmp3b_material,
                    _a_lab1_sw1_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/c1a3secdr02_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a3secdr02_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a3secdr02_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/c1a3secdr02_mesh173.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a3secdr02_mesh173.mesh"
                castsShadows: false
                materials: [
                    c1a3secdr02_material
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
                    lab1_cab2_material,
                    _0_fifts_lght5_material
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
                    lab1_cab2_material,
                    _0_fifts_lght5_material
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
                    lab1_cab2_material,
                    _0_fifts_lght5_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh.mesh"
                castsShadows: false
                materials: [
                    model16__tension4_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh185.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh185.mesh"
                castsShadows: false
                materials: [
                    model17__tension4_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh187.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh187.mesh"
                castsShadows: false
                materials: [
                    model18__tension4_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: ConvexHullShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/_20_mesh.mesh" }
            objectLayer: Layers.PlayerClip
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    model20__rail1_material,
                    model20_generic99c_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh199.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh199.mesh"
                castsShadows: false
                materials: [
                    model21__tension4_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh201.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh201.mesh"
                castsShadows: false
                materials: [
                    model22__tension4_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            position: Qt.vector3d(8.48, 4.76, -13.41)
            shape: MeshShape { source: "meshes/_23_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_23_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_trim3_material,
                    flatbed_top_material,
                    flatbed_engine_material,
                    flatbed_pod_material,
                    generic86_material,
                    steel_material,
                    drkmtlt_bord14_material,
                    flatbed_hlite2_material,
                    flatbed_tlite2_material,
                    out_dmplid_material,
                    trk_axle_material,
                    flatbed_bumper_material,
                    generic012_material,
                    generic007_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/_24_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
            shape: MeshShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.PlayerClip
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    model27__rail1_material,
                    model27_generic99c_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/_28_mesh.mesh" }
            objectLayer: Layers.PlayerClip
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    model28__rail1_material,
                    model28_generic99c_material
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
            shape: ConvexHullShape { source: "meshes/_30_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_32_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    lab3_w9_material,
                    _0_lab_crt1_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/lab3_w9_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab3_w9_mesh.mesh"
                castsShadows: false
                materials: [
                    lab3_w9_material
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
                    lab3_w9_material,
                    _0_lab_crt1_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/lab3_w9_mesh259.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab3_w9_mesh259.mesh"
                castsShadows: false
                materials: [
                    lab3_w9_material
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
            shape: MeshShape { source: "meshes/_40_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_40_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    black_material,
                    generic107b_material,
                    silo2_gad1_material,
                    generic107_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            position: Qt.vector3d(11.52, 0.06, 11.19)
            shape: MeshShape { source: "meshes/_41_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_41_mesh.mesh"
                castsShadows: false
                materials: [
                    generic107a_material,
                    generic107b_material,
                    generic107_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/generic107_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic107_mesh.mesh"
                castsShadows: false
                materials: [
                    generic107_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/generic107_mesh275.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic107_mesh275.mesh"
                castsShadows: false
                materials: [
                    generic107_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/generic107_mesh277.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic107_mesh277.mesh"
                castsShadows: false
                materials: [
                    generic107_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/generic107_mesh279.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic107_mesh279.mesh"
                castsShadows: false
                materials: [
                    generic107_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: MeshShape { source: "meshes/generic107_mesh281.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic107_mesh281.mesh"
                castsShadows: false
                materials: [
                    generic107_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh.mesh"
                castsShadows: false
                materials: [
                    generic106_material
                ]
            }
        }
        Body {
            id: _48
            objectName: "_48"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh285.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh285.mesh"
                castsShadows: false
                materials: [
                    generic106_material
                ]
            }
        }
        Body {
            id: _49
            objectName: "_49"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh287.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh287.mesh"
                castsShadows: false
                materials: [
                    generic106_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh289.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh289.mesh"
                castsShadows: false
                materials: [
                    generic106_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
            shape: MeshShape { source: "meshes/generic106_mesh291.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic106_mesh291.mesh"
                castsShadows: false
                materials: [
                    generic106_material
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
                    black_material,
                    silo2_gad1_material,
                    generic106_material,
                    generic106a_material,
                    generic106b_material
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
                    lab1_gad2b_material,
                    _aelev_down_material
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
                    lab1_gad2b_material,
                    _aelev_down_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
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
            id: _57
            objectName: "_57"
            userData: world
            shape: MeshShape { source: "meshes/elev2_dr_mesh309.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/elev2_dr_mesh309.mesh"
                castsShadows: false
                materials: [
                    elev2_dr_material
                ]
            }
        }
        Body {
            id: _58
            objectName: "_58"
            userData: world
            shape: ConvexHullShape { source: "meshes/elev2_dr_mesh311.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/elev2_dr_mesh311.mesh"
                castsShadows: false
                materials: [
                    elev2_dr_material
                ]
            }
        }
    }

    // Animations:
}
