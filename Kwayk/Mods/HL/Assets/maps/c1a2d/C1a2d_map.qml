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
    // Resources
    Texture {
        id: images_fifties_dsk5d_png_texture
        objectName: "images/fifties_dsk5d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5d.png"
    }
    Texture {
        id: images_lab1_gad2b_png_texture
        objectName: "images/lab1_gad2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_gad2b.png"
    }
    Texture {
        id: images_lab1_b4_png_texture
        objectName: "images/lab1_b4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_b4.png"
    }
    Texture {
        id: images_generic92_png_texture
        objectName: "images/generic92.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic92.png"
    }
    Texture {
        id: images_generic61_png_texture
        objectName: "images/generic61.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic61.png"
    }
    Texture {
        id: images_generic039_png_texture
        objectName: "images/generic039.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic039.png"
    }
    Texture {
        id: images_generic036_png_texture
        objectName: "images/generic036.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic036.png"
    }
    Texture {
        id: images_generic027_png_texture
        objectName: "images/generic027.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic027.png"
    }
    Texture {
        id: images_generic015v3_png_texture
        objectName: "images/generic015v3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015v3.png"
    }
    Texture {
        id: images_generic009_png_texture
        objectName: "images/generic009.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic009.png"
    }
    Texture {
        id: images_paper2_png_texture
        objectName: "images/paper2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/paper2.png"
    }
    Texture {
        id: images_fifties_dsk5b_png_texture
        objectName: "images/fifties_dsk5b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk5b.png"
    }
    Texture {
        id: images_fifties_dsk2_png_texture
        objectName: "images/fifties_dsk2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dsk2.png"
    }
    Texture {
        id: images_fifties_dr3b_png_texture
        objectName: "images/fifties_dr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr3b.png"
    }
    Texture {
        id: images_fifties_dr1_png_texture
        objectName: "images/fifties_dr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_dr1.png"
    }
    Texture {
        id: images_emerglight_png_texture
        objectName: "images/emerglight.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/emerglight.png"
    }
    Texture {
        id: images_duct_wall01_png_texture
        objectName: "images/duct_wall01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_wall01.png"
    }
    Texture {
        id: images_duct_vnt2_png_texture
        objectName: "images/duct_vnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_vnt2.png"
    }
    Texture {
        id: images_drkmtlt_bord12_png_texture
        objectName: "images/drkmtlt_bord12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord12.png"
    }
    Texture {
        id: images__door_png_texture
        objectName: "images/_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_door.png"
    }
    Texture {
        id: images_ca1x_con1b_png_texture
        objectName: "images/ca1x_con1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ca1x_con1b.png"
    }
    Texture {
        id: images_crate13_png_texture
        objectName: "images/crate13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate13.png"
    }
    Texture {
        id: images_crate10_png_texture
        objectName: "images/crate10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate10.png"
    }
    Texture {
        id: images__grate4a_png_texture
        objectName: "images/_grate4a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate4a.png"
    }
    Texture {
        id: images__blue_png_texture
        objectName: "images/_blue.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_blue.png"
    }
    Texture {
        id: images__bars_png_texture
        objectName: "images/_bars.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_bars.png"
    }
    Texture {
        id: images_pfab_vent3_png_texture
        objectName: "images/pfab_vent3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent3.png"
    }
    Texture {
        id: images_generic46_png_texture
        objectName: "images/generic46.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic46.png"
    }
    Texture {
        id: images__0_drkmtls1_png_texture
        objectName: "images/+0~drkmtls1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~drkmtls1.png"
    }
    Texture {
        id: images_bcrate02_png_texture
        objectName: "images/bcrate02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate02.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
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
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
    }
    Texture {
        id: images_signc1a2_5_png_texture
        objectName: "images/signc1a2_5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/signc1a2_5.png"
    }
    Texture {
        id: images_pfab_vent2_png_texture
        objectName: "images/pfab_vent2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pfab_vent2.png"
    }
    Texture {
        id: images__a_fifts_lght4_png_texture
        objectName: "images/+a~fifts_lght4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght4.png"
    }
    Texture {
        id: images_ammo01_png_texture
        objectName: "images/ammo01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo01.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_ammo02_png_texture
        objectName: "images/ammo02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo02.png"
    }
    Texture {
        id: images__0genpipe1_png_texture
        objectName: "images/-0genpipe1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0genpipe1.png"
    }
    Texture {
        id: images_ammo03_png_texture
        objectName: "images/ammo03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo03.png"
    }
    Texture {
        id: images__0fifties_w13b_png_texture
        objectName: "images/-0fifties_w13b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_w13b.png"
    }
    Texture {
        id: images_ammo04_png_texture
        objectName: "images/ammo04.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/ammo04.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_babtech_ceil02_png_texture
        objectName: "images/babtech_ceil02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil02.png"
    }
    Texture {
        id: images__0fifties_f02_png_texture
        objectName: "images/-0fifties_f02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_f02.png"
    }
    Texture {
        id: images__0_light2a_png_texture
        objectName: "images/+0~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light2a.png"
    }
    Texture {
        id: images_babtech_dr4c_png_texture
        objectName: "images/babtech_dr4c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_dr4c.png"
    }
    Texture {
        id: images__0fifties_c_png_texture
        objectName: "images/-0fifties_c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0fifties_c.png"
    }
    Texture {
        id: images_c2a4e_w1b_png_texture
        objectName: "images/c2a4e_w1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4e_w1b.png"
    }
    Texture {
        id: images_crete4_flr03_png_texture
        objectName: "images/crete4_flr03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr03.png"
    }
    Texture {
        id: images_crete4_flr01_png_texture
        objectName: "images/crete4_flr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr01.png"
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
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__0_fifts_lght4_png_texture
        objectName: "images/+0~fifts_lght4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght4.png"
    }
    Texture {
        id: images__a_light2a_png_texture
        objectName: "images/+a~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light2a.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model4_lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: model4_pfab_vent2_material
        objectName: "pfab_vent2"
        frameMaps: [{ colorMap: images_pfab_vent2_png_texture }]
    }
    BrushMaterial {
        id: model4__door_material
        objectName: "_door"
        frameMaps: [{ colorMap: images__door_png_texture }]
    }
    BrushMaterial {
        id: model12_lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: model12__bars_material
        objectName: "_bars"
        frameMaps: [{ colorMap: images__bars_png_texture }]
    }
    BrushMaterial {
        id: model13_lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: model13__bars_material
        objectName: "_bars"
        frameMaps: [{ colorMap: images__bars_png_texture }]
    }
    BrushMaterial {
        id: model14__blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: model15__grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent3_material
        objectName: "pfab_vent3"
        frameMaps: [{ colorMap: images_pfab_vent3_png_texture }]
    }
    BrushMaterial {
        id: _blue_material
        objectName: "_blue"
        frameMaps: [{ colorMap: images__blue_png_texture }]
    }
    BrushMaterial {
        id: generic46_material
        objectName: "generic46"
        frameMaps: [{ colorMap: images_generic46_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght4_material
        objectName: "+a~fifts_lght4"
        frameMaps: [{ colorMap: images__a_fifts_lght4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght4_png_texture }]
    }
    BrushMaterial {
        id: _0_light2a_material
        objectName: "+0~light2a"
        frameMaps: [{ colorMap: images__0_light2a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light2a_png_texture }]
    }
    BrushMaterial {
        id: _bars_material
        objectName: "_bars"
        frameMaps: [{ colorMap: images__bars_png_texture }]
    }
    BrushMaterial {
        id: _0_drkmtls1_material
        objectName: "+0~drkmtls1"
        frameMaps: [{ colorMap: images__0_drkmtls1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_drkmtls1_png_texture }]
    }
    BrushMaterial {
        id: ca1x_con1b_material
        objectName: "ca1x_con1b"
        frameMaps: [{ colorMap: images_ca1x_con1b_png_texture }]
    }
    BrushMaterial {
        id: _grate4a_material
        objectName: "_grate4a"
        frameMaps: [{ colorMap: images__grate4a_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: crate13_material
        objectName: "crate13"
        frameMaps: [{ colorMap: images_crate13_png_texture }]
    }
    BrushMaterial {
        id: crate10_material
        objectName: "crate10"
        frameMaps: [{ colorMap: images_crate10_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5d_material
        objectName: "fifties_dsk5d"
        frameMaps: [{ colorMap: images_fifties_dsk5d_png_texture }]
    }
    BrushMaterial {
        id: ammo03_material
        objectName: "ammo03"
        frameMaps: [{ colorMap: images_ammo03_png_texture }]
    }
    BrushMaterial {
        id: generic61_material
        objectName: "generic61"
        frameMaps: [{ colorMap: images_generic61_png_texture }]
    }
    BrushMaterial {
        id: generic039_material
        objectName: "generic039"
        frameMaps: [{ colorMap: images_generic039_png_texture }]
    }
    BrushMaterial {
        id: ammo04_material
        objectName: "ammo04"
        frameMaps: [{ colorMap: images_ammo04_png_texture }]
    }
    BrushMaterial {
        id: generic036_material
        objectName: "generic036"
        frameMaps: [{ colorMap: images_generic036_png_texture }]
    }
    BrushMaterial {
        id: generic027_material
        objectName: "generic027"
        frameMaps: [{ colorMap: images_generic027_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil02_material
        objectName: "babtech_ceil02"
        frameMaps: [{ colorMap: images_babtech_ceil02_png_texture }]
    }
    BrushMaterial {
        id: generic015v3_material
        objectName: "generic015v3"
        frameMaps: [{ colorMap: images_generic015v3_png_texture }]
    }
    BrushMaterial {
        id: generic009_material
        objectName: "generic009"
        frameMaps: [{ colorMap: images_generic009_png_texture }]
    }
    BrushMaterial {
        id: babtech_dr4c_material
        objectName: "babtech_dr4c"
        frameMaps: [{ colorMap: images_babtech_dr4c_png_texture }]
    }
    BrushMaterial {
        id: generic92_material
        objectName: "generic92"
        frameMaps: [{ colorMap: images_generic92_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk5b_material
        objectName: "fifties_dsk5b"
        frameMaps: [{ colorMap: images_fifties_dsk5b_png_texture }]
    }
    BrushMaterial {
        id: c2a4e_w1b_material
        objectName: "c2a4e_w1b"
        frameMaps: [{ colorMap: images_c2a4e_w1b_png_texture }]
    }
    BrushMaterial {
        id: fifties_dsk2_material
        objectName: "fifties_dsk2"
        frameMaps: [{ colorMap: images_fifties_dsk2_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr3b_material
        objectName: "fifties_dr3b"
        frameMaps: [{ colorMap: images_fifties_dr3b_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr01_material
        objectName: "crete4_flr01"
        frameMaps: [{ colorMap: images_crete4_flr01_png_texture }]
    }
    BrushMaterial {
        id: fifties_dr1_material
        objectName: "fifties_dr1"
        frameMaps: [{ colorMap: images_fifties_dr1_png_texture }]
    }
    BrushMaterial {
        id: emerglight_material
        objectName: "emerglight"
        frameMaps: [{ colorMap: images_emerglight_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr03_material
        objectName: "crete4_flr03"
        frameMaps: [{ colorMap: images_crete4_flr03_png_texture }]
    }
    BrushMaterial {
        id: duct_wall01_material
        objectName: "duct_wall01"
        frameMaps: [{ colorMap: images_duct_wall01_png_texture }]
    }
    BrushMaterial {
        id: duct_vnt2_material
        objectName: "duct_vnt2"
        frameMaps: [{ colorMap: images_duct_vnt2_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_w13b_material
        objectName: "-0fifties_w13b"
        frameMaps: [{ colorMap: images__0fifties_w13b_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_c_material
        objectName: "-0fifties_c"
        frameMaps: [{ colorMap: images__0fifties_c_png_texture }]
    }
    BrushMaterial {
        id: bcrate02_material
        objectName: "bcrate02"
        frameMaps: [{ colorMap: images_bcrate02_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord12_material
        objectName: "drkmtlt_bord12"
        frameMaps: [{ colorMap: images_drkmtlt_bord12_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: _0fifties_f02_material
        objectName: "-0fifties_f02"
        frameMaps: [{ colorMap: images__0fifties_f02_png_texture }]
    }
    BrushMaterial {
        id: xcrate10c_material
        objectName: "xcrate10c"
        frameMaps: [{ colorMap: images_xcrate10c_png_texture }]
    }
    BrushMaterial {
        id: xcrate10b_material
        objectName: "xcrate10b"
        frameMaps: [{ colorMap: images_xcrate10b_png_texture }]
    }
    BrushMaterial {
        id: _door_material
        objectName: "_door"
        frameMaps: [{ colorMap: images__door_png_texture }]
    }
    BrushMaterial {
        id: xcrate10a_material
        objectName: "xcrate10a"
        frameMaps: [{ colorMap: images_xcrate10a_png_texture }]
    }
    BrushMaterial {
        id: stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: _0genpipe1_material
        objectName: "-0genpipe1"
        frameMaps: [{ colorMap: images__0genpipe1_png_texture }]
    }
    BrushMaterial {
        id: signc1a2_5_material
        objectName: "signc1a2_5"
        frameMaps: [{ colorMap: images_signc1a2_5_png_texture }]
    }
    BrushMaterial {
        id: pfab_vent2_material
        objectName: "pfab_vent2"
        frameMaps: [{ colorMap: images_pfab_vent2_png_texture }]
    }
    BrushMaterial {
        id: ammo01_material
        objectName: "ammo01"
        frameMaps: [{ colorMap: images_ammo01_png_texture }]
    }
    BrushMaterial {
        id: paper2_material
        objectName: "paper2"
        frameMaps: [{ colorMap: images_paper2_png_texture }]
    }
    BrushMaterial {
        id: lab1_gad2b_material
        objectName: "lab1_gad2b"
        frameMaps: [{ colorMap: images_lab1_gad2b_png_texture }]
    }
    BrushMaterial {
        id: ammo02_material
        objectName: "ammo02"
        frameMaps: [{ colorMap: images_ammo02_png_texture }]
    }
    BrushMaterial {
        id: lab1_b4_material
        objectName: "lab1_b4"
        frameMaps: [{ colorMap: images_lab1_b4_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a2d_root
        objectName: "c1a2d_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a2d_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a2d
                castsShadows: false
                objectName: "c1a2d"
                source: "meshes/c1a2d_mesh.mesh"
                materials: [
                    _0_drkmtls1_material,
                    _0_fifties_lgt2_material,
                    _0_fifts_lght01_material,
                    _0_light2a_material,
                    _a_fifts_lght4_material,
                    _0fifties_c_material,
                    _0fifties_f02_material,
                    _0fifties_w13b_material,
                    _0genpipe1_material,
                    ammo01_material,
                    ammo02_material,
                    ammo03_material,
                    ammo04_material,
                    babtech_ceil02_material,
                    babtech_dr4c_material,
                    c2a4e_w1b_material,
                    crete4_flr01_material,
                    crete4_flr03_material,
                    drkmtlt_bord12_material,
                    duct_vnt2_material,
                    duct_wall01_material,
                    emerglight_material,
                    fifties_dr1_material,
                    fifties_dr3b_material,
                    fifties_dsk2_material,
                    fifties_dsk5b_material,
                    fifties_dsk5d_material,
                    generic009_material,
                    generic015v3_material,
                    generic027_material,
                    generic036_material,
                    generic039_material,
                    generic61_material,
                    generic92_material,
                    lab1_b4_material,
                    lab1_gad2b_material,
                    paper2_material,
                    pfab_vent2_material,
                    signc1a2_5_material,
                    stripes2_material,
                    xcrate10a_material,
                    xcrate10b_material,
                    xcrate10c_material,
                    black_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh97.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh97.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh99.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh99.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(18.63, -5.19, -4.19)
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    model4_lab1_b4_material,
                    model4_pfab_vent2_material,
                    model4__door_material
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
            position: Qt.vector3d(19.46, -5.36, -4.17)
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    generic46_material,
                    stripes2_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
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
            id: _8
            objectName: "_8"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic039_mesh115.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic039_mesh115.mesh"
                castsShadows: false
                materials: [
                    generic039_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: ConvexHullShape { source: "meshes/generic039_mesh117.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/generic039_mesh117.mesh"
                castsShadows: false
                materials: [
                    generic039_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: ConvexHullShape { source: "meshes/_10_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_10_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
                    pfab_vent2_material,
                    pfab_vent3_material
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
                    model12_lab1_b4_material,
                    model12__bars_material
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
                    model13_lab1_b4_material,
                    model13__bars_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            position: Qt.vector3d(18.63, -5.19, -4.19)
            shape: MeshShape { source: "meshes/_blue_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_blue_mesh.mesh"
                castsShadows: false
                materials: [
                    model14__blue_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_grate4a_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_grate4a_mesh.mesh"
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
            position: Qt.vector3d(12.02, -5.43, -15.34)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-12.02, 5.43, 15.34)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh141.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-12.02, 5.43, 15.34)
                source: "meshes/bcrate02_mesh141.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            position: Qt.vector3d(12.73, -5.43, -14.62)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-12.73, 5.43, 14.62)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh143.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-12.73, 5.43, 14.62)
                source: "meshes/bcrate02_mesh143.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            position: Qt.vector3d(13.93, -5.43, -15.23)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-13.93, 5.43, 15.23)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh145.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-13.93, 5.43, 15.23)
                source: "meshes/bcrate02_mesh145.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            position: Qt.vector3d(13.86, -5.43, -14.25)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-13.86, 5.43, 14.25)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh147.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-13.86, 5.43, 14.25)
                source: "meshes/bcrate02_mesh147.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            position: Qt.vector3d(14.58, -5.43, -13.76)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-14.58, 5.43, 13.76)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh149.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-14.58, 5.43, 13.76)
                source: "meshes/bcrate02_mesh149.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            position: Qt.vector3d(16.01, -5.43, -12.86)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-16.01, 5.43, 12.86)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh151.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-16.01, 5.43, 12.86)
                source: "meshes/bcrate02_mesh151.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/bcrate02_mesh153.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/bcrate02_mesh153.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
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
                    crate10_material,
                    crate13_material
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
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material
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
                    babtech_dr4c_material,
                    ca1x_con1b_material,
                    emerglight_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            position: Qt.vector3d(12.91, -5.43, -15.28)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-12.91, 5.43, 15.28)
                shape: ConvexHullShape { source: "meshes/bcrate02_mesh167.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-12.91, 5.43, 15.28)
                source: "meshes/bcrate02_mesh167.mesh"
                castsShadows: false
                materials: [
                    bcrate02_material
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
                    _0fifties_f02_material,
                    generic036_material,
                    generic039_material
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
                    _0fifties_f02_material,
                    generic036_material,
                    generic039_material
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
                    _0fifties_f02_material,
                    generic036_material,
                    generic039_material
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
                    _0fifties_f02_material,
                    generic036_material,
                    generic039_material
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
                    _0fifties_f02_material,
                    generic036_material,
                    generic039_material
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
                    _0fifties_f02_material,
                    generic036_material,
                    generic039_material
                ]
            }
        }
    }

    // Animations:
}
