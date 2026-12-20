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
    // Resources
    Texture {
        id: images_xcrate10d_png_texture
        objectName: "images/xcrate10d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xcrate10d.png"
    }
    Texture {
        id: images_c3a1_w1_png_texture
        objectName: "images/c3a1_w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w1.png"
    }
    Texture {
        id: images_c3a1_w3a_png_texture
        objectName: "images/c3a1_w3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c3a1_w3a.png"
    }
    Texture {
        id: images_duct_flr01a_png_texture
        objectName: "images/duct_flr01a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/duct_flr01a.png"
    }
    Texture {
        id: images_generic015r_png_texture
        objectName: "images/generic015r.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic015r.png"
    }
    Texture {
        id: images_out_pav3_png_texture
        objectName: "images/out_pav3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/out_pav3.png"
    }
    Texture {
        id: images_silo2_wet4d_png_texture
        objectName: "images/silo2_wet4d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/silo2_wet4d.png"
    }
    Texture {
        id: images_stripes2_png_texture
        objectName: "images/stripes2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/stripes2.png"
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
        id: images__0_fifties_lgt2_png_texture
        objectName: "images/+0~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~fifties_lgt2.png"
    }
    Texture {
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_generic028_png_texture
        objectName: "images/generic028.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/generic028.png"
    }
    Texture {
        id: images__ladder3a_png_texture
        objectName: "images/_ladder3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_ladder3a.png"
    }
    Texture {
        id: images_c1a3ventdr01_png_texture
        objectName: "images/c1a3ventdr01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3ventdr01.png"
    }
    Texture {
        id: images_c1a3ventdr02_png_texture
        objectName: "images/c1a3ventdr02.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3ventdr02.png"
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
        id: images_bcrate26_png_texture
        objectName: "images/bcrate26.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/bcrate26.png"
    }
    Texture {
        id: images__duct_vnt_png_texture
        objectName: "images/_duct_vnt.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_duct_vnt.png"
    }
    Texture {
        id: images_babtech_ceil01_png_texture
        objectName: "images/babtech_ceil01.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/babtech_ceil01.png"
    }
    Texture {
        id: images_c1a4b_w3b_png_texture
        objectName: "images/c1a4b_w3b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a4b_w3b.png"
    }
    Texture {
        id: images__0recharge_png_texture
        objectName: "images/+0recharge.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0recharge.png"
    }
    Texture {
        id: images__gratestep2_png_texture
        objectName: "images/_gratestep2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_gratestep2.png"
    }
    Texture {
        id: images__a_light6a_png_texture
        objectName: "images/+a~light6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light6a.png"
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
        id: images__0silo2_cor2_png_texture
        objectName: "images/-0silo2_cor2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0silo2_cor2.png"
    }
    Texture {
        id: images_rechargeedge1_png_texture
        objectName: "images/rechargeedge1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/rechargeedge1.png"
    }
    Texture {
        id: images_c1a3_sign7_png_texture
        objectName: "images/c1a3_sign7.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c1a3_sign7.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images__0_light3a_png_texture
        objectName: "images/+0~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+0~light3a.png"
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
        id: images__a_fifties_lgt2_png_texture
        objectName: "images/+a~fifties_lgt2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~fifties_lgt2.png"
    }
    Texture {
        id: images__a_light3a_png_texture
        objectName: "images/+a~light3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/+a~light3a.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model4_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model4__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model6_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model6__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model15__duct_vnt_material
        objectName: "_duct_vnt"
        frameMaps: [{ colorMap: images__duct_vnt_png_texture }]
    }
    BrushMaterial {
        id: model16__duct_vnt_material
        objectName: "_duct_vnt"
        frameMaps: [{ colorMap: images__duct_vnt_png_texture }]
    }
    BrushMaterial {
        id: model23_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model23__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model42_stripes2_material
        objectName: "stripes2"
        frameMaps: [{ colorMap: images_stripes2_png_texture }]
    }
    BrushMaterial {
        id: model42__ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: model43__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model44__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model45__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: model46__gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: rechargeedge1_material
        objectName: "rechargeedge1"
        frameMaps: [{ colorMap: images_rechargeedge1_png_texture }]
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
        id: _0medkit_material
        objectName: "+0medkit"
        frameMaps: [{ colorMap: images__0medkit_png_texture }]
        alternateFrameMaps: [{ colorMap: images__amedkit_png_texture }]
    }
    BrushMaterial {
        id: _gratestep2_material
        objectName: "_gratestep2"
        frameMaps: [{ colorMap: images__gratestep2_png_texture }]
    }
    BrushMaterial {
        id: _0recharge_material
        objectName: "+0recharge"
        frameMaps: [{ colorMap: images__0recharge_png_texture }]
        alternateFrameMaps: [{ colorMap: images__arecharge_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3b_material
        objectName: "c1a4b_w3b"
        frameMaps: [{ colorMap: images_c1a4b_w3b_png_texture }]
    }
    BrushMaterial {
        id: xcrate10b_material
        objectName: "xcrate10b"
        frameMaps: [{ colorMap: images_xcrate10b_png_texture }]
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
        id: silo2_wet4d_material
        objectName: "silo2_wet4d"
        frameMaps: [{ colorMap: images_silo2_wet4d_png_texture }]
    }
    BrushMaterial {
        id: out_pav3_material
        objectName: "out_pav3"
        frameMaps: [{ colorMap: images_out_pav3_png_texture }]
    }
    BrushMaterial {
        id: generic015r_material
        objectName: "generic015r"
        frameMaps: [{ colorMap: images_generic015r_png_texture }]
    }
    BrushMaterial {
        id: duct_flr01a_material
        objectName: "duct_flr01a"
        frameMaps: [{ colorMap: images_duct_flr01a_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w3a_material
        objectName: "c3a1_w3a"
        frameMaps: [{ colorMap: images_c3a1_w3a_png_texture }]
    }
    BrushMaterial {
        id: c3a1_w1_material
        objectName: "c3a1_w1"
        frameMaps: [{ colorMap: images_c3a1_w1_png_texture }]
    }
    BrushMaterial {
        id: xcrate10c_material
        objectName: "xcrate10c"
        frameMaps: [{ colorMap: images_xcrate10c_png_texture }]
    }
    BrushMaterial {
        id: c1a4b_w3_material
        objectName: "c1a4b_w3"
        frameMaps: [{ colorMap: images_c1a4b_w3_png_texture }]
    }
    BrushMaterial {
        id: c1a3_sign7_material
        objectName: "c1a3_sign7"
        frameMaps: [{ colorMap: images_c1a3_sign7_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: babtech_ceil01_material
        objectName: "babtech_ceil01"
        frameMaps: [{ colorMap: images_babtech_ceil01_png_texture }]
    }
    BrushMaterial {
        id: _0silo2_cor2_material
        objectName: "-0silo2_cor2"
        frameMaps: [{ colorMap: images__0silo2_cor2_png_texture }]
    }
    BrushMaterial {
        id: _a_light6a_material
        objectName: "+a~light6a"
        frameMaps: [{ colorMap: images__a_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__0_light6a_png_texture }]
    }
    BrushMaterial {
        id: _0_light6a_material
        objectName: "+0~light6a"
        frameMaps: [{ colorMap: images__0_light6a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light6a_png_texture }]
    }
    BrushMaterial {
        id: _0_light3a_material
        objectName: "+0~light3a"
        frameMaps: [{ colorMap: images__0_light3a_png_texture }]
        alternateFrameMaps: [{ colorMap: images__a_light3a_png_texture }]
    }
    BrushMaterial {
        id: c1a3ventdr01_material
        objectName: "c1a3ventdr01"
        frameMaps: [{ colorMap: images_c1a3ventdr01_png_texture }]
    }
    BrushMaterial {
        id: _duct_vnt_material
        objectName: "_duct_vnt"
        frameMaps: [{ colorMap: images__duct_vnt_png_texture }]
    }
    BrushMaterial {
        id: bcrate26_material
        objectName: "bcrate26"
        frameMaps: [{ colorMap: images_bcrate26_png_texture }]
    }
    BrushMaterial {
        id: c1a3ventdr02_material
        objectName: "c1a3ventdr02"
        frameMaps: [{ colorMap: images_c1a3ventdr02_png_texture }]
    }
    BrushMaterial {
        id: _ladder3a_material
        objectName: "_ladder3a"
        frameMaps: [{ colorMap: images__ladder3a_png_texture }]
    }
    BrushMaterial {
        id: generic028_material
        objectName: "generic028"
        frameMaps: [{ colorMap: images_generic028_png_texture }]
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: xcrate10d_material
        objectName: "xcrate10d"
        frameMaps: [{ colorMap: images_xcrate10d_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c1a3c_root
        objectName: "c1a3c_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c1a3c_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c1a3c
                castsShadows: false
                objectName: "c1a3c"
                source: "meshes/c1a3c_mesh.mesh"
                materials: [
                    _0_fifties_lgt2_material,
                    _0_light3a_material,
                    _0_light6a_material,
                    _a_light6a_material,
                    _0silo2_cor2_material,
                    babtech_ceil01_material,
                    black_material,
                    c1a3_sign7_material,
                    c1a4b_w3_material,
                    c1a4b_w3b_material,
                    c3a1_w1_material,
                    c3a1_w3a_material,
                    duct_flr01a_material,
                    generic015r_material,
                    out_pav3_material,
                    silo2_wet4d_material,
                    stripes2_material,
                    xcrate10a_material,
                    xcrate10b_material,
                    xcrate10c_material,
                    xcrate10d_material,
                    sky_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            position: Qt.vector3d(9.76, -4.56, 13.92)
            shape: MeshShape { source: "meshes/_1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_1_mesh.mesh"
                castsShadows: false
                materials: [
                    babtech_ceil01_material,
                    generic028_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: ConvexHullShape { source: "meshes/_2_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_2_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    model4_stripes2_material,
                    model4__ladder3a_material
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
            shape: MeshShape { source: "meshes/_6_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_6_mesh.mesh"
                castsShadows: false
                materials: [
                    model6_stripes2_material,
                    model6__ladder3a_material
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
                    aaatrigger_material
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
                    c1a3ventdr01_material,
                    c1a3ventdr02_material
                ]
            }
        }
        Body {
            id: _9
            objectName: "_9"
            userData: world
            position: Qt.vector3d(13.44, 1.6, 14.64)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-13.44, -1.6, -14.64)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-13.44, -1.6, -14.64)
                source: "meshes/bcrate26_mesh.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            position: Qt.vector3d(15.26, 1.6, 15.6)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-15.26, -1.6, -15.6)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh79.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-15.26, -1.6, -15.6)
                source: "meshes/bcrate26_mesh79.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            position: Qt.vector3d(15.26, 1.6, 14.92)
            shape: RotatedTranslatedShape {
                position: Qt.vector3d(-15.26, -1.6, -14.92)
                shape: ConvexHullShape { source: "meshes/bcrate26_mesh81.mesh" }
            }
            objectLayer: Layers.Pushable
            motionType: Body.Dynamic
            overrideMassProperties: Body.CalculateInertia
            activation: Body.Activate
            friction: 0.5
            restitution: 0
            Model {
                position: Qt.vector3d(-15.26, -1.6, -14.92)
                source: "meshes/bcrate26_mesh81.mesh"
                castsShadows: false
                materials: [
                    bcrate26_material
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
            shape: MeshShape { source: "meshes/_duct_vnt_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_duct_vnt_mesh.mesh"
                castsShadows: false
                materials: [
                    _duct_vnt_material
                ]
            }
        }
        Body {
            id: _14
            objectName: "_14"
            userData: world
            shape: MeshShape { source: "meshes/_duct_vnt_mesh89.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_duct_vnt_mesh89.mesh"
                castsShadows: false
                materials: [
                    _duct_vnt_material
                ]
            }
        }
        Body {
            id: _15
            objectName: "_15"
            userData: world
            shape: MeshShape { source: "meshes/_duct_vnt_mesh91.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_duct_vnt_mesh91.mesh"
                castsShadows: false
                materials: [
                    model15__duct_vnt_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_duct_vnt_mesh93.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_duct_vnt_mesh93.mesh"
                castsShadows: false
                materials: [
                    model16__duct_vnt_material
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
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _19
            objectName: "_19"
            userData: world
            shape: MeshShape { source: "meshes/c1a4b_w3b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4b_w3b_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3b_material
                ]
            }
        }
        Body {
            id: _20
            objectName: "_20"
            userData: world
            shape: MeshShape { source: "meshes/c1a4b_w3b_mesh101.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4b_w3b_mesh101.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3b_material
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
            shape: MeshShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    _0medkit_material,
                    black_material,
                    medkitedge1_material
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
                    model23_stripes2_material,
                    model23__ladder3a_material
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
                    aaatrigger_material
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
                    babtech_ceil01_material,
                    generic028_material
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
                    black_material,
                    c1a4b_w3_material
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
                    black_material,
                    c1a4b_w3_material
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
                    black_material,
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _30
            objectName: "_30"
            userData: world
            shape: MeshShape { source: "meshes/c1a4b_w3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4b_w3_mesh.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
                ]
            }
        }
        Body {
            id: _31
            objectName: "_31"
            userData: world
            shape: MeshShape { source: "meshes/c1a4b_w3_mesh127.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/c1a4b_w3_mesh127.mesh"
                castsShadows: false
                materials: [
                    c1a4b_w3_material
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
                    babtech_ceil01_material,
                    stripes2_material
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
                    babtech_ceil01_material,
                    stripes2_material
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
                    black_material,
                    c1a4b_w3_material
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
                    babtech_ceil01_material,
                    stripes2_material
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
                    babtech_ceil01_material,
                    stripes2_material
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
            shape: MeshShape { source: "meshes/_38_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_38_mesh.mesh"
                castsShadows: false
                materials: [
                    black_material,
                    c1a4b_w3_material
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
                    c1a4b_w3_material,
                    c1a4b_w3b_material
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
                    c1a4b_w3_material,
                    c1a4b_w3b_material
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
                    c1a4b_w3_material,
                    c1a4b_w3b_material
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
                    model42_stripes2_material,
                    model42__ladder3a_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh.mesh"
                castsShadows: false
                materials: [
                    model43__gratestep2_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh155.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh155.mesh"
                castsShadows: false
                materials: [
                    model44__gratestep2_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh157.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh157.mesh"
                castsShadows: false
                materials: [
                    model45__gratestep2_material
                ]
            }
        }
        Body {
            id: _46
            objectName: "_46"
            userData: world
            shape: MeshShape { source: "meshes/_gratestep2_mesh159.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_gratestep2_mesh159.mesh"
                castsShadows: false
                materials: [
                    model46__gratestep2_material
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
                    _0recharge_material,
                    black_material,
                    rechargeedge1_material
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
    }

    // Animations:
}
