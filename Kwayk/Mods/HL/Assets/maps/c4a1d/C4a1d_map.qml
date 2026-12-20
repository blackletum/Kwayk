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
    // Resources
    Texture {
        id: images_xeno_gird1_png_texture
        objectName: "images/xeno_gird1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_gird1.png"
    }
    Texture {
        id: images_tech_lite1_png_texture
        objectName: "images/tech_lite1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_lite1.png"
    }
    Texture {
        id: images_tech_pan3_png_texture
        objectName: "images/tech_pan3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_pan3.png"
    }
    Texture {
        id: images_tech_sup1_png_texture
        objectName: "images/tech_sup1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_sup1.png"
    }
    Texture {
        id: images_tech_w4_png_texture
        objectName: "images/tech_w4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_w4.png"
    }
    Texture {
        id: images_xeno_10w1_png_texture
        objectName: "images/xeno_10w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_10w1.png"
    }
    Texture {
        id: images_xeno_16b_png_texture
        objectName: "images/xeno_16b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_16b.png"
    }
    Texture {
        id: images_xeno_6aw1_png_texture
        objectName: "images/xeno_6aw1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6aw1.png"
    }
    Texture {
        id: images_xeno_8brd1_png_texture
        objectName: "images/xeno_8brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_8brd1.png"
    }
    Texture {
        id: images__0xeno_4wa_png_texture
        objectName: "images/-0xeno_4wa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0xeno_4wa.png"
    }
    Texture {
        id: images_xeno_gird2_png_texture
        objectName: "images/xeno_gird2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_gird2.png"
    }
    Texture {
        id: images_scrollxen3_png_texture
        objectName: "images/scrollxen3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scrollxen3.png"
    }
    Texture {
        id: images_tech_sup_png_texture
        objectName: "images/tech_sup.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_sup.png"
    }
    Texture {
        id: images_xeno_door1d_png_texture
        objectName: "images/xeno_door1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_door1d.png"
    }
    Texture {
        id: images_pod1_png_texture
        objectName: "images/pod1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pod1.png"
    }
    Texture {
        id: images_xeno_6abrd1_png_texture
        objectName: "images/xeno_6abrd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6abrd1.png"
    }
    Texture {
        id: images_tech_supbrd1_png_texture
        objectName: "images/tech_supbrd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_supbrd1.png"
    }
    Texture {
        id: images_biotech_2_png_texture
        objectName: "images/biotech_2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/biotech_2.png"
    }
    Texture {
        id: images_scrollxen2b_png_texture
        objectName: "images/scrollxen2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scrollxen2b.png"
    }
    Texture {
        id: images_tech_7awa_png_texture
        objectName: "images/tech_7awa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_7awa.png"
    }
    Texture {
        id: images_biotech_2f_png_texture
        objectName: "images/biotech_2f.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/biotech_2f.png"
    }
    Texture {
        id: images_crys_3a_png_texture
        objectName: "images/crys_3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crys_3a.png"
    }
    Texture {
        id: images_scrollxen1_png_texture
        objectName: "images/scrollxen1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scrollxen1.png"
    }
    Texture {
        id: images_biotech_1l_png_texture
        objectName: "images/biotech_1l.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/biotech_1l.png"
    }
    Texture {
        id: images_c4a1a_spike1b_png_texture
        objectName: "images/c4a1a_spike1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_spike1b.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_water3_png_texture
        objectName: "images/water3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water3.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model1_scrollxen3_material
        objectName: "scrollxen3"
        frameMaps: [{ colorMap: images_scrollxen3_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model9_scrollxen3_material
        objectName: "scrollxen3"
        frameMaps: [{ colorMap: images_scrollxen3_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model19_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model19_tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: model19_xeno_gird1_material
        objectName: "xeno_gird1"
        frameMaps: [{ colorMap: images_xeno_gird1_png_texture }]
    }
    BrushMaterial {
        id: model20__0xeno_4wa_material
        objectName: "-0xeno_4wa"
        frameMaps: [{ colorMap: images__0xeno_4wa_png_texture }]
    }
    BrushMaterial {
        id: model20_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model20_tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: model20_xeno_gird1_material
        objectName: "xeno_gird1"
        frameMaps: [{ colorMap: images_xeno_gird1_png_texture }]
    }
    BrushMaterial {
        id: model21__0xeno_4wa_material
        objectName: "-0xeno_4wa"
        frameMaps: [{ colorMap: images__0xeno_4wa_png_texture }]
    }
    BrushMaterial {
        id: model21_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model21_tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: model21_xeno_gird1_material
        objectName: "xeno_gird1"
        frameMaps: [{ colorMap: images_xeno_gird1_png_texture }]
    }
    BrushMaterial {
        id: model22_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model22_tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: model23_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model23_tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: model24__0xeno_4wa_material
        objectName: "-0xeno_4wa"
        frameMaps: [{ colorMap: images__0xeno_4wa_png_texture }]
    }
    BrushMaterial {
        id: model24_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model24_tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: model24_xeno_gird1_material
        objectName: "xeno_gird1"
        frameMaps: [{ colorMap: images_xeno_gird1_png_texture }]
    }
    BrushMaterial {
        id: model25_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model25_tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: model26_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model26_xeno_door1d_material
        objectName: "xeno_door1d"
        frameMaps: [{ colorMap: images_xeno_door1d_png_texture }]
    }
    BrushMaterial {
        id: model26_xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    WaterMaterial {
        id: model48_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model50_scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model52_scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: xeno_door1d_material
        objectName: "xeno_door1d"
        frameMaps: [{ colorMap: images_xeno_door1d_png_texture }]
    }
    BrushMaterial {
        id: _0xeno_4wa_material
        objectName: "-0xeno_4wa"
        frameMaps: [{ colorMap: images__0xeno_4wa_png_texture }]
    }
    BrushMaterial {
        id: water3_material
        objectName: "water3"
        frameMaps: [{ colorMap: images_water3_png_texture }]
    }
    BrushMaterial {
        id: scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: tech_lite1_material
        objectName: "tech_lite1"
        frameMaps: [{ colorMap: images_tech_lite1_png_texture }]
    }
    BrushMaterial {
        id: xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    BrushMaterial {
        id: xeno_gird1_material
        objectName: "xeno_gird1"
        frameMaps: [{ colorMap: images_xeno_gird1_png_texture }]
    }
    BrushMaterial {
        id: xeno_8brd1_material
        objectName: "xeno_8brd1"
        frameMaps: [{ colorMap: images_xeno_8brd1_png_texture }]
    }
    BrushMaterial {
        id: xeno_6aw1_material
        objectName: "xeno_6aw1"
        frameMaps: [{ colorMap: images_xeno_6aw1_png_texture }]
    }
    BrushMaterial {
        id: xeno_16b_material
        objectName: "xeno_16b"
        frameMaps: [{ colorMap: images_xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: xeno_10w1_material
        objectName: "xeno_10w1"
        frameMaps: [{ colorMap: images_xeno_10w1_png_texture }]
    }
    BrushMaterial {
        id: tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: tech_sup1_material
        objectName: "tech_sup1"
        frameMaps: [{ colorMap: images_tech_sup1_png_texture }]
    }
    BrushMaterial {
        id: tech_pan3_material
        objectName: "tech_pan3"
        frameMaps: [{ colorMap: images_tech_pan3_png_texture }]
    }
    BrushMaterial {
        id: tech_7awa_material
        objectName: "tech_7awa"
        frameMaps: [{ colorMap: images_tech_7awa_png_texture }]
    }
    BrushMaterial {
        id: scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: crys_3a_material
        objectName: "crys_3a"
        frameMaps: [{ colorMap: images_crys_3a_png_texture }]
    }
    BrushMaterial {
        id: c4a1a_spike1b_material
        objectName: "c4a1a_spike1b"
        frameMaps: [{ colorMap: images_c4a1a_spike1b_png_texture }]
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: biotech_2f_material
        objectName: "biotech_2f"
        frameMaps: [{ colorMap: images_biotech_2f_png_texture }]
    }
    BrushMaterial {
        id: biotech_2_material
        objectName: "biotech_2"
        frameMaps: [{ colorMap: images_biotech_2_png_texture }]
    }
    BrushMaterial {
        id: biotech_1l_material
        objectName: "biotech_1l"
        frameMaps: [{ colorMap: images_biotech_1l_png_texture }]
    }
    BrushMaterial {
        id: xeno_6abrd1_material
        objectName: "xeno_6abrd1"
        frameMaps: [{ colorMap: images_xeno_6abrd1_png_texture }]
    }
    BrushMaterial {
        id: pod1_material
        objectName: "pod1"
        frameMaps: [{ colorMap: images_pod1_png_texture }]
    }
    BrushMaterial {
        id: tech_supbrd1_material
        objectName: "tech_supbrd1"
        frameMaps: [{ colorMap: images_tech_supbrd1_png_texture }]
    }
    BrushMaterial {
        id: tech_sup_material
        objectName: "tech_sup"
        frameMaps: [{ colorMap: images_tech_sup_png_texture }]
    }
    BrushMaterial {
        id: scrollxen3_material
        objectName: "scrollxen3"
        frameMaps: [{ colorMap: images_scrollxen3_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c4a1d_root
        objectName: "c4a1d_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c4a1d_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c4a1d
                castsShadows: false
                objectName: "c4a1d"
                source: "meshes/c4a1d_mesh.mesh"
                materials: [
                    _0xeno_4wa_material,
                    biotech_1l_material,
                    biotech_2_material,
                    biotech_2f_material,
                    black_material,
                    c4a1a_spike1b_material,
                    crys_3a_material,
                    scrollxen2b_material,
                    tech_7awa_material,
                    tech_lite1_material,
                    tech_pan3_material,
                    tech_sup1_material,
                    tech_w4_material,
                    xeno_10w1_material,
                    xeno_16b_material,
                    xeno_6aw1_material,
                    xeno_8brd1_material,
                    xeno_gird1_material,
                    xeno_gird2_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/scrollxen3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen3_mesh.mesh"
                castsShadows: false
                materials: [
                    model1_scrollxen3_material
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
                    tech_sup1_material,
                    xeno_16b_material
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
                    tech_sup1_material,
                    xeno_16b_material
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
                    _0xeno_4wa_material,
                    tech_sup_material,
                    tech_w4_material,
                    xeno_10w1_material,
                    xeno_gird2_material
                ]
            }
        }
        Body {
            id: _5
            objectName: "_5"
            userData: world
            shape: MeshShape { source: "meshes/tech_w4_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_w4_mesh.mesh"
                castsShadows: false
                materials: [
                    tech_w4_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/tech_w4_mesh57.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_w4_mesh57.mesh"
                castsShadows: false
                materials: [
                    tech_w4_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/tech_w4_mesh59.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_w4_mesh59.mesh"
                castsShadows: false
                materials: [
                    tech_w4_material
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
            shape: MeshShape { source: "meshes/scrollxen3_mesh65.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen3_mesh65.mesh"
                castsShadows: false
                materials: [
                    model9_scrollxen3_material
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
                    pod1_material,
                    xeno_6abrd1_material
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
                    pod1_material,
                    xeno_6abrd1_material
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
                    pod1_material,
                    xeno_6abrd1_material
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
                    pod1_material,
                    xeno_6abrd1_material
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
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _17
            objectName: "_17"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh87.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh87.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _18
            objectName: "_18"
            userData: world
            shape: ConvexHullShape { source: "meshes/_18_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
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
            shape: MeshShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_19_mesh.mesh"
                castsShadows: false
                materials: [
                    model19_scrollxen2b_material,
                    model19_tech_w4_material,
                    model19_xeno_gird1_material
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
                    model20__0xeno_4wa_material,
                    model20_scrollxen2b_material,
                    model20_tech_w4_material,
                    model20_xeno_gird1_material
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
                    model21__0xeno_4wa_material,
                    model21_scrollxen2b_material,
                    model21_tech_w4_material,
                    model21_xeno_gird1_material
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
                    model22_scrollxen2b_material,
                    model22_tech_w4_material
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
                    model23_scrollxen2b_material,
                    model23_tech_w4_material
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
                    model24__0xeno_4wa_material,
                    model24_scrollxen2b_material,
                    model24_tech_w4_material,
                    model24_xeno_gird1_material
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
                    model25_scrollxen2b_material,
                    model25_tech_w4_material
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
                    model26_scrollxen2b_material,
                    model26_xeno_door1d_material,
                    model26_xeno_gird2_material
                ]
            }
        }
        Body {
            id: _27
            objectName: "_27"
            userData: world
            shape: ConvexHullShape { source: "meshes/_27_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_27_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _28
            objectName: "_28"
            userData: world
            shape: MeshShape { source: "meshes/tech_w4_mesh111.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_w4_mesh111.mesh"
                castsShadows: false
                materials: [
                    tech_w4_material
                ]
            }
        }
        Body {
            id: _29
            objectName: "_29"
            userData: world
            shape: MeshShape { source: "meshes/tech_w4_mesh113.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_w4_mesh113.mesh"
                castsShadows: false
                materials: [
                    tech_w4_material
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
                    _0xeno_4wa_material,
                    tech_w4_material,
                    xeno_6aw1_material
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
                    pod1_material,
                    xeno_6abrd1_material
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
                    pod1_material,
                    xeno_6abrd1_material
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
                    pod1_material,
                    xeno_6abrd1_material
                ]
            }
        }
        Body {
            id: _34
            objectName: "_34"
            userData: world
            shape: ConvexHullShape { source: "meshes/_34_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_34_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh127.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh127.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _37
            objectName: "_37"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh129.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh129.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _38
            objectName: "_38"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh131.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh131.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _39
            objectName: "_39"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh133.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh133.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _40
            objectName: "_40"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh135.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh135.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _41
            objectName: "_41"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh137.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh137.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _42
            objectName: "_42"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh139.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh139.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _43
            objectName: "_43"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh141.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh141.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _44
            objectName: "_44"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh143.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh143.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
                ]
            }
        }
        Body {
            id: _45
            objectName: "_45"
            userData: world
            shape: MeshShape { source: "meshes/tech_supbrd1_mesh145.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/tech_supbrd1_mesh145.mesh"
                castsShadows: false
                materials: [
                    tech_supbrd1_material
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
                    _0xeno_4wa_material,
                    tech_sup1_material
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
            shape: ConvexHullShape { source: "meshes/water3_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water3_mesh.mesh"
                castsShadows: false
                materials: [
                    model48_water3_material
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
            shape: MeshShape { source: "meshes/scrollxen1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen1_mesh.mesh"
                castsShadows: false
                materials: [
                    model50_scrollxen1_material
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
            shape: MeshShape { source: "meshes/scrollxen1_mesh163.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen1_mesh163.mesh"
                castsShadows: false
                materials: [
                    model52_scrollxen1_material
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
    }

    // Animations:
}
