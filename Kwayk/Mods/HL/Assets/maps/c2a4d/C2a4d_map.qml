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
        id: images_generic_113_png_texture
        objectName: "images/generic_113.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic_113.png"
    }
    Texture {
        id: images_tnnl_w5a_png_texture
        objectName: "images/tnnl_w5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_w5a.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_silo2_c1b_png_texture
        objectName: "images/silo2_c1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1b.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images_out_wall2c_png_texture
        objectName: "images/out_wall2c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall2c.png"
    }
    Texture {
        id: images_lab5_c2d_png_texture
        objectName: "images/lab5_c2d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab5_c2d.png"
    }
    Texture {
        id: images_lab3_brd5_png_texture
        objectName: "images/lab3_brd5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab3_brd5.png"
    }
    Texture {
        id: images_lab1_trim1_png_texture
        objectName: "images/lab1_trim1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_trim1.png"
    }
    Texture {
        id: images_lab1_comp8_png_texture
        objectName: "images/lab1_comp8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp8.png"
    }
    Texture {
        id: images_lab1_comp3e_png_texture
        objectName: "images/lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3e.png"
    }
    Texture {
        id: images_lab1_comp3d_png_texture
        objectName: "images/lab1_comp3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3d.png"
    }
    Texture {
        id: images_lab1_comp3b_png_texture
        objectName: "images/lab1_comp3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3b.png"
    }
    Texture {
        id: images_lab1_comp3a_png_texture
        objectName: "images/lab1_comp3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_comp3a.png"
    }
    Texture {
        id: images_lab1_brd3g_png_texture
        objectName: "images/lab1_brd3g.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3g.png"
    }
    Texture {
        id: images_xcrate3a_png_texture
        objectName: "images/xcrate3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate3a.png"
    }
    Texture {
        id: images_generic68_png_texture
        objectName: "images/generic68.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic68.png"
    }
    Texture {
        id: images_generic115b_png_texture
        objectName: "images/generic115b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic115b.png"
    }
    Texture {
        id: images_generic031_png_texture
        objectName: "images/generic031.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic031.png"
    }
    Texture {
        id: images_generic028c_png_texture
        objectName: "images/generic028c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028c.png"
    }
    Texture {
        id: images_generic015v_png_texture
        objectName: "images/generic015v.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v.png"
    }
    Texture {
        id: images_freezerc2_png_texture
        objectName: "images/freezerc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/freezerc2.png"
    }
    Texture {
        id: images_elev1_trim_png_texture
        objectName: "images/elev1_trim.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_trim.png"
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
        id: images_c2a4_pan2_png_texture
        objectName: "images/c2a4_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_pan2.png"
    }
    Texture {
        id: images_c2a4_flr6_png_texture
        objectName: "images/c2a4_flr6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_flr6.png"
    }
    Texture {
        id: images_c2a4_c2_png_texture
        objectName: "images/c2a4_c2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_c2.png"
    }
    Texture {
        id: images_c2a4_brd4r_png_texture
        objectName: "images/c2a4_brd4r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_brd4r.png"
    }
    Texture {
        id: images_c2a4x_pan3_png_texture
        objectName: "images/c2a4x_pan3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_pan3.png"
    }
    Texture {
        id: images__light3b_png_texture
        objectName: "images/~light3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3b.png"
    }
    Texture {
        id: images__0_generic86b_png_texture
        objectName: "images/+0~generic86b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86b.png"
    }
    Texture {
        id: images_ca1x_w2_png_texture
        objectName: "images/ca1x_w2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_w2.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images__2lab3_flr1b_png_texture
        objectName: "images/-2lab3_flr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-2lab3_flr1b.png"
    }
    Texture {
        id: images__0button1_png_texture
        objectName: "images/+0button1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0button1.png"
    }
    Texture {
        id: images_c2a4x_dr5_png_texture
        objectName: "images/c2a4x_dr5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_dr5.png"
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
        id: images__0medkit_png_texture
        objectName: "images/+0medkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0medkit.png"
    }
    Texture {
        id: images__ladder1_png_texture
        objectName: "images/_ladder1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder1.png"
    }
    Texture {
        id: images_c2a3turbine2_png_texture
        objectName: "images/c2a3turbine2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a3turbine2.png"
    }
    Texture {
        id: images__grate2a_png_texture
        objectName: "images/_grate2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2a.png"
    }
    Texture {
        id: images__spotyellow_png_texture
        objectName: "images/~spotyellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~spotyellow.png"
    }
    Texture {
        id: images__light3c_png_texture
        objectName: "images/~light3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~light3c.png"
    }
    Texture {
        id: images__0lab1_comp10e_png_texture
        objectName: "images/+0lab1_comp10e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp10e.png"
    }
    Texture {
        id: images__lab_crt10c_png_texture
        objectName: "images/~lab_crt10c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt10c.png"
    }
    Texture {
        id: images__lab_crt10b_png_texture
        objectName: "images/~lab_crt10b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt10b.png"
    }
    Texture {
        id: images__lab_crt10a_png_texture
        objectName: "images/~lab_crt10a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab_crt10a.png"
    }
    Texture {
        id: images__lab1_comp3f_png_texture
        objectName: "images/~lab1_comp3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3f.png"
    }
    Texture {
        id: images__lab1_comp3e_png_texture
        objectName: "images/~lab1_comp3e.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3e.png"
    }
    Texture {
        id: images__lab1_comp3d_png_texture
        objectName: "images/~lab1_comp3d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3d.png"
    }
    Texture {
        id: images__lab1_comp3c_png_texture
        objectName: "images/~lab1_comp3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3c.png"
    }
    Texture {
        id: images__lab1_comp3a_png_texture
        objectName: "images/~lab1_comp3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_comp3a.png"
    }
    Texture {
        id: images__lab1_cmp_png_texture
        objectName: "images/~lab1_cmp.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/~lab1_cmp.png"
    }
    Texture {
        id: images_xcrate5b_png_texture
        objectName: "images/xcrate5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate5b.png"
    }
    Texture {
        id: images_xcrate5a_png_texture
        objectName: "images/xcrate5a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate5a.png"
    }
    Texture {
        id: images_xcrate3f_png_texture
        objectName: "images/xcrate3f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate3f.png"
    }
    Texture {
        id: images_xcrate3c_png_texture
        objectName: "images/xcrate3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate3c.png"
    }
    Texture {
        id: images_c2a4e_w1b_png_texture
        objectName: "images/c2a4e_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1b.png"
    }
    Texture {
        id: images_c2a4x_brd2b_png_texture
        objectName: "images/c2a4x_brd2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_brd2b.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_c2a4x_brd2a_png_texture
        objectName: "images/c2a4x_brd2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_brd2a.png"
    }
    Texture {
        id: images__0c2a4_pan1_png_texture
        objectName: "images/-0c2a4_pan1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4_pan1.png"
    }
    Texture {
        id: images_c2a4xc2_png_texture
        objectName: "images/c2a4xc2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4xc2.png"
    }
    Texture {
        id: images__0c2a4_pan2_png_texture
        objectName: "images/-0c2a4_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4_pan2.png"
    }
    Texture {
        id: images__0lab1_comp9a2_png_texture
        objectName: "images/+0lab1_comp9a2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp9a2.png"
    }
    Texture {
        id: images_c2a4e_w1c_png_texture
        objectName: "images/c2a4e_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1c.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__0_generic86_png_texture
        objectName: "images/+0~generic86.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86.png"
    }
    Texture {
        id: images__0silo2_p2_png_texture
        objectName: "images/-0silo2_p2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p2.png"
    }
    Texture {
        id: images_c1a3floor02_png_texture
        objectName: "images/c1a3floor02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3floor02.png"
    }
    Texture {
        id: images__0lab1_comp9b2_png_texture
        objectName: "images/+0lab1_comp9b2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0lab1_comp9b2.png"
    }
    Texture {
        id: images__0silo2_p3_png_texture
        objectName: "images/-0silo2_p3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_p3.png"
    }
    Texture {
        id: images_c1a1_tnk1_png_texture
        objectName: "images/c1a1_tnk1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_tnk1.png"
    }
    Texture {
        id: images__0_fiftiestch3_png_texture
        objectName: "images/+0~fiftiestch3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fiftiestch3.png"
    }
    Texture {
        id: images_c1a1_gad4_png_texture
        objectName: "images/c1a1_gad4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad4.png"
    }
    Texture {
        id: images_c1a1_gad1_png_texture
        objectName: "images/c1a1_gad1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad1.png"
    }
    Texture {
        id: images_c1a1_gad3_png_texture
        objectName: "images/c1a1_gad3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_gad3.png"
    }
    Texture {
        id: images_c2a4x_glu_png_texture
        objectName: "images/c2a4x_glu.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_glu.png"
    }
    Texture {
        id: images__0_lab_crt7_png_texture
        objectName: "images/+0~lab_crt7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~lab_crt7.png"
    }
    Texture {
        id: images__0c2a4d_panel_png_texture
        objectName: "images/-0c2a4d_panel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0c2a4d_panel.png"
    }
    Texture {
        id: images_c2a4x_c3_png_texture
        objectName: "images/c2a4x_c3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_c3.png"
    }
    Texture {
        id: images_c2a4x_h2e2_png_texture
        objectName: "images/c2a4x_h2e2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_h2e2.png"
    }
    Texture {
        id: images_c2a4x_h2e4_png_texture
        objectName: "images/c2a4x_h2e4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_h2e4.png"
    }
    Texture {
        id: images__0_generic86r_png_texture
        objectName: "images/+0~generic86r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~generic86r.png"
    }
    Texture {
        id: images_c2a4x_c1_png_texture
        objectName: "images/c2a4x_c1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4x_c1.png"
    }
    Texture {
        id: images__abutton1_png_texture
        objectName: "images/+abutton1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+abutton1.png"
    }
    Texture {
        id: images__amedkit_png_texture
        objectName: "images/+amedkit.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+amedkit.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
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
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model2_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model3_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model4_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model6__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model7__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model11__ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: model13__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model14__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model15__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model16__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model19_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model24__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: model33_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model34__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model35__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model36__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model37__grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: model42__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model42_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: model43_generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: medkitedge1_material
        objectName: "medkitedge1"
        frameMaps: [{ colorMap: images_medkitedge1_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: _grate2a_material
        objectName: "_grate2a"
        frameMaps: [{ colorMap: images__grate2a_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: _ladder1_material
        objectName: "_ladder1"
        frameMaps: [{ colorMap: images__ladder1_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86_material
        objectName: "+0~generic86"
        frameMaps: [{ colorMap: images__0_generic86_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86_png_texture }]
    }
    BrushMaterial {
        id: c2a3turbine2_material
        objectName: "c2a3turbine2"
        frameMaps: [{ colorMap: images_c2a3turbine2_png_texture }]
    }
    BrushMaterial {
        id: _0_generic86b_material
        objectName: "+0~generic86b"
        frameMaps: [{ colorMap: images__0_generic86b_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86b_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_comp10e_material
        objectName: "+0lab1_comp10e"
        frameMaps: [{ colorMap: images__0lab1_comp10e_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: _0lab1_comp9b2_material
        objectName: "+0lab1_comp9b2"
        frameMaps: [{ colorMap: images__0lab1_comp9b2_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: c2a4x_dr5_material
        objectName: "c2a4x_dr5"
        frameMaps: [{ colorMap: images_c2a4x_dr5_png_texture }]
    }
    BrushMaterial {
        id: _0_fiftiestch3_material
        objectName: "+0~fiftiestch3"
        frameMaps: [{ colorMap: images__0_fiftiestch3_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3f_material
        objectName: "~lab1_comp3f"
        frameMaps: [{ colorMap: images__lab1_comp3f_png_texture }]
    }
    BrushMaterial {
        id: _0button1_material
        objectName: "+0button1"
        frameMaps: [{ colorMap: images__0button1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__abutton1_png_texture }]
    }
    BrushMaterial {
        id: _2lab3_flr1b_material
        objectName: "-2lab3_flr1b"
        frameMaps: [{ colorMap: images__2lab3_flr1b_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: ca1x_w2_material
        objectName: "ca1x_w2"
        frameMaps: [{ colorMap: images_ca1x_w2_png_texture }]
    }
    BrushMaterial {
        id: _0lab1_comp9a2_material
        objectName: "+0lab1_comp9a2"
        frameMaps: [{ colorMap: images__0lab1_comp9a2_png_texture }]
        frameCount: 3
        frameDuration: 100
    }
    BrushMaterial {
        id: c2a4e_w1c_material
        objectName: "c2a4e_w1c"
        frameMaps: [{ colorMap: images_c2a4e_w1c_png_texture }]
    }
    BrushMaterial {
        id: generic031_material
        objectName: "generic031"
        frameMaps: [{ colorMap: images_generic031_png_texture }]
    }
    BrushMaterial {
        id: generic115b_material
        objectName: "generic115b"
        frameMaps: [{ colorMap: images_generic115b_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_brd2a_material
        objectName: "c2a4x_brd2a"
        frameMaps: [{ colorMap: images_c2a4x_brd2a_png_texture }]
    }
    BrushMaterial {
        id: generic68_material
        objectName: "generic68"
        frameMaps: [{ colorMap: images_generic68_png_texture }]
    }
    BrushMaterial {
        id: generic_113_material
        objectName: "generic_113"
        frameMaps: [{ colorMap: images_generic_113_png_texture }]
    }
    BrushMaterial {
        id: c2a4xc2_material
        objectName: "c2a4xc2"
        frameMaps: [{ colorMap: images_c2a4xc2_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3g_material
        objectName: "lab1_brd3g"
        frameMaps: [{ colorMap: images_lab1_brd3g_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3a_material
        objectName: "lab1_comp3a"
        frameMaps: [{ colorMap: images_lab1_comp3a_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_brd2b_material
        objectName: "c2a4x_brd2b"
        frameMaps: [{ colorMap: images_c2a4x_brd2b_png_texture }]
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
        id: c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp3e_material
        objectName: "lab1_comp3e"
        frameMaps: [{ colorMap: images_lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: lab1_comp8_material
        objectName: "lab1_comp8"
        frameMaps: [{ colorMap: images_lab1_comp8_png_texture }]
    }
    BrushMaterial {
        id: c1a3floor02_material
        objectName: "c1a3floor02"
        frameMaps: [{ colorMap: images_c1a3floor02_png_texture }]
    }
    BrushMaterial {
        id: lab1_trim1_material
        objectName: "lab1_trim1"
        frameMaps: [{ colorMap: images_lab1_trim1_png_texture }]
    }
    BrushMaterial {
        id: crete2_flr03c_material
        objectName: "crete2_flr03c"
        frameMaps: [{ colorMap: images_crete2_flr03c_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_pan3_material
        objectName: "c2a4x_pan3"
        frameMaps: [{ colorMap: images_c2a4x_pan3_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_h2e4_material
        objectName: "c2a4x_h2e4"
        frameMaps: [{ colorMap: images_c2a4x_h2e4_png_texture }]
    }
    BrushMaterial {
        id: c2a4_brd4r_material
        objectName: "c2a4_brd4r"
        frameMaps: [{ colorMap: images_c2a4_brd4r_png_texture }]
    }
    BrushMaterial {
        id: c2a4_c2_material
        objectName: "c2a4_c2"
        frameMaps: [{ colorMap: images_c2a4_c2_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_h2e2_material
        objectName: "c2a4x_h2e2"
        frameMaps: [{ colorMap: images_c2a4x_h2e2_png_texture }]
    }
    BrushMaterial {
        id: c2a4_flr6_material
        objectName: "c2a4_flr6"
        frameMaps: [{ colorMap: images_c2a4_flr6_png_texture }]
    }
    BrushMaterial {
        id: c2a4_pan2_material
        objectName: "c2a4_pan2"
        frameMaps: [{ colorMap: images_c2a4_pan2_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_glu_material
        objectName: "c2a4x_glu"
        frameMaps: [{ colorMap: images_c2a4x_glu_png_texture }]
    }
    BrushMaterial {
        id: lab3_brd5_material
        objectName: "lab3_brd5"
        frameMaps: [{ colorMap: images_lab3_brd5_png_texture }]
    }
    BrushMaterial {
        id: crete3_flr04_material
        objectName: "crete3_flr04"
        frameMaps: [{ colorMap: images_crete3_flr04_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_c3_material
        objectName: "c2a4x_c3"
        frameMaps: [{ colorMap: images_c2a4x_c3_png_texture }]
    }
    BrushMaterial {
        id: elev1_trim_material
        objectName: "elev1_trim"
        frameMaps: [{ colorMap: images_elev1_trim_png_texture }]
    }
    BrushMaterial {
        id: freezerc2_material
        objectName: "freezerc2"
        frameMaps: [{ colorMap: images_freezerc2_png_texture }]
    }
    BrushMaterial {
        id: c2a4x_c1_material
        objectName: "c2a4x_c1"
        frameMaps: [{ colorMap: images_c2a4x_c1_png_texture }]
    }
    BrushMaterial {
        id: generic015v_material
        objectName: "generic015v"
        frameMaps: [{ colorMap: images_generic015v_png_texture }]
    }
    BrushMaterial {
        id: generic028c_material
        objectName: "generic028c"
        frameMaps: [{ colorMap: images_generic028c_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt10a_material
        objectName: "~lab_crt10a"
        frameMaps: [{ colorMap: images__lab_crt10a_png_texture }]
    }
    BrushMaterial {
        id: _lab1_cmp_material
        objectName: "~lab1_cmp"
        frameMaps: [{ colorMap: images__lab1_cmp_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4_pan2_material
        objectName: "-0c2a4_pan2"
        frameMaps: [{ colorMap: images__0c2a4_pan2_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3a_material
        objectName: "~lab1_comp3a"
        frameMaps: [{ colorMap: images__lab1_comp3a_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3c_material
        objectName: "~lab1_comp3c"
        frameMaps: [{ colorMap: images__lab1_comp3c_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4_pan1_material
        objectName: "-0c2a4_pan1"
        frameMaps: [{ colorMap: images__0c2a4_pan1_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3d_material
        objectName: "~lab1_comp3d"
        frameMaps: [{ colorMap: images__lab1_comp3d_png_texture }]
    }
    BrushMaterial {
        id: _lab1_comp3e_material
        objectName: "~lab1_comp3e"
        frameMaps: [{ colorMap: images__lab1_comp3e_png_texture }]
    }
    BrushMaterial {
        id: _0c2a4d_panel_material
        objectName: "-0c2a4d_panel"
        frameMaps: [{ colorMap: images__0c2a4d_panel_png_texture }]
    }
    BrushMaterial {
        id: xcrate5b_material
        objectName: "xcrate5b"
        frameMaps: [{ colorMap: images_xcrate5b_png_texture }]
    }
    BrushMaterial {
        id: _1_lab_crt7_material
        objectName: "+1~lab_crt7"
        interpolateFrames: false
        frameMaps: [{ colorMap: images__0_lab_crt7_png_texture }]
        frameCount: 2
        frameDuration: 100
    }
    BrushMaterial {
        id: _lab_crt10b_material
        objectName: "~lab_crt10b"
        frameMaps: [{ colorMap: images__lab_crt10b_png_texture }]
    }
    BrushMaterial {
        id: _lab_crt10c_material
        objectName: "~lab_crt10c"
        frameMaps: [{ colorMap: images__lab_crt10c_png_texture }]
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
        id: _0_generic86r_material
        objectName: "+0~generic86r"
        frameMaps: [{ colorMap: images__0_generic86r_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_generic86r_png_texture }]
    }
    BrushMaterial {
        id: tnnl_w5a_material
        objectName: "tnnl_w5a"
        frameMaps: [{ colorMap: images_tnnl_w5a_png_texture }]
    }
    BrushMaterial {
        id: c1a1_tnk1_material
        objectName: "c1a1_tnk1"
        frameMaps: [{ colorMap: images_c1a1_tnk1_png_texture }]
    }
    BrushMaterial {
        id: lab5_c2d_material
        objectName: "lab5_c2d"
        frameMaps: [{ colorMap: images_lab5_c2d_png_texture }]
    }
    BrushMaterial {
        id: out_wall2c_material
        objectName: "out_wall2c"
        frameMaps: [{ colorMap: images_out_wall2c_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad4_material
        objectName: "c1a1_gad4"
        frameMaps: [{ colorMap: images_c1a1_gad4_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1b_material
        objectName: "silo2_c1b"
        frameMaps: [{ colorMap: images_silo2_c1b_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad3_material
        objectName: "c1a1_gad3"
        frameMaps: [{ colorMap: images_c1a1_gad3_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: _spotyellow_material
        objectName: "~spotyellow"
        frameMaps: [{ colorMap: images__spotyellow_png_texture }]
    }
    BrushMaterial {
        id: c1a1_gad1_material
        objectName: "c1a1_gad1"
        frameMaps: [{ colorMap: images_c1a1_gad1_png_texture }]
    }
    BrushMaterial {
        id: xcrate3a_material
        objectName: "xcrate3a"
        frameMaps: [{ colorMap: images_xcrate3a_png_texture }]
    }
    BrushMaterial {
        id: xcrate3c_material
        objectName: "xcrate3c"
        frameMaps: [{ colorMap: images_xcrate3c_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p3_material
        objectName: "-0silo2_p3"
        frameMaps: [{ colorMap: images__0silo2_p3_png_texture }]
    }
    BrushMaterial {
        id: xcrate3f_material
        objectName: "xcrate3f"
        frameMaps: [{ colorMap: images_xcrate3f_png_texture }]
    }
    BrushMaterial {
        id: xcrate5a_material
        objectName: "xcrate5a"
        frameMaps: [{ colorMap: images_xcrate5a_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_p2_material
        objectName: "-0silo2_p2"
        frameMaps: [{ colorMap: images__0silo2_p2_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c2a4d_root
        objectName: "c2a4d_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c2a4d_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c2a4d
                castsShadows: false
                objectName: "c2a4d"
                source: "meshes/c2a4d_mesh.mesh"
                materials: [
                    _0lab1_comp10e_material,
                    _0lab1_comp9a2_material,
                    _0lab1_comp9b2_material,
                    _0_fiftiestch3_material,
                    _0_fifties_lgt2_material,
                    _0_fifts_lght01_material,
                    _0_generic86_material,
                    _0_generic86r_material,
                    _0_lab_crt7_material,
                    _1_lab_crt7_material,
                    _0c2a4d_panel_material,
                    _0c2a4_pan1_material,
                    _0c2a4_pan2_material,
                    _0silo2_p2_material,
                    _0silo2_p3_material,
                    c1a1_gad1_material,
                    c1a1_gad3_material,
                    c1a1_gad4_material,
                    c1a1_tnk1_material,
                    c1a3floor02_material,
                    c2a4e_w1b_material,
                    c2a4e_w1c_material,
                    c2a4xc2_material,
                    c2a4x_brd2a_material,
                    c2a4x_brd2b_material,
                    c2a4x_c1_material,
                    c2a4x_c3_material,
                    c2a4x_glu_material,
                    c2a4x_h2e2_material,
                    c2a4x_h2e4_material,
                    c2a4x_pan3_material,
                    c2a4_brd4r_material,
                    c2a4_c2_material,
                    c2a4_flr6_material,
                    c2a4_pan2_material,
                    crete2_flr03c_material,
                    crete3_flr04_material,
                    elev1_trim_material,
                    freezerc2_material,
                    generic015v_material,
                    generic028c_material,
                    generic031_material,
                    generic115b_material,
                    generic68_material,
                    generic_113_material,
                    lab1_brd3g_material,
                    lab1_comp3a_material,
                    lab1_comp3b_material,
                    lab1_comp3d_material,
                    lab1_comp3e_material,
                    lab1_comp8_material,
                    lab1_trim1_material,
                    lab3_brd5_material,
                    lab5_c2d_material,
                    out_wall2c_material,
                    red_material,
                    silo2_c1b_material,
                    stripes2_material,
                    tnnl_w5a_material,
                    xcrate3a_material,
                    xcrate3c_material,
                    xcrate3f_material,
                    xcrate5a_material,
                    xcrate5b_material,
                    _lab1_cmp_material,
                    _lab1_comp3a_material,
                    _lab1_comp3c_material,
                    _lab1_comp3d_material,
                    _lab1_comp3e_material,
                    _lab1_comp3f_material,
                    _lab_crt10a_material,
                    _lab_crt10b_material,
                    _lab_crt10c_material,
                    _light3b_material,
                    _light3c_material,
                    _spotyellow_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_generic028c_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh158.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh158.mesh"
                castsShadows: false
                materials: [
                    model2_generic028c_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh160.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh160.mesh"
                castsShadows: false
                materials: [
                    model3_generic028c_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh162.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh162.mesh"
                castsShadows: false
                materials: [
                    model4_generic028c_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: ConvexHullShape { source: "meshes/_5_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_5_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh.mesh"
                castsShadows: false
                materials: [
                    model6__grate2a_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh172.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh172.mesh"
                castsShadows: false
                materials: [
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
            shape: MeshShape { source: "meshes/c2a3turbine2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c2a3turbine2_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a3turbine2_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: ConvexHullShape { source: "meshes/_ladder1_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_ladder1_mesh.mesh"
                castsShadows: false
                materials: [
                    _ladder1_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/_ladder1_mesh184.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_ladder1_mesh184.mesh"
                castsShadows: false
                materials: [
                    model11__ladder1_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh194.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh194.mesh"
                castsShadows: false
                materials: [
                    model13__grate2a_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh196.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh196.mesh"
                castsShadows: false
                materials: [
                    model14__grate2a_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh198.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh198.mesh"
                castsShadows: false
                materials: [
                    model15__grate2a_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh200.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh200.mesh"
                castsShadows: false
                materials: [
                    model16__grate2a_material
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
                    c2a4x_dr5_material,
                    c2a4x_glu_material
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
                    crete3_flr04_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh208.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh208.mesh"
                castsShadows: false
                materials: [
                    model19_generic028c_material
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
                    crete3_flr04_material,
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    _0button1_material,
                    _2lab3_flr1b_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/red_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/red_mesh.mesh"
                castsShadows: false
                materials: [
                    red_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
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
                    ca1x_w2_material,
                    out_wall2c_material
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
                    _0silo2_p3_material,
                    c1a1_gad4_material,
                    c2a4_brd4r_material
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
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    c2a4x_dr5_material,
                    elev1_trim_material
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
                    c2a4x_dr5_material,
                    elev1_trim_material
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
                    _0_generic86b_material,
                    c2a4x_glu_material
                ]
            }
        }
        Body {
            id: _33
            objectName: "_33"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh246.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh246.mesh"
                castsShadows: false
                materials: [
                    model33_generic028c_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh248.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh248.mesh"
                castsShadows: false
                materials: [
                    model34__grate2a_material
                ]
            }
        }
        Body {
            id: _35
            objectName: "_35"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh250.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh250.mesh"
                castsShadows: false
                materials: [
                    model35__grate2a_material
                ]
            }
        }
        Body {
            id: _36
            objectName: "_36"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh252.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh252.mesh"
                castsShadows: false
                materials: [
                    model36__grate2a_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/_grate2a_mesh254.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate2a_mesh254.mesh"
                castsShadows: false
                materials: [
                    model37__grate2a_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            position: Qt.vector3d(-6.36, 1.96, -8.8)
            shape: MeshShape { source: "meshes/generic028c_mesh256.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh256.mesh"
                castsShadows: false
                materials: [
                    generic028c_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            position: Qt.vector3d(-6.36, 1.96, -8.48)
            shape: MeshShape { source: "meshes/generic028c_mesh258.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh258.mesh"
                castsShadows: false
                materials: [
                    generic028c_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            position: Qt.vector3d(-6.52, 1.96, -8.64)
            shape: MeshShape { source: "meshes/generic028c_mesh260.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh260.mesh"
                castsShadows: false
                materials: [
                    generic028c_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            position: Qt.vector3d(-6.2, 1.96, -8.64)
            shape: MeshShape { source: "meshes/generic028c_mesh262.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh262.mesh"
                castsShadows: false
                materials: [
                    generic028c_material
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
                    model42__0_fifties_lgt2_material,
                    model42_generic028c_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/generic028c_mesh266.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/generic028c_mesh266.mesh"
                castsShadows: false
                materials: [
                    model43_generic028c_material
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
            shape: MeshShape { source: "meshes/_50_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_50_mesh.mesh"
                castsShadows: false
                materials: [
                    c2a4x_brd2a_material,
                    c2a4x_glu_material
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
                    c2a4x_glu_material,
                    lab3_brd5_material
                ]
            }
        }
    }

    // Animations:
}
