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

    // Resources
    Texture {
        id: images_subway_outside_png_texture
        objectName: "images/subway_outside.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_outside.png"
    }
    Texture {
        id: images_c2a4_conv1_png_texture
        objectName: "images/c2a4_conv1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_conv1.png"
    }
    Texture {
        id: images_silo2_wetdr_png_texture
        objectName: "images/silo2_wetdr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wetdr.png"
    }
    Texture {
        id: images_yellow_png_texture
        objectName: "images/yellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/yellow.png"
    }
    Texture {
        id: images_crete4_flr03_png_texture
        objectName: "images/crete4_flr03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crete4_flr03.png"
    }
    Texture {
        id: images_chromebar_png_texture
        objectName: "images/chromebar.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/chromebar.png"
    }
    Texture {
        id: images_red_png_texture
        objectName: "images/red.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/red.png"
    }
    Texture {
        id: images_subway_inend_png_texture
        objectName: "images/subway_inend.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inend.png"
    }
    Texture {
        id: images_lab1_brd3c_png_texture
        objectName: "images/lab1_brd3c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd3c.png"
    }
    Texture {
        id: images__0_fifts_lght01_png_texture
        objectName: "images/+0~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght01.png"
    }
    Texture {
        id: images_c1a1_flr1_png_texture
        objectName: "images/c1a1_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a1_flr1.png"
    }
    Texture {
        id: images__0_light2a_png_texture
        objectName: "images/+0~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light2a.png"
    }
    Texture {
        id: images_generic87a_png_texture
        objectName: "images/generic87a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic87a.png"
    }
    Texture {
        id: images_subway_inpanel_png_texture
        objectName: "images/subway_inpanel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_inpanel.png"
    }
    Texture {
        id: images_generic87b_png_texture
        objectName: "images/generic87b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic87b.png"
    }
    Texture {
        id: images_generic88a_png_texture
        objectName: "images/generic88a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic88a.png"
    }
    Texture {
        id: images_subway_seat_png_texture
        objectName: "images/subway_seat.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat.png"
    }
    Texture {
        id: images_generic88b_png_texture
        objectName: "images/generic88b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic88b.png"
    }
    Texture {
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_drkmtlt_bord12_png_texture
        objectName: "images/drkmtlt_bord12.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/drkmtlt_bord12.png"
    }
    Texture {
        id: images__rail1b_png_texture
        objectName: "images/_rail1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1b.png"
    }
    Texture {
        id: images_c0a0yellow_png_texture
        objectName: "images/c0a0yellow.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c0a0yellow.png"
    }
    Texture {
        id: images_lab1_c4d2_png_texture
        objectName: "images/lab1_c4d2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_c4d2.png"
    }
    Texture {
        id: images_lab1_door7_png_texture
        objectName: "images/lab1_door7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_door7.png"
    }
    Texture {
        id: images_glass_bright_png_texture
        objectName: "images/glass_bright.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/glass_bright.png"
    }
    Texture {
        id: images_poster14_png_texture
        objectName: "images/poster14.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster14.png"
    }
    Texture {
        id: images__a_fifts_lght4_png_texture
        objectName: "images/+a~fifts_lght4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght4.png"
    }
    Texture {
        id: images_poster15_png_texture
        objectName: "images/poster15.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/poster15.png"
    }
    Texture {
        id: images__rail1c_png_texture
        objectName: "images/_rail1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_rail1c.png"
    }
    Texture {
        id: images_con1_wall01p_png_texture
        objectName: "images/con1_wall01p.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/con1_wall01p.png"
    }
    Texture {
        id: images_skkylite_png_texture
        objectName: "images/skkylite.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/skkylite.png"
    }
    Texture {
        id: images__0_tnnl_lgt1_png_texture
        objectName: "images/+0~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt1.png"
    }
    Texture {
        id: images_bcrate03_png_texture
        objectName: "images/bcrate03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate03.png"
    }
    Texture {
        id: images_nwbarrel_png_texture
        objectName: "images/nwbarrel.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/nwbarrel.png"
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
        id: images_c2a4_conv2_png_texture
        objectName: "images/c2a4_conv2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c2a4_conv2.png"
    }
    Texture {
        id: images__0_tnnl_lgt4_png_texture
        objectName: "images/+0~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~tnnl_lgt4.png"
    }
    Texture {
        id: images_lab1_bluxflr1b_png_texture
        objectName: "images/lab1_bluxflr1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_bluxflr1b.png"
    }
    Texture {
        id: images_subway_floor1_png_texture
        objectName: "images/subway_floor1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_floor1.png"
    }
    Texture {
        id: images_c1a4_silo2_png_texture
        objectName: "images/c1a4_silo2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4_silo2.png"
    }
    Texture {
        id: images_silo2_c1c_png_texture
        objectName: "images/silo2_c1c.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_c1c.png"
    }
    Texture {
        id: images_tnnl_flr3b_png_texture
        objectName: "images/tnnl_flr3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tnnl_flr3b.png"
    }
    Texture {
        id: images_subway_door_png_texture
        objectName: "images/subway_door.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_door.png"
    }
    Texture {
        id: images_out_wall9_png_texture
        objectName: "images/out_wall9.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall9.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_subway_seat2_png_texture
        objectName: "images/subway_seat2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_seat2.png"
    }
    Texture {
        id: images_fiftsfile2_png_texture
        objectName: "images/fiftsfile2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile2.png"
    }
    Texture {
        id: images_out_wall8_png_texture
        objectName: "images/out_wall8.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_wall8.png"
    }
    Texture {
        id: images_subway_ceiling_png_texture
        objectName: "images/subway_ceiling.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_ceiling.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images__0out_w3_png_texture
        objectName: "images/-0out_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0out_w3.png"
    }
    Texture {
        id: images_fifties_ceil01_png_texture
        objectName: "images/fifties_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_ceil01.png"
    }
    Texture {
        id: images_flatbed_bumper_png_texture
        objectName: "images/flatbed_bumper.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/flatbed_bumper.png"
    }
    Texture {
        id: images_exit1_png_texture
        objectName: "images/exit1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/exit1.png"
    }
    Texture {
        id: images_c1a4b_w3_png_texture
        objectName: "images/c1a4b_w3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3.png"
    }
    Texture {
        id: images_subwayfloor2_png_texture
        objectName: "images/subwayfloor2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subwayfloor2.png"
    }
    Texture {
        id: images_subway_lights_png_texture
        objectName: "images/subway_lights.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/subway_lights.png"
    }
    Texture {
        id: images_c1a3wall03_png_texture
        objectName: "images/c1a3wall03.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3wall03.png"
    }
    Texture {
        id: images_lab1_brd4b_png_texture
        objectName: "images/lab1_brd4b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/lab1_brd4b.png"
    }
    Texture {
        id: images_fifties_w13_png_texture
        objectName: "images/fifties_w13.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fifties_w13.png"
    }
    Texture {
        id: images_elev1_dr_png_texture
        objectName: "images/elev1_dr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/elev1_dr.png"
    }
    Texture {
        id: images_fiftsfile1_png_texture
        objectName: "images/fiftsfile1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/fiftsfile1.png"
    }
    Texture {
        id: images_generic025_png_texture
        objectName: "images/generic025.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic025.png"
    }
    Texture {
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_light2a_png_texture
        objectName: "images/+a~light2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light2a.png"
    }
    Texture {
        id: images__a_fifts_lght01_png_texture
        objectName: "images/+a~fifts_lght01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifts_lght01.png"
    }
    Texture {
        id: images__a_tnnl_lgt4_png_texture
        objectName: "images/+a~tnnl_lgt4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt4.png"
    }
    Texture {
        id: images__a_tnnl_lgt1_png_texture
        objectName: "images/+a~tnnl_lgt1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~tnnl_lgt1.png"
    }
    Texture {
        id: images__0_fifts_lght4_png_texture
        objectName: "images/+0~fifts_lght4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifts_lght4.png"
    }
    BrushMaterial {
        id: model1__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model2_glass_bright_material
        objectName: "glass_bright"
        frameMaps: [{ colorMap: images_glass_bright_png_texture }]
    }
    BrushMaterial {
        id: model3__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model4__rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: model5__rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: model8_c0a0yellow_material
        objectName: "c0a0yellow"
        frameMaps: [{ colorMap: images_c0a0yellow_png_texture }]
    }
    BrushMaterial {
        id: model10_subway_outside_material
        objectName: "subway_outside"
        frameMaps: [{ colorMap: images_subway_outside_png_texture }]
    }
    BrushMaterial {
        id: model10_subway_lights_material
        objectName: "subway_lights"
        frameMaps: [{ colorMap: images_subway_lights_png_texture }]
    }
    BrushMaterial {
        id: model11_subway_outside_material
        objectName: "subway_outside"
        frameMaps: [{ colorMap: images_subway_outside_png_texture }]
    }
    BrushMaterial {
        id: model11_subway_lights_material
        objectName: "subway_lights"
        frameMaps: [{ colorMap: images_subway_lights_png_texture }]
    }
    BrushMaterial {
        id: _rail1b_material
        objectName: "_rail1b"
        frameMaps: [{ colorMap: images__rail1b_png_texture }]
    }
    BrushMaterial {
        id: con1_wall01p_material
        objectName: "con1_wall01p"
        frameMaps: [{ colorMap: images_con1_wall01p_png_texture }]
    }
    BrushMaterial {
        id: subway_ceiling_material
        objectName: "subway_ceiling"
        frameMaps: [{ colorMap: images_subway_ceiling_png_texture }]
    }
    BrushMaterial {
        id: glass_bright_material
        objectName: "glass_bright"
        frameMaps: [{ colorMap: images_glass_bright_png_texture }]
    }
    BrushMaterial {
        id: _rail1c_material
        objectName: "_rail1c"
        frameMaps: [{ colorMap: images__rail1c_png_texture }]
    }
    BrushMaterial {
        id: exit1_material
        objectName: "exit1"
        frameMaps: [{ colorMap: images_exit1_png_texture }]
    }
    BrushMaterial {
        id: subwayfloor2_material
        objectName: "subwayfloor2"
        frameMaps: [{ colorMap: images_subwayfloor2_png_texture }]
    }
    BrushMaterial {
        id: generic025_material
        objectName: "generic025"
        frameMaps: [{ colorMap: images_generic025_png_texture }]
    }
    BrushMaterial {
        id: subway_seat_material
        objectName: "subway_seat"
        frameMaps: [{ colorMap: images_subway_seat_png_texture }]
    }
    BrushMaterial {
        id: subway_inpanel_material
        objectName: "subway_inpanel"
        frameMaps: [{ colorMap: images_subway_inpanel_png_texture }]
    }
    BrushMaterial {
        id: subway_lights_material
        objectName: "subway_lights"
        frameMaps: [{ colorMap: images_subway_lights_png_texture }]
    }
    BrushMaterial {
        id: subway_outside_material
        objectName: "subway_outside"
        frameMaps: [{ colorMap: images_subway_outside_png_texture }]
    }
    BrushMaterial {
        id: subway_inend_material
        objectName: "subway_inend"
        frameMaps: [{ colorMap: images_subway_inend_png_texture }]
    }
    BrushMaterial {
        id: nwbarrel_material
        objectName: "nwbarrel"
        frameMaps: [{ colorMap: images_nwbarrel_png_texture }]
    }
    BrushMaterial {
        id: subway_seat2_material
        objectName: "subway_seat2"
        frameMaps: [{ colorMap: images_subway_seat2_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv1_material
        objectName: "c2a4_conv1"
        frameMaps: [{ colorMap: images_c2a4_conv1_png_texture }]
    }
    BrushMaterial {
        id: subway_door_material
        objectName: "subway_door"
        frameMaps: [{ colorMap: images_subway_door_png_texture }]
    }
    BrushMaterial {
        id: c2a4_conv2_material
        objectName: "c2a4_conv2"
        frameMaps: [{ colorMap: images_c2a4_conv2_png_texture }]
    }
    BrushMaterial {
        id: subway_floor1_material
        objectName: "subway_floor1"
        frameMaps: [{ colorMap: images_subway_floor1_png_texture }]
    }
    BrushMaterial {
        id: fifties_ceil01_material
        objectName: "fifties_ceil01"
        frameMaps: [{ colorMap: images_fifties_ceil01_png_texture }]
    }
    BrushMaterial {
        id: generic87a_material
        objectName: "generic87a"
        frameMaps: [{ colorMap: images_generic87a_png_texture }]
    }
    BrushMaterial {
        id: generic87b_material
        objectName: "generic87b"
        frameMaps: [{ colorMap: images_generic87b_png_texture }]
    }
    BrushMaterial {
        id: generic88a_material
        objectName: "generic88a"
        frameMaps: [{ colorMap: images_generic88a_png_texture }]
    }
    BrushMaterial {
        id: generic88b_material
        objectName: "generic88b"
        frameMaps: [{ colorMap: images_generic88b_png_texture }]
    }
    BrushMaterial {
        id: _0_fifties_lgt2_material
        objectName: "+0~fifties_lgt2"
        frameMaps: [{ colorMap: images__0_fifties_lgt2_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifties_lgt2_png_texture }]
    }
    BrushMaterial {
        id: lab1_bluxflr1b_material
        objectName: "lab1_bluxflr1b"
        frameMaps: [{ colorMap: images_lab1_bluxflr1b_png_texture }]
    }
    BrushMaterial {
        id: elev1_dr_material
        objectName: "elev1_dr"
        frameMaps: [{ colorMap: images_elev1_dr_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile1_material
        objectName: "fiftsfile1"
        frameMaps: [{ colorMap: images_fiftsfile1_png_texture }]
    }
    BrushMaterial {
        id: fifties_w13_material
        objectName: "fifties_w13"
        frameMaps: [{ colorMap: images_fifties_w13_png_texture }]
    }
    BrushMaterial {
        id: c1a3wall03_material
        objectName: "c1a3wall03"
        frameMaps: [{ colorMap: images_c1a3wall03_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3_material
        objectName: "c1a4b_w3"
        frameMaps: [{ colorMap: images_c1a4b_w3_png_texture }]
    }
    BrushMaterial {
        id: _0_light2a_material
        objectName: "+0~light2a"
        frameMaps: [{ colorMap: images__0_light2a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light2a_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: fiftsfile2_material
        objectName: "fiftsfile2"
        frameMaps: [{ colorMap: images_fiftsfile2_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: out_wall9_material
        objectName: "out_wall9"
        frameMaps: [{ colorMap: images_out_wall9_png_texture }]
    }
    BrushMaterial {
        id: silo2_c1c_material
        objectName: "silo2_c1c"
        frameMaps: [{ colorMap: images_silo2_c1c_png_texture }]
    }
    BrushMaterial {
        id: c1a4_silo2_material
        objectName: "c1a4_silo2"
        frameMaps: [{ colorMap: images_c1a4_silo2_png_texture }]
    }
    BrushMaterial {
        id: tnnl_flr3b_material
        objectName: "tnnl_flr3b"
        frameMaps: [{ colorMap: images_tnnl_flr3b_png_texture }]
    }
    BrushMaterial {
        id: out_wall8_material
        objectName: "out_wall8"
        frameMaps: [{ colorMap: images_out_wall8_png_texture }]
    }
    BrushMaterial {
        id: _0out_w3_material
        objectName: "-0out_w3"
        frameMaps: [{ colorMap: images__0out_w3_png_texture }]
    }
    BrushMaterial {
        id: flatbed_bumper_material
        objectName: "flatbed_bumper"
        frameMaps: [{ colorMap: images_flatbed_bumper_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd4b_material
        objectName: "lab1_brd4b"
        frameMaps: [{ colorMap: images_lab1_brd4b_png_texture }]
    }
    BrushMaterial {
        id: _grate2_material
        objectName: "_grate2"
        frameMaps: [{ colorMap: images__grate2_png_texture }]
    }
    BrushMaterial {
        id: c0a0yellow_material
        objectName: "c0a0yellow"
        frameMaps: [{ colorMap: images_c0a0yellow_png_texture }]
    }
    BrushMaterial {
        id: lab1_c4d2_material
        objectName: "lab1_c4d2"
        frameMaps: [{ colorMap: images_lab1_c4d2_png_texture }]
    }
    BrushMaterial {
        id: lab1_door7_material
        objectName: "lab1_door7"
        frameMaps: [{ colorMap: images_lab1_door7_png_texture }]
    }
    BrushMaterial {
        id: poster14_material
        objectName: "poster14"
        frameMaps: [{ colorMap: images_poster14_png_texture }]
    }
    BrushMaterial {
        id: _a_fifts_lght4_material
        objectName: "+a~fifts_lght4"
        frameMaps: [{ colorMap: images__a_fifts_lght4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_fifts_lght4_png_texture }]
    }
    BrushMaterial {
        id: poster15_material
        objectName: "poster15"
        frameMaps: [{ colorMap: images_poster15_png_texture }]
    }
    BrushMaterial {
        id: drkmtlt_bord12_material
        objectName: "drkmtlt_bord12"
        frameMaps: [{ colorMap: images_drkmtlt_bord12_png_texture }]
    }
    BrushMaterial {
        id: skkylite_material
        objectName: "skkylite"
        frameMaps: [{ colorMap: images_skkylite_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt1_material
        objectName: "+0~tnnl_lgt1"
        frameMaps: [{ colorMap: images__0_tnnl_lgt1_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt1_png_texture }]
    }
    BrushMaterial {
        id: bcrate03_material
        objectName: "bcrate03"
        frameMaps: [{ colorMap: images_bcrate03_png_texture }]
    }
    BrushMaterial {
        id: frostgrate_material
        objectName: "frostgrate"
        frameMaps: [{ colorMap: images_frostgrate_png_texture }]
    }
    BrushMaterial {
        id: _0_tnnl_lgt4_material
        objectName: "+0~tnnl_lgt4"
        frameMaps: [{ colorMap: images__0_tnnl_lgt4_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_tnnl_lgt4_png_texture }]
    }
    BrushMaterial {
        id: c1a1_flr1_material
        objectName: "c1a1_flr1"
        frameMaps: [{ colorMap: images_c1a1_flr1_png_texture }]
    }
    BrushMaterial {
        id: silo2_wetdr_material
        objectName: "silo2_wetdr"
        frameMaps: [{ colorMap: images_silo2_wetdr_png_texture }]
    }
    BrushMaterial {
        id: yellow_material
        objectName: "yellow"
        frameMaps: [{ colorMap: images_yellow_png_texture }]
    }
    BrushMaterial {
        id: crete4_flr03_material
        objectName: "crete4_flr03"
        frameMaps: [{ colorMap: images_crete4_flr03_png_texture }]
    }
    BrushMaterial {
        id: chromebar_material
        objectName: "chromebar"
        frameMaps: [{ colorMap: images_chromebar_png_texture }]
    }
    BrushMaterial {
        id: red_material
        objectName: "red"
        frameMaps: [{ colorMap: images_red_png_texture }]
    }
    BrushMaterial {
        id: lab1_brd3c_material
        objectName: "lab1_brd3c"
        frameMaps: [{ colorMap: images_lab1_brd3c_png_texture }]
    }
    BrushMaterial {
        id: _0_fifts_lght01_material
        objectName: "+0~fifts_lght01"
        frameMaps: [{ colorMap: images__0_fifts_lght01_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_fifts_lght01_png_texture }]
    }

    // Nodes:
    Node {
        id: c0a0_root
        objectName: "c0a0_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c0a0_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c0a0
                castsShadows: false
                objectName: "c0a0"
                source: "meshes/c0a0_mesh.mesh"
                materials: [
                    con1_wall01p_material,
                    lab1_brd4b_material,
                    flatbed_bumper_material,
                    _0out_w3_material,
                    out_wall8_material,
                    tnnl_flr3b_material,
                    c1a4_silo2_material,
                    silo2_c1c_material,
                    out_wall9_material,
                    black_material,
                    fiftsfile2_material,
                    babtech_ceil01_material,
                    fifties_ceil01_material,
                    c1a4b_w3_material,
                    c1a3wall03_material,
                    fifties_w13_material,
                    fiftsfile1_material,
                    elev1_dr_material,
                    lab1_bluxflr1b_material,
                    _0_fifties_lgt2_material,
                    generic88b_material,
                    generic88a_material,
                    generic87b_material,
                    generic87a_material,
                    _0_light2a_material,
                    _0_fifts_lght01_material,
                    lab1_brd3c_material,
                    red_material,
                    chromebar_material,
                    crete4_flr03_material,
                    yellow_material,
                    silo2_wetdr_material,
                    c1a1_flr1_material,
                    _0_tnnl_lgt4_material,
                    frostgrate_material,
                    _grate2_material,
                    bcrate03_material,
                    _0_tnnl_lgt1_material,
                    skkylite_material,
                    drkmtlt_bord12_material,
                    poster15_material,
                    _a_fifts_lght4_material,
                    poster14_material,
                    lab1_door7_material,
                    lab1_c4d2_material,
                    c0a0yellow_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__rail1b_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/glass_bright_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/glass_bright_mesh.mesh"
                castsShadows: false
                materials: [
                    model2_glass_bright_material
                ]
            }
        }
        Body {
            id: _3
            objectName: "_3"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh.mesh"
                castsShadows: false
                materials: [
                    model3__rail1c_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/_rail1c_mesh109.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1c_mesh109.mesh"
                castsShadows: false
                materials: [
                    model4__rail1c_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/_rail1b_mesh111.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_rail1b_mesh111.mesh"
                castsShadows: false
                materials: [
                    model5__rail1b_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            position: Qt.vector3d(-16.17, 2.66, -22.34)
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate03_material,
                    nwbarrel_material,
                    c2a4_conv2_material,
                    c2a4_conv1_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: ConvexHullShape { source: "meshes/_7_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_7_mesh.mesh"
                castsShadows: false
                materials: [
                    flatbed_bumper_material,
                    silo2_c1c_material
                ]
            }
        }
        Body {
            id: _8
            objectName: "_8"
            userData: world
            shape: MeshShape { source: "meshes/c0a0yellow_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c0a0yellow_mesh.mesh"
                castsShadows: false
                materials: [
                    model8_c0a0yellow_material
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
                    subway_inend_material,
                    subway_outside_material,
                    subway_inpanel_material,
                    subway_seat_material,
                    subwayfloor2_material,
                    generic025_material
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
                    model10_subway_outside_material,
                    model10_subway_lights_material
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
                    model11_subway_outside_material,
                    model11_subway_lights_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            position: Qt.vector3d(26.37, -25.16, 30.54)
            shape: MeshShape { source: "meshes/_12_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_12_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    subway_inend_material,
                    subway_inpanel_material,
                    subway_seat_material,
                    subwayfloor2_material,
                    generic025_material,
                    subway_lights_material,
                    subway_seat2_material,
                    subway_door_material,
                    subway_floor1_material,
                    subway_ceiling_material,
                    exit1_material
                ]
            }
        }
    }

    // Animations:
}
