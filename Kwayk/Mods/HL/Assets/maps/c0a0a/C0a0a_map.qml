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

    // Resources
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images__tension4_png_texture
        objectName: "images/_tension4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension4.png"
    }
    Texture {
        id: images_out_tnt2_png_texture
        objectName: "images/out_tnt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_tnt2.png"
    }
    Texture {
        id: images_rocketmain_png_texture
        objectName: "images/rocketmain.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketmain.png"
    }
    Texture {
        id: images_drkmtlt_bord12_png_texture
        objectName: "images/drkmtlt_bord12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord12.png"
    }
    Texture {
        id: images_rocketstage1_png_texture
        objectName: "images/rocketstage1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketstage1.png"
    }
    Texture {
        id: images_crete4b1_png_texture
        objectName: "images/crete4b1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4b1.png"
    }
    Texture {
        id: images_lab1_brd3c_png_texture
        objectName: "images/lab1_brd3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3c.png"
    }
    Texture {
        id: images_flatbed_top_png_texture
        objectName: "images/flatbed_top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_top.png"
    }
    Texture {
        id: images_silo2_wetdr_png_texture
        objectName: "images/silo2_wetdr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wetdr.png"
    }
    Texture {
        id: images_generic104b_png_texture
        objectName: "images/generic104b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic104b.png"
    }
    Texture {
        id: images_out_roof2_png_texture
        objectName: "images/out_roof2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_roof2.png"
    }
    Texture {
        id: images__0out_w3_png_texture
        objectName: "images/-0out_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_w3.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images__0_light2a_png_texture
        objectName: "images/+0~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light2a.png"
    }
    Texture {
        id: images_out_wall9_png_texture
        objectName: "images/out_wall9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall9.png"
    }
    Texture {
        id: images_out_wall8_png_texture
        objectName: "images/out_wall8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall8.png"
    }
    Texture {
        id: images__grate2_png_texture
        objectName: "images/_grate2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_grate2.png"
    }
    Texture {
        id: images_frostgrate_png_texture
        objectName: "images/frostgrate.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/frostgrate.png"
    }
    Texture {
        id: images_rocketendet_png_texture
        objectName: "images/rocketendet.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rocketendet.png"
    }
    Texture {
        id: images_subway_seat_png_texture
        objectName: "images/subway_seat.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat.png"
    }
    Texture {
        id: images_crate22_png_texture
        objectName: "images/crate22.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate22.png"
    }
    Texture {
        id: images_crate25_png_texture
        objectName: "images/crate25.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate25.png"
    }
    Texture {
        id: images_exit1_png_texture
        objectName: "images/exit1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/exit1.png"
    }
    Texture {
        id: images_subway_lights_png_texture
        objectName: "images/subway_lights.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_lights.png"
    }
    Texture {
        id: images_subway_ceiling_png_texture
        objectName: "images/subway_ceiling.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_ceiling.png"
    }
    Texture {
        id: images_subwayfloor2_png_texture
        objectName: "images/subwayfloor2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subwayfloor2.png"
    }
    Texture {
        id: images_subway_floor1_png_texture
        objectName: "images/subway_floor1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_floor1.png"
    }
    Texture {
        id: images_subway_door_png_texture
        objectName: "images/subway_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_door.png"
    }
    Texture {
        id: images_subway_inpanel_png_texture
        objectName: "images/subway_inpanel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inpanel.png"
    }
    Texture {
        id: images_c1a4b_w3_png_texture
        objectName: "images/c1a4b_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3.png"
    }
    Texture {
        id: images_generic025_png_texture
        objectName: "images/generic025.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic025.png"
    }
    Texture {
        id: images_subway_seat2_png_texture
        objectName: "images/subway_seat2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat2.png"
    }
    Texture {
        id: images_subway_inend_png_texture
        objectName: "images/subway_inend.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inend.png"
    }
    Texture {
        id: images__tension5_png_texture
        objectName: "images/_tension5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_tension5.png"
    }
    Texture {
        id: images_drkmtlt_bord13_png_texture
        objectName: "images/drkmtlt_bord13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord13.png"
    }
    Texture {
        id: images_crate10_png_texture
        objectName: "images/crate10.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crate10.png"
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
        id: images_out_w1c_png_texture
        objectName: "images/out_w1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w1c.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_silo2_c1c_png_texture
        objectName: "images/silo2_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1c.png"
    }
    Texture {
        id: images_out_w4_png_texture
        objectName: "images/out_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w4.png"
    }
    Texture {
        id: images_out_wall4b_png_texture
        objectName: "images/out_wall4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall4b.png"
    }
    Texture {
        id: images_chromebar_png_texture
        objectName: "images/chromebar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chromebar.png"
    }
    Texture {
        id: images_out_w4b_png_texture
        objectName: "images/out_w4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_w4b.png"
    }
    Texture {
        id: images_tnnl_flr3b_png_texture
        objectName: "images/tnnl_flr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr3b.png"
    }
    Texture {
        id: images_out_wall7_png_texture
        objectName: "images/out_wall7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall7.png"
    }
    Texture {
        id: images_trrm_pan3_png_texture
        objectName: "images/trrm_pan3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan3.png"
    }
    Texture {
        id: images_c1a4_silo5_png_texture
        objectName: "images/c1a4_silo5.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo5.png"
    }
    Texture {
        id: images__0silo2_cor2_png_texture
        objectName: "images/-0silo2_cor2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_cor2.png"
    }
    Texture {
        id: images_flatbed_engine_png_texture
        objectName: "images/flatbed_engine.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_engine.png"
    }
    Texture {
        id: images_silo2_cor_png_texture
        objectName: "images/silo2_cor.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_cor.png"
    }
    Texture {
        id: images_skkylite_png_texture
        objectName: "images/skkylite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/skkylite.png"
    }
    Texture {
        id: images_flatbed_bumper_png_texture
        objectName: "images/flatbed_bumper.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_bumper.png"
    }
    Texture {
        id: images_trrm_pan6_png_texture
        objectName: "images/trrm_pan6.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan6.png"
    }
    Texture {
        id: images_trrm_pan1_png_texture
        objectName: "images/trrm_pan1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/trrm_pan1.png"
    }
    Texture {
        id: images__a_light2a_png_texture
        objectName: "images/+a~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light2a.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    BrushMaterial {
        id: model1__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model2__tension4_material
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
        id: model19__tension5_material
        objectName: "_tension5"
        frameMaps: [{ colorMap: images__tension5_png_texture }]
    }
    BrushMaterial {
        id: model20__tension5_material
        objectName: "_tension5"
        frameMaps: [{ colorMap: images__tension5_png_texture }]
    }
    BrushMaterial {
        id: model22__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model23__tension4_material
        objectName: "_tension4"
        frameMaps: [{ colorMap: images__tension4_png_texture }]
    }
    BrushMaterial {
        id: model25__0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: model25_flatbed_top_material
        objectName: "flatbed_top"
        frameMaps: [{ colorMap: images_flatbed_top_png_texture }]
    }
    BrushMaterial {
        id: out_wall7_material
        objectName: "out_wall7"
        frameMaps: [{ colorMap: images_out_wall7_png_texture }]
    }
    BrushMaterial {
        id: subway_seat2_material
        objectName: "subway_seat2"
        frameMaps: [{ colorMap: images_subway_seat2_png_texture }]
    }
    BrushMaterial {
        id: subway_seat_material
        objectName: "subway_seat"
        frameMaps: [{ colorMap: images_subway_seat_png_texture }]
    }
    BrushMaterial {
        id: generic025_material
        objectName: "generic025"
        frameMaps: [{ colorMap: images_generic025_png_texture }]
    }
    BrushMaterial {
        id: subway_floor1_material
        objectName: "subway_floor1"
        frameMaps: [{ colorMap: images_subway_floor1_png_texture }]
    }
    BrushMaterial {
        id: subway_inend_material
        objectName: "subway_inend"
        frameMaps: [{ colorMap: images_subway_inend_png_texture }]
    }
    BrushMaterial {
        id: skkylite_material
        objectName: "skkylite"
        frameMaps: [{ colorMap: images_skkylite_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord13_material
        objectName: "drkmtlt_bord13"
        frameMaps: [{ colorMap: images_drkmtlt_bord13_png_texture }]
    }
    BrushMaterial {
        id: out_w4_material
        objectName: "out_w4"
        frameMaps: [{ colorMap: images_out_w4_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3_material
        objectName: "c1a4b_w3"
        frameMaps: [{ colorMap: images_c1a4b_w3_png_texture }]
    }
    BrushMaterial {
        id: crate22_material
        objectName: "crate22"
        frameMaps: [{ colorMap: images_crate22_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: crate25_material
        objectName: "crate25"
        frameMaps: [{ colorMap: images_crate25_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_cor2_material
        objectName: "-0silo2_cor2"
        frameMaps: [{ colorMap: images__0silo2_cor2_png_texture }]
    }
    BrushMaterial {
        id: exit1_material
        objectName: "exit1"
        frameMaps: [{ colorMap: images_exit1_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo5_material
        objectName: "c1a4_silo5"
        frameMaps: [{ colorMap: images_c1a4_silo5_png_texture }]
    }
    BrushMaterial {
        id: subway_lights_material
        objectName: "subway_lights"
        frameMaps: [{ colorMap: images_subway_lights_png_texture }]
    }
    BrushMaterial {
        id: subway_ceiling_material
        objectName: "subway_ceiling"
        frameMaps: [{ colorMap: images_subway_ceiling_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr3b_material
        objectName: "tnnl_flr3b"
        frameMaps: [{ colorMap: images_tnnl_flr3b_png_texture }]
    }
    BrushMaterial {
        id: subwayfloor2_material
        objectName: "subwayfloor2"
        frameMaps: [{ colorMap: images_subwayfloor2_png_texture }]
    }
    BrushMaterial {
        id: silo2_cor_material
        objectName: "silo2_cor"
        frameMaps: [{ colorMap: images_silo2_cor_png_texture }]
    }
    BrushMaterial {
        id: subway_door_material
        objectName: "subway_door"
        frameMaps: [{ colorMap: images_subway_door_png_texture }]
    }
    BrushMaterial {
        id: subway_inpanel_material
        objectName: "subway_inpanel"
        frameMaps: [{ colorMap: images_subway_inpanel_png_texture }]
    }
    BrushMaterial {
        id: chromebar_material
        objectName: "chromebar"
        frameMaps: [{ colorMap: images_chromebar_png_texture }]
    }
    BrushMaterial {
        id: rocketmain_material
        objectName: "rocketmain"
        frameMaps: [{ colorMap: images_rocketmain_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord12_material
        objectName: "drkmtlt_bord12"
        frameMaps: [{ colorMap: images_drkmtlt_bord12_png_texture }]
    }
    BrushMaterial {
        id: out_wall4b_material
        objectName: "out_wall4b"
        frameMaps: [{ colorMap: images_out_wall4b_png_texture }]
    }
    BrushMaterial {
        id: rocketstage1_material
        objectName: "rocketstage1"
        frameMaps: [{ colorMap: images_rocketstage1_png_texture }]
    }
    BrushMaterial {
        id: crete4b1_material
        objectName: "crete4b1"
        frameMaps: [{ colorMap: images_crete4b1_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan1_material
        objectName: "trrm_pan1"
        frameMaps: [{ colorMap: images_trrm_pan1_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3c_material
        objectName: "lab1_brd3c"
        frameMaps: [{ colorMap: images_lab1_brd3c_png_texture }]
    }
    BrushMaterial {
        id: flatbed_top_material
        objectName: "flatbed_top"
        frameMaps: [{ colorMap: images_flatbed_top_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: silo2_wetdr_material
        objectName: "silo2_wetdr"
        frameMaps: [{ colorMap: images_silo2_wetdr_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: out_w1c_material
        objectName: "out_w1c"
        frameMaps: [{ colorMap: images_out_w1c_png_texture }]
    }
    BrushMaterial {
        id: out_roof2_material
        objectName: "out_roof2"
        frameMaps: [{ colorMap: images_out_roof2_png_texture }]
    }
    BrushMaterial {
        id: _0out_w3_material
        objectName: "-0out_w3"
        frameMaps: [{ colorMap: images__0out_w3_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan3_material
        objectName: "trrm_pan3"
        frameMaps: [{ colorMap: images_trrm_pan3_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: _0_light2a_material
        objectName: "+0~light2a"
        frameMaps: [{ colorMap: images__0_light2a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light2a_png_texture }]
    }
    BrushMaterial {
        id: flatbed_engine_material
        objectName: "flatbed_engine"
        frameMaps: [{ colorMap: images_flatbed_engine_png_texture }]
    }
    BrushMaterial {
        id: out_wall9_material
        objectName: "out_wall9"
        frameMaps: [{ colorMap: images_out_wall9_png_texture }]
    }
    BrushMaterial {
        id: out_wall8_material
        objectName: "out_wall8"
        frameMaps: [{ colorMap: images_out_wall8_png_texture }]
    }
    BrushMaterial {
        id: trrm_pan6_material
        objectName: "trrm_pan6"
        frameMaps: [{ colorMap: images_trrm_pan6_png_texture }]
    }
    BrushMaterial {
        id: _grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: frostgrate_material
        objectName: "frostgrate"
        frameMaps: [{ colorMap: images_frostgrate_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: rocketendet_material
        objectName: "rocketendet"
        frameMaps: [{ colorMap: images_rocketendet_png_texture }]
    }
    BrushMaterial {
        id: crate10_material
        objectName: "crate10"
        frameMaps: [{ colorMap: images_crate10_png_texture }]
    }
    BrushMaterial {
        id: out_w4b_material
        objectName: "out_w4b"
        frameMaps: [{ colorMap: images_out_w4b_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: generic104b_material
        objectName: "generic104b"
        frameMaps: [{ colorMap: images_generic104b_png_texture }]
    }
    BrushMaterial {
        id: flatbed_bumper_material
        objectName: "flatbed_bumper"
        frameMaps: [{ colorMap: images_flatbed_bumper_png_texture }]
    }
    BrushMaterial {
        id: out_tnt2_material
        objectName: "out_tnt2"
        frameMaps: [{ colorMap: images_out_tnt2_png_texture }]
    }

    // Nodes:
    Node {
        id: c0a0a_root
        objectName: "c0a0a_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c0a0a_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c0a0a
                castsShadows: false
                objectName: "c0a0a"
                source: "meshes/c0a0a_mesh.mesh"
                materials: [
                    c1a4b_w3_material,
                    silo2_c1c_material,
                    c1a4_silo5_material,
                    tnnl_flr3b_material,
                    silo2_cor_material,
                    _0silo2_cor2_material,
                    out_wall7_material,
                    skkylite_material,
                    out_w4_material,
                    out_w4b_material,
                    flatbed_bumper_material,
                    out_w1c_material,
                    out_wall4b_material,
                    trrm_pan1_material,
                    con1_wall01p_material,
                    chromebar_material,
                    trrm_pan3_material,
                    flatbed_engine_material,
                    trrm_pan6_material,
                    rocketendet_material,
                    frostgrate_material,
                    _grate2_material,
                    out_wall8_material,
                    out_wall9_material,
                    _0_light2a_material,
                    red_material,
                    _0out_w3_material,
                    out_roof2_material,
                    _0_fifties_lgt2_material,
                    silo2_wetdr_material,
                    flatbed_top_material,
                    lab1_brd3c_material,
                    crete4b1_material,
                    rocketstage1_material,
                    drkmtlt_bord12_material,
                    rocketmain_material,
                    out_tnt2_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__tension4_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh83.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh83.mesh"
                castsShadows: false
                materials: [
                    model2__tension4_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            position: Qt.vector3d(-1.8, 3.73, -2.48)
            shape: MeshShape { source: "meshes/_3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_3_mesh.mesh"
                castsShadows: false
                materials: [
                    rocketstage1_material,
                    drkmtlt_bord12_material,
                    generic104b_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            position: Qt.vector3d(0.39, 1.28, 3.44)
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    trrm_pan1_material,
                    chromebar_material,
                    trrm_pan3_material,
                    trrm_pan6_material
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
                    c2a4_conv1_material,
                    c2a4_conv2_material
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
                    c2a4_conv1_material,
                    c2a4_conv2_material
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
                    trrm_pan3_material,
                    trrm_pan6_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/chromebar_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/chromebar_mesh.mesh"
                castsShadows: false
                materials: [
                    chromebar_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            shape: MeshShape { source: "meshes/trrm_pan6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/trrm_pan6_mesh.mesh"
                castsShadows: false
                materials: [
                    trrm_pan6_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/trrm_pan6_mesh105.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/trrm_pan6_mesh105.mesh"
                castsShadows: false
                materials: [
                    trrm_pan6_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/trrm_pan6_mesh107.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/trrm_pan6_mesh107.mesh"
                castsShadows: false
                materials: [
                    trrm_pan6_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/trrm_pan6_mesh109.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/trrm_pan6_mesh109.mesh"
                castsShadows: false
                materials: [
                    trrm_pan6_material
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
                    chromebar_material,
                    c2a4_conv1_material,
                    c2a4_conv2_material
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
                    silo2_c1c_material,
                    flatbed_bumper_material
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
                    chromebar_material,
                    c2a4_conv1_material,
                    c2a4_conv2_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            position: Qt.vector3d(-1.8, 1.93, -0.65)
            shape: MeshShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    crate10_material,
                    drkmtlt_bord13_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh123.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh123.mesh"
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
            shape: MeshShape { source: "meshes/_tension4_mesh125.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh125.mesh"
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
            shape: MeshShape { source: "meshes/_tension5_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension5_mesh.mesh"
                castsShadows: false
                materials: [
                    model19__tension5_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/_tension5_mesh131.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension5_mesh131.mesh"
                castsShadows: false
                materials: [
                    model20__tension5_material
                ]
            }
        }
        Body {
            id: _21
            objectName: "_21"
            userData: world
            shape: ConvexHullShape { source: "meshes/c1a4_silo5_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/c1a4_silo5_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4_silo5_material
                ]
            }
        }
        Body {
            id: _22
            objectName: "_22"
            userData: world
            shape: MeshShape { source: "meshes/_tension4_mesh135.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh135.mesh"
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
            shape: MeshShape { source: "meshes/_tension4_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_tension4_mesh137.mesh"
                castsShadows: false
                materials: [
                    model23__tension4_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
            userData: world
            position: Qt.vector3d(26.37, -25.16, 30.54)
            shape: MeshShape { source: "meshes/_24_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_24_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material,
                    subway_inend_material,
                    subway_seat2_material,
                    generic025_material,
                    subway_seat_material,
                    subway_inpanel_material,
                    subway_door_material,
                    subway_floor1_material,
                    subwayfloor2_material,
                    subway_ceiling_material,
                    subway_lights_material,
                    exit1_material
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
                    model25__0_fifties_lgt2_material,
                    model25_flatbed_top_material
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
                    trrm_pan6_material,
                    crete4b1_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            position: Qt.vector3d(5.66, -1.55, -17.73)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.66, 1.55, 17.73)
                shape: ConvexHullShape { source: "meshes/_27_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.66, 1.55, 17.73)
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    crate25_material,
                    crate22_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            position: Qt.vector3d(5.98, -1.55, -18.51)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.98, 1.55, 18.51)
                shape: ConvexHullShape { source: "meshes/_28_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.98, 1.55, 18.51)
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    crate25_material,
                    crate22_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            position: Qt.vector3d(5.12, -1.55, -18.55)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.12, 1.55, 18.55)
                shape: ConvexHullShape { source: "meshes/_29_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.12, 1.55, 18.55)
                source: "meshes/_29_mesh.mesh"
                castsShadows: false
                materials: [
                    crate25_material,
                    crate22_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            position: Qt.vector3d(5.6, -0.9, -18.19)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-5.6, 0.9, 18.19)
                shape: ConvexHullShape { source: "meshes/_30_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-5.6, 0.9, 18.19)
                source: "meshes/_30_mesh.mesh"
                castsShadows: false
                materials: [
                    crate25_material,
                    crate22_material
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
                    c1a4b_w3_material,
                    flatbed_bumper_material,
                    trrm_pan6_material
                ]
            }
        }
    }

    // Animations:
}
