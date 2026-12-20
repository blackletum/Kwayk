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
        id: images_sky_png_texture
        objectName: "images/sky.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/sky.png"
    }
    Texture {
        id: images_crys_2top_png_texture
        objectName: "images/crys_2top.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/crys_2top.png"
    }
    Texture {
        id: images_water3_png_texture
        objectName: "images/water3.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/water3.png"
    }
    Texture {
        id: images__xeno_6b_png_texture
        objectName: "images/_xeno_6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/_xeno_6b.png"
    }
    Texture {
        id: images_xeno_muc1a_png_texture
        objectName: "images/xeno_muc1a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_muc1a.png"
    }
    Texture {
        id: images_xeno_6flr2_png_texture
        objectName: "images/xeno_6flr2.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6flr2.png"
    }
    Texture {
        id: images_xeno_6flr_png_texture
        objectName: "images/xeno_6flr.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6flr.png"
    }
    Texture {
        id: images_xeno_6b_png_texture
        objectName: "images/xeno_6b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6b.png"
    }
    Texture {
        id: images_xeno_6a_png_texture
        objectName: "images/xeno_6a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_6a.png"
    }
    Texture {
        id: images_xeno_14b_png_texture
        objectName: "images/xeno_14b.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_14b.png"
    }
    Texture {
        id: images_xeno_14a_png_texture
        objectName: "images/xeno_14a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_14a.png"
    }
    Texture {
        id: images_xeno_5w2a_png_texture
        objectName: "images/xeno_5w2a.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_5w2a.png"
    }
    Texture {
        id: images_xeno_14_png_texture
        objectName: "images/xeno_14.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/xeno_14.png"
    }
    Texture {
        id: images_aaatrigger_png_texture
        objectName: "images/aaatrigger.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/aaatrigger.png"
    }
    SkyMaterial {
        id: sky_material
        objectName: "sky"
    }
    BrushMaterial {
        id: model1__xeno_6b_material
        objectName: "_xeno_6b"
        frameMaps: [{ colorMap: images__xeno_6b_png_texture }]
    }
    WaterMaterial {
        id: model6_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    WaterMaterial {
        id: model10_water3_material
        objectName: "water3"
        colorMap: images_water3_png_texture
        waterColor: "#97c3c2"
        cullMode: Material.NoCulling
    }
    BrushMaterial {
        id: model14_aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }
    BrushMaterial {
        id: crys_2top_material
        objectName: "crys_2top"
        frameMaps: [{ colorMap: images_crys_2top_png_texture }]
    }
    BrushMaterial {
        id: xeno_14_material
        objectName: "xeno_14"
        frameMaps: [{ colorMap: images_xeno_14_png_texture }]
    }
    BrushMaterial {
        id: water3_material
        objectName: "water3"
        frameMaps: [{ colorMap: images_water3_png_texture }]
    }
    BrushMaterial {
        id: _xeno_6b_material
        objectName: "_xeno_6b"
        frameMaps: [{ colorMap: images__xeno_6b_png_texture }]
    }
    BrushMaterial {
        id: xeno_14a_material
        objectName: "xeno_14a"
        frameMaps: [{ colorMap: images_xeno_14a_png_texture }]
    }
    BrushMaterial {
        id: xeno_muc1a_material
        objectName: "xeno_muc1a"
        frameMaps: [{ colorMap: images_xeno_muc1a_png_texture }]
    }
    BrushMaterial {
        id: xeno_6flr2_material
        objectName: "xeno_6flr2"
        frameMaps: [{ colorMap: images_xeno_6flr2_png_texture }]
    }
    BrushMaterial {
        id: xeno_14b_material
        objectName: "xeno_14b"
        frameMaps: [{ colorMap: images_xeno_14b_png_texture }]
    }
    BrushMaterial {
        id: xeno_6flr_material
        objectName: "xeno_6flr"
        frameMaps: [{ colorMap: images_xeno_6flr_png_texture }]
    }
    BrushMaterial {
        id: xeno_6b_material
        objectName: "xeno_6b"
        frameMaps: [{ colorMap: images_xeno_6b_png_texture }]
    }
    BrushMaterial {
        id: xeno_5w2a_material
        objectName: "xeno_5w2a"
        frameMaps: [{ colorMap: images_xeno_5w2a_png_texture }]
    }
    BrushMaterial {
        id: xeno_6a_material
        objectName: "xeno_6a"
        frameMaps: [{ colorMap: images_xeno_6a_png_texture }]
    }
    BrushMaterial {
        id: aaatrigger_material
        objectName: "aaatrigger"
        frameMaps: [{ colorMap: images_aaatrigger_png_texture }]
    }

    // Nodes:
    Node {
        id: c4a2b_root
        objectName: "c4a2b_root"
        Body {
            id: _0
            objectName: "_0"
            userData: world
            activation: Body.DontActivate
            shape: MeshShape {
                source: "meshes/c4a2b_mesh.mesh"
                perTriangleUserData: true
            }
            objectLayer: Layers.Lightmap
            motionType: Body.Kinematic
            Model {
                id: c4a2b
                castsShadows: false
                objectName: "c4a2b"
                source: "meshes/c4a2b_mesh.mesh"
                materials: [
                    sky_material,
                    xeno_14_material,
                    xeno_14a_material,
                    xeno_14b_material,
                    xeno_5w2a_material,
                    xeno_6a_material,
                    xeno_6b_material,
                    xeno_6flr_material,
                    xeno_6flr2_material,
                    xeno_muc1a_material
                ]
            }
        }
        Body {
            id: _1
            objectName: "_1"
            userData: world
            shape: MeshShape { source: "meshes/_xeno_6b_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/_xeno_6b_mesh.mesh"
                castsShadows: false
                materials: [
                    model1__xeno_6b_material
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
            shape: ConvexHullShape { source: "meshes/_4_mesh.mesh" }
            objectLayer: Layers.Sensor
            motionType: Body.Static
            isSensor: true
            Model {
                source: "meshes/_4_mesh.mesh"
                castsShadows: false
                materials: [
                    aaatrigger_material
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
            shape: ConvexHullShape { source: "meshes/water3_mesh.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water3_mesh.mesh"
                castsShadows: false
                materials: [
                    model6_water3_material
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
            shape: ConvexHullShape { source: "meshes/water3_mesh49.mesh" }
            objectLayer: Layers.NonSolid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            isSensor: true
            Model {
                source: "meshes/water3_mesh49.mesh"
                castsShadows: false
                materials: [
                    model10_water3_material
                ]
            }
        }
        Body {
            id: _11
            objectName: "_11"
            userData: world
            shape: MeshShape { source: "meshes/crys_2top_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_2top_mesh.mesh"
                castsShadows: false
                materials: [
                    crys_2top_material
                ]
            }
        }
        Body {
            id: _12
            objectName: "_12"
            userData: world
            shape: MeshShape { source: "meshes/crys_2top_mesh55.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/crys_2top_mesh55.mesh"
                castsShadows: false
                materials: [
                    crys_2top_material
                ]
            }
        }
        Body {
            id: _13
            objectName: "_13"
            userData: world
            shape: MeshShape { source: "meshes/xeno_6flr_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
            Model {
                source: "meshes/xeno_6flr_mesh.mesh"
                castsShadows: false
                materials: [
                    xeno_6flr_material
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
                    model14_aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
            shape: MeshShape { source: "meshes/_19_mesh.mesh" }
            objectLayer: Layers.Solid
            motionType: Body.Kinematic
            activation: Body.DontActivate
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    xeno_6flr_material,
                    xeno_6flr2_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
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
                    aaatrigger_material
                ]
            }
        }
    }

    // Animations:
}
