import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Hazard Course"
    chaptertitle: "T0A0TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/t0a0/maps/lightmap.png")
    }

    Assets.T0a0_map {
        id: map
    }

    Assets.T0a0_map_hull0 {
        id: hull
    }

    Assets.T0a0_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/t0a0/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#182608"
        fogDensity: 0.32
    }

    Train {
        body: map.model_1
        targetname: "floathumanlift"
        target: "floathumanlift1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.2
        spawnflags: 1
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(18.72, -0.8, 12.92)
        maxs: Qt.vector3d(19.92, 0.8, 14.68)
    }

    PathTrack {
        targetname: "floathumanlift1"
        target: "floathumanlift2"
        position: Qt.vector3d(19.32, 0.04, 13.8)
    }

    PathTrack {
        targetname: "floathumanlift2"
        position: Qt.vector3d(19.32, 5.8, 13.8)
    }

    Player {
        id: player
        position: Qt.vector3d(19.64, -0.24, 13.8)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Door {
        body: map.model_2
        targetname: "td1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(13.36, -0.44, 13.32)
        maxs: Qt.vector3d(13.44, 0.52, 14.28)
    }

    Light {
        targetname: "td1l"
        position: Qt.vector3d(13.52, 0.44, 13.8)
        style: 32
        spawnflags: 1
    }

    SuitItem {
        position: Qt.vector3d(9.04, 0.04, 13.8)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Hologram {
        targetname: "intromona"
        position: Qt.vector3d(14.86, -0.05, 13.8)
        eulerRotation: Qt.vector3d(0, -88, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    OnceTrigger {
        body: map.model_3
        target: "intromm"
    }

    MultiManager {
        targetname: "intromm"
        position: Qt.vector3d(14.84, -0.04, 13.28)
        targets: [{ name: "butsprite", delay: 15.2 }, { name: "butlight", delay: 15.1 }, { name: "sent_button", delay: 14.5 }, { name: "sent_intro", delay: 0 }, { name: "holo1light", delay: 0 }, { name: "td1l", delay: 14.5 }, { name: "td1", delay: 15 }, { name: "intro", delay: 0.5 }]
    }

    Door {
        body: map.model_4
        targetname: "startdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.08
        wait: -1
        movesnd: 1
        stopsnd: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(18.64, -0.64, 13.8)
        maxs: Qt.vector3d(18.68, 0.6, 14.76)
    }

    Door {
        body: map.model_5
        targetname: "startdoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.08
        wait: -1
        movesnd: 1
        stopsnd: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(18.64, -0.64, 12.84)
        maxs: Qt.vector3d(18.68, 0.6, 13.8)
    }

    MultipleTrigger {
        body: map.model_6
        target: "startdoor"
        wait: 10
    }

    LightSpot {
        targetname: "holo1light"
        position: Qt.vector3d(14.86, 0.71, 13.8)
        style: 33
        spawnflags: 1
    }

    LightSpot {
        targetname: "holo1light"
        position: Qt.vector3d(14.86, -0.37, 13.8)
        style: 33
        spawnflags: 1
    }

    Illusionary {
        body: map.model_7
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_8
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_9
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_10
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_13
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_16
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_17
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_18
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_19
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_20
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Light {
        targetname: "td2l"
        position: Qt.vector3d(4.72, 0.44, 13.8)
        style: 34
        spawnflags: 1
    }

    Illusionary {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_23
        target: "td1"
    }

    MultiManager {
        targetname: "td2mm"
        position: Qt.vector3d(6.2, -0.04, 13.32)
        targets: [{ name: "td2l", delay: 9 }, { name: "td2", delay: 9.5 }]
    }

    Door {
        body: map.model_24
        targetname: "td2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(4.56, -0.44, 13.32)
        maxs: Qt.vector3d(4.64, 0.52, 14.28)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_26
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_27
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(2.72, 1.96, 12.19)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(2.72, 1.96, 14.47)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(2.72, 1.96, 10.19)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(2.96, -2.92, 8.99)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(2.96, -2.91, 15.91)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-2.84, -2.48, 2.79)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_29
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_30
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_31
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_32
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_33
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_34
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_35
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_36
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_37
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-8.8, -0.43, -4.92)
        source: "decals/_large%23s1.png"
    }

    Glow {
        position: Qt.vector3d(3.64, 0.84, 7.51)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(1.96, 0.84, 6.31)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Door {
        body: map.model_42
        targetname: "td3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-6.12, -0.44, -0.36)
        maxs: Qt.vector3d(-5.16, 0.52, -0.28)
    }

    Light {
        targetname: "td3l"
        position: Qt.vector3d(-5.64, 0.44, -0.44)
        style: 35
        spawnflags: 1
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MultiManager {
        targetname: "mm_fourjump2"
        position: Qt.vector3d(-9, -0.08, -5.44)
        targets: [{ name: "quadjump2#1", delay: 0 }, { name: "quadtalk", delay: 0 }, { name: "sent_jump", delay: 0.1 }, { name: "quadjump2", delay: 12 }, { name: "quadjump_off", delay: 21 }]
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_48
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_49
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_50
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_51
        target: "jump1l"
    }

    InfoDecal {
        position: Qt.vector3d(-19.09, 0.92, -4.45)
        source: "decals/_med%23s1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.09, 0.92, -4.92)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.09, 0.92, -5.4)
        source: "decals/_med%23s3.png"
    }

    Light {
        targetname: "jump1l"
        position: Qt.vector3d(-19.06, 0.9, -4.44)
        style: 36
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-11.64, -0.26, -3.48)
        source: "decals/_med%23s1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.19, -0.26, -3.48)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-16.75, -0.24, -3.48)
        source: "decals/_med%23s3.png"
    }

    Light {
        targetname: "jump2l"
        position: Qt.vector3d(-19.06, 0.9, -4.92)
        style: 37
        spawnflags: 1
    }

    Light {
        targetname: "jump3l"
        position: Qt.vector3d(-19.06, 0.9, -5.4)
        style: 38
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_52
        target: "jump2l"
    }

    OnceTrigger {
        body: map.model_53
        target: "jump3l"
    }

    ScriptedSequence {
        targetname: "quadjump"
        position: Qt.vector3d(-9.64, -0.08, -4.88)
        entity: "quadtalker"
        play: "troom_quadjump"
        moveTo: 1
        radius: 5.12
        angle: 90
        spawnflags: 4
    }

    Hologram {
        targetname: "quadtalker"
        position: Qt.vector3d(-9.28, -0.08, -4.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Render {
        targetname: "quadtalk"
        target: "quadtalker"
        position: Qt.vector3d(-10.71, 0.16, -5.48)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        rendercolor: "#000000"
    }

    Render {
        targetname: "quadjump_off"
        target: "quadtalker"
        position: Qt.vector3d(-11.03, 0.16, -5.48)
        rendermode: 2
        renderamt: 0
        renderfx: 6
        rendercolor: "#000000"
    }

    Breakable {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-16.64, 0.44, -6.76)
        maxs: Qt.vector3d(-15.12, 1, -6.72)
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-13.92, 0.44, -6.76)
        maxs: Qt.vector3d(-12.4, 1, -6.72)
    }

    OnceTrigger {
        body: map.model_56
        target: "td3"
    }

    OnceTrigger {
        body: map.model_57
        target: "td3"
    }

    OnceTrigger {
        body: map.model_58
        target: "duck1l"
    }

    InfoDecal {
        position: Qt.vector3d(-22.47, 0.92, -18.76)
        source: "decals/_med%23s1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22, 0.92, -18.76)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.52, 0.92, -18.76)
        source: "decals/_med%23s3.png"
    }

    Light {
        targetname: "duck1l"
        position: Qt.vector3d(-22.48, 0.9, -18.72)
        style: 39
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-23.44, -0.26, -11.28)
        source: "decals/_med%23s1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.44, -0.26, -13.83)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.44, -0.24, -16.39)
        source: "decals/_med%23s3.png"
    }

    Light {
        targetname: "duck2l"
        position: Qt.vector3d(-22, 0.9, -18.72)
        style: 40
        spawnflags: 1
    }

    Light {
        targetname: "duck3l"
        position: Qt.vector3d(-21.52, 0.9, -18.72)
        style: 41
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_59
        target: "duck2l"
    }

    OnceTrigger {
        body: map.model_60
        target: "duck3l"
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-20.2, 0.44, -16.28)
        maxs: Qt.vector3d(-20.16, 1, -14.76)
    }

    Breakable {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-20.2, 0.44, -13.56)
        maxs: Qt.vector3d(-20.16, 1, -12.04)
    }

    Door {
        body: map.model_63
        targetname: "td4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-19.6, -0.44, -5.4)
        maxs: Qt.vector3d(-19.52, 0.52, -4.44)
    }

    Light {
        targetname: "td4l"
        position: Qt.vector3d(-19.44, 0.44, -4.92)
        style: 42
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_64
        target: "td4mm"
    }

    MultiManager {
        targetname: "td4mm"
        position: Qt.vector3d(-18.6, 0.32, -4.92)
        targets: [{ name: "sent_goodwork", delay: 0 }, { name: "td4l", delay: 2.5 }, { name: "td4", delay: 2 }]
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-22.01, -0.43, -8.83)
        source: "decals/_large%23s2.png"
    }

    OnceTrigger {
        body: map.model_65
        target: "duckmm"
    }

    InfoDecal {
        position: Qt.vector3d(-9.16, 0.92, -23.27)
        source: "decals/_med%23s1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.16, 0.92, -22.8)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.16, 0.92, -22.32)
        source: "decals/_med%23s3.png"
    }

    Light {
        targetname: "jd1l"
        position: Qt.vector3d(-9.2, 0.9, -23.28)
        style: 43
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-16.64, -0.26, -24.24)
        source: "decals/_med%23s1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-14.09, -0.26, -24.24)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.53, -0.24, -24.24)
        source: "decals/_med%23s3.png"
    }

    Light {
        targetname: "jd2l"
        position: Qt.vector3d(-9.2, 0.9, -22.8)
        style: 44
        spawnflags: 1
    }

    Light {
        targetname: "jd3l"
        position: Qt.vector3d(-9.2, 0.9, -22.32)
        style: 45
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_66
        target: "jd2l"
    }

    OnceTrigger {
        body: map.model_67
        target: "duck3l"
    }

    Breakable {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-13.16, 0.44, -21)
        maxs: Qt.vector3d(-11.64, 1, -20.96)
    }

    Breakable {
        body: map.model_69
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-15.88, 0.44, -21)
        maxs: Qt.vector3d(-14.36, 1, -20.96)
    }

    OnceTrigger {
        body: map.model_70
        target: "jumpduckmm"
    }

    Door {
        body: map.model_71
        targetname: "td5"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-22.48, -0.44, -19.24)
        maxs: Qt.vector3d(-21.52, 0.52, -19.16)
    }

    Light {
        targetname: "td5"
        position: Qt.vector3d(-22, 0.44, -19.08)
        style: 46
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-19.15, -0.44, -22.7)
        source: "decals/_large%23s3.png"
    }

    OnceTrigger {
        body: map.model_72
        target: "jd1l"
    }

    Wall {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_76
        target: "jd3l"
    }

    OnceTrigger {
        body: map.model_77
        target: "td5mm"
    }

    AmbientGeneric {
        targetname: "jump1l"
        position: Qt.vector3d(-11.96, 0.24, -3.4)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "jump2l"
        position: Qt.vector3d(-14.56, 0.24, -3.4)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "jump3l"
        position: Qt.vector3d(-17.12, 0.24, -3.4)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "duck3l"
        position: Qt.vector3d(-23.52, 0.24, -16.76)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "duck2l"
        position: Qt.vector3d(-23.52, 0.24, -14.2)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "duck1l"
        position: Qt.vector3d(-23.52, 0.24, -11.6)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "jd3l"
        position: Qt.vector3d(-11.12, 0.24, -24.36)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "jd1l"
        position: Qt.vector3d(-16.28, 0.24, -24.36)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "jd2l"
        position: Qt.vector3d(-13.68, 0.24, -24.36)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_78
        target: "sent_move"
    }

    Wall {
        body: map.model_79
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_80
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_87
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_95
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-5.81, 0.92, -9.96)
        source: "decals/_med%23s1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.28, 0.92, -9.96)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-6.76, 0.92, -9.96)
        source: "decals/_med%23s3.png"
    }

    Light {
        targetname: "j-d1l"
        position: Qt.vector3d(-5.8, 0.9, -10)
        style: 47
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-4.84, -0.26, -17.44)
        source: "decals/_med%23s1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.84, 0.04, -14.89)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-4.84, -0.24, -12.33)
        source: "decals/_med%23s3.png"
    }

    Light {
        targetname: "j-d2l"
        position: Qt.vector3d(-6.28, 0.9, -10)
        style: 48
        spawnflags: 1
    }

    Light {
        targetname: "j-d3l"
        position: Qt.vector3d(-6.76, 0.9, -10)
        style: 49
        spawnflags: 1
    }

    Breakable {
        body: map.model_97
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-8.12, 0.44, -13.96)
        maxs: Qt.vector3d(-8.08, 1, -12.44)
    }

    Breakable {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        rendermode: 2
        renderamt: 96
        mins: Qt.vector3d(-8.12, 0.44, -16.68)
        maxs: Qt.vector3d(-8.08, 1, -15.16)
    }

    Wall {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        targetname: "j-d3l"
        position: Qt.vector3d(-4.72, 0.24, -11.92)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "j-d1l"
        position: Qt.vector3d(-4.72, 0.24, -17.08)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "j-d2l"
        position: Qt.vector3d(-4.72, 0.24, -14.48)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 49
    }

    Wall {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-6.28, -0.44, -19.86)
        source: "decals/_large%23s4.png"
    }

    Wall {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_109
        target: "duck-jumpmm"
    }

    Door {
        body: map.model_110
        targetname: "td6"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-8.76, -0.44, -23.28)
        maxs: Qt.vector3d(-8.68, 0.52, -22.32)
    }

    Light {
        targetname: "td6"
        position: Qt.vector3d(-8.84, 0.44, -22.8)
        style: 50
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_111
        target: "td6mm"
    }

    OnceTrigger {
        body: map.model_112
        target: "j-d1l"
    }

    OnceTrigger {
        body: map.model_113
        target: "j-d2l"
    }

    OnceTrigger {
        body: map.model_114
        target: "j-d3l"
    }

    Wall {
        body: map.model_115
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_116
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_117
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_118
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_119
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_120
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-4.72, -0.44, -8.83)
        source: "decals/_arrow2b.png"
    }

    Light {
        targetname: "td7"
        position: Qt.vector3d(-6.28, 0.44, -9.76)
        style: 51
        spawnflags: 1
    }

    Door {
        body: map.model_121
        targetname: "td7"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        master: "td7master"
        spawnflags: 32
        mins: Qt.vector3d(-6.76, -0.44, -9.68)
        maxs: Qt.vector3d(-5.8, 0.52, -9.6)
    }

    ChangeLevelTrigger {
        body: map.model_122
        nextMap: "t0a0a"
        landmark: "t0a0t0a0a"
    }

    InfoLandmark {
        targetname: "t0a0t0a0a"
        position: Qt.vector3d(-3.24, 0.52, -8.84)
    }

    MultiSource {
        targetname: "td7master"
        position: Qt.vector3d(-5.88, 0.44, -10.6)
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_123
        target: "td7master"
    }

    OnceTrigger {
        body: map.model_124
        target: "td7master"
    }

    OnceTrigger {
        body: map.model_125
        target: "td7master"
    }

    OnceTrigger {
        body: map.model_126
        target: "td7"
    }

    OnceTrigger {
        body: map.model_127
        target: "td7mm"
        master: "td7master"
    }

    ScriptedSentence {
        targetname: "sent_intro"
        position: Qt.vector3d(14.84, -0.04, 13.12)
        entity: "intromona"
        sentence: "!HOLO_INTRO"
        duration: 3
        radius: 5.12
        soundLength: 14.2
    }

    ScriptedSentence {
        targetname: "sent_move"
        position: Qt.vector3d(3.36, -0.04, 13.36)
        entity: "genmona"
        sentence: "!HOLO_MOVE"
        duration: 10
        radius: 5.12
        soundLength: 14.1
    }

    OnceTrigger {
        body: map.model_128
        target: "mm_fourjump1"
    }

    ScriptedSentence {
        targetname: "sent_jump"
        position: Qt.vector3d(-8.8, -0.12, -5.24)
        entity: "quadtalker"
        sentence: "!HOLO_JUMP"
        duration: 10
        radius: 5.12
        volume: 10
        soundLength: 15.3
    }

    MultiManager {
        targetname: "mm_fourjump1"
        position: Qt.vector3d(-8.8, -0.08, -5.44)
        targets: [{ name: "jumpmaster", delay: 23 }, { name: "quadtalk", delay: 0 }, { name: "sent_jump", delay: 0 }, { name: "quadjump_off", delay: 21 }, { name: "quadjump", delay: 12 }]
    }

    Scientist {
        position: Qt.vector3d(-13.16, 0.28, -7.08)
        eulerRotation: Qt.vector3d(0, -158, 0)
        modelBody: 2
        spawnflags: 258
    }

    Scientist {
        targetname: "goodworksci"
        position: Qt.vector3d(-15.44, 0.28, -7.08)
        eulerRotation: Qt.vector3d(0, -158, 0)
        spawnflags: 258
    }

    ScriptedSentence {
        targetname: "sent_goodwork"
        position: Qt.vector3d(-15.96, 0.12, -7.08)
        entity: "goodworksci"
        sentence: "!SC_GOODWORK"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 9
        soundLength: 5.1
        spawnflags: 5
    }

    Scientist {
        position: Qt.vector3d(-15.04, 0.28, -20.56)
        eulerRotation: Qt.vector3d(0, -6, 0)
        modelBody: 1
        spawnflags: 258
    }

    Scientist {
        position: Qt.vector3d(-12.08, 0.28, -20.56)
        eulerRotation: Qt.vector3d(0, 16, 0)
        modelBody: 2
        spawnflags: 258
    }

    Scientist {
        targetname: "nextstationsci"
        position: Qt.vector3d(-12.92, 0.28, -20.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 258
    }

    Scientist {
        position: Qt.vector3d(-8.4, 0.28, -15.92)
        eulerRotation: Qt.vector3d(0, -85, 0)
        modelBody: 3
        spawnflags: 258
    }

    MultiManager {
        targetname: "td5mm"
        position: Qt.vector3d(-22.08, 0.32, -18.12)
        targets: [{ name: "sent_hardlynoticed", delay: 0.1 }, { name: "td5", delay: 2 }]
        spawnflags: 1
    }

    MultiManager {
        targetname: "duckmm"
        position: Qt.vector3d(-22.12, 0.32, -7.76)
        targets: [{ name: "td4", delay: 0 }, { name: "sent_duck", delay: 0 }]
        spawnflags: 1
    }

    ScriptedSentence {
        targetname: "sent_duck"
        position: Qt.vector3d(-22.6, 0.6, -9.48)
        entity: "duckholo"
        sentence: "!HOLO_DUCK"
        duration: 3
        radius: 5.12
        soundLength: 9.8
    }

    MultiManager {
        targetname: "jumpduckmm"
        position: Qt.vector3d(-20.12, 0.32, -22.92)
        targets: [{ name: "sent_jduck", delay: 0 }, { name: "td5", delay: 0 }]
        spawnflags: 1
    }

    ScriptedSentence {
        targetname: "sent_jduck"
        position: Qt.vector3d(-20.12, 0.6, -22.68)
        entity: "duckjumpholo"
        sentence: "!HOLO_JDUCK"
        duration: 3
        radius: 5.12
        soundLength: 11
    }

    MultiManager {
        targetname: "td6mm"
        position: Qt.vector3d(-10.04, 0.32, -22.92)
        targets: [{ name: "sent_nextstation", delay: 0 }, { name: "td6", delay: 2 }]
        spawnflags: 1
    }

    ScriptedSentence {
        targetname: "sent_nextstation"
        position: Qt.vector3d(-12.92, 0.6, -20.16)
        entity: "nextstationsci"
        sentence: "!SC_NEXTSTATION"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 9
        soundLength: 3.4
        spawnflags: 5
    }

    MultiManager {
        targetname: "duck-jumpmm"
        position: Qt.vector3d(-6.16, 0.32, -20.88)
        targets: [{ name: "cjump_off", delay: 14.5 }, { name: "cjumphole", delay: 11 }, { name: "crouchtalkon", delay: 0 }, { name: "sent_pipeduck", delay: 0 }, { name: "td6", delay: 0 }]
        spawnflags: 1
    }

    ScriptedSentence {
        targetname: "sent_pipeduck"
        position: Qt.vector3d(-6.4, 0.6, -20.88)
        entity: "cjumper"
        sentence: "!HOLO_PIPEDUCK"
        duration: 10
        radius: 5.12
        soundLength: 16.6
    }

    AmbientGeneric {
        targetname: "sent_nicejob"
        position: Qt.vector3d(-6.36, 0.6, -10.56)
        message: "holo/tr_holo_nicejob.wav"
        soundLength: 1
        health: 9
        spawnflags: 49
    }

    MultiManager {
        targetname: "td7mm"
        position: Qt.vector3d(-6.12, 0.32, -10.56)
        targets: [{ name: "sent_nicejob", delay: 0 }, { name: "td7", delay: 0 }]
        spawnflags: 1
    }

    Wall {
        body: map.model_129
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_130
        target: "intromm2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(15.26, -0.32, 13.75)
        maxs: Qt.vector3d(15.38, -0.14, 13.85)
    }

    Light {
        targetname: "butlight"
        position: Qt.vector3d(15.36, -0.18, 13.8)
        style: 52
        spawnflags: 1
    }

    MultiManager {
        targetname: "genholomm"
        position: Qt.vector3d(3.4, -0.07, 12.72)
        targets: []
    }

    Wall {
        body: map.model_131
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_132
        target: "sent_move"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(3.35, -0.16, 13.74)
        maxs: Qt.vector3d(3.47, 0.02, 13.84)
    }

    Wall {
        body: map.model_133
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_134
        target: "mm_fourjump2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 23
        sounds: 9
        master: "jumpmaster"
        spawnflags: 1
        mins: Qt.vector3d(-9.54, -0.16, -4.39)
        maxs: Qt.vector3d(-9.42, 0.02, -4.29)
    }

    Hologram {
        targetname: "duckholo"
        position: Qt.vector3d(-22.6, -0.08, -9.16)
        eulerRotation: Qt.vector3d(0, 180, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Wall {
        body: map.model_135
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_136
        target: "sent_duck"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-22.63, -0.16, -8.94)
        maxs: Qt.vector3d(-22.53, 0.02, -8.82)
    }

    Hologram {
        targetname: "duckjumpholo"
        position: Qt.vector3d(-18.68, -0.08, -23.36)
        eulerRotation: Qt.vector3d(0, 99, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Wall {
        body: map.model_137
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_138
        target: "sent_jduck"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-19.04, -0.16, -23.41)
        maxs: Qt.vector3d(-18.92, 0.02, -23.31)
    }

    Render {
        targetname: "crouchtalkon"
        target: "cjumper"
        position: Qt.vector3d(-6.42, -0.2, -19.58)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        rendercolor: "#000000"
    }

    ScriptedSequence {
        targetname: "cjumphole"
        position: Qt.vector3d(-7, -0.08, -19.04)
        entity: "cjumper"
        play: "cjump_hole"
        moveTo: 1
        radius: 5.12
        angle: 180
        spawnflags: 4
    }

    MultiManager {
        targetname: "mm_cjump"
        position: Qt.vector3d(-6.96, 0.36, -19.64)
        targets: [{ name: "crouchtalk", delay: 0 }, { name: "crouchtalkon", delay: 0 }, { name: "cjump_off", delay: 11.5 }, { name: "cjumphole", delay: 8 }]
    }

    Render {
        targetname: "cjump_off"
        target: "cjumper"
        position: Qt.vector3d(-6.1, -0.2, -19.58)
        rendermode: 2
        renderamt: 0
        renderfx: 6
        rendercolor: "#000000"
    }

    Hologram {
        targetname: "cjumper"
        position: Qt.vector3d(-6.28, -0.08, -20.14)
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    ScriptedSequence {
        targetname: "crouchtalk"
        position: Qt.vector3d(-6.28, -0.08, -20.14)
        entity: "cjumper"
        play: "crouch_hole"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 4
    }

    Wall {
        body: map.model_139
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_140
        target: "duck-jumpmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-5.79, -0.16, -19.96)
        maxs: Qt.vector3d(-5.69, 0.02, -19.84)
    }

    MultiManager {
        targetname: "duck-jumpreplaymm"
        position: Qt.vector3d(-5.74, 0.32, -19.74)
        targets: [{ name: "cjump_off2", delay: 5 }, { name: "crouchtalkon2", delay: 0 }, { name: "cjumphole", delay: 1 }]
        spawnflags: 1
    }

    Render {
        targetname: "cjump_off2"
        target: "cjumper"
        position: Qt.vector3d(-6.1, -0.2, -19.24)
        rendermode: 2
        renderamt: 0
        renderfx: 6
        rendercolor: "#000000"
    }

    Render {
        targetname: "crouchtalkon2"
        target: "cjumper"
        position: Qt.vector3d(-6.42, -0.2, -19.24)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        rendercolor: "#000000"
    }

    Hologram {
        targetname: "genmona"
        position: Qt.vector3d(3.16, -0.08, 13.8)
        eulerRotation: Qt.vector3d(0, -88, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    EnvSound {
        position: Qt.vector3d(18.44, 0.04, 13.8)
        radius: 1.28
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(12.72, 0.04, 13.8)
        radius: 1.28
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(11.24, 0.04, 13.8)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(7.08, 0.04, 13.8)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(5.96, 0.04, 13.8)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(4.84, 0.04, 13.8)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(4.04, 0.04, 13.8)
        radius: 1.28
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(3.64, 0.04, 8.88)
        radius: 1.28
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(3.64, 0.04, 7.68)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(1.2, 0.04, 6.28)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-0.08, 0.04, 6.32)
        radius: 1.28
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(-5.64, 0.04, 0.4)
        radius: 1.28
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(-5.68, 0.04, -0.88)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-5.68, 0.04, -2.28)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-8.12, 0.04, -4.92)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-9, 0.04, -4.92)
        radius: 1.28
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-4.48, 0.04, -8.84)
        radius: 1.28
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-3.72, 0.36, -8.84)
        radius: 1.28
        roomtype: 27
    }

    Rat {
        target: "ratpath1"
        position: Qt.vector3d(-7.12, 1.36, 4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(2.28, -1.68, 8.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(3.24, -1.68, 8.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Rat {
        target: "rat2path"
        position: Qt.vector3d(1.24, 1.84, 9.56)
        eulerRotation: Qt.vector3d(0, -177, 0)
    }

    Scientist {
        targetname: "hardlysci"
        position: Qt.vector3d(-19.72, 0.48, -14.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        modelBody: 1
        spawnflags: 258
    }

    ScriptedSentence {
        targetname: "sent_hardlynoticed"
        position: Qt.vector3d(-19.76, 0.48, -15.6)
        entity: "hardlysci"
        sentence: "!SC_HARDLYNOTICE"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        attenuation: 3
        volume: 9
        soundLength: 4.5
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "sent_button"
        position: Qt.vector3d(14.84, -0.04, 12.76)
        entity: "intromona"
        sentence: "!HOLO_BUTTON"
        duration: 4
        radius: 5.12
        soundLength: 5.6
    }

    MultiManager {
        targetname: "intromm2"
        position: Qt.vector3d(14.64, -0.04, 13.28)
        targets: [{ name: "sent_button", delay: 14.5 }, { name: "sent_intro", delay: 0 }, { name: "intro", delay: 0.5 }]
    }

    Sprite {
        targetname: "butsprite"
        position: Qt.vector3d(15.34, -0.12, 13.76)
        source: "sprites/flare6.png"
        frameCount: 20
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 110
        rendercolor: "#000000"
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "quadjump2"
        position: Qt.vector3d(-9.64, -0.08, -5.32)
        entity: "quadtalker"
        play: "troom_quadjump"
        moveTo: 4
        radius: 15
        angle: 90
        spawnflags: 4
    }

    OnceTrigger {
        body: map.model_141
        target: "MOVETEXT"
    }

    OnceTrigger {
        body: map.model_142
        target: "BUTTONTEXT"
    }

    OnceTrigger {
        body: map.model_143
        target: "JUMPTEXT"
    }

    OnceTrigger {
        body: map.model_144
        target: "DUCKTEXT"
    }

    OnceTrigger {
        body: map.model_145
        target: "COMBOTEXT"
    }

    OnceTrigger {
        body: map.model_146
        target: "DUCKJUMPTEXT"
    }

    InfoDecal {
        position: Qt.vector3d(-5.62, -0.44, -4.9)
        source: "decals/_turn2c.png"
    }

    RotatingDoor {
        body: map.model_147
        targetname: "waterout"
        position: Qt.vector3d(-6.48, 0.04, 7.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 100
        wait: 4
        movesnd: 9
        stopsnd: 8
        lockedSound: 12
        unlockedSound: 13
    }

    Ladder {
        brush: map.model_148
        mins: Qt.vector3d(-7.8, -3.84, 6.76)
        maxs: Qt.vector3d(-7.76, 0.48, 7.08)
    }

    Illusionary {
        body: map.model_149
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(-4.56, -2.72, 6.67)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    MultipleTrigger {
        body: map.model_150
        target: "waterout"
        wait: 10
    }

    Wall {
        body: map.model_151
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HurtTrigger {
        body: map.model_152
        dmg: 99999
        damagetype: 32
    }

    HurtTrigger {
        body: map.model_153
        dmg: 99999
        damagetype: 32
    }

    Message {
        targetname: "MOVETEXT"
        position: Qt.vector3d(18.24, 0.32, 13.44)
        message: "HZMOVE"
    }

    Message {
        targetname: "BUTTONTEXT"
        position: Qt.vector3d(15.68, 0.32, 13.12)
        message: "HZBUTTON1"
    }

    Message {
        targetname: "JUMPTEXT"
        position: Qt.vector3d(-9.28, 0.32, -5.76)
        message: "HZJUMP"
    }

    Message {
        targetname: "DUCKTEXT"
        position: Qt.vector3d(-21.76, 0, -9.28)
        message: "HZDUCK"
    }

    Message {
        targetname: "COMBOTEXT"
        position: Qt.vector3d(-18.88, 0, -22.4)
        message: "HZCOMBO"
    }

    Message {
        targetname: "DUCKJUMPTEXT"
        position: Qt.vector3d(-6.72, 0, -19.52)
        message: "HZDUCKJUMP"
    }

    OnceTrigger {
        body: map.model_154
        target: "td2"
    }

    MultiSource {
        targetname: "jumpmaster"
        position: Qt.vector3d(-9.68, 0, -4.32)
    }

    OnceTrigger {
        body: map.model_155
        target: "td2mm"
    }

    PathCorner {
        targetname: "rat2path"
        target: "rat2path01"
        position: Qt.vector3d(1.12, 1.8, 9.56)
    }

    PathCorner {
        targetname: "rat2path01"
        target: "rat2path02"
        position: Qt.vector3d(1.12, 1.8, 15.72)
    }

    PathCorner {
        targetname: "rat2path02"
        target: "rat2path03"
        position: Qt.vector3d(4.32, 1.8, 15.72)
    }

    PathCorner {
        targetname: "rat2path03"
        target: "rat2path04"
        position: Qt.vector3d(1.12, 1.8, 15.72)
    }

    PathCorner {
        targetname: "ratpath1"
        target: "ratpath101"
        position: Qt.vector3d(-7.16, 1.36, 4.44)
    }

    PathCorner {
        targetname: "ratpath101"
        position: Qt.vector3d(-7.16, 1.36, 3.16)
    }
}
