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
        id: images__rail1_png_texture
        objectName: "images/_rail1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1.png"
    }
    Texture {
        id: images_lab1_comp3b_png_texture
        objectName: "images/lab1_comp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3b.png"
    }
    Texture {
        id: images_lab1_comp3d_png_texture
        objectName: "images/lab1_comp3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3d.png"
    }
    Texture {
        id: images_lab1_comp3e_png_texture
        objectName: "images/lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3e.png"
    }
    Texture {
        id: images_lab1_comp4_png_texture
        objectName: "images/lab1_comp4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp4.png"
    }
    Texture {
        id: images_lab1_gad1d_png_texture
        objectName: "images/lab1_gad1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad1d.png"
    }
    Texture {
        id: images_lab1_gad2_png_texture
        objectName: "images/lab1_gad2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad2.png"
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
        id: images_lab1_stair1b_png_texture
        objectName: "images/lab1_stair1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair1b.png"
    }
    Texture {
        id: images_lab1_comp3a_png_texture
        objectName: "images/lab1_comp3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3a.png"
    }
    Texture {
        id: images_lab1_stair2a_png_texture
        objectName: "images/lab1_stair2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2a.png"
    }
    Texture {
        id: images_lab1_stair2b_png_texture
        objectName: "images/lab1_stair2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_stair2b.png"
    }
    Texture {
        id: images_generic99c_png_texture
        objectName: "images/generic99c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic99c.png"
    }
    Texture {
        id: images_lab1_trim3_png_texture
        objectName: "images/lab1_trim3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim3.png"
    }
    Texture {
        id: images_lab1_w8flr1b_png_texture
        objectName: "images/lab1_w8flr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w8flr1b.png"
    }
    Texture {
        id: images_lab1_w8flr1d_png_texture
        objectName: "images/lab1_w8flr1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_w8flr1d.png"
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
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images_rocketennoz_png_texture
        objectName: "images/rocketennoz.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketennoz.png"
    }
    Texture {
        id: images_fifties_mon1_png_texture
        objectName: "images/fifties_mon1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_mon1.png"
    }
    Texture {
        id: images_fiftsfile2_png_texture
        objectName: "images/fiftsfile2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile2.png"
    }
    Texture {
        id: images_rocketendet_png_texture
        objectName: "images/rocketendet.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketendet.png"
    }
    Texture {
        id: images_generic015d_png_texture
        objectName: "images/generic015d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015d.png"
    }
    Texture {
        id: images_generic029_png_texture
        objectName: "images/generic029.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic029.png"
    }
    Texture {
        id: images_rocketbottom_png_texture
        objectName: "images/rocketbottom.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketbottom.png"
    }
    Texture {
        id: images_generic45_png_texture
        objectName: "images/generic45.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic45.png"
    }
    Texture {
        id: images_out_snbag_png_texture
        objectName: "images/out_snbag.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbag.png"
    }
    Texture {
        id: images_generic95c_png_texture
        objectName: "images/generic95c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic95c.png"
    }
    Texture {
        id: images_c2a4x_glu_png_texture
        objectName: "images/c2a4x_glu.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_glu.png"
    }
    Texture {
        id: images_lab1_brd4b_png_texture
        objectName: "images/lab1_brd4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd4b.png"
    }
    Texture {
        id: images_lab1_brd8_png_texture
        objectName: "images/lab1_brd8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd8.png"
    }
    Texture {
        id: images__0generic_113_png_texture
        objectName: "images/+0generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0generic_113.png"
    }
    Texture {
        id: images_lab1_cab2_png_texture
        objectName: "images/lab1_cab2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_cab2.png"
    }
    Texture {
        id: images_lab1_comp10d_png_texture
        objectName: "images/lab1_comp10d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp10d.png"
    }
    Texture {
        id: images_lab1_comp3_png_texture
        objectName: "images/lab1_comp3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3.png"
    }
    Texture {
        id: images__lab_crt3_png_texture
        objectName: "images/~lab_crt3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt3.png"
    }
    Texture {
        id: images_xcrate9b_png_texture
        objectName: "images/xcrate9b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate9b.png"
    }
    Texture {
        id: images__lab1_comp7_png_texture
        objectName: "images/~lab1_comp7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp7.png"
    }
    Texture {
        id: images__lab1_comp7b_png_texture
        objectName: "images/~lab1_comp7b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp7b.png"
    }
    Texture {
        id: images_xcrate9a_png_texture
        objectName: "images/xcrate9a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate9a.png"
    }
    Texture {
        id: images__lab_crt10a_png_texture
        objectName: "images/~lab_crt10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt10a.png"
    }
    Texture {
        id: images__lab_crt10b_png_texture
        objectName: "images/~lab_crt10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt10b.png"
    }
    Texture {
        id: images__lab_crt10c_png_texture
        objectName: "images/~lab_crt10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt10c.png"
    }
    Texture {
        id: images_c3a1_nrc2_png_texture
        objectName: "images/c3a1_nrc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2.png"
    }
    Texture {
        id: images__lab_crt10d_png_texture
        objectName: "images/~lab_crt10d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt10d.png"
    }
    Texture {
        id: images__lab1_comp3f_png_texture
        objectName: "images/~lab1_comp3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3f.png"
    }
    Texture {
        id: images__lab_crt5_png_texture
        objectName: "images/~lab_crt5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt5.png"
    }
    Texture {
        id: images_c2a2_launch2_png_texture
        objectName: "images/c2a2_launch2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_launch2.png"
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
        id: images_c2a2_launch1_png_texture
        objectName: "images/c2a2_launch1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_launch1.png"
    }
    Texture {
        id: images_lab1_door7_png_texture
        objectName: "images/lab1_door7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_door7.png"
    }
    Texture {
        id: images_c3a1_nrc2b_png_texture
        objectName: "images/c3a1_nrc2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_nrc2b.png"
    }
    Texture {
        id: images__0button2_png_texture
        objectName: "images/+0button2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button2.png"
    }
    Texture {
        id: images_steel_png_texture
        objectName: "images/steel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/steel.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images_out_snbag2_png_texture
        objectName: "images/out_snbag2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbag2.png"
    }
    Texture {
        id: images_out_snbagc_png_texture
        objectName: "images/out_snbagc.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_snbagc.png"
    }
    Texture {
        id: images_out_wall2c_png_texture
        objectName: "images/out_wall2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall2c.png"
    }
    Texture {
        id: images_sign86_png_texture
        objectName: "images/sign86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign86.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images_sign87_png_texture
        objectName: "images/sign87.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sign87.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_lab1_comp2_png_texture
        objectName: "images/lab1_comp2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp2.png"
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
        id: images__lab1_comp3a_png_texture
        objectName: "images/~lab1_comp3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3a.png"
    }
    Texture {
        id: images_xcrate9d_png_texture
        objectName: "images/xcrate9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate9d.png"
    }
    Texture {
        id: images__lab1_comp3b_png_texture
        objectName: "images/~lab1_comp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3b.png"
    }
    Texture {
        id: images__lab1_comp3c_png_texture
        objectName: "images/~lab1_comp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3c.png"
    }
    Texture {
        id: images_xcrate9c_png_texture
        objectName: "images/xcrate9c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate9c.png"
    }
    Texture {
        id: images__lab1_comp3e_png_texture
        objectName: "images/~lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3e.png"
    }
    Texture {
        id: images_crate09b_png_texture
        objectName: "images/crate09b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate09b.png"
    }
    Texture {
        id: images_c2a3_door_png_texture
        objectName: "images/c2a3_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3_door.png"
    }
    Texture {
        id: images__0_lab_crt7_png_texture
        objectName: "images/+0~lab_crt7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt7.png"
    }
    Texture {
        id: images_rocketstage1_png_texture
        objectName: "images/rocketstage1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketstage1.png"
    }
    Texture {
        id: images_ammo04_png_texture
        objectName: "images/ammo04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo04.png"
    }
    Texture {
        id: images_c2a2_satorb_png_texture
        objectName: "images/c2a2_satorb.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_satorb.png"
    }
    Texture {
        id: images_pfab_vent2_png_texture
        objectName: "images/pfab_vent2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent2.png"
    }
    Texture {
        id: images__0_lab_crt8_png_texture
        objectName: "images/+0~lab_crt8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt8.png"
    }
    Texture {
        id: images_c1a1w1j_png_texture
        objectName: "images/c1a1w1j.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1j.png"
    }
    Texture {
        id: images_c2a2_launch_png_texture
        objectName: "images/c2a2_launch.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_launch.png"
    }
    Texture {
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images__a_generic86b_png_texture
        objectName: "images/+a~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic86b.png"
    }
    Texture {
        id: images_c1a1_flr1_png_texture
        objectName: "images/c1a1_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr1.png"
    }
    Texture {
        id: images_c2a2_dr_png_texture
        objectName: "images/c2a2_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2_dr.png"
    }
    Texture {
        id: images_glass_med_png_texture
        objectName: "images/glass_med.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_med.png"
    }
    Texture {
        id: images__0out_rk3_png_texture
        objectName: "images/-0out_rk3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_rk3.png"
    }
    Texture {
        id: images_fifties_dsk5b_png_texture
        objectName: "images/fifties_dsk5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5b.png"
    }
    Texture {
        id: images_c2a2a_sign1_png_texture
        objectName: "images/c2a2a_sign1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a2a_sign1.png"
    }
    Texture {
        id: images_c1a4tnnl1d_png_texture
        objectName: "images/c1a4tnnl1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4tnnl1d.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images_tnnl_flr4_png_texture
        objectName: "images/tnnl_flr4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr4.png"
    }
    Texture {
        id: images_c1a1_w1h_png_texture
        objectName: "images/c1a1_w1h.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1h.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images_c1a1_w1b_png_texture
        objectName: "images/c1a1_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1b.png"
    }
    Texture {
        id: images_c1a1_w1_png_texture
        objectName: "images/c1a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_w1.png"
    }
    Texture {
        id: images_pfab_bks3a_png_texture
        objectName: "images/pfab_bks3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_bks3a.png"
    }
    Texture {
        id: images_ammo03_png_texture
        objectName: "images/ammo03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo03.png"
    }
    Texture {
        id: images__0_fifts_lght5_png_texture
        objectName: "images/+0~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght5.png"
    }
    Texture {
        id: images__0lab1_comp10e_png_texture
        objectName: "images/+0lab1_comp10e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp10e.png"
    }
    Texture {
        id: images_fifties_dsk5a_png_texture
        objectName: "images/fifties_dsk5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5a.png"
    }
    Texture {
        id: images_rocketmain_png_texture
        objectName: "images/rocketmain.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketmain.png"
    }
    Texture {
        id: images_fifties_dr4d_png_texture
        objectName: "images/fifties_dr4d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr4d.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_fifties_cmp3b_png_texture
        objectName: "images/fifties_cmp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_cmp3b.png"
    }
    Texture {
        id: images_rocketnose_png_texture
        objectName: "images/rocketnose.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketnose.png"
    }
    Texture {
        id: images_elev1_trim_png_texture
        objectName: "images/elev1_trim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_trim.png"
    }
    Texture {
        id: images_babtech9d_png_texture
        objectName: "images/babtech9d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech9d.png"
    }
    Texture {
        id: images_drkmtlt_bord11_png_texture
        objectName: "images/drkmtlt_bord11.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord11.png"
    }
    Texture {
        id: images_rocketpayload_png_texture
        objectName: "images/rocketpayload.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketpayload.png"
    }
    Texture {
        id: images_crete4b1_png_texture
        objectName: "images/crete4b1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4b1.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images_c2a4_h2c_png_texture
        objectName: "images/c2a4_h2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_h2c.png"
    }
    Texture {
        id: images_pfab_vent3_png_texture
        objectName: "images/pfab_vent3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent3.png"
    }
    Texture {
        id: images_c1a1w1e_png_texture
        objectName: "images/c1a1w1e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1e.png"
    }
    Texture {
        id: images__0_generic65_png_texture
        objectName: "images/+0~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic65.png"
    }
    Texture {
        id: images_rocketsep_png_texture
        objectName: "images/rocketsep.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketsep.png"
    }
    Texture {
        id: images_crete1_wall01_png_texture
        objectName: "images/crete1_wall01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete1_wall01.png"
    }
    Texture {
        id: images_medkitedge1_png_texture
        objectName: "images/medkitedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/medkitedge1.png"
    }
    Texture {
        id: images_c1a1w1d_png_texture
        objectName: "images/c1a1w1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1w1d.png"
    }
    Texture {
        id: images__abutton2_png_texture
        objectName: "images/+abutton2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton2.png"
    }
    Texture {
        id: images__ageneric_113_png_texture
        objectName: "images/+ageneric_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+ageneric_113.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__a_fifts_lght5_png_texture
        objectName: "images/+a~fifts_lght5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght5.png"
    }
    Texture {
        id: images__a_generic65_png_texture
        objectName: "images/+a~generic65.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~generic65.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model26_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model26__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model27_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model27__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model28_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model28__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model29_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model29__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model30_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model30__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model31_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model31__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model32_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model32__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model33_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model33__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model34_generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: model34__rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: model50_glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: xcrate9d_material
        objectName: "xcrate9d"
        frameMaps: [{ colorMap: images_xcrate9d_png_texture }]
    }
    BrushMaterial {
        id: glass_med_material
        objectName: "glass_med"
        frameMaps: [{ colorMap: images_glass_med_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent3_material
        objectName: "pfab_vent3"
        frameMaps: [{ colorMap: images_pfab_vent3_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_comp10e_material
        objectName: "+0lab1_comp10e"
        frameMaps: [{ colorMap: images__0lab1_comp10e_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: c2a2_launch1_material
        objectName: "c2a2_launch1"
        frameMaps: [{ colorMap: images_c2a2_launch1_png_texture }]
    }
    BrushMaterial {
        id: c2a2_launch2_material
        objectName: "c2a2_launch2"
        frameMaps: [{ colorMap: images_c2a2_launch2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr4_material
        objectName: "tnnl_flr4"
        frameMaps: [{ colorMap: images_tnnl_flr4_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2_material
        objectName: "c3a1_nrc2"
        frameMaps: [{ colorMap: images_c3a1_nrc2_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent2_material
        objectName: "pfab_vent2"
        frameMaps: [{ colorMap: images_pfab_vent2_png_texture }]
    }
    BrushMaterial {
        id: xcrate9a_material
        objectName: "xcrate9a"
        frameMaps: [{ colorMap: images_xcrate9a_png_texture }]
    }
    BrushMaterial {
        id: crate09b_material
        objectName: "crate09b"
        frameMaps: [{ colorMap: images_crate09b_png_texture }]
    }
    BrushMaterial {
        id: xcrate9b_material
        objectName: "xcrate9b"
        frameMaps: [{ colorMap: images_xcrate9b_png_texture }]
    }
    BrushMaterial {
        id: xcrate9c_material
        objectName: "xcrate9c"
        frameMaps: [{ colorMap: images_xcrate9c_png_texture }]
    }
    BrushMaterial {
        id: rocketstage1_material
        objectName: "rocketstage1"
        frameMaps: [{ colorMap: images_rocketstage1_png_texture }]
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
        id: rocketsep_material
        objectName: "rocketsep"
        frameMaps: [{ colorMap: images_rocketsep_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_glu_material
        objectName: "c2a4x_glu"
        frameMaps: [{ colorMap: images_c2a4x_glu_png_texture }]
    }
    BrushMaterial {
        id: rocketpayload_material
        objectName: "rocketpayload"
        frameMaps: [{ colorMap: images_rocketpayload_png_texture }]
    }
    BrushMaterial {
        id: rocketbottom_material
        objectName: "rocketbottom"
        frameMaps: [{ colorMap: images_rocketbottom_png_texture }]
    }
    BrushMaterial {
        id: rocketnose_material
        objectName: "rocketnose"
        frameMaps: [{ colorMap: images_rocketnose_png_texture }]
    }
    BrushMaterial {
        id: rocketendet_material
        objectName: "rocketendet"
        frameMaps: [{ colorMap: images_rocketendet_png_texture }]
    }
    BrushMaterial {
        id: rocketennoz_material
        objectName: "rocketennoz"
        frameMaps: [{ colorMap: images_rocketennoz_png_texture }]
    }
    BrushMaterial {
        id: rocketmain_material
        objectName: "rocketmain"
        frameMaps: [{ colorMap: images_rocketmain_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: generic99c_material
        objectName: "generic99c"
        frameMaps: [{ colorMap: images_generic99c_png_texture }]
    }
    BrushMaterial {
        id: pfab_bks3a_material
        objectName: "pfab_bks3a"
        frameMaps: [{ colorMap: images_pfab_bks3a_png_texture }]
    }
    BrushMaterial {
        id: _rail1_material
        objectName: "_rail1"
        frameMaps: [{ colorMap: images__rail1_png_texture }]
    }
    BrushMaterial {
        id: fifties_mon1_material
        objectName: "fifties_mon1"
        frameMaps: [{ colorMap: images_fifties_mon1_png_texture }]
    }
    BrushMaterial {
        id: c2a2_launch_material
        objectName: "c2a2_launch"
        frameMaps: [{ colorMap: images_c2a2_launch_png_texture }]
    }
    BrushMaterial {
        id: c2a2_satorb_material
        objectName: "c2a2_satorb"
        frameMaps: [{ colorMap: images_c2a2_satorb_png_texture }]
    }
    BrushMaterial {
        id: c2a3_door_material
        objectName: "c2a3_door"
        frameMaps: [{ colorMap: images_c2a3_door_png_texture }]
    }
    BrushMaterial {
        id: c2a4_h2c_material
        objectName: "c2a4_h2c"
        frameMaps: [{ colorMap: images_c2a4_h2c_png_texture }]
    }
    BrushMaterial {
        id: crete1_wall01_material
        objectName: "crete1_wall01"
        frameMaps: [{ colorMap: images_crete1_wall01_png_texture }]
    }
    BrushMaterial {
        id: crete4b1_material
        objectName: "crete4b1"
        frameMaps: [{ colorMap: images_crete4b1_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord11_material
        objectName: "drkmtlt_bord11"
        frameMaps: [{ colorMap: images_drkmtlt_bord11_png_texture }]
    }
    BrushMaterial {
        id: elev1_trim_material
        objectName: "elev1_trim"
        frameMaps: [{ colorMap: images_elev1_trim_png_texture }]
    }
    BrushMaterial {
        id: fifties_cmp3b_material
        objectName: "fifties_cmp3b"
        frameMaps: [{ colorMap: images_fifties_cmp3b_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr4d_material
        objectName: "fifties_dr4d"
        frameMaps: [{ colorMap: images_fifties_dr4d_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5a_material
        objectName: "fifties_dsk5a"
        frameMaps: [{ colorMap: images_fifties_dsk5a_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5b_material
        objectName: "fifties_dsk5b"
        frameMaps: [{ colorMap: images_fifties_dsk5b_png_texture }]
    }
    BrushMaterial {
        id: c2a2_dr_material
        objectName: "c2a2_dr"
        frameMaps: [{ colorMap: images_c2a2_dr_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile2_material
        objectName: "fiftsfile2"
        frameMaps: [{ colorMap: images_fiftsfile2_png_texture }]
    }
    BrushMaterial {
        id: generic015d_material
        objectName: "generic015d"
        frameMaps: [{ colorMap: images_generic015d_png_texture }]
    }
    BrushMaterial {
        id: generic029_material
        objectName: "generic029"
        frameMaps: [{ colorMap: images_generic029_png_texture }]
    }
    BrushMaterial {
        id: generic45_material
        objectName: "generic45"
        frameMaps: [{ colorMap: images_generic45_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: generic95c_material
        objectName: "generic95c"
        frameMaps: [{ colorMap: images_generic95c_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd4b_material
        objectName: "lab1_brd4b"
        frameMaps: [{ colorMap: images_lab1_brd4b_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd8_material
        objectName: "lab1_brd8"
        frameMaps: [{ colorMap: images_lab1_brd8_png_texture }]
    }
    BrushMaterial {
        id: lab1_cab2_material
        objectName: "lab1_cab2"
        frameMaps: [{ colorMap: images_lab1_cab2_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp10d_material
        objectName: "lab1_comp10d"
        frameMaps: [{ colorMap: images_lab1_comp10d_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp2_material
        objectName: "lab1_comp2"
        frameMaps: [{ colorMap: images_lab1_comp2_png_texture }]
    }
    BrushMaterial {
        id: babtech9d_material
        objectName: "babtech9d"
        frameMaps: [{ colorMap: images_babtech9d_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght5_material
        objectName: "+0~fifts_lght5"
        frameMaps: [{ colorMap: images__0_fifts_lght5_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght5_png_texture }]
    }
    BrushMaterial {
        id: _0_generic65_material
        objectName: "+0~generic65"
        frameMaps: [{ colorMap: images__0_generic65_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic65_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: _0_lab_crt7_material
        objectName: "+0~lab_crt7"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0_lab_crt7_png_texture }]
        frameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: _0_lab_crt8_material
        objectName: "+0~lab_crt8"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0_lab_crt8_png_texture }]
        frameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: _a_generic86b_material
        objectName: "+a~generic86b"
        frameMaps: [{ colorMap: images__a_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_generic86b_png_texture }]
    }
    BrushMaterial {
        id: _0out_rk3_material
        objectName: "-0out_rk3"
        frameMaps: [{ colorMap: images__0out_rk3_png_texture }]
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
        id: lab1_comp3_material
        objectName: "lab1_comp3"
        frameMaps: [{ colorMap: images_lab1_comp3_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1d_material
        objectName: "c1a1w1d"
        frameMaps: [{ colorMap: images_c1a1w1d_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1e_material
        objectName: "c1a1w1e"
        frameMaps: [{ colorMap: images_c1a1w1e_png_texture }]
    }
    BrushMaterial {
        id: c1a1w1j_material
        objectName: "c1a1w1j"
        frameMaps: [{ colorMap: images_c1a1w1j_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr1_material
        objectName: "c1a1_flr1"
        frameMaps: [{ colorMap: images_c1a1_flr1_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1_material
        objectName: "c1a1_w1"
        frameMaps: [{ colorMap: images_c1a1_w1_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1b_material
        objectName: "c1a1_w1b"
        frameMaps: [{ colorMap: images_c1a1_w1b_png_texture }]
    }
    BrushMaterial {
        id: c1a1_w1h_material
        objectName: "c1a1_w1h"
        frameMaps: [{ colorMap: images_c1a1_w1h_png_texture }]
    }
    BrushMaterial {
        id: c1a4tnnl1d_material
        objectName: "c1a4tnnl1d"
        frameMaps: [{ colorMap: images_c1a4tnnl1d_png_texture }]
    }
    BrushMaterial {
        id: c2a2a_sign1_material
        objectName: "c2a2a_sign1"
        frameMaps: [{ colorMap: images_c2a2a_sign1_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt10c_material
        objectName: "~lab_crt10c"
        frameMaps: [{ colorMap: images__lab_crt10c_png_texture }]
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
        id: tnnl_lgtbrd2_material
        objectName: "tnnl_lgtbrd2"
        frameMaps: [{ colorMap: images_tnnl_lgtbrd2_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3a_material
        objectName: "~lab1_comp3a"
        frameMaps: [{ colorMap: images__lab1_comp3a_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3b_material
        objectName: "~lab1_comp3b"
        frameMaps: [{ colorMap: images__lab1_comp3b_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3c_material
        objectName: "~lab1_comp3c"
        frameMaps: [{ colorMap: images__lab1_comp3c_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3e_material
        objectName: "~lab1_comp3e"
        frameMaps: [{ colorMap: images__lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3f_material
        objectName: "~lab1_comp3f"
        frameMaps: [{ colorMap: images__lab1_comp3f_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp7_material
        objectName: "~lab1_comp7"
        frameMaps: [{ colorMap: images__lab1_comp7_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp7b_material
        objectName: "~lab1_comp7b"
        frameMaps: [{ colorMap: images__lab1_comp7b_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt10a_material
        objectName: "~lab_crt10a"
        frameMaps: [{ colorMap: images__lab_crt10a_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt10b_material
        objectName: "~lab_crt10b"
        frameMaps: [{ colorMap: images__lab_crt10b_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: _lab_crt10d_material
        objectName: "~lab_crt10d"
        frameMaps: [{ colorMap: images__lab_crt10d_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt3_material
        objectName: "~lab_crt3"
        frameMaps: [{ colorMap: images__lab_crt3_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt5_material
        objectName: "~lab_crt5"
        frameMaps: [{ colorMap: images__lab_crt5_png_texture }]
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
        id: lab1_door7_material
        objectName: "lab1_door7"
        frameMaps: [{ colorMap: images_lab1_door7_png_texture }]
    }
    BrushMaterial {
        id: c3a1_nrc2b_material
        objectName: "c3a1_nrc2b"
        frameMaps: [{ colorMap: images_c3a1_nrc2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_stair2b_material
        objectName: "lab1_stair2b"
        frameMaps: [{ colorMap: images_lab1_stair2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3a_material
        objectName: "lab1_comp3a"
        frameMaps: [{ colorMap: images_lab1_comp3a_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3b_material
        objectName: "lab1_comp3b"
        frameMaps: [{ colorMap: images_lab1_comp3b_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3d_material
        objectName: "lab1_comp3d"
        frameMaps: [{ colorMap: images_lab1_comp3d_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3e_material
        objectName: "lab1_comp3e"
        frameMaps: [{ colorMap: images_lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp4_material
        objectName: "lab1_comp4"
        frameMaps: [{ colorMap: images_lab1_comp4_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad1d_material
        objectName: "lab1_gad1d"
        frameMaps: [{ colorMap: images_lab1_gad1d_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad2_material
        objectName: "lab1_gad2"
        frameMaps: [{ colorMap: images_lab1_gad2_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad2b_material
        objectName: "lab1_gad2b"
        frameMaps: [{ colorMap: images_lab1_gad2b_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad4_material
        objectName: "lab1_gad4"
        frameMaps: [{ colorMap: images_lab1_gad4_png_texture }]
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
        id: _0button2_material
        objectName: "+0button2"
        frameMaps: [{ colorMap: images__0button2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton2_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim3_material
        objectName: "lab1_trim3"
        frameMaps: [{ colorMap: images_lab1_trim3_png_texture }]
    }
    BrushMaterial {
        id: lab1_w8flr1b_material
        objectName: "lab1_w8flr1b"
        frameMaps: [{ colorMap: images_lab1_w8flr1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_w8flr1d_material
        objectName: "lab1_w8flr1d"
        frameMaps: [{ colorMap: images_lab1_w8flr1d_png_texture }]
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
        id: out_wall2c_material
        objectName: "out_wall2c"
        frameMaps: [{ colorMap: images_out_wall2c_png_texture }]
    }
    BrushMaterial {
        id: sign86_material
        objectName: "sign86"
        frameMaps: [{ colorMap: images_sign86_png_texture }]
    }
    BrushMaterial {
        id: sign87_material
        objectName: "sign87"
        frameMaps: [{ colorMap: images_sign87_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a2h_root
        objectName: "c2a2h_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a2h_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a2h
                castsShadows: false
                objectName: "c2a2h"
                source: "meshes/c2a2h_mesh.mesh"
                materials: [
                    _0lab1_comp10e_material,
                    _0_fifts_lght5_material,
                    _0_generic65_material,
                    _0_generic86b_material,
                    _0_lab_crt7_material,
                    _0_lab_crt8_material,
                    _a_generic86b_material,
                    _0out_rk3_material,
                    ammo01_material,
                    ammo02_material,
                    ammo03_material,
                    ammo04_material,
                    babtech9d_material,
                    babtech_dr4c_material,
                    black_material,
                    c1a1w1d_material,
                    c1a1w1e_material,
                    c1a1w1j_material,
                    c1a1_flr1_material,
                    c1a1_w1_material,
                    c1a1_w1b_material,
                    c1a1_w1h_material,
                    c1a4tnnl1d_material,
                    c2a2a_sign1_material,
                    c2a2_dr_material,
                    c2a2_launch_material,
                    c2a2_satorb_material,
                    c2a3_door_material,
                    c2a4_h2c_material,
                    crete1_wall01_material,
                    crete4b1_material,
                    drkmtlt_bord11_material,
                    elev1_trim_material,
                    fifties_cmp3b_material,
                    fifties_dr4d_material,
                    fifties_dsk5a_material,
                    fifties_dsk5b_material,
                    fifties_mon1_material,
                    fiftsfile2_material,
                    generic015d_material,
                    generic029_material,
                    generic45_material,
                    generic46_material,
                    generic95c_material,
                    lab1_brd4b_material,
                    lab1_brd8_material,
                    lab1_cab2_material,
                    lab1_comp10d_material,
                    lab1_comp2_material,
                    lab1_comp3_material,
                    lab1_comp3a_material,
                    lab1_comp3b_material,
                    lab1_comp3d_material,
                    lab1_comp3e_material,
                    lab1_comp4_material,
                    lab1_gad1d_material,
                    lab1_gad2_material,
                    lab1_gad2b_material,
                    lab1_gad4_material,
                    lab1_stair1b_material,
                    lab1_stair2a_material,
                    lab1_stair2b_material,
                    lab1_trim3_material,
                    lab1_w8flr1b_material,
                    lab1_w8flr1d_material,
                    out_mud1_material,
                    out_pav3_material,
                    out_snbag_material,
                    out_snbag2_material,
                    out_snbagc_material,
                    out_wall2c_material,
                    sign86_material,
                    sign87_material,
                    sky_material,
                    steel_material,
                    stripes2_material,
                    tnnl_lgtbrd2_material,
                    _lab1_comp3a_material,
                    _lab1_comp3b_material,
                    _lab1_comp3c_material,
                    _lab1_comp3e_material,
                    _lab1_comp3f_material,
                    _lab1_comp7_material,
                    _lab1_comp7b_material,
                    _lab_crt10a_material,
                    _lab_crt10b_material,
                    _lab_crt10c_material,
                    _lab_crt10d_material,
                    _lab_crt3_material,
                    _lab_crt5_material,
                    _light3b_material,
                    _light3c_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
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
                    c2a2_dr_material,
                    c3a1_nrc2b_material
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
                    c2a2_dr_material,
                    c3a1_nrc2b_material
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
                    _0button2_material,
                    lab1_cab2_material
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
                    c2a2_dr_material,
                    c3a1_nrc2b_material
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
                    c2a2_dr_material,
                    c3a1_nrc2b_material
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
                    c2a2_dr_material,
                    c3a1_nrc2b_material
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
                    c2a2_launch1_material,
                    _lab1_comp3f_material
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
                    c2a2_launch2_material,
                    _lab1_comp3f_material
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
                    c3a1_nrc2_material,
                    lab1_cab2_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: ConvexHullShape { source: "meshes/_11_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_11_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            position: Qt.vector3d(4.52, -7.64, -11.64)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-4.52, 7.64, 11.64)
                shape: ConvexHullShape { source: "meshes/_13_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-4.52, 7.64, 11.64)
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    xcrate9a_material,
                    xcrate9b_material,
                    xcrate9c_material,
                    xcrate9d_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            position: Qt.vector3d(4.48, -7.4, -9.56)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-4.48, 7.4, 9.56)
                shape: ConvexHullShape { source: "meshes/_14_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-4.48, 7.4, 9.56)
                source: "meshes/_14_mesh.mesh"
                castsShadows: false
                materials: [
                    xcrate9a_material,
                    xcrate9b_material,
                    xcrate9c_material,
                    xcrate9d_material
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
            shape: MeshShape { source: "meshes/lab1_door7_mesh245.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_door7_mesh245.mesh"
                castsShadows: false
                materials: [
                    lab1_door7_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/lab1_door7_mesh247.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_door7_mesh247.mesh"
                castsShadows: false
                materials: [
                    lab1_door7_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            position: Qt.vector3d(-5.46, -6.53, -18.67)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(5.46, 6.53, 18.67)
                shape: ConvexHullShape { source: "meshes/_20_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(5.46, 6.53, 18.67)
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic028_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            position: Qt.vector3d(-6.81, -6.52, -17.34)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(6.81, 6.52, 17.34)
                shape: ConvexHullShape { source: "meshes/_21_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(6.81, 6.52, 17.34)
                source: "meshes/_21_mesh.mesh"
                castsShadows: false
                materials: [
                    drkmtlt_bord11_material,
                    generic028_material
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
                    lab1_cab2_material,
                    _spotyellow_material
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
                    lab1_cab2_material,
                    _spotyellow_material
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
                    lab1_cab2_material,
                    _spotyellow_material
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
                    lab1_cab2_material,
                    _spotyellow_material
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
                    model26_generic99c_material,
                    model26__rail1_material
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
                    model27_generic99c_material,
                    model27__rail1_material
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
                    model28_generic99c_material,
                    model28__rail1_material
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
                    model29_generic99c_material,
                    model29__rail1_material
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
                    model30_generic99c_material,
                    model30__rail1_material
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
                    model31_generic99c_material,
                    model31__rail1_material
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
                    model32_generic99c_material,
                    model32__rail1_material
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
                    model33_generic99c_material,
                    model33__rail1_material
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
                    model34_generic99c_material,
                    model34__rail1_material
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
                    lab1_cab2_material,
                    _spotyellow_material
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
                    lab1_cab2_material,
                    _spotyellow_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/lab1_door7_mesh291.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/lab1_door7_mesh291.mesh"
                castsShadows: false
                materials: [
                    lab1_door7_material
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
                    _0generic_113_material,
                    c2a4x_glu_material,
                    elev1_trim_material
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
                    black_material,
                    rocketbottom_material,
                    rocketendet_material,
                    rocketennoz_material,
                    rocketmain_material,
                    rocketnose_material,
                    rocketpayload_material,
                    rocketsep_material,
                    rocketstage1_material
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
                    c2a3_door_material,
                    fifties_cmp3b_material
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
                    c2a3_door_material,
                    fifties_cmp3b_material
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
                    aaatrigger_material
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
                    c3a1_nrc2_material,
                    lab1_cab2_material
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
            shape: MeshShape { source: "meshes/pfab_bks3a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/pfab_bks3a_mesh.mesh"
                castsShadows: false
                materials: [
                    pfab_bks3a_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
                ]
            }
        }
        Body {
            id: _50
            objectName: "_50"
            userData: world
            shape: MeshShape { source: "meshes/glass_med_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_med_mesh.mesh"
                castsShadows: false
                materials: [
                    model50_glass_med_material
                ]
            }
        }
        Body {
            id: _51
            objectName: "_51"
            userData: world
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
                    aaatrigger_material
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
            position: Qt.vector3d(0.14, -7.55, 3.07)
            shape: MeshShape { source: "meshes/_55_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_55_mesh.mesh"
                castsShadows: false
                materials: [
                    ammo01_material,
                    crate09b_material,
                    pfab_vent2_material,
                    pfab_vent3_material
                ]
            }
        }
        Body {
            id: _56
            objectName: "_56"
            userData: world
            shape: MeshShape { source: "meshes/crate09b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crate09b_mesh.mesh"
                castsShadows: false
                materials: [
                    crate09b_material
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
    }

    // Animations:
}
