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
        id: images_train_und2_png_texture
        objectName: "images/train_und2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/train_und2.png"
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
        id: images_tnnl_flr7b_png_texture
        objectName: "images/tnnl_flr7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr7b.png"
    }
    Texture {
        id: images_tnnl_w12_png_texture
        objectName: "images/tnnl_w12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w12.png"
    }
    Texture {
        id: images_xcrate10a_png_texture
        objectName: "images/xcrate10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10a.png"
    }
    Texture {
        id: images_xcrate10b_png_texture
        objectName: "images/xcrate10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10b.png"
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
        id: images_silo2_brd1a_png_texture
        objectName: "images/silo2_brd1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_brd1a.png"
    }
    Texture {
        id: images_tnnl_flr3b_png_texture
        objectName: "images/tnnl_flr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr3b.png"
    }
    Texture {
        id: images_trk_axle_png_texture
        objectName: "images/trk_axle.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_axle.png"
    }
    Texture {
        id: images_trk_bed_png_texture
        objectName: "images/trk_bed.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_bed.png"
    }
    Texture {
        id: images_trk_bumper_png_texture
        objectName: "images/trk_bumper.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_bumper.png"
    }
    Texture {
        id: images_trk_canvas_png_texture
        objectName: "images/trk_canvas.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_canvas.png"
    }
    Texture {
        id: images_trk_dash_png_texture
        objectName: "images/trk_dash.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_dash.png"
    }
    Texture {
        id: images_trk_door_png_texture
        objectName: "images/trk_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_door.png"
    }
    Texture {
        id: images_trk_fender_png_texture
        objectName: "images/trk_fender.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_fender.png"
    }
    Texture {
        id: images_trk_grille_png_texture
        objectName: "images/trk_grille.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_grille.png"
    }
    Texture {
        id: images_lab1_slot4e_png_texture
        objectName: "images/lab1_slot4e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4e.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_generic101a2_png_texture
        objectName: "images/generic101a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic101a2.png"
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
        id: images_lab1_gad2b_png_texture
        objectName: "images/lab1_gad2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad2b.png"
    }
    Texture {
        id: images_lab1_slot4b_png_texture
        objectName: "images/lab1_slot4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_slot4b.png"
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
        id: images_trk_hood_png_texture
        objectName: "images/trk_hood.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_hood.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_lab5_c2b_png_texture
        objectName: "images/lab5_c2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2b.png"
    }
    Texture {
        id: images_out_roof1_png_texture
        objectName: "images/out_roof1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof1.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_stripes3_png_texture
        objectName: "images/stripes3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes3.png"
    }
    Texture {
        id: images_tnnl_c3d_png_texture
        objectName: "images/tnnl_c3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_c3d.png"
    }
    Texture {
        id: images_tnnl_flr1a_png_texture
        objectName: "images/tnnl_flr1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr1a.png"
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
        id: images_c1a0b_dr4a_png_texture
        objectName: "images/c1a0b_dr4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4a.png"
    }
    Texture {
        id: images_glass_dark_png_texture
        objectName: "images/glass_dark.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_dark.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images__fence2_png_texture
        objectName: "images/_fence2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_fence2.png"
    }
    Texture {
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images_crate02_png_texture
        objectName: "images/crate02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate02.png"
    }
    Texture {
        id: images_crate02b_png_texture
        objectName: "images/crate02b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate02b.png"
    }
    Texture {
        id: images_crate03_png_texture
        objectName: "images/crate03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate03.png"
    }
    Texture {
        id: images_crate06_png_texture
        objectName: "images/crate06.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate06.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_crate09c_png_texture
        objectName: "images/crate09c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09c.png"
    }
    Texture {
        id: images_generic014h_png_texture
        objectName: "images/generic014h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic014h.png"
    }
    Texture {
        id: images_crate10_png_texture
        objectName: "images/crate10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate10.png"
    }
    Texture {
        id: images_crate13_png_texture
        objectName: "images/crate13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate13.png"
    }
    Texture {
        id: images_generic_111d_png_texture
        objectName: "images/generic_111d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_111d.png"
    }
    Texture {
        id: images__abutton3_png_texture
        objectName: "images/+abutton3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton3.png"
    }
    Texture {
        id: images_c3a1_nrc2_png_texture
        objectName: "images/c3a1_nrc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2.png"
    }
    Texture {
        id: images__grate3b_png_texture
        objectName: "images/_grate3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3b.png"
    }
    Texture {
        id: images_trk_pipe_png_texture
        objectName: "images/trk_pipe.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_pipe.png"
    }
    Texture {
        id: images_trk_rim_png_texture
        objectName: "images/trk_rim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_rim.png"
    }
    Texture {
        id: images_trk_seat_png_texture
        objectName: "images/trk_seat.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_seat.png"
    }
    Texture {
        id: images_trk_shocks_png_texture
        objectName: "images/trk_shocks.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_shocks.png"
    }
    Texture {
        id: images_trk_side_png_texture
        objectName: "images/trk_side.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_side.png"
    }
    Texture {
        id: images_trk_tire_png_texture
        objectName: "images/trk_tire.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_tire.png"
    }
    Texture {
        id: images_trk_tread_png_texture
        objectName: "images/trk_tread.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trk_tread.png"
    }
    Texture {
        id: images__grate3a_png_texture
        objectName: "images/_grate3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate3a.png"
    }
    Texture {
        id: images__0button2_png_texture
        objectName: "images/+0button2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button2.png"
    }
    Texture {
        id: images__ladder3a_png_texture
        objectName: "images/_ladder3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder3a.png"
    }
    Texture {
        id: images__tension_png_texture
        objectName: "images/_tension.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension.png"
    }
    Texture {
        id: images_barrel3_png_texture
        objectName: "images/barrel3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barrel3.png"
    }
    Texture {
        id: images_barreltop_png_texture
        objectName: "images/barreltop.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/barreltop.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images_fifties_dr4b_png_texture
        objectName: "images/fifties_dr4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr4b.png"
    }
    Texture {
        id: images__0lab1_w7_png_texture
        objectName: "images/+0lab1_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_w7.png"
    }
    Texture {
        id: images_c1a0b_dr4_png_texture
        objectName: "images/c1a0b_dr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a0b_dr4.png"
    }
    Texture {
        id: images_elev1_dr_png_texture
        objectName: "images/elev1_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_dr.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_c1a4_pan1a_png_texture
        objectName: "images/c1a4_pan1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_pan1a.png"
    }
    Texture {
        id: images_c3a2_dr1_png_texture
        objectName: "images/c3a2_dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_dr1.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images_c1a4_pan1b_png_texture
        objectName: "images/c1a4_pan1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_pan1b.png"
    }
    Texture {
        id: images_c3a2_bth2a_png_texture
        objectName: "images/c3a2_bth2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_bth2a.png"
    }
    Texture {
        id: images_c3a2_bth1_png_texture
        objectName: "images/c3a2_bth1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2_bth1.png"
    }
    Texture {
        id: images_c3a1_crate1_png_texture
        objectName: "images/c3a1_crate1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_crate1.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_c3a2sign04_png_texture
        objectName: "images/c3a2sign04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign04.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
    }
    Texture {
        id: images_c3a1_crate2_png_texture
        objectName: "images/c3a1_crate2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_crate2.png"
    }
    Texture {
        id: images_c3a2sign02_png_texture
        objectName: "images/c3a2sign02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign02.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__0_light4a_png_texture
        objectName: "images/+0~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light4a.png"
    }
    Texture {
        id: images_c3a2sign01_png_texture
        objectName: "images/c3a2sign01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign01.png"
    }
    Texture {
        id: images_c3a1_crate3_png_texture
        objectName: "images/c3a1_crate3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_crate3.png"
    }
    Texture {
        id: images_c3a2sign00_png_texture
        objectName: "images/c3a2sign00.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a2sign00.png"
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
        id: images_generic015g_png_texture
        objectName: "images/generic015g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015g.png"
    }
    Texture {
        id: images_generic015l_png_texture
        objectName: "images/generic015l.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015l.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images_generic015j_png_texture
        objectName: "images/generic015j.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015j.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images_generic015h_png_texture
        objectName: "images/generic015h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015h.png"
    }
    Texture {
        id: images_ammo03_png_texture
        objectName: "images/ammo03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo03.png"
    }
    Texture {
        id: images__a_light4a_png_texture
        objectName: "images/+a~light4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light4a.png"
    }
    Texture {
        id: images_generic015e_png_texture
        objectName: "images/generic015e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015e.png"
    }
    Texture {
        id: images_ammo04_png_texture
        objectName: "images/ammo04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo04.png"
    }
    Texture {
        id: images_generic015_png_texture
        objectName: "images/generic015.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015.png"
    }
    Texture {
        id: images__abutton2_png_texture
        objectName: "images/+abutton2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton2.png"
    }
    Texture {
        id: images__0button3_png_texture
        objectName: "images/+0button3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button3.png"
    }
    Texture {
        id: images__alab1_w7_png_texture
        objectName: "images/+alab1_w7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+alab1_w7.png"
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
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1__0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: model1_generic015_material
        objectName: "generic015"
        frameMaps: [{ colorMap: images_generic015_png_texture }]
    }
    BrushMaterial {
        id: model1_lab1_gad2b_material
        objectName: "lab1_gad2b"
        frameMaps: [{ colorMap: images_lab1_gad2b_png_texture }]
    }
    BrushMaterial {
        id: model1_silo2_brd1a_material
        objectName: "silo2_brd1a"
        frameMaps: [{ colorMap: images_silo2_brd1a_png_texture }]
    }
    BrushMaterial {
        id: model1_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model1_tnnl_flr3b_material
        objectName: "tnnl_flr3b"
        frameMaps: [{ colorMap: images_tnnl_flr3b_png_texture }]
    }
    BrushMaterial {
        id: model1_train_und2_material
        objectName: "train_und2"
        frameMaps: [{ colorMap: images_train_und2_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_axle_material
        objectName: "trk_axle"
        frameMaps: [{ colorMap: images_trk_axle_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_bed_material
        objectName: "trk_bed"
        frameMaps: [{ colorMap: images_trk_bed_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_bumper_material
        objectName: "trk_bumper"
        frameMaps: [{ colorMap: images_trk_bumper_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_canvas_material
        objectName: "trk_canvas"
        frameMaps: [{ colorMap: images_trk_canvas_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_dash_material
        objectName: "trk_dash"
        frameMaps: [{ colorMap: images_trk_dash_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_door_material
        objectName: "trk_door"
        frameMaps: [{ colorMap: images_trk_door_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_fender_material
        objectName: "trk_fender"
        frameMaps: [{ colorMap: images_trk_fender_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_grille_material
        objectName: "trk_grille"
        frameMaps: [{ colorMap: images_trk_grille_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_hood_material
        objectName: "trk_hood"
        frameMaps: [{ colorMap: images_trk_hood_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_pipe_material
        objectName: "trk_pipe"
        frameMaps: [{ colorMap: images_trk_pipe_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_rim_material
        objectName: "trk_rim"
        frameMaps: [{ colorMap: images_trk_rim_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_seat_material
        objectName: "trk_seat"
        frameMaps: [{ colorMap: images_trk_seat_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_shocks_material
        objectName: "trk_shocks"
        frameMaps: [{ colorMap: images_trk_shocks_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_side_material
        objectName: "trk_side"
        frameMaps: [{ colorMap: images_trk_side_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_tire_material
        objectName: "trk_tire"
        frameMaps: [{ colorMap: images_trk_tire_png_texture }]
    }
    BrushMaterial {
        id: model1_trk_tread_material
        objectName: "trk_tread"
        frameMaps: [{ colorMap: images_trk_tread_png_texture }]
    }
    BrushMaterial {
        id: model1__grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: model1__grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    BrushMaterial {
        id: model2__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model4__tension_material
        objectName: "_tension"
        frameMaps: [{ colorMap: images__tension_png_texture }]
    }
    BrushMaterial {
        id: model5__tension_material
        objectName: "_tension"
        frameMaps: [{ colorMap: images__tension_png_texture }]
    }
    BrushMaterial {
        id: model6__tension_material
        objectName: "_tension"
        frameMaps: [{ colorMap: images__tension_png_texture }]
    }
    BrushMaterial {
        id: model15__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model18__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model21_glass_dark_material
        objectName: "glass_dark"
        frameMaps: [{ colorMap: images_glass_dark_png_texture }]
    }
    BrushMaterial {
        id: model22_glass_dark_material
        objectName: "glass_dark"
        frameMaps: [{ colorMap: images_glass_dark_png_texture }]
    }
    BrushMaterial {
        id: model26__fence2_material
        objectName: "_fence2"
        frameMaps: [{ colorMap: images__fence2_png_texture }]
    }
    BrushMaterial {
        id: model28__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght01_material
        objectName: "+a~fifts_lght01"
        frameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: ammo02_material
        objectName: "ammo02"
        frameMaps: [{ colorMap: images_ammo02_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _fence2_material
        objectName: "_fence2"
        frameMaps: [{ colorMap: images__fence2_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4a_material
        objectName: "c1a0b_dr4a"
        frameMaps: [{ colorMap: images_c1a0b_dr4a_png_texture }]
    }
    BrushMaterial {
        id: _a_light4a_material
        objectName: "+a~light4a"
        frameMaps: [{ colorMap: images__a_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light4a_png_texture }]
    }
    BrushMaterial {
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
    }
    BrushMaterial {
        id: _a_light3a_material
        objectName: "+a~light3a"
        frameMaps: [{ colorMap: images__a_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light3a_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: glass_dark_material
        objectName: "glass_dark"
        frameMaps: [{ colorMap: images_glass_dark_png_texture }]
    }
    BrushMaterial {
        id: generic_111d_material
        objectName: "generic_111d"
        frameMaps: [{ colorMap: images_generic_111d_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _abutton3_material
        objectName: "+abutton3"
        frameMaps: [{ colorMap: images__abutton3_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0button3_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_w7_material
        objectName: "+0lab1_w7"
        frameMaps: [{ colorMap: images__0lab1_w7_png_texture }]
        alternateFrameMaps: [{ colorMap: images__alab1_w7_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2_material
        objectName: "c3a1_nrc2"
        frameMaps: [{ colorMap: images_c3a1_nrc2_png_texture }]
    }
    BrushMaterial {
        id: _0button2_material
        objectName: "+0button2"
        frameMaps: [{ colorMap: images__0button2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton2_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: generic014h_material
        objectName: "generic014h"
        frameMaps: [{ colorMap: images_generic014h_png_texture }]
    }
    BrushMaterial {
        id: crate02b_material
        objectName: "crate02b"
        frameMaps: [{ colorMap: images_crate02b_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: crate03_material
        objectName: "crate03"
        frameMaps: [{ colorMap: images_crate03_png_texture }]
    }
    BrushMaterial {
        id: crate06_material
        objectName: "crate06"
        frameMaps: [{ colorMap: images_crate06_png_texture }]
    }
    BrushMaterial {
        id: _0_light4a_material
        objectName: "+0~light4a"
        frameMaps: [{ colorMap: images__0_light4a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light4a_png_texture }]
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
        id: _0_light3a_material
        objectName: "+0~light3a"
        frameMaps: [{ colorMap: images__0_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light3a_png_texture }]
    }
    BrushMaterial {
        id: crate09c_material
        objectName: "crate09c"
        frameMaps: [{ colorMap: images_crate09c_png_texture }]
    }
    BrushMaterial {
        id: crate02_material
        objectName: "crate02"
        frameMaps: [{ colorMap: images_crate02_png_texture }]
    }
    BrushMaterial {
        id: _0_generic65_material
        objectName: "+0~generic65"
        frameMaps: [{ colorMap: images__0_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic65_png_texture }]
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
        id: c3a2_bth2a_material
        objectName: "c3a2_bth2a"
        frameMaps: [{ colorMap: images_c3a2_bth2a_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr1a_material
        objectName: "tnnl_flr1a"
        frameMaps: [{ colorMap: images_tnnl_flr1a_png_texture }]
    }
    BrushMaterial {
        id: elev1_dr_material
        objectName: "elev1_dr"
        frameMaps: [{ colorMap: images_elev1_dr_png_texture }]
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
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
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
        id: c3a2_dr1_material
        objectName: "c3a2_dr1"
        frameMaps: [{ colorMap: images_c3a2_dr1_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr7b_material
        objectName: "tnnl_flr7b"
        frameMaps: [{ colorMap: images_tnnl_flr7b_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w12_material
        objectName: "tnnl_w12"
        frameMaps: [{ colorMap: images_tnnl_w12_png_texture }]
    }
    BrushMaterial {
        id: tnnl_c3d_material
        objectName: "tnnl_c3d"
        frameMaps: [{ colorMap: images_tnnl_c3d_png_texture }]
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
        id: c3a2_bth1_material
        objectName: "c3a2_bth1"
        frameMaps: [{ colorMap: images_c3a2_bth1_png_texture }]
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
        id: c3a2sign04_material
        objectName: "c3a2sign04"
        frameMaps: [{ colorMap: images_c3a2sign04_png_texture }]
    }
    BrushMaterial {
        id: silo2_brd1a_material
        objectName: "silo2_brd1a"
        frameMaps: [{ colorMap: images_silo2_brd1a_png_texture }]
    }
    BrushMaterial {
        id: train_und2_material
        objectName: "train_und2"
        frameMaps: [{ colorMap: images_train_und2_png_texture }]
    }
    BrushMaterial {
        id: generic015g_material
        objectName: "generic015g"
        frameMaps: [{ colorMap: images_generic015g_png_texture }]
    }
    BrushMaterial {
        id: generic101a2_material
        objectName: "generic101a2"
        frameMaps: [{ colorMap: images_generic101a2_png_texture }]
    }
    BrushMaterial {
        id: generic015l_material
        objectName: "generic015l"
        frameMaps: [{ colorMap: images_generic015l_png_texture }]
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
        id: generic015j_material
        objectName: "generic015j"
        frameMaps: [{ colorMap: images_generic015j_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad2b_material
        objectName: "lab1_gad2b"
        frameMaps: [{ colorMap: images_lab1_gad2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4b_material
        objectName: "lab1_slot4b"
        frameMaps: [{ colorMap: images_lab1_slot4b_png_texture }]
    }
    BrushMaterial {
        id: generic015h_material
        objectName: "generic015h"
        frameMaps: [{ colorMap: images_generic015h_png_texture }]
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
        id: c3a2sign02_material
        objectName: "c3a2sign02"
        frameMaps: [{ colorMap: images_c3a2sign02_png_texture }]
    }
    BrushMaterial {
        id: lab1_slot4e_material
        objectName: "lab1_slot4e"
        frameMaps: [{ colorMap: images_lab1_slot4e_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: generic015e_material
        objectName: "generic015e"
        frameMaps: [{ colorMap: images_generic015e_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2b_material
        objectName: "lab5_c2b"
        frameMaps: [{ colorMap: images_lab5_c2b_png_texture }]
    }
    BrushMaterial {
        id: out_roof1_material
        objectName: "out_roof1"
        frameMaps: [{ colorMap: images_out_roof1_png_texture }]
    }
    BrushMaterial {
        id: generic015_material
        objectName: "generic015"
        frameMaps: [{ colorMap: images_generic015_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: stripes3_material
        objectName: "stripes3"
        frameMaps: [{ colorMap: images_stripes3_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr4b_material
        objectName: "fifties_dr4b"
        frameMaps: [{ colorMap: images_fifties_dr4b_png_texture }]
    }
    BrushMaterial {
        id: _tension_material
        objectName: "_tension"
        frameMaps: [{ colorMap: images__tension_png_texture }]
    }
    BrushMaterial {
        id: trk_tire_material
        objectName: "trk_tire"
        frameMaps: [{ colorMap: images_trk_tire_png_texture }]
    }
    BrushMaterial {
        id: trk_tread_material
        objectName: "trk_tread"
        frameMaps: [{ colorMap: images_trk_tread_png_texture }]
    }
    BrushMaterial {
        id: c1a4_pan1a_material
        objectName: "c1a4_pan1a"
        frameMaps: [{ colorMap: images_c1a4_pan1a_png_texture }]
    }
    BrushMaterial {
        id: _grate3a_material
        objectName: "_grate3a"
        frameMaps: [{ colorMap: images__grate3a_png_texture }]
    }
    BrushMaterial {
        id: _grate3b_material
        objectName: "_grate3b"
        frameMaps: [{ colorMap: images__grate3b_png_texture }]
    }
    BrushMaterial {
        id: c1a0b_dr4_material
        objectName: "c1a0b_dr4"
        frameMaps: [{ colorMap: images_c1a0b_dr4_png_texture }]
    }
    BrushMaterial {
        id: _ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: c1a4_pan1b_material
        objectName: "c1a4_pan1b"
        frameMaps: [{ colorMap: images_c1a4_pan1b_png_texture }]
    }
    BrushMaterial {
        id: ammo04_material
        objectName: "ammo04"
        frameMaps: [{ colorMap: images_ammo04_png_texture }]
    }
    BrushMaterial {
        id: barrel3_material
        objectName: "barrel3"
        frameMaps: [{ colorMap: images_barrel3_png_texture }]
    }
    BrushMaterial {
        id: barreltop_material
        objectName: "barreltop"
        frameMaps: [{ colorMap: images_barreltop_png_texture }]
    }
    BrushMaterial {
        id: ammo03_material
        objectName: "ammo03"
        frameMaps: [{ colorMap: images_ammo03_png_texture }]
    }
    BrushMaterial {
        id: trk_grille_material
        objectName: "trk_grille"
        frameMaps: [{ colorMap: images_trk_grille_png_texture }]
    }
    BrushMaterial {
        id: trk_axle_material
        objectName: "trk_axle"
        frameMaps: [{ colorMap: images_trk_axle_png_texture }]
    }
    BrushMaterial {
        id: trk_bed_material
        objectName: "trk_bed"
        frameMaps: [{ colorMap: images_trk_bed_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign01_material
        objectName: "c3a2sign01"
        frameMaps: [{ colorMap: images_c3a2sign01_png_texture }]
    }
    BrushMaterial {
        id: trk_bumper_material
        objectName: "trk_bumper"
        frameMaps: [{ colorMap: images_trk_bumper_png_texture }]
    }
    BrushMaterial {
        id: trk_canvas_material
        objectName: "trk_canvas"
        frameMaps: [{ colorMap: images_trk_canvas_png_texture }]
    }
    BrushMaterial {
        id: c3a2sign00_material
        objectName: "c3a2sign00"
        frameMaps: [{ colorMap: images_c3a2sign00_png_texture }]
    }
    BrushMaterial {
        id: trk_dash_material
        objectName: "trk_dash"
        frameMaps: [{ colorMap: images_trk_dash_png_texture }]
    }
    BrushMaterial {
        id: trk_door_material
        objectName: "trk_door"
        frameMaps: [{ colorMap: images_trk_door_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: trk_fender_material
        objectName: "trk_fender"
        frameMaps: [{ colorMap: images_trk_fender_png_texture }]
    }
    BrushMaterial {
        id: c3a1_crate3_material
        objectName: "c3a1_crate3"
        frameMaps: [{ colorMap: images_c3a1_crate3_png_texture }]
    }
    BrushMaterial {
        id: trk_hood_material
        objectName: "trk_hood"
        frameMaps: [{ colorMap: images_trk_hood_png_texture }]
    }
    BrushMaterial {
        id: trk_pipe_material
        objectName: "trk_pipe"
        frameMaps: [{ colorMap: images_trk_pipe_png_texture }]
    }
    BrushMaterial {
        id: c3a1_crate2_material
        objectName: "c3a1_crate2"
        frameMaps: [{ colorMap: images_c3a1_crate2_png_texture }]
    }
    BrushMaterial {
        id: trk_rim_material
        objectName: "trk_rim"
        frameMaps: [{ colorMap: images_trk_rim_png_texture }]
    }
    BrushMaterial {
        id: trk_seat_material
        objectName: "trk_seat"
        frameMaps: [{ colorMap: images_trk_seat_png_texture }]
    }
    BrushMaterial {
        id: c3a1_crate1_material
        objectName: "c3a1_crate1"
        frameMaps: [{ colorMap: images_c3a1_crate1_png_texture }]
    }
    BrushMaterial {
        id: trk_shocks_material
        objectName: "trk_shocks"
        frameMaps: [{ colorMap: images_trk_shocks_png_texture }]
    }
    BrushMaterial {
        id: trk_side_material
        objectName: "trk_side"
        frameMaps: [{ colorMap: images_trk_side_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c3a2e_root
        objectName: "c3a2e_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c3a2e_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c3a2e
                castsShadows: false
                objectName: "c3a2e"
                source: "meshes/c3a2e_mesh.mesh"
                materials: [
                    _0button2_material,
                    _0lab1_w7_material,
                    _0_fifts_lght01_material,
                    _0_generic65_material,
                    _0_light3a_material,
                    _0_light4a_material,
                    _0_light6a_material,
                    _a_fifts_lght01_material,
                    _a_light3a_material,
                    _a_light4a_material,
                    ammo01_material,
                    ammo02_material,
                    ammo03_material,
                    ammo04_material,
                    c1a0b_dr4_material,
                    c1a4_pan1a_material,
                    c1a4_pan1b_material,
                    c3a1_crate1_material,
                    c3a1_crate2_material,
                    c3a1_crate3_material,
                    c3a1_nrc2b_material,
                    c3a2sign00_material,
                    c3a2sign01_material,
                    c3a2sign02_material,
                    c3a2sign04_material,
                    c3a2_bth1_material,
                    c3a2_bth2a_material,
                    c3a2_dr1_material,
                    con1_wall01p_material,
                    elev1_dr_material,
                    fifties_dr4b_material,
                    generic015_material,
                    generic015e_material,
                    generic015g_material,
                    generic015h_material,
                    generic015j_material,
                    generic015l_material,
                    generic028_material,
                    generic101a2_material,
                    generic95c_material,
                    generic_111c_material,
                    lab1_gad2b_material,
                    lab1_slot4b_material,
                    lab1_slot4c_material,
                    lab1_slot4d_material,
                    lab1_slot4e_material,
                    lab1_trim3_material,
                    lab5_c2b_material,
                    out_roof1_material,
                    stripes2_material,
                    stripes3_material,
                    tnnl_c3d_material,
                    tnnl_flr1a_material,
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
            shape: MeshShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__0_light6a_material,
                    model1_generic015_material,
                    model1_lab1_gad2b_material,
                    model1_silo2_brd1a_material,
                    model1_stripes2_material,
                    model1_tnnl_flr3b_material,
                    model1_train_und2_material,
                    model1_trk_axle_material,
                    model1_trk_bed_material,
                    model1_trk_bumper_material,
                    model1_trk_canvas_material,
                    model1_trk_dash_material,
                    model1_trk_door_material,
                    model1_trk_fender_material,
                    model1_trk_grille_material,
                    model1_trk_hood_material,
                    model1_trk_pipe_material,
                    model1_trk_rim_material,
                    model1_trk_seat_material,
                    model1_trk_shocks_material,
                    model1_trk_side_material,
                    model1_trk_tire_material,
                    model1_trk_tread_material,
                    model1__grate3a_material,
                    model1__grate3b_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_ladder3a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3a_mesh.mesh"
                castsShadows: false
                materials: [
                    model2__ladder3a_material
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
            shape: MeshShape { source: "meshes/_tension_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension_mesh.mesh"
                castsShadows: false
                materials: [
                    model4__tension_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/_tension_mesh185.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension_mesh185.mesh"
                castsShadows: false
                materials: [
                    model5__tension_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_tension_mesh187.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension_mesh187.mesh"
                castsShadows: false
                materials: [
                    model6__tension_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            position: Qt.vector3d(-8.24, 1.6, -23.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(8.24, -1.6, 23.04)
                shape: ConvexHullShape { source: "meshes/_7_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(8.24, -1.6, 23.04)
                source: "meshes/_7_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            position: Qt.vector3d(-7.76, 1.6, -23.04)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(7.76, -1.6, 23.04)
                shape: ConvexHullShape { source: "meshes/_8_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(7.76, -1.6, 23.04)
                source: "meshes/_8_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            position: Qt.vector3d(-20.4, 1.6, -25.2)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(20.4, -1.6, 25.2)
                shape: ConvexHullShape { source: "meshes/_9_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(20.4, -1.6, 25.2)
                source: "meshes/_9_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            position: Qt.vector3d(-20.4, 1.6, -24.72)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(20.4, -1.6, 24.72)
                shape: ConvexHullShape { source: "meshes/_10_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(20.4, -1.6, 24.72)
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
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
                    _0medkit_material,
                    medkitedge1_material,
                    black_material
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
                    _0recharge_material,
                    rechargeedge1_material,
                    black_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            position: Qt.vector3d(-18.64, 1.6, -24)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(18.64, -1.6, 24)
                shape: ConvexHullShape { source: "meshes/_13_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(18.64, -1.6, 24)
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            position: Qt.vector3d(-18.16, 1.6, -24)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(18.16, -1.6, 24)
                shape: ConvexHullShape { source: "meshes/_14_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(18.16, -1.6, 24)
                source: "meshes/_14_mesh.mesh"
                castsShadows: false
                materials: [
                    barrel3_material,
                    barreltop_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_ladder3a_mesh219.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3a_mesh219.mesh"
                castsShadows: false
                materials: [
                    model15__ladder3a_material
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
            shape: MeshShape { source: "meshes/_ladder3a_mesh225.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder3a_mesh225.mesh"
                castsShadows: false
                materials: [
                    model18__ladder3a_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/c1a0b_dr4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a0b_dr4a_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a0b_dr4a_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/c1a0b_dr4a_mesh231.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a0b_dr4a_mesh231.mesh"
                castsShadows: false
                materials: [
                    c1a0b_dr4a_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: MeshShape { source: "meshes/glass_dark_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_dark_mesh.mesh"
                castsShadows: false
                materials: [
                    model21_glass_dark_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/glass_dark_mesh237.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_dark_mesh237.mesh"
                castsShadows: false
                materials: [
                    model22_glass_dark_material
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
                    generic028_material,
                    red_material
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
            shape: MeshShape { source: "meshes/_25_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_25_mesh.mesh"
                castsShadows: false
                materials: [
                    generic015h_material,
                    generic028_material,
                    silo2_brd1a_material
                ]
            }
        }
        Body {
            id: _26
            objectName: "_26"
            userData: world
            shape: MeshShape { source: "meshes/_fence2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_fence2_mesh.mesh"
                castsShadows: false
                materials: [
                    model26__fence2_material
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
                    _0medkit_material,
                    medkitedge1_material,
                    black_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/_rail1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1_mesh.mesh"
                castsShadows: false
                materials: [
                    model28__rail1_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            position: Qt.vector3d(-35.12, 1.6, -23.28)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(35.12, -1.6, 23.28)
                shape: ConvexHullShape { source: "meshes/_29_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(35.12, -1.6, 23.28)
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    crate02_material,
                    crate02b_material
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
            id: _33
            objectName: "_33"
            userData: world
            position: Qt.vector3d(-30.24, 1.6, -21.12)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(30.24, -1.6, 21.12)
                shape: ConvexHullShape { source: "meshes/_33_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(30.24, -1.6, 21.12)
                source: "meshes/_33_mesh.mesh"
                castsShadows: false
                materials: [
                    crate02_material,
                    crate02b_material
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
                    crate10_material,
                    crate13_material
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
                    generic_111c_material,
                    generic_111d_material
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
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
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
                    _0button2_material,
                    tnnl_flr4_material,
                    tnnl_w12_material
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
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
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
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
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
            id: _46
            objectName: "_46"
            userData: world
            position: Qt.vector3d(-15.48, 1.6, -13.92)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(15.48, -1.6, 13.92)
                shape: ConvexHullShape { source: "meshes/_46_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(15.48, -1.6, 13.92)
                source: "meshes/_46_mesh.mesh"
                castsShadows: false
                materials: [
                    crate02_material,
                    crate02b_material
                ]
            }
        }
        Body {
            id: _47
            objectName: "_47"
            userData: world
            position: Qt.vector3d(-17.12, 1.6, -15.52)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(17.12, -1.6, 15.52)
                shape: ConvexHullShape { source: "meshes/_47_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(17.12, -1.6, 15.52)
                source: "meshes/_47_mesh.mesh"
                castsShadows: false
                materials: [
                    crate02_material,
                    crate02b_material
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
            shape: MeshShape { source: "meshes/_49_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_49_mesh.mesh"
                castsShadows: false
                materials: [
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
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
                    c3a2_dr1_material,
                    lab1_gad2b_material,
                    stripes2_material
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
            shape: MeshShape { source: "meshes/_53_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_53_mesh.mesh"
                castsShadows: false
                materials: [
                    _abutton3_material,
                    c3a1_nrc2b_material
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
                    c3a1_nrc2_material,
                    c3a1_nrc2b_material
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
