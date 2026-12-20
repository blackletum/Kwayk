import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "'We've Got Hostiles'"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a3a/maps/lightmap.png")
    }

    Assets.C1a3a_map {
        id: map
    }

    Assets.C1a3a_map_hull0 {
        id: hull
    }

    Assets.C1a3a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a3a/meshes/solid_0_hull0_mesh.mesh")
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScientistDead {
        position: Qt.vector3d(19.52, -1.28, -7.04)
        eulerRotation: Qt.vector3d(0, -71, 0)
    }

    ScientistDead {
        position: Qt.vector3d(22.4, -1.28, -7.04)
        eulerRotation: Qt.vector3d(0, 69, 0)
    }

    InfoDecal {
        position: Qt.vector3d(19.38, -1.28, -7.27)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(22.46, -1.28, -7.45)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(19.66, -1.17, -6.72)
        source: "decals/_bigblood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(21.73, -0.41, -6.72)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(20.53, -0.72, -6.72)
        source: "decals/_blood3.png"
    }

    InfoDecal {
        position: Qt.vector3d(22.88, -0.68, -6.72)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(18.95, -0.77, -6.72)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(21.25, -0.94, -6.72)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(22.03, -0.96, -6.72)
        source: "decals/_blood6.png"
    }

    ScientistDead {
        position: Qt.vector3d(18.4, 0.08, -3.2)
        eulerRotation: Qt.vector3d(0, 29, 0)
    }

    InfoDecal {
        position: Qt.vector3d(18.4, 0, -3.11)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.92, 0.63, -2.32)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.92, 0.51, -3.04)
        source: "decals/_blood4.png"
    }

    InfoDecal {
        position: Qt.vector3d(18.05, -0.72, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(18.28, -0.77, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(18.52, -0.69, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(21.66, -0.89, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(21.27, -0.63, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(19.91, -0.45, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(23.32, -0.61, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(23.5, -0.65, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(23.69, -0.74, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(23.89, -0.63, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(22.62, -0.34, -6.72)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.92, 0.64, -1.82)
        source: "decals/_bigshot1.png"
    }

    InfoDecal {
        position: Qt.vector3d(17.92, 0.51, -1.63)
        source: "decals/_bigshot1.png"
    }

    Door {
        body: map.model_2
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(18.7, 0, -8.48)
        maxs: Qt.vector3d(22.9, 0.32, -6.72)
    }

    Door {
        body: map.model_3
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(17.92, 0, -10.72)
        maxs: Qt.vector3d(17.94, 0.32, -6.72)
    }

    Pushable {
        body: map.model_4
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        spawnobject: 9
        mins: Qt.vector3d(24.52, -1.28, -11.96)
        maxs: Qt.vector3d(25.48, 0, -11)
    }

    Breakable {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(25.52, -1.28, -8.4)
        maxs: Qt.vector3d(26.48, 0, -7.44)
    }

    Breakable {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(25.52, -1.28, -11.96)
        maxs: Qt.vector3d(26.48, 0, -11)
    }

    Breakable {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 2
        spawnflags: 256
        mins: Qt.vector3d(13.92, -1.28, -9.88)
        maxs: Qt.vector3d(14.56, -0.16, -9.24)
    }

    Breakable {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(13.92, -1.28, -9.2)
        maxs: Qt.vector3d(14.56, -0.16, -8.56)
    }

    Breakable {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(20.53, -1.28, -7.62)
        maxs: Qt.vector3d(21.17, -0.16, -6.98)
    }

    HumanGrunt {
        netname: "c1a3_squad1"
        position: Qt.vector3d(20.16, 0.16, -5.76)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    HumanGrunt {
        netname: "c1a3_squad1"
        position: Qt.vector3d(23.28, 0.16, -9.68)
        eulerRotation: Qt.vector3d(0, -13, 0)
        spawnflags: 32
    }

    HumanGrunt {
        netname: "c1a3_squad1"
        position: Qt.vector3d(23.68, -1.12, -11.68)
        eulerRotation: Qt.vector3d(0, -168, 0)
    }

    Render {
        targetname: "sl06_off"
        target: "sl06_lightrot"
        position: Qt.vector3d(19.32, 0.16, -5.32)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "sl06_on"
        target: "sl06_lightrot"
        position: Qt.vector3d(19.32, 0.16, -5.68)
        rendermode: 5
        renderamt: 16
        renderfx: 0
        rendercolor: "#000000"
    }

    MultiManager {
        targetname: "sl06_mm"
        position: Qt.vector3d(19.4, 0.08, -5.96)
        targets: [{ name: "sl06_glass", delay: 0 }, { name: "sl06_sound#1", delay: 16 }, { name: "sl06_sound", delay: 0 }, { name: "sl06_light#1", delay: 16 }, { name: "sl06_light", delay: 0 }, { name: "sl06_lightrot#1", delay: 16 }, { name: "sl06_lightrot", delay: 0 }, { name: "sl06_off", delay: 16 }, { name: "sl06_on", delay: 0 }, { name: "sl06_door", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "sl06_sound"
        position: Qt.vector3d(18.72, 1, -4.92)
        message: "ambience/warn3.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 20
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(16.32, -1.28, -11.08)
        maxs: Qt.vector3d(16.96, -0.16, -10.44)
    }

    Pushable {
        body: map.model_12
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_13
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Door {
        body: map.model_14
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(23.66, 0, -9.12)
        maxs: Qt.vector3d(23.68, 0.32, -6.72)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_19
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(19.5, -1.28, 2.24)
        maxs: Qt.vector3d(19.52, -0.96, 8.64)
    }

    Door {
        body: map.model_20
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(17.92, -1.28, 2.24)
        maxs: Qt.vector3d(17.94, -0.96, 8.64)
    }

    Door {
        body: map.model_21
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(15.52, 1.28, 6.22)
        maxs: Qt.vector3d(21.92, 1.6, 6.24)
    }

    Door {
        body: map.model_22
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(15.52, 1.28, 4.64)
        maxs: Qt.vector3d(21.92, 1.6, 4.66)
    }

    HumanGrunt {
        netname: "c1a3_squad2"
        position: Qt.vector3d(29.6, 2.68, 4.44)
        eulerRotation: Qt.vector3d(0, -71, 0)
    }

    HumanGrunt {
        netname: "c1a3_squad2"
        position: Qt.vector3d(32.8, 1.6, 8.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    HumanGrunt {
        netname: "c1a3_squad2"
        position: Qt.vector3d(31.16, 0.16, 7)
        eulerRotation: Qt.vector3d(0, -115, 0)
    }

    Pushable {
        body: map.model_23
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_24
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(34.08, -1.28, 6.32)
        maxs: Qt.vector3d(34.72, -0.16, 6.96)
    }

    Breakable {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(34.08, -1.28, 5.68)
        maxs: Qt.vector3d(34.72, -0.16, 6.32)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(34.88, -1.28, -0.64)
        maxs: Qt.vector3d(35.52, -0.16, 0)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(34.32, -1.28, 4.08)
        maxs: Qt.vector3d(35.28, 0, 5.04)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(33.6, -1.28, 2)
        maxs: Qt.vector3d(34.56, 0, 2.96)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(29.28, 0, 6.24)
        maxs: Qt.vector3d(29.92, 1.12, 6.88)
    }

    Breakable {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(30.72, 0, 0.24)
        maxs: Qt.vector3d(31.36, 1.12, 0.88)
    }

    Breakable {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(30.72, 0, -0.4)
        maxs: Qt.vector3d(31.36, 1.12, 0.24)
    }

    Breakable {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(29.36, 0, 4.72)
        maxs: Qt.vector3d(30, 1.12, 5.36)
    }

    Pushable {
        body: map.model_34
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(34.24, -1.28, -0.88)
        maxs: Qt.vector3d(34.88, -0.16, -0.24)
    }

    Pushable {
        body: map.model_36
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_37
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(32.36, -1.28, 10.88)
        maxs: Qt.vector3d(33, -0.16, 11.52)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(32.32, -1.28, 14.4)
        maxs: Qt.vector3d(32.96, -0.16, 15.04)
    }

    Door {
        body: map.model_40
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(29.12, 2.56, 3.04)
        maxs: Qt.vector3d(35.52, 2.88, 3.06)
    }

    Door {
        body: map.model_41
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(33.92, 2.56, 3.82)
        maxs: Qt.vector3d(33.94, 2.88, 9.12)
    }

    Door {
        body: map.model_42
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(34.72, 1.28, 3.84)
        maxs: Qt.vector3d(34.74, 1.6, 7.7)
    }

    Door {
        body: map.model_43
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(34.72, 1.28, -1.14)
        maxs: Qt.vector3d(34.74, 1.6, 0.82)
    }

    Door {
        body: map.model_44
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(29.92, 1.28, -1.14)
        maxs: Qt.vector3d(34.72, 1.6, -1.12)
    }

    Door {
        body: map.model_45
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(32.14, 1.28, 7.68)
        maxs: Qt.vector3d(34.72, 1.6, 7.7)
    }

    Door {
        body: map.model_46
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(29.12, 1.28, 8.46)
        maxs: Qt.vector3d(31.56, 1.6, 8.48)
    }

    Door {
        body: map.model_47
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(32.62, 1.28, 8.46)
        maxs: Qt.vector3d(35.52, 1.6, 8.48)
    }

    Wall {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_51
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(29.9, 2.56, 3.82)
        maxs: Qt.vector3d(33.92, 2.88, 3.84)
    }

    HumanGrunt {
        netname: "c1a3_squad3"
        position: Qt.vector3d(8.48, 0.4, 9.44)
        eulerRotation: Qt.vector3d(0, -96, 0)
    }

    HumanGrunt {
        netname: "c1a3_squad3"
        position: Qt.vector3d(8.48, 0.4, 11.2)
        eulerRotation: Qt.vector3d(0, -50, 0)
        spawnflags: 32
    }

    HumanGrunt {
        netname: "c1a3_squad3"
        position: Qt.vector3d(7.2, 0.4, 10.64)
        eulerRotation: Qt.vector3d(0, -88, 0)
    }

    Pushable {
        body: map.model_52
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_53
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.92, 0, 13.08)
        maxs: Qt.vector3d(8.56, 1.12, 13.72)
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(8.32, 0, 13.76)
        maxs: Qt.vector3d(8.96, 1.12, 14.4)
    }

    Breakable {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(9.92, 0, 11.36)
        maxs: Qt.vector3d(10.56, 1.12, 12)
    }

    Breakable {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(9.92, 0, 10.68)
        maxs: Qt.vector3d(10.56, 1.12, 11.32)
    }

    Breakable {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(5.96, 0, 8.72)
        maxs: Qt.vector3d(6.6, 1.12, 9.36)
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(6.64, 0, 8.72)
        maxs: Qt.vector3d(7.28, 1.12, 9.36)
    }

    Pushable {
        body: map.model_60
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_61
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_62
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(7.4, -1.28, 17.2)
        maxs: Qt.vector3d(8.04, -0.16, 17.84)
    }

    Breakable {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(6.72, -1.28, 17.2)
        maxs: Qt.vector3d(7.36, -0.16, 17.84)
    }

    Breakable {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(10.36, -1.28, 19.52)
        maxs: Qt.vector3d(11, -0.16, 20.16)
    }

    Breakable {
        body: map.model_66
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(11.04, -1.28, 19.52)
        maxs: Qt.vector3d(11.68, -0.16, 20.16)
    }

    Door {
        body: map.model_67
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.7, 2.56, 8.8)
        maxs: Qt.vector3d(6.72, 2.88, 14.88)
    }

    Door {
        body: map.model_68
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.7, 2.56, 8.78)
        maxs: Qt.vector3d(11.54, 2.88, 8.8)
    }

    Door {
        body: map.model_69
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(11.52, 2.56, 8.8)
        maxs: Qt.vector3d(11.54, 2.88, 14.88)
    }

    Door {
        body: map.model_70
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.7, 2.56, 14.88)
        maxs: Qt.vector3d(11.54, 2.88, 14.9)
    }

    Door {
        body: map.model_71
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(5.92, 2.56, 7.2)
        maxs: Qt.vector3d(12.32, 2.88, 7.22)
    }

    Door {
        body: map.model_72
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.72, 2.56, 16.46)
        maxs: Qt.vector3d(12.32, 2.88, 16.48)
    }

    Door {
        body: map.model_73
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(6.72, 1.28, 20.16)
        maxs: Qt.vector3d(11.52, 1.6, 20.18)
    }

    Door {
        body: map.model_74
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(11.52, 1.28, 14.9)
        maxs: Qt.vector3d(11.54, 1.6, 20.18)
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_77
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(29.9, 2.56, 3.84)
        maxs: Qt.vector3d(29.92, 2.88, 5.26)
    }

    Button {
        body: map.model_78
        target: "c1a3_liftdoor03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(8.46, 0.36, 5.84)
        maxs: Qt.vector3d(8.48, 0.44, 5.92)
    }

    Train {
        body: map.model_79
        targetname: "c1a3_lift01"
        target: "lift01a"
        globalname: "c1a3_lift1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.32
        movesnd: 6
        stopsnd: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.32, -7.84, -9.12)
        maxs: Qt.vector3d(9.92, -7.68, -7.52)
    }

    PathCorner {
        targetname: "lift01a"
        target: "lift01b"
        position: Qt.vector3d(9.12, -7.76, -8.32)
    }

    ChangeLevelTrigger {
        body: map.model_80
        targetname: "c1a3a_changelevel"
        nextMap: "c1a3d"
        landmark: "lm_c1a3_da"
    }

    Wall {
        body: map.model_81
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 40
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_82
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 40
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_83
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 8
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_84
        targetname: "c1a3_liftdoor02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.4
        lip: 0.08
        wait: 5
        dmg: 100
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10, -1.28, -8.32)
        maxs: Qt.vector3d(10.04, -0.32, -7.52)
    }

    InfoLandmark {
        targetname: "lm_c1a3_da"
        position: Qt.vector3d(9.84, -4.16, -9.04)
    }

    Door {
        body: map.model_85
        targetname: "c1a3_liftdoor02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.4
        lip: 0.08
        wait: 5
        dmg: 100
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(10, -1.28, -9.12)
        maxs: Qt.vector3d(10.04, -0.32, -8.32)
    }

    Wall {
        body: map.model_86
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(12.88, 1.16, -7.6)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(12.88, 1.16, -9.04)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(15.76, 1.16, -9.04)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(15.76, 1.16, -7.6)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Player {
        id: player
        position: Qt.vector3d(10.92, -0.8, -7.56)
        eulerRotation: Qt.vector3d(0, -85, 0)
    }

    Button {
        body: map.model_87
        target: "c1a3_liftdoor02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.05
        lip: 0.02
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(10.08, -0.84, -7.28)
        maxs: Qt.vector3d(10.1, -0.76, -7.2)
    }

    InfoDecal {
        position: Qt.vector3d(10.92, -0.58, -6.72)
        source: "decals/_c1a3_org1.png"
    }

    Door {
        body: map.model_88
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(32.32, 0, 1.76)
        maxs: Qt.vector3d(33.12, 0.32, 1.78)
    }

    Door {
        body: map.model_89
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(33.1, 0, 0.98)
        maxs: Qt.vector3d(33.12, 0.32, 1.76)
    }

    InfoDecal {
        position: Qt.vector3d(32.32, -0.31, 7.72)
        source: "decals/_c1a3_org2.png"
    }

    Breakable {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 125
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(33.04, 0.64, 0)
        maxs: Qt.vector3d(33.68, 1.28, 0.64)
    }

    InfoDecal {
        position: Qt.vector3d(29.12, 1.87, 0.28)
        source: "decals/_c1a3_org2.png"
    }

    InfoDecal {
        position: Qt.vector3d(5.92, 0.69, 9.94)
        source: "decals/_c1a3_org3.png"
    }

    InfoDecal {
        position: Qt.vector3d(8.37, -0.47, 21.6)
        source: "decals/_c1a3_org3.png"
    }

    Breakable {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 125
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(9.12, 0.64, 17.84)
        maxs: Qt.vector3d(9.76, 1.28, 18.48)
    }

    Mp5clipItem {
        position: Qt.vector3d(13, -0.84, -9.68)
        eulerRotation: Qt.vector3d(0, 147, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(17.28, 3.12, 4.24)
        message: "ambience/industrial2.wav"
        looped: true
        health: 4
        volstart: 6
        spawnflags: 1
    }

    Pushable {
        body: map.model_92
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_93
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Breakable {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(10.4, 0, 7.52)
        maxs: Qt.vector3d(11.36, 1.28, 8.48)
    }

    Breakable {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(9.4, 0, 7.52)
        maxs: Qt.vector3d(10.36, 1.28, 8.48)
    }

    Breakable {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(5.96, 0, 6)
        maxs: Qt.vector3d(6.92, 1.28, 6.96)
    }

    Door {
        body: map.model_97
        targetname: "c1a3_liftdoor02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.4
        lip: 0.08
        wait: 5
        dmg: 100
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(9.92, -1.32, -8.32)
        maxs: Qt.vector3d(10, -1.28, -7.52)
    }

    Door {
        body: map.model_98
        targetname: "c1a3_liftdoor02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.4
        lip: 0.08
        wait: 5
        dmg: 100
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(9.92, -1.32, -9.12)
        maxs: Qt.vector3d(10, -1.28, -8.32)
    }

    Breakable {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(11.2, -1.28, -7.84)
        maxs: Qt.vector3d(11.84, -0.16, -7.2)
    }

    Breakable {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(11.2, -1.28, -8.48)
        maxs: Qt.vector3d(11.84, -0.16, -7.84)
    }

    Door {
        body: map.model_101
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 10
        mins: Qt.vector3d(16, -1.28, 26.48)
        maxs: Qt.vector3d(17.92, 0.16, 26.52)
    }

    Breakable {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(16.32, -1.28, 22.24)
        maxs: Qt.vector3d(16.96, -0.16, 22.88)
    }

    Breakable {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(16.96, -1.28, 22.24)
        maxs: Qt.vector3d(17.6, -0.16, 22.88)
    }

    HealthCharger {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(17.52, -0.96, 21.44)
        maxs: Qt.vector3d(17.84, -0.48, 21.52)
    }

    HumanGrunt {
        position: Qt.vector3d(29.36, 0.16, 12.56)
        eulerRotation: Qt.vector3d(0, -175, 0)
    }

    HurtTrigger {
        body: map.model_105
        dmg: 200
        damagetype: 32
    }

    Rotating {
        body: map.model_106
        targetname: "sl07_lightrot"
        position: Qt.vector3d(32.88, -0.56, 16.63)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 410
        fanfriction: 20
        volume: 10
        spawnflags: 86
        rendermode: 5
        renderamt: 0
    }

    Light {
        targetname: "sl07_light"
        position: Qt.vector3d(32.88, -0.56, 16.52)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Door {
        body: map.model_107
        targetname: "sl07_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.08
        lip: 0.24
        wait: -1
        dmg: 1000
        movesnd: 1
        stopsnd: 6
        lockedSound: 10
        spawnflags: 33
        mins: Qt.vector3d(31.84, -1.36, 15.36)
        maxs: Qt.vector3d(32, 0, 16.64)
    }

    Rotating {
        body: map.model_108
        targetname: "sl07_lightrot"
        position: Qt.vector3d(30.96, -0.56, 16.63)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 390
        fanfriction: 20
        volume: 10
        spawnflags: 86
        rendermode: 5
        renderamt: 0
    }

    Light {
        targetname: "sl07_light"
        position: Qt.vector3d(30.96, -0.56, 16.52)
        style: 32
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Breakable {
        body: map.model_109
        targetname: "sl07_glass"
        target: "sl07_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        spawnflags: 256
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(31.16, -0.9, 16.82)
        maxs: Qt.vector3d(31.4, -0.66, 16.84)
    }

    Button {
        body: map.model_110
        target: "sl07_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 40
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(31.24, -0.82, 16.86)
        maxs: Qt.vector3d(31.32, -0.74, 16.88)
    }

    Render {
        targetname: "sl07_off"
        target: "sl07_lightrot"
        position: Qt.vector3d(34.08, -1.04, 16.56)
        rendermode: 2
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "sl07_on"
        target: "sl07_lightrot"
        position: Qt.vector3d(34.08, -1.04, 16.2)
        rendermode: 5
        renderamt: 16
        renderfx: 0
        rendercolor: "#000000"
    }

    MultiManager {
        targetname: "sl07_mm"
        position: Qt.vector3d(34.16, -1.12, 15.92)
        targets: [{ name: "sl07_glass", delay: 0 }, { name: "sl07_sound#1", delay: 16 }, { name: "sl07_sound", delay: 0 }, { name: "sl07_light#1", delay: 16 }, { name: "sl07_light", delay: 0 }, { name: "sl07_lightrot#1", delay: 16 }, { name: "sl07_lightrot", delay: 0 }, { name: "sl07_off", delay: 16 }, { name: "sl07_on", delay: 0 }, { name: "sl07_door", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "sl07_sound"
        position: Qt.vector3d(31.76, -0.08, 16)
        message: "ambience/warn3.wav"
        looped: true
        health: 10
        volstart: 10
        spawnflags: 20
    }

    TripmineMine {
        position: Qt.vector3d(19.68, 0.56, 16.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    TripmineMine {
        position: Qt.vector3d(20.88, 0.56, 16.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sentry {
        targetname: "c1a3_turret05"
        target: "c1a3_turret05"
        position: Qt.vector3d(30.72, -1.28, 15.76)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    RelayTrigger {
        targetname: "c1a3_relay05"
        target: "c1a3_turret05"
        position: Qt.vector3d(30.08, -0.96, 15.64)
        triggerstate: 1
    }

    InfoTarget {
        targetname: "beam10a"
        position: Qt.vector3d(30.3, -1.12, 16.76)
    }

    MultipleTrigger {
        body: map.model_111
        target: "c1a3_relay05"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam10b"
        position: Qt.vector3d(30.3, -0.48, 15.24)
    }

    Beam {
        targetname: "beam10"
        position: Qt.vector3d(29.88, -1.12, 15.36)
        source: "sprites/laserbeam.png"
        lightningStart: "beam10a"
        lightningEnd: "beam10b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam11b"
        position: Qt.vector3d(29.1, -1.12, 15.24)
    }

    MultipleTrigger {
        body: map.model_112
        target: "c1a3_relay05"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam11a"
        position: Qt.vector3d(29.1, -0.92, 16.76)
    }

    Beam {
        targetname: "beam11"
        position: Qt.vector3d(28.68, -1.12, 15.36)
        source: "sprites/laserbeam.png"
        lightningStart: "beam11a"
        lightningEnd: "beam11b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    Beam {
        targetname: "beam12"
        position: Qt.vector3d(27.76, -1.12, 15.36)
        source: "sprites/laserbeam.png"
        lightningStart: "beam12a"
        lightningEnd: "beam12b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam12b"
        position: Qt.vector3d(28.46, -0.92, 15.24)
    }

    MultipleTrigger {
        body: map.model_113
        target: "c1a3_relay05"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam12a"
        position: Qt.vector3d(27.82, -1.12, 16.76)
    }

    MultipleTrigger {
        body: map.model_114
        target: "c1a3_relay05"
        wait: 2
        spawnflags: 5
    }

    InfoTarget {
        targetname: "beam13a"
        position: Qt.vector3d(26.98, -1.12, 15.24)
    }

    Beam {
        targetname: "beam13"
        position: Qt.vector3d(26.28, -1.12, 15.36)
        source: "sprites/laserbeam.png"
        lightningStart: "beam13a"
        lightningEnd: "beam13b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam13b"
        position: Qt.vector3d(26.98, -0.48, 16.76)
    }

    TripmineMine {
        position: Qt.vector3d(32.64, -1.04, 16.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Conveyor {
        body: map.model_115
        targetname: "c1a3_conveyor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 2
    }

    Conveyor {
        body: map.model_116
        targetname: "c1a3_conveyor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2
    }

    Conveyor {
        body: map.model_117
        targetname: "c1a3_conveyor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
    }

    Conveyor {
        body: map.model_118
        targetname: "c1a3_conveyor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 2
    }

    HealthCharger {
        body: map.model_119
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(26.88, 0.32, 12.48)
        maxs: Qt.vector3d(26.96, 0.8, 12.8)
    }

    Mp5clipItem {
        position: Qt.vector3d(12.6, -0.84, -9.68)
    }

    HealthCharger {
        body: map.model_120
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(8.4, 0.32, 3.4)
        maxs: Qt.vector3d(8.48, 0.8, 3.72)
    }

    HealthCharger {
        body: map.model_121
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(34.56, 2.88, 9.04)
        maxs: Qt.vector3d(34.88, 3.36, 9.12)
    }

    Mp5clipItem {
        position: Qt.vector3d(35.28, 2.96, 8.56)
        eulerRotation: Qt.vector3d(0, 35, 0)
    }

    BuckshotItem {
        position: Qt.vector3d(29.36, 0.48, 3.44)
        eulerRotation: Qt.vector3d(0, -142, 0)
    }

    Rotating {
        body: map.model_122
        targetname: "sl06_lightrot"
        position: Qt.vector3d(18.09, 0.72, -3.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 410
        fanfriction: 20
        volume: 10
        spawnflags: 90
        rendermode: 5
        renderamt: 0
    }

    Light {
        targetname: "sl06_light"
        position: Qt.vector3d(18.2, 0.72, -3.76)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Door {
        body: map.model_123
        targetname: "sl06_door"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.08
        lip: 0.24
        wait: -1
        dmg: 1000
        movesnd: 1
        stopsnd: 6
        lockedSound: 10
        spawnflags: 33
        mins: Qt.vector3d(18.08, -0.08, -4.8)
        maxs: Qt.vector3d(19.36, 1.28, -4.64)
    }

    Rotating {
        body: map.model_124
        targetname: "sl06_lightrot"
        position: Qt.vector3d(18.09, 0.72, -5.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 390
        fanfriction: 20
        volume: 10
        spawnflags: 90
        rendermode: 5
        renderamt: 0
    }

    Light {
        targetname: "sl06_light"
        position: Qt.vector3d(18.2, 0.72, -5.68)
        style: 33
        pattern: "mmnmmommommnonmmonqnmmo"
        spawnflags: 1
    }

    Breakable {
        body: map.model_125
        targetname: "sl06_glass"
        target: "sl06_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        spawnflags: 256
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(17.88, 0.38, -5.48)
        maxs: Qt.vector3d(17.9, 0.62, -5.24)
    }

    Button {
        body: map.model_126
        target: "sl06_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 40
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(17.84, 0.46, -5.4)
        maxs: Qt.vector3d(17.86, 0.54, -5.32)
    }

    Breakable {
        body: map.model_127
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(17.6, -1.28, 22.24)
        maxs: Qt.vector3d(18.24, -0.16, 22.88)
    }

    Mp5clipItem {
        position: Qt.vector3d(27.44, 0.48, 12.24)
        eulerRotation: Qt.vector3d(0, -58, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(17.12, -0.92, 21.68)
        eulerRotation: Qt.vector3d(0, -58, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(16.76, -0.92, 21.68)
    }

    Glow {
        position: Qt.vector3d(34.72, 3.72, 8.68)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fcb818"
    }

    Mp5clipItem {
        position: Qt.vector3d(35.28, 2.96, 8.16)
        eulerRotation: Qt.vector3d(0, -51, 0)
    }

    ScriptedSequence {
        targetname: "dead"
        position: Qt.vector3d(24.24, -1.28, -10.48)
        entity: "lucky"
        moveTo: 2
        radius: 20
        angle: 0
        delay: 1
        spawnflags: 66
    }

    Scientist {
        targetname: "lucky"
        position: Qt.vector3d(11.36, -1.28, -8.88)
        eulerRotation: Qt.vector3d(0, -101, 0)
        modelBody: 2
    }

    OnceTrigger {
        body: map.model_128
        target: "dead"
    }

    Scientist {
        targetname: "lucky2"
        position: Qt.vector3d(34.16, -0.88, 12.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 2
    }

    OnceTrigger {
        body: map.model_129
        target: "dead2"
    }

    ScriptedSequence {
        targetname: "dead2"
        position: Qt.vector3d(32.16, 0, 5.68)
        entity: "lucky2"
        moveTo: 2
        radius: 20
        angle: 0
        delay: 0.1
        spawnflags: 66
    }

    Mp5clipItem {
        position: Qt.vector3d(12.96, 2.96, 10.72)
        eulerRotation: Qt.vector3d(0, -51, 0)
    }

    Mp5clipItem {
        position: Qt.vector3d(13.28, 2.96, 10.72)
        eulerRotation: Qt.vector3d(0, 35, 0)
    }

    Scientist {
        targetname: "lucky3"
        position: Qt.vector3d(34.88, -0.88, 11.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "dead3"
        position: Qt.vector3d(35.12, -1.28, 0.92)
        entity: "lucky3"
        moveTo: 2
        radius: 20
        angle: 0
        delay: 0.1
        spawnflags: 66
    }

    OnceTrigger {
        body: map.model_130
        target: "dead3"
    }

    AmbientGeneric {
        targetname: "c1a3_relay05"
        position: Qt.vector3d(27.52, -0.32, 16)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "c1a3_relay05"
        position: Qt.vector3d(29.76, -0.32, 16)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    EnvSound {
        position: Qt.vector3d(10.32, -0.8, -8.32)
        radius: 1.28
        roomtype: 18
    }

    Glow {
        position: Qt.vector3d(16.8, 1.16, 24.64)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    PathCorner {
        targetname: "lift01b"
        target: "lift01ca"
        position: Qt.vector3d(9.12, -4.4, -8.32)
    }

    PathCorner {
        targetname: "lift01d"
        target: "lift01e"
        position: Qt.vector3d(9.12, -1.36, -8.32)
        spawnflags: 1
    }

    PathCorner {
        targetname: "lift01e"
        target: "lift01f"
        position: Qt.vector3d(9.12, -4.4, -8.32)
        message: "c1a3a_changelevel"
    }

    Button {
        body: map.model_131
        target: "lift1_mmtop"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 10
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(8.28, -0.84, -8.36)
        maxs: Qt.vector3d(8.3, -0.76, -8.28)
    }

    MultiManager {
        targetname: "lift1_mmtop"
        position: Qt.vector3d(8.56, -0.8, -8.32)
        targets: [{ name: "c1a3_lift01", delay: 1 }, { name: "c1a3_liftdoor02", delay: 0 }]
    }

    Door {
        body: map.model_132
        solid: true
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.7
        lip: 0.08
        wait: -1
        movesnd: 7
        stopsnd: 6
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.52, 1.16, 4)
        maxs: Qt.vector3d(8.56, 1.76, 4.8)
    }

    Door {
        body: map.model_133
        solid: true
        targetname: "dontmove"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.7
        lip: 0.08
        wait: -1
        movesnd: 7
        stopsnd: 6
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.52, 1.16, 4.8)
        maxs: Qt.vector3d(8.56, 1.76, 5.6)
    }

    Door {
        body: map.model_134
        targetname: "c1a3_liftdoor03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.4
        lip: 0.08
        wait: -1
        dmg: 1000
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.52, 0, 4.8)
        maxs: Qt.vector3d(8.56, 0.96, 5.6)
    }

    Door {
        body: map.model_135
        targetname: "c1a3_liftdoor03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.4
        lip: 0.08
        wait: -1
        dmg: 1000
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 40
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.52, 0, 4)
        maxs: Qt.vector3d(8.56, 0.96, 4.8)
    }

    Door {
        body: map.model_136
        targetname: "c1a3_liftdoor03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2.4
        lip: 0.08
        wait: -1
        dmg: 1000
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.56, -0.04, 4.8)
        maxs: Qt.vector3d(8.6, 0, 5.6)
    }

    Door {
        body: map.model_137
        targetname: "c1a3_liftdoor03"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2.4
        lip: 0.08
        wait: -1
        dmg: 1000
        movesnd: 7
        stopsnd: 6
        lockedSound: 12
        spawnflags: 32
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.56, -0.04, 4)
        maxs: Qt.vector3d(8.6, 0, 4.8)
    }

    Train {
        body: map.model_138
        targetname: "c1a3_lift02"
        target: "lift02a"
        globalname: "c1a3_lift2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.32
        movesnd: 6
        stopsnd: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.64, -0.16, 4)
        maxs: Qt.vector3d(10.24, 0, 5.6)
    }

    PathCorner {
        targetname: "lift02c"
        target: "lift02b"
        position: Qt.vector3d(9.44, 6.32, 4.8)
    }

    PathCorner {
        targetname: "lift02a"
        target: "lift02b"
        position: Qt.vector3d(9.44, -0.08, 4.8)
    }

    ChangeLevelTrigger {
        body: map.model_139
        targetname: "c1a3a_changelevel2"
        nextMap: "c1a3b"
        landmark: "lm_c1a3_ab"
    }

    MultiManager {
        targetname: "lift02_mmbottom"
        position: Qt.vector3d(10.08, 0.48, 4.48)
        targets: [{ name: "c1a3_liftdoor03", delay: 0 }, { name: "c1a3_lift02", delay: 1 }]
    }

    Button {
        body: map.model_140
        target: "lift02_mmbottom"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 10
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(10.26, 0.44, 4.76)
        maxs: Qt.vector3d(10.28, 0.52, 4.84)
    }

    InfoLandmark {
        targetname: "lm_c1a3_ab"
        position: Qt.vector3d(10.16, 2.48, 4.08)
    }

    PathCorner {
        targetname: "lift01c"
        target: "lift01d"
        position: Qt.vector3d(9.12, -1.84, -8.32)
        message: "c1a3_liftdoor02"
    }

    PathCorner {
        targetname: "lift01f"
        target: "lift01a"
        position: Qt.vector3d(9.12, -6.96, -8.32)
    }

    Trigger {
        body: map.model_141
    }

    Trigger {
        body: map.model_142
    }

    Trigger {
        body: map.model_143
    }

    ArmorCharger {
        body: map.model_144
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(18.08, -0.96, 21.44)
        maxs: Qt.vector3d(18.4, -0.48, 21.52)
    }

    ScriptedSentence {
        targetname: "dead"
        position: Qt.vector3d(10.88, -0.96, -8.64)
        entity: "lucky"
        sentence: "!SC_TEAM"
        attenuation: 2
        soundLength: 1.9
    }

    ScriptedSentence {
        targetname: "dead2"
        position: Qt.vector3d(33.6, -0.64, 12.48)
        entity: "lucky2"
        sentence: "!SC_1MAN"
        attenuation: 1
        volume: 10
        soundLength: 3.5
    }

    ScriptedSentence {
        targetname: "dead3"
        position: Qt.vector3d(33.56, -0.64, 11.79)
        entity: "lucky3"
        sentence: "!SC_TEAM"
        attenuation: 2
        soundLength: 1.9
    }

    Conveyor {
        body: map.model_145
        targetname: "c1a3_conveyor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
    }

    Conveyor {
        body: map.model_146
        targetname: "c1a3_conveyor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 2
    }

    Conveyor {
        body: map.model_147
        targetname: "c1a3_conveyor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2
    }

    MonsterMaker {
        position: Qt.vector3d(26.96, 0.01, 12.96)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: -1
        maxLiveChildren: 10
        delay: 2
        spawnflags: 1
    }

    MonsterMaker {
        position: Qt.vector3d(26.76, 0.01, 18.3)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: -1
        maxLiveChildren: 10
        delay: 2
        spawnflags: 1
    }

    MonsterMaker {
        position: Qt.vector3d(13.63, -1.26, -9.84)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: -1
        maxLiveChildren: 10
        delay: 2
        spawnflags: 1
    }

    MonsterMaker {
        position: Qt.vector3d(32.41, -1.27, -0.99)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: -1
        maxLiveChildren: 10
        delay: 2
        spawnflags: 1
    }

    MonsterMaker {
        position: Qt.vector3d(12.43, -1.26, 18.3)
        eulerRotation: Qt.vector3d(0, 109, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: -1
        maxLiveChildren: 10
        delay: 2
        spawnflags: 1
    }

    Barnacle {
        position: Qt.vector3d(21.04, 3.84, 5.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(17.2, 3.84, 5.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(18.64, 3.84, 4.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(19.04, 3.84, 6.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(18.32, 3.84, 7.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(8.48, 3.84, 19.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(10.08, 3.84, 18)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(10.16, 3.84, 18.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(32.64, 3.84, 4.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(32.8, 3.84, -0.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(34.24, 3.84, 4.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathCorner {
        targetname: "lift02b"
        target: "lift02c"
        position: Qt.vector3d(9.44, 2.48, 4.8)
        message: "c1a3a_changelevel2"
    }

    Glow {
        position: Qt.vector3d(7.68, 9.2, 5.36)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(5.68, 9.2, 5.36)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    Glow {
        position: Qt.vector3d(5.68, 9.2, 3.76)
        source: "sprites/glow01.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#fef8cb"
    }

    HealthCharger {
        body: map.model_148
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(24.96, -0.96, -5.84)
        maxs: Qt.vector3d(25.28, -0.48, -5.76)
    }

    ArmorCharger {
        body: map.model_149
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(25.6, -0.96, -5.84)
        maxs: Qt.vector3d(25.92, -0.48, -5.76)
    }

    ExplosiveBarrel {
        body: map.model_150
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_151
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_152
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_153
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_154
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_155
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_156
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_157
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_158
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_159
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_160
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Door {
        body: map.model_161
        solid: true
        targetname: "dontopen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(5.92, 0, 15.18)
        maxs: Qt.vector3d(12.32, 0.32, 15.2)
    }

    Breakable {
        body: map.model_162
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(15.68, -1.28, 24.24)
        maxs: Qt.vector3d(16.32, -0.16, 24.88)
    }

    Sentry {
        targetname: "c1a3_turret05"
        target: "c1a3_turret05"
        position: Qt.vector3d(25.6, -1.28, 16.24)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Sentry {
        targetname: "c1a3_turret05"
        target: "c1a3_turret05"
        position: Qt.vector3d(34.96, -1.28, 16.24)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }
}
