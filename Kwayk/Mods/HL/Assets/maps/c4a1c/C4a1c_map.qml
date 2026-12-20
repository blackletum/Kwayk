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
    // Resources
    Texture {
        id: images_xeno_bn2_png_texture
        objectName: "images/xeno_bn2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_bn2.png"
    }
    Texture {
        id: images_tech_sup4_png_texture
        objectName: "images/tech_sup4.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_sup4.png"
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
        id: images_xeno_20_png_texture
        objectName: "images/xeno_20.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_20.png"
    }
    Texture {
        id: images_xeno_20a_png_texture
        objectName: "images/xeno_20a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_20a.png"
    }
    Texture {
        id: images_xeno_6abrd1_png_texture
        objectName: "images/xeno_6abrd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6abrd1.png"
    }
    Texture {
        id: images_xeno_7wa_png_texture
        objectName: "images/xeno_7wa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_7wa.png"
    }
    Texture {
        id: images_xeno_8brd1_png_texture
        objectName: "images/xeno_8brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_8brd1.png"
    }
    Texture {
        id: images_xeno_8w1_png_texture
        objectName: "images/xeno_8w1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_8w1.png"
    }
    Texture {
        id: images__0tech_flr1_png_texture
        objectName: "images/-0tech_flr1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0tech_flr1.png"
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
        id: images_scrollxen1_png_texture
        objectName: "images/scrollxen1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scrollxen1.png"
    }
    Texture {
        id: images_scrollxen2b_png_texture
        objectName: "images/scrollxen2b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/scrollxen2b.png"
    }
    Texture {
        id: images_xeno_door1d_png_texture
        objectName: "images/xeno_door1d.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_door1d.png"
    }
    Texture {
        id: images_xeno_16a_png_texture
        objectName: "images/xeno_16a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_16a.png"
    }
    Texture {
        id: images_xeno_6brd1_png_texture
        objectName: "images/xeno_6brd1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6brd1.png"
    }
    Texture {
        id: images_xeno_bn3_png_texture
        objectName: "images/xeno_bn3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_bn3.png"
    }
    Texture {
        id: images_water3_png_texture
        objectName: "images/water3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water3.png"
    }
    Texture {
        id: images_pod1_png_texture
        objectName: "images/pod1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/pod1.png"
    }
    Texture {
        id: images_tech_pan2_png_texture
        objectName: "images/tech_pan2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_pan2.png"
    }
    Texture {
        id: images_tech_sup1_png_texture
        objectName: "images/tech_sup1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_sup1.png"
    }
    Texture {
        id: images__0xeno_4wa_png_texture
        objectName: "images/-0xeno_4wa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/-0xeno_4wa.png"
    }
    Texture {
        id: images_c4a1a_spike1b_png_texture
        objectName: "images/c4a1a_spike1b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/c4a1a_spike1b.png"
    }
    Texture {
        id: images_tech_lite1_png_texture
        objectName: "images/tech_lite1.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_lite1.png"
    }
    Texture {
        id: images_tech_7awa_png_texture
        objectName: "images/tech_7awa.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_7awa.png"
    }
    Texture {
        id: images_crys_3a_png_texture
        objectName: "images/crys_3a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crys_3a.png"
    }
    Texture {
        id: images_tech_gen_png_texture
        objectName: "images/tech_gen.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/tech_gen.png"
    }
    Texture {
        id: images_black_png_texture
        objectName: "images/black.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/black.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    BrushMaterial {
        id: model6_scrollxen3_material
        objectName: "scrollxen3"
        frameMaps: [{ colorMap: images_scrollxen3_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model7_scrollxen3_material
        objectName: "scrollxen3"
        frameMaps: [{ colorMap: images_scrollxen3_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model10_scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model13_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model13_xeno_door1d_material
        objectName: "xeno_door1d"
        frameMaps: [{ colorMap: images_xeno_door1d_png_texture }]
    }
    BrushMaterial {
        id: model13_xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    BrushMaterial {
        id: model14_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model14_xeno_door1d_material
        objectName: "xeno_door1d"
        frameMaps: [{ colorMap: images_xeno_door1d_png_texture }]
    }
    BrushMaterial {
        id: model14_xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    BrushMaterial {
        id: model16_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model16_xeno_door1d_material
        objectName: "xeno_door1d"
        frameMaps: [{ colorMap: images_xeno_door1d_png_texture }]
    }
    BrushMaterial {
        id: model16_xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    BrushMaterial {
        id: model17_scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: model17_xeno_door1d_material
        objectName: "xeno_door1d"
        frameMaps: [{ colorMap: images_xeno_door1d_png_texture }]
    }
    BrushMaterial {
        id: model17_xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    WaterMaterial {
        id: model24_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model30_scrollxen3_material
        objectName: "scrollxen3"
        frameMaps: [{ colorMap: images_scrollxen3_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: c4a1a_spike1b_material
        objectName: "c4a1a_spike1b"
        frameMaps: [{ colorMap: images_c4a1a_spike1b_png_texture }]
    }
    BrushMaterial {
        id: xeno_16a_material
        objectName: "xeno_16a"
        frameMaps: [{ colorMap: images_xeno_16a_png_texture }]
    }
    BrushMaterial {
        id: xeno_door1d_material
        objectName: "xeno_door1d"
        frameMaps: [{ colorMap: images_xeno_door1d_png_texture }]
    }
    BrushMaterial {
        id: scrollxen2b_material
        objectName: "scrollxen2b"
        frameMaps: [{ colorMap: images_scrollxen2b_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: scrollxen1_material
        objectName: "scrollxen1"
        frameMaps: [{ colorMap: images_scrollxen1_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: black_material
        objectName: "black"
        frameMaps: [{ colorMap: images_black_png_texture }]
    }
    BrushMaterial {
        id: xeno_6brd1_material
        objectName: "xeno_6brd1"
        frameMaps: [{ colorMap: images_xeno_6brd1_png_texture }]
    }
    BrushMaterial {
        id: xeno_bn3_material
        objectName: "xeno_bn3"
        frameMaps: [{ colorMap: images_xeno_bn3_png_texture }]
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
        id: _0tech_flr1_material
        objectName: "-0tech_flr1"
        frameMaps: [{ colorMap: images__0tech_flr1_png_texture }]
    }
    BrushMaterial {
        id: tech_7awa_material
        objectName: "tech_7awa"
        frameMaps: [{ colorMap: images_tech_7awa_png_texture }]
    }
    BrushMaterial {
        id: tech_sup4_material
        objectName: "tech_sup4"
        frameMaps: [{ colorMap: images_tech_sup4_png_texture }]
    }
    BrushMaterial {
        id: tech_sup1_material
        objectName: "tech_sup1"
        frameMaps: [{ colorMap: images_tech_sup1_png_texture }]
    }
    BrushMaterial {
        id: tech_w4_material
        objectName: "tech_w4"
        frameMaps: [{ colorMap: images_tech_w4_png_texture }]
    }
    BrushMaterial {
        id: xeno_10w1_material
        objectName: "xeno_10w1"
        frameMaps: [{ colorMap: images_xeno_10w1_png_texture }]
    }
    BrushMaterial {
        id: tech_pan2_material
        objectName: "tech_pan2"
        frameMaps: [{ colorMap: images_tech_pan2_png_texture }]
    }
    BrushMaterial {
        id: xeno_16b_material
        objectName: "xeno_16b"
        frameMaps: [{ colorMap: images_xeno_16b_png_texture }]
    }
    BrushMaterial {
        id: xeno_20_material
        objectName: "xeno_20"
        frameMaps: [{ colorMap: images_xeno_20_png_texture }]
    }
    BrushMaterial {
        id: tech_lite1_material
        objectName: "tech_lite1"
        frameMaps: [{ colorMap: images_tech_lite1_png_texture }]
    }
    BrushMaterial {
        id: xeno_20a_material
        objectName: "xeno_20a"
        frameMaps: [{ colorMap: images_xeno_20a_png_texture }]
    }
    BrushMaterial {
        id: xeno_6abrd1_material
        objectName: "xeno_6abrd1"
        frameMaps: [{ colorMap: images_xeno_6abrd1_png_texture }]
    }
    BrushMaterial {
        id: tech_gen_material
        objectName: "tech_gen"
        frameMaps: [{ colorMap: images_tech_gen_png_texture }]
    }
    BrushMaterial {
        id: xeno_7wa_material
        objectName: "xeno_7wa"
        frameMaps: [{ colorMap: images_xeno_7wa_png_texture }]
    }
    BrushMaterial {
        id: xeno_8brd1_material
        objectName: "xeno_8brd1"
        frameMaps: [{ colorMap: images_xeno_8brd1_png_texture }]
    }
    BrushMaterial {
        id: xeno_8w1_material
        objectName: "xeno_8w1"
        frameMaps: [{ colorMap: images_xeno_8w1_png_texture }]
    }
    BrushMaterial {
        id: xeno_bn2_material
        objectName: "xeno_bn2"
        frameMaps: [{ colorMap: images_xeno_bn2_png_texture }]
    }
    BrushMaterial {
        id: pod1_material
        objectName: "pod1"
        frameMaps: [{ colorMap: images_pod1_png_texture }]
    }
    BrushMaterial {
        id: xeno_gird2_material
        objectName: "xeno_gird2"
        frameMaps: [{ colorMap: images_xeno_gird2_png_texture }]
    }
    BrushMaterial {
        id: scrollxen3_material
        objectName: "scrollxen3"
        frameMaps: [{ colorMap: images_scrollxen3_png_texture }]
        scroll: true
        textureWidth: 64
    }
    BrushMaterial {
        id: crys_3a_material
        objectName: "crys_3a"
        frameMaps: [{ colorMap: images_crys_3a_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c4a1c_root
        objectName: "c4a1c_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c4a1c_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c4a1c
                castsShadows: false
                objectName: "c4a1c"
                source: "meshes/c4a1c_mesh.mesh"
                materials: [
                    _0tech_flr1_material,
                    _0xeno_4wa_material,
                    black_material,
                    c4a1a_spike1b_material,
                    crys_3a_material,
                    pod1_material,
                    tech_7awa_material,
                    tech_gen_material,
                    tech_lite1_material,
                    tech_pan2_material,
                    tech_sup1_material,
                    tech_sup4_material,
                    tech_w4_material,
                    xeno_10w1_material,
                    xeno_16b_material,
                    xeno_20_material,
                    xeno_20a_material,
                    xeno_6abrd1_material,
                    xeno_7wa_material,
                    xeno_8brd1_material,
                    xeno_8w1_material,
                    xeno_bn2_material,
                    xeno_gird2_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/pod1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/pod1_mesh.mesh"
                castsShadows: false
                materials: [
                    pod1_material
                ]
            }
        }
        Body {
            id: _2
            objectName: "_2"
            userData: world
            shape: MeshShape { source: "meshes/pod1_mesh53.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/pod1_mesh53.mesh"
                castsShadows: false
                materials: [
                    pod1_material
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
                    pod1_material,
                    xeno_6abrd1_material
                ]
            }
        }
        Body {
            id: _4
            objectName: "_4"
            userData: world
            shape: MeshShape { source: "meshes/pod1_mesh57.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/pod1_mesh57.mesh"
                castsShadows: false
                materials: [
                    pod1_material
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
                    _0xeno_4wa_material,
                    xeno_20_material
                ]
            }
        }
        Body {
            id: _6
            objectName: "_6"
            userData: world
            shape: MeshShape { source: "meshes/scrollxen3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen3_mesh.mesh"
                castsShadows: false
                materials: [
                    model6_scrollxen3_material
                ]
            }
        }
        Body {
            id: _7
            objectName: "_7"
            userData: world
            shape: MeshShape { source: "meshes/scrollxen3_mesh65.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen3_mesh65.mesh"
                castsShadows: false
                materials: [
                    model7_scrollxen3_material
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
                    pod1_material,
                    xeno_6abrd1_material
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
                    pod1_material,
                    xeno_6abrd1_material
                ]
            }
        }
        Body {
            id: _10
            objectName: "_10"
            userData: world
            shape: MeshShape { source: "meshes/scrollxen1_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen1_mesh.mesh"
                castsShadows: false
                materials: [
                    model10_scrollxen1_material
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
            shape: MeshShape { source: "meshes/_13_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_13_mesh.mesh"
                castsShadows: false
                materials: [
                    model13_scrollxen2b_material,
                    model13_xeno_door1d_material,
                    model13_xeno_gird2_material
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
                    model14_scrollxen2b_material,
                    model14_xeno_door1d_material,
                    model14_xeno_gird2_material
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
                    xeno_16a_material,
                    xeno_16b_material,
                    xeno_20_material,
                    xeno_6brd1_material,
                    xeno_door1d_material
                ]
            }
        }
        Body {
            id: _16
            objectName: "_16"
            userData: world
            shape: MeshShape { source: "meshes/_16_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_16_mesh.mesh"
                castsShadows: false
                materials: [
                    model16_scrollxen2b_material,
                    model16_xeno_door1d_material,
                    model16_xeno_gird2_material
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
                    model17_scrollxen2b_material,
                    model17_xeno_door1d_material,
                    model17_xeno_gird2_material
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
                    xeno_16b_material,
                    xeno_gird2_material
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
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_20_mesh.mesh"
                castsShadows: false
                materials: [
                    _0xeno_4wa_material,
                    tech_w4_material,
                    xeno_10w1_material,
                    xeno_gird2_material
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
            shape: ConvexHullShape { source: "meshes/_22_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_22_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
                ]
            }
        }
        Body {
            id: _23
            objectName: "_23"
            userData: world
            shape: MeshShape { source: "meshes/xeno_bn3_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_bn3_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_bn3_material
                ]
            }
        }
        Body {
            id: _24
            objectName: "_24"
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
                    model24_water3_material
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
            shape: ConvexHullShape { source: "meshes/_28_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_28_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/scrollxen3_mesh127.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/scrollxen3_mesh127.mesh"
                castsShadows: false
                materials: [
                    model30_scrollxen3_material
                ]
            }
        }
    }

    // Animations:
}
