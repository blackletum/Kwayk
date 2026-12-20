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
    // Resources
    Texture {
        id: images_lab1_slot4e_png_texture
        objectName: "images/lab1_slot4e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4e.png"
    }
    Texture {
        id: images_tnnl_flr4c_png_texture
        objectName: "images/tnnl_flr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4c.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_tnnl_flr3b_png_texture
        objectName: "images/tnnl_flr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr3b.png"
    }
    Texture {
        id: images_tnnl_flr2_png_texture
        objectName: "images/tnnl_flr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr2.png"
    }
    Texture {
        id: images_tnnl_c3d_png_texture
        objectName: "images/tnnl_c3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c3d.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_silo2_brd1a_png_texture
        objectName: "images/silo2_brd1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_brd1a.png"
    }
    Texture {
        id: images_sign87_png_texture
        objectName: "images/sign87.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign87.png"
    }
    Texture {
        id: images_sign63_png_texture
        objectName: "images/sign63.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign63.png"
    }
    Texture {
        id: images_sign34_png_texture
        objectName: "images/sign34.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign34.png"
    }
    Texture {
        id: images_lab5_c2b_png_texture
        objectName: "images/lab5_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2b.png"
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
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_tnnl_flr7b_png_texture
        objectName: "images/tnnl_flr7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7b.png"
    }
    Texture {
        id: images_lab1_slot4d_png_texture
        objectName: "images/lab1_slot4d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4d.png"
    }
    Texture {
        id: images_lab1_slot4c_png_texture
        objectName: "images/lab1_slot4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4c.png"
    }
    Texture {
        id: images_lab1_slot4b_png_texture
        objectName: "images/lab1_slot4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4b.png"
    }
    Texture {
        id: images_lab1_panel1d_png_texture
        objectName: "images/lab1_panel1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1d.png"
    }
    Texture {
        id: images_lab1_panel1_png_texture
        objectName: "images/lab1_panel1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_panel1.png"
    }
    Texture {
        id: images_lab1_gad2b_png_texture
        objectName: "images/lab1_gad2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad2b.png"
    }
    Texture {
        id: images_lab1_comp10f_png_texture
        objectName: "images/lab1_comp10f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10f.png"
    }
    Texture {
        id: images_lab1_comp10d_png_texture
        objectName: "images/lab1_comp10d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10d.png"
    }
    Texture {
        id: images_lab1_comp10a_png_texture
        objectName: "images/lab1_comp10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10a.png"
    }
    Texture {
        id: images_lab1_cab2_png_texture
        objectName: "images/lab1_cab2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cab2.png"
    }
    Texture {
        id: images_lab1_c4d2_png_texture
        objectName: "images/lab1_c4d2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_c4d2.png"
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
        id: images_lab1_bluxc1_png_texture
        objectName: "images/lab1_bluxc1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_bluxc1.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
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
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_fifties_dsk2_png_texture
        objectName: "images/fifties_dsk2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk2.png"
    }
    Texture {
        id: images_fifties_dsk1_png_texture
        objectName: "images/fifties_dsk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk1.png"
    }
    Texture {
        id: images_generic101a_png_texture
        objectName: "images/generic101a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101a.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_xcrate11e_png_texture
        objectName: "images/xcrate11e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate11e.png"
    }
    Texture {
        id: images_xcrate11d_png_texture
        objectName: "images/xcrate11d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate11d.png"
    }
    Texture {
        id: images_xcrate11c_png_texture
        objectName: "images/xcrate11c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate11c.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images_barreltop_png_texture
        objectName: "images/barreltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barreltop.png"
    }
    Texture {
        id: images_barrel3_png_texture
        objectName: "images/barrel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel3.png"
    }
    Texture {
        id: images__0lab1_comp10c_png_texture
        objectName: "images/+0lab1_comp10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp10c.png"
    }
    Texture {
        id: images__0button2_png_texture
        objectName: "images/+0button2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button2.png"
    }
    Texture {
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images_lab1_dr5b_png_texture
        objectName: "images/lab1_dr5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_dr5b.png"
    }
    Texture {
        id: images_lab1_dr5a_png_texture
        objectName: "images/lab1_dr5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_dr5a.png"
    }
    Texture {
        id: images_lab1_door7_png_texture
        objectName: "images/lab1_door7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_door7.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images__grate2a_png_texture
        objectName: "images/_grate2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2a.png"
    }
    Texture {
        id: images_glass_dark_png_texture
        objectName: "images/glass_dark.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_dark.png"
    }
    Texture {
        id: images__0_metalstch2_png_texture
        objectName: "images/+0~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~metalstch2.png"
    }
    Texture {
        id: images_xcrate10d_png_texture
        objectName: "images/xcrate10d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10d.png"
    }
    Texture {
        id: images_xcrate10c_png_texture
        objectName: "images/xcrate10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10c.png"
    }
    Texture {
        id: images_xcrate10b_png_texture
        objectName: "images/xcrate10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10b.png"
    }
    Texture {
        id: images_xcrate10a_png_texture
        objectName: "images/xcrate10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10a.png"
    }
    Texture {
        id: images_tnnl_w12_png_texture
        objectName: "images/tnnl_w12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12.png"
    }
    Texture {
        id: images_c3a2sign06_png_texture
        objectName: "images/c3a2sign06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign06.png"
    }
    Texture {
        id: images_generic015_png_texture
        objectName: "images/generic015.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images_fifties_dr4b_png_texture
        objectName: "images/fifties_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr4b.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images__1out_rk3_png_texture
        objectName: "images/-1out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1out_rk3.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images_c3a2_dr1_png_texture
        objectName: "images/c3a2_dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_dr1.png"
    }
    Texture {
        id: images_c1a0_labflrd_png_texture
        objectName: "images/c1a0_labflrd.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0_labflrd.png"
    }
    Texture {
        id: images_elev1_trim_png_texture
        objectName: "images/elev1_trim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_trim.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images_c3a2sign05_png_texture
        objectName: "images/c3a2sign05.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign05.png"
    }
    Texture {
        id: images_c1a1w1n_png_texture
        objectName: "images/c1a1w1n.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1n.png"
    }
    Texture {
        id: images__0_light5a_png_texture
        objectName: "images/+0~light5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light5a.png"
    }
    Texture {
        id: images_c3a2sign03_png_texture
        objectName: "images/c3a2sign03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign03.png"
    }
    Texture {
        id: images_c2a4_gad2_png_texture
        objectName: "images/c2a4_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_gad2.png"
    }
    Texture {
        id: images_c3a2a_w1_png_texture
        objectName: "images/c3a2a_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2a_w1.png"
    }
    Texture {
        id: images__0_light6a_png_texture
        objectName: "images/+0~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light6a.png"
    }
    Texture {
        id: images_c2a5_dest1_png_texture
        objectName: "images/c2a5_dest1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a5_dest1.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_generic_111c_png_texture
        objectName: "images/generic_111c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_111c.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images_generic95c_png_texture
        objectName: "images/generic95c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic95c.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_generic015i_png_texture
        objectName: "images/generic015i.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015i.png"
    }
    Texture {
        id: images__1c2a4e_w1_png_texture
        objectName: "images/-1c2a4e_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-1c2a4e_w1.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_generic015h_png_texture
        objectName: "images/generic015h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015h.png"
    }
    Texture {
        id: images__abutton2_png_texture
        objectName: "images/+abutton2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton2.png"
    }
    Texture {
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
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
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images__a_metalstch2_png_texture
        objectName: "images/+a~metalstch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~metalstch2.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model4_glass_dark_material
        objectName: "glass_dark"
        frameMaps: [{ colorMap: images_glass_dark_png_texture }]
    }
    BrushMaterial {
        id: model6_glass_dark_material
        objectName: "glass_dark"
        frameMaps: [{ colorMap: images_glass_dark_png_texture }]
    }
    BrushMaterial {
        id: model7__0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: model7_lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: model7_lab1_brd10_material
        objectName: "lab1_brd10"
        frameMaps: [{ colorMap: images_lab1_brd10_png_texture }]
    }
    BrushMaterial {
        id: model7_lab1_c4003_material
        objectName: "lab1_c4003"
        frameMaps: [{ colorMap: images_lab1_c4003_png_texture }]
    }
    BrushMaterial {
        id: model7_lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: model7_lab1_w4_material
        objectName: "lab1_w4"
        frameMaps: [{ colorMap: images_lab1_w4_png_texture }]
    }
    BrushMaterial {
        id: model7_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model7__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model10_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model11_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model12_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: model20__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model25__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model34__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model37_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: _a_light4a_material
        objectName: "+a~light4a"
        frameMaps: [{ colorMap: images__a_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light4a_png_texture }]
    }
    BrushMaterial {
        id: lab1_dr5b_material
        objectName: "lab1_dr5b"
        frameMaps: [{ colorMap: images_lab1_dr5b_png_texture }]
    }
    BrushMaterial {
        id: _0button2_material
        objectName: "+0button2"
        frameMaps: [{ colorMap: images__0button2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton2_png_texture }]
    }
    BrushMaterial {
        id: _a_fifties_lgt2_material
        objectName: "+a~fifties_lgt2"
        frameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: barreltop_material
        objectName: "barreltop"
        frameMaps: [{ colorMap: images_barreltop_png_texture }]
    }
    BrushMaterial {
        id: barrel3_material
        objectName: "barrel3"
        frameMaps: [{ colorMap: images_barrel3_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: _a_light3a_material
        objectName: "+a~light3a"
        frameMaps: [{ colorMap: images__a_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light3a_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght01_material
        objectName: "+a~fifts_lght01"
        frameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: lab1_dr5a_material
        objectName: "lab1_dr5a"
        frameMaps: [{ colorMap: images_lab1_dr5a_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk1_material
        objectName: "fifties_dsk1"
        frameMaps: [{ colorMap: images_fifties_dsk1_png_texture }]
    }
    BrushMaterial {
        id: _0_light3a_material
        objectName: "+0~light3a"
        frameMaps: [{ colorMap: images__0_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light3a_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk2_material
        objectName: "fifties_dsk2"
        frameMaps: [{ colorMap: images_fifties_dsk2_png_texture }]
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
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_comp10c_material
        objectName: "+0lab1_comp10c"
        frameMaps: [{ colorMap: images__0lab1_comp10c_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: lab1_bluxc1_material
        objectName: "lab1_bluxc1"
        frameMaps: [{ colorMap: images_lab1_bluxc1_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: xcrate11c_material
        objectName: "xcrate11c"
        frameMaps: [{ colorMap: images_xcrate11c_png_texture }]
    }
    BrushMaterial {
        id: xcrate11d_material
        objectName: "xcrate11d"
        frameMaps: [{ colorMap: images_xcrate11d_png_texture }]
    }
    BrushMaterial {
        id: _0_light5a_material
        objectName: "+0~light5a"
        frameMaps: [{ colorMap: images__0_light5a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light5a_png_texture }]
    }
    BrushMaterial {
        id: xcrate11e_material
        objectName: "xcrate11e"
        frameMaps: [{ colorMap: images_xcrate11e_png_texture }]
    }
    BrushMaterial {
        id: _ageneric_113_material
        objectName: "+ageneric_113"
        frameMaps: [{ colorMap: images__ageneric_113_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0generic_113_png_texture }]
        alternateFrameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
    }
    BrushMaterial {
        id: generic101a_material
        objectName: "generic101a"
        frameMaps: [{ colorMap: images_generic101a_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2b_material
        objectName: "lab5_c2b"
        frameMaps: [{ colorMap: images_lab5_c2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4d_material
        objectName: "lab1_slot4d"
        frameMaps: [{ colorMap: images_lab1_slot4d_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr4b_material
        objectName: "fifties_dr4b"
        frameMaps: [{ colorMap: images_fifties_dr4b_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4e_material
        objectName: "lab1_slot4e"
        frameMaps: [{ colorMap: images_lab1_slot4e_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: elev1_trim_material
        objectName: "elev1_trim"
        frameMaps: [{ colorMap: images_elev1_trim_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: lab1_w4_material
        objectName: "lab1_w4"
        frameMaps: [{ colorMap: images_lab1_w4_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: lab1_w8a2_material
        objectName: "lab1_w8a2"
        frameMaps: [{ colorMap: images_lab1_w8a2_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4c_material
        objectName: "lab1_slot4c"
        frameMaps: [{ colorMap: images_lab1_slot4c_png_texture }]
    }
    BrushMaterial {
        id: c3a2_dr1_material
        objectName: "c3a2_dr1"
        frameMaps: [{ colorMap: images_c3a2_dr1_png_texture }]
    }
    BrushMaterial {
        id: sign34_material
        objectName: "sign34"
        frameMaps: [{ colorMap: images_sign34_png_texture }]
    }
    BrushMaterial {
        id: sign63_material
        objectName: "sign63"
        frameMaps: [{ colorMap: images_sign63_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign06_material
        objectName: "c3a2sign06"
        frameMaps: [{ colorMap: images_c3a2sign06_png_texture }]
    }
    BrushMaterial {
        id: sign87_material
        objectName: "sign87"
        frameMaps: [{ colorMap: images_sign87_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1a_material
        objectName: "silo2_brd1a"
        frameMaps: [{ colorMap: images_silo2_brd1a_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign05_material
        objectName: "c3a2sign05"
        frameMaps: [{ colorMap: images_c3a2sign05_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10d_material
        objectName: "lab1_comp10d"
        frameMaps: [{ colorMap: images_lab1_comp10d_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd10_material
        objectName: "lab1_brd10"
        frameMaps: [{ colorMap: images_lab1_brd10_png_texture }]
    }
    BrushMaterial {
        id: generic_111c_material
        objectName: "generic_111c"
        frameMaps: [{ colorMap: images_generic_111c_png_texture }]
    }
    BrushMaterial {
        id: lab1_c4003_material
        objectName: "lab1_c4003"
        frameMaps: [{ colorMap: images_lab1_c4003_png_texture }]
    }
    BrushMaterial {
        id: lab1_c4d2_material
        objectName: "lab1_c4d2"
        frameMaps: [{ colorMap: images_lab1_c4d2_png_texture }]
    }
    BrushMaterial {
        id: generic95c_material
        objectName: "generic95c"
        frameMaps: [{ colorMap: images_generic95c_png_texture }]
    }
    BrushMaterial {
        id: lab1_cab2_material
        objectName: "lab1_cab2"
        frameMaps: [{ colorMap: images_lab1_cab2_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10a_material
        objectName: "lab1_comp10a"
        frameMaps: [{ colorMap: images_lab1_comp10a_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c3d_material
        objectName: "tnnl_c3d"
        frameMaps: [{ colorMap: images_tnnl_c3d_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10f_material
        objectName: "lab1_comp10f"
        frameMaps: [{ colorMap: images_lab1_comp10f_png_texture }]
    }
    BrushMaterial {
        id: generic015i_material
        objectName: "generic015i"
        frameMaps: [{ colorMap: images_generic015i_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad2b_material
        objectName: "lab1_gad2b"
        frameMaps: [{ colorMap: images_lab1_gad2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1_material
        objectName: "lab1_panel1"
        frameMaps: [{ colorMap: images_lab1_panel1_png_texture }]
    }
    BrushMaterial {
        id: generic015h_material
        objectName: "generic015h"
        frameMaps: [{ colorMap: images_generic015h_png_texture }]
    }
    BrushMaterial {
        id: lab1_panel1d_material
        objectName: "lab1_panel1d"
        frameMaps: [{ colorMap: images_lab1_panel1d_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4b_material
        objectName: "lab1_slot4b"
        frameMaps: [{ colorMap: images_lab1_slot4b_png_texture }]
    }
    BrushMaterial {
        id: generic015_material
        objectName: "generic015"
        frameMaps: [{ colorMap: images_generic015_png_texture }]
    }
    BrushMaterial {
        id: glass_dark_material
        objectName: "glass_dark"
        frameMaps: [{ colorMap: images_glass_dark_png_texture }]
    }
    BrushMaterial {
        id: _1out_rk3_material
        objectName: "-1out_rk3"
        frameMaps: [{ colorMap: images__1out_rk3_png_texture }]
    }
    BrushMaterial {
        id: _grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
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
        id: _1c2a4e_w1_material
        objectName: "-1c2a4e_w1"
        frameMaps: [{ colorMap: images__1c2a4e_w1_png_texture }]
    }
    BrushMaterial {
        id: lab1_door7_material
        objectName: "lab1_door7"
        frameMaps: [{ colorMap: images_lab1_door7_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12_material
        objectName: "tnnl_w12"
        frameMaps: [{ colorMap: images_tnnl_w12_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign03_material
        objectName: "c3a2sign03"
        frameMaps: [{ colorMap: images_c3a2sign03_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr2_material
        objectName: "tnnl_flr2"
        frameMaps: [{ colorMap: images_tnnl_flr2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr3b_material
        objectName: "tnnl_flr3b"
        frameMaps: [{ colorMap: images_tnnl_flr3b_png_texture }]
    }
    BrushMaterial {
        id: c3a2a_w1_material
        objectName: "c3a2a_w1"
        frameMaps: [{ colorMap: images_c3a2a_w1_png_texture }]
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
        id: c2a5_dest1_material
        objectName: "c2a5_dest1"
        frameMaps: [{ colorMap: images_c2a5_dest1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7b_material
        objectName: "tnnl_flr7b"
        frameMaps: [{ colorMap: images_tnnl_flr7b_png_texture }]
    }
    BrushMaterial {
        id: c2a4_gad2_material
        objectName: "c2a4_gad2"
        frameMaps: [{ colorMap: images_c2a4_gad2_png_texture }]
    }
    BrushMaterial {
        id: xcrate10a_material
        objectName: "xcrate10a"
        frameMaps: [{ colorMap: images_xcrate10a_png_texture }]
    }
    BrushMaterial {
        id: xcrate10b_material
        objectName: "xcrate10b"
        frameMaps: [{ colorMap: images_xcrate10b_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1n_material
        objectName: "c1a1w1n"
        frameMaps: [{ colorMap: images_c1a1w1n_png_texture }]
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
        id: c1a0_labflrd_material
        objectName: "c1a0_labflrd"
        frameMaps: [{ colorMap: images_c1a0_labflrd_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c3a2_root
        objectName: "c3a2_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c3a2_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c3a2
                castsShadows: false
                objectName: "c3a2"
                source: "meshes/c3a2_mesh.mesh"
                materials: [
                    _0lab1_comp10c_material,
                    _0_fifties_lgt2_material,
                    _0_fifts_lght01_material,
                    _0_light3a_material,
                    _0_light4a_material,
                    _0_light5a_material,
                    _0_light6a_material,
                    _a_fifties_lgt2_material,
                    _a_fifts_lght01_material,
                    _a_light3a_material,
                    _a_light4a_material,
                    _1c2a4e_w1_material,
                    _1out_rk3_material,
                    c1a0_labflrd_material,
                    c1a1w1n_material,
                    c2a4_gad2_material,
                    c2a5_dest1_material,
                    c3a2a_w1_material,
                    c3a2sign03_material,
                    c3a2sign05_material,
                    c3a2sign06_material,
                    c3a2_dr1_material,
                    drkmtlt_bord11_material,
                    elev1_trim_material,
                    fifties_dr4b_material,
                    generic015_material,
                    generic015h_material,
                    generic015i_material,
                    generic028_material,
                    generic95c_material,
                    generic_111c_material,
                    lab1_bluxc1_material,
                    lab1_brd10_material,
                    lab1_c4003_material,
                    lab1_c4d2_material,
                    lab1_cab2_material,
                    lab1_comp10a_material,
                    lab1_comp10d_material,
                    lab1_comp10f_material,
                    lab1_gad2b_material,
                    lab1_panel1_material,
                    lab1_panel1d_material,
                    lab1_slot4b_material,
                    lab1_slot4c_material,
                    lab1_slot4d_material,
                    lab1_slot4e_material,
                    lab1_stair2b_material,
                    lab1_trim3_material,
                    lab1_w4_material,
                    lab1_w8a2_material,
                    lab5_c2b_material,
                    sign34_material,
                    sign63_material,
                    sign87_material,
                    silo2_brd1a_material,
                    stripes2_material,
                    tnnl_c3d_material,
                    tnnl_flr2_material,
                    tnnl_flr3b_material,
                    tnnl_flr4_material,
                    tnnl_flr4c_material,
                    tnnl_flr7b_material,
                    tnnl_w12_material,
                    xcrate10a_material,
                    xcrate10b_material,
                    xcrate10c_material,
                    xcrate10d_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: ConvexHullShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    _0_metalstch2_material,
                    generic028_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd10_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd10_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_brd10_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/glass_dark_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_dark_mesh.mesh"
                castsShadows: false
                materials: [
                    model4_glass_dark_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/lab1_brd10_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_brd10_mesh153.mesh"
                castsShadows: false
                materials: [
                    lab1_brd10_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/glass_dark_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_dark_mesh155.mesh"
                castsShadows: false
                materials: [
                    model6_glass_dark_material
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
                    model7__0_light4a_material,
                    model7_lab1_bluxc1_material,
                    model7_lab1_brd10_material,
                    model7_lab1_c4003_material,
                    model7_lab1_stair2b_material,
                    model7_lab1_w4_material,
                    model7_stripes2_material,
                    model7__grate2a_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: ConvexHullShape { source: "meshes/_8_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_8_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model10_glass_med_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh169.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh169.mesh"
                castsShadows: false
                materials: [
                    model11_glass_med_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh171.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh171.mesh"
                castsShadows: false
                materials: [
                    model12_glass_med_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/lab1_door7_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_door7_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_door7_material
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
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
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
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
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
            shape: MeshShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_18_mesh.mesh"
                castsShadows: false
                materials: [
                    lab1_cab2_material,
                    lab1_dr5a_material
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
                    lab1_cab2_material,
                    lab1_dr5a_material,
                    lab1_dr5b_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/_rail1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1_mesh.mesh"
                castsShadows: false
                materials: [
                    model20__rail1_material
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
                    generic015h_material,
                    generic028_material,
                    silo2_brd1a_material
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
                    _0button2_material,
                    tnnl_flr4_material,
                    tnnl_w12_material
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
                    _0button2_material,
                    tnnl_flr4_material,
                    tnnl_w12_material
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
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _25
            objectName: "_25"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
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
            position: Qt.vector3d(-5.36, 1.6, -5.84)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(5.36, -1.6, 5.84)
                shape: ConvexHullShape { source: "meshes/_27_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(5.36, -1.6, 5.84)
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            position: Qt.vector3d(-4.88, 1.6, -5.84)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(4.88, -1.6, 5.84)
                shape: ConvexHullShape { source: "meshes/_28_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(4.88, -1.6, 5.84)
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            position: Qt.vector3d(-6.96, 1.6, -14.32)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(6.96, -1.6, 14.32)
                shape: ConvexHullShape { source: "meshes/_29_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(6.96, -1.6, 14.32)
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            position: Qt.vector3d(-6.96, 1.6, -13.84)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(6.96, -1.6, 13.84)
                shape: ConvexHullShape { source: "meshes/_30_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(6.96, -1.6, 13.84)
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            position: Qt.vector3d(-9.04, 1.6, -12.56)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(9.04, -1.6, 12.56)
                shape: ConvexHullShape { source: "meshes/_31_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(9.04, -1.6, 12.56)
                source: "meshes/_31_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _32
            objectName: "_32"
            userData: world
            position: Qt.vector3d(-9.04, 1.6, -17.36)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(9.04, -1.6, 17.36)
                shape: ConvexHullShape { source: "meshes/_32_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(9.04, -1.6, 17.36)
                source: "meshes/_32_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            position: Qt.vector3d(-9.04, 1.6, -16.88)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(9.04, -1.6, 16.88)
                shape: ConvexHullShape { source: "meshes/_33_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(9.04, -1.6, 16.88)
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/_rail1_mesh231.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1_mesh231.mesh"
                castsShadows: false
                materials: [
                    model34__rail1_material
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
            shape: MeshShape { source: "meshes/_36_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_36_mesh.mesh"
                castsShadows: false
                materials: [
                    _ageneric_113_material,
                    lab1_w4_material,
                    black_material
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
                    model37_aaatrigger_material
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
                    generic_111c_material,
                    lab1_brd10_material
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
                    xcrate11c_material,
                    xcrate11d_material,
                    xcrate11e_material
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
                    xcrate11c_material,
                    xcrate11d_material,
                    xcrate11e_material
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
                    con1_wall01p_material,
                    generic015h_material,
                    generic028_material,
                    lab1_w4_material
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
                    _0button2_material,
                    generic028_material,
                    tnnl_flr4_material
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
                    _ageneric_113_material,
                    lab1_w4_material,
                    black_material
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
                    generic101a_material,
                    stripes2_material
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
                    xcrate11c_material,
                    xcrate11d_material,
                    xcrate11e_material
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
                    generic101a_material,
                    stripes2_material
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
                    _0button2_material,
                    generic028_material,
                    tnnl_flr4_material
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
                    _0button2_material,
                    generic028_material,
                    tnnl_flr4_material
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
                    xcrate11c_material,
                    xcrate11d_material,
                    xcrate11e_material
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
            position: Qt.vector3d(-12.56, 1.46, 3)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(12.56, -1.46, -3)
                shape: ConvexHullShape { source: "meshes/_53_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(12.56, -1.46, -3)
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    fifties_dsk1_material,
                    fifties_dsk2_material
                ]
            }
        }
        Body {
            id: _54
            objectName: "_54"
            userData: world
            shape: ConvexHullShape { source: "meshes/_54_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_54_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    _0medkit_material,
                    medkitedge1_material,
                    black_material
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
                    _0recharge_material,
                    rechargeedge1_material,
                    black_material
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
                    _0button2_material,
                    generic028_material,
                    tnnl_flr4_material
                ]
            }
        }
    }

    // Animations:
}
