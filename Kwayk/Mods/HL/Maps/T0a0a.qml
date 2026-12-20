import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Hazard Course"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/t0a0a/maps/lightmap.png")
    }

    Assets.T0a0a_map {
        id: map
    }

    Assets.T0a0a_map_hull0 {
        id: hull
    }

    Assets.T0a0a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/t0a0a/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: view.camera.position.z < -6 ? "#182608" : "#252834"
        fogDensity: 0.32
    }

    ChangeLevelTrigger {
        body: map.model_1
        nextMap: "t0a0"
        landmark: "t0a0t0a0a"
    }

    InfoLandmark {
        targetname: "t0a0t0a0a"
        position: Qt.vector3d(-3.24, 0.52, -8.84)
    }

    InfoDecal {
        position: Qt.vector3d(-4.72, -0.44, -8.83)
        source: "decals/_arrow2b.png"
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Player {
        id: player
        position: Qt.vector3d(-1.76, 0.04, -5.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-2.11, 2.18, -3.34)
        maxs: Qt.vector3d(-1.41, 3.18, -3.26)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_7
        mins: Qt.vector3d(-1.92, -0.36, -4.24)
        maxs: Qt.vector3d(-1.6, 2.08, -4.2)
    }

    Illusionary {
        body: map.model_8
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_10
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

    Ladder {
        brush: map.model_12
        mins: Qt.vector3d(-4.68, 0.08, -1.44)
        maxs: Qt.vector3d(-4.64, 1.68, -1.12)
    }

    Illusionary {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_14
        mins: Qt.vector3d(-12.72, 0.08, -1.12)
        maxs: Qt.vector3d(-12.68, 1.68, -0.8)
    }

    Glow {
        position: Qt.vector3d(-7.44, 3.16, -0.01)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-15.8, 3.16, -0.01)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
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

    LightSpot {
        targetname: "holo1light"
        position: Qt.vector3d(-16.68, 2.99, 5)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "holo1light"
        position: Qt.vector3d(-16.68, 1.91, 5)
        style: 32
        spawnflags: 1
    }

    LongjumpItem {
        position: Qt.vector3d(-16.68, 2.2, 5.92)
    }

    Hologram {
        targetname: "module"
        position: Qt.vector3d(-16.68, 2.28, 5)
        eulerRotation: Qt.vector3d(0, 90, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Render {
        targetname: "module_on"
        target: "module"
        position: Qt.vector3d(-16.12, 1.88, 5)
        rendermode: 0
        renderamt: 180
        renderfx: 15
        rendercolor: "#000000"
        spawnflags: 12
    }

    Render {
        targetname: "module_off"
        target: "module"
        position: Qt.vector3d(-16.12, 1.88, 4.68)
        rendermode: 0
        renderamt: 0
        renderfx: 6
        rendercolor: "#000000"
        spawnflags: 14
    }

    ScriptedSequence {
        targetname: "longjump2"
        position: Qt.vector3d(-10.12, 3.08, 5.56)
        entity: "longjumper"
        play: "longjump"
        moveTo: 2
        radius: 5.12
        angle: 270
        spawnflags: 4
    }

    InfoDecal {
        position: Qt.vector3d(-9.92, 3.32, 4.92)
        source: "decals/_arrow2b.png"
        spawnflags: 2048
    }

    Hologram {
        targetname: "longjumper"
        position: Qt.vector3d(-10.12, 3.44, 5.56)
        eulerRotation: Qt.vector3d(0, -90, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    MultiManager {
        targetname: "mm_longjump"
        position: Qt.vector3d(-10, 3.32, 5.48)
        targets: [{ name: "ljumpoff", delay: 3 }, { name: "ljumpon", delay: 0 }, { name: "longjump2", delay: 0 }]
    }

    Illusionary {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_19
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

    Wall {
        body: map.model_21
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_23
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_24
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_28
        mins: Qt.vector3d(-15.92, 1.68, 5.96)
        maxs: Qt.vector3d(-15.88, 2.72, 6.28)
    }

    Illusionary {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_30
        mins: Qt.vector3d(-9.08, 1.48, 4.8)
        maxs: Qt.vector3d(-9.04, 2.72, 5.12)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_34
        mins: Qt.vector3d(-0.4, 1.48, 6.68)
        maxs: Qt.vector3d(-0.08, 2.72, 6.72)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_36
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(1.32, 3, 7.35)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(1.36, 3, 5.11)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    MultiManager {
        targetname: "jmodule"
        position: Qt.vector3d(-16.64, 2.4, 6.16)
        targets: [{ name: "modsprite", delay: 10 }, { name: "sent_longjump", delay: 0 }, { name: "holo1light", delay: 0 }, { name: "module_off", delay: 15 }, { name: "module_on", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_37
        target: "jmodule"
    }

    LightSpot {
        targetname: "holo1light"
        position: Qt.vector3d(-16.68, 2.99, 5.92)
        style: 32
        spawnflags: 1
    }

    LightSpot {
        targetname: "holo1light"
        position: Qt.vector3d(-10.12, 3.91, 5.56)
        style: 32
        spawnflags: 1
    }

    Train {
        body: map.model_38
        targetname: "floathumanlift"
        target: "floathumanlift1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1.2
        dmg: 1
        movesnd: 6
        stopsnd: 3
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(15.32, -1.36, 0.08)
        maxs: Qt.vector3d(16.52, 0.24, 1.84)
    }

    PathCorner {
        targetname: "floathumanlift1"
        target: "floathumanlift2"
        position: Qt.vector3d(15.92, -0.64, 0.96)
        spawnflags: 1
    }

    PathCorner {
        targetname: "floathumanlift2"
        target: "floathumanlift1"
        position: Qt.vector3d(15.92, 2, 0.96)
        spawnflags: 1
    }

    Button {
        body: map.model_39
        target: "liftmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(16.52, -0.8, 0.9)
        maxs: Qt.vector3d(16.56, -0.6, 1.02)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(18.41, -1.52, 0.61)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(18.17, -1.51, 1.48)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(19.45, -1.52, 0.47)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(19.65, -1.51, 1.4)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(21.36, -0.81, -0.84)
        source: "decals/_bloodhand2.png"
    }

    Illusionary {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_44
        mins: Qt.vector3d(11.44, -1.52, 0.8)
        maxs: Qt.vector3d(11.48, 3.16, 1.12)
    }

    InfoDecal {
        position: Qt.vector3d(18.7, -1.52, 0.94)
        source: "decals/_target2.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.94, 1.4, 0.96)
        source: "decals/_arrow2a.png"
    }

    HealthCharger {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(25.16, -1.12, -8.6)
        maxs: Qt.vector3d(25.48, -0.64, -8.52)
    }

    ScriptedSequence {
        targetname: "medkit"
        position: Qt.vector3d(26.08, -1.15, -8.2)
        entity: "sc2"
        play: "healthkit"
        radius: 5.12
        angle: 180
        spawnflags: 4
    }

    Render {
        targetname: "medkit"
        target: "sc2"
        position: Qt.vector3d(25.96, -0.55, -7.56)
        rendermode: 0
        renderamt: 180
        renderfx: 15
        rendercolor: "#000000"
        spawnflags: 12
    }

    Render {
        targetname: "medkit_off"
        target: "sc2"
        position: Qt.vector3d(25.96, -0.55, -7.24)
        rendermode: 0
        renderamt: 0
        renderfx: 6
        rendercolor: "#000000"
        spawnflags: 14
    }

    MultiManager {
        targetname: "mm_medkit"
        position: Qt.vector3d(25.8, -1.19, -7.8)
        targets: [{ name: "medsprite", delay: 6.5 }, { name: "sent_medkit", delay: 0 }, { name: "td8", delay: 18.5 }, { name: "td8l", delay: 18 }, { name: "medhololight", delay: 0 }]
    }

    Hologram {
        targetname: "sc2"
        position: Qt.vector3d(26.08, -0.79, -8.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    LightSpot {
        targetname: "medhololight"
        position: Qt.vector3d(26.08, -0.21, -8.2)
        style: 33
        spawnflags: 1
    }

    LightSpot {
        targetname: "medhololight"
        position: Qt.vector3d(26.08, -1.29, -8.2)
        style: 33
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_46
        target: "mm_medkit"
    }

    LightSpot {
        targetname: "medhololight"
        position: Qt.vector3d(25.32, -0.21, -8.48)
        style: 33
        spawnflags: 1
    }

    Illusionary {
        body: map.model_47
        solid: true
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

    MultiManager {
        targetname: "mm_medkit2"
        position: Qt.vector3d(26.36, -1.19, -7.8)
        targets: [{ name: "sent_medkit", delay: 0 }]
    }

    Light {
        targetname: "medhololight"
        position: Qt.vector3d(25.32, -0.88, -8.4)
        style: 33
        spawnflags: 1
    }

    Glow {
        position: Qt.vector3d(23.28, 0.84, -4.57)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(25.52, 0.84, -4.57)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(27.8, 0.84, -4.57)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Light {
        targetname: "td8"
        position: Qt.vector3d(27.6, -0.64, -7.24)
        style: 34
        spawnflags: 1
    }

    Door {
        body: map.model_49
        targetname: "td8"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(27.68, -1.52, -7.72)
        maxs: Qt.vector3d(27.76, -0.56, -6.76)
    }

    Wall {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_51
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_57
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_58
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_59
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(15.82, -3.98, -13.97)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(12.42, -3.98, -13.97)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(19.14, -3.98, -13.97)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(22.47, -3.5, -12.42)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Ladder {
        brush: map.model_60
        mins: Qt.vector3d(19.16, -4.64, -11.12)
        maxs: Qt.vector3d(19.48, -1.76, -11.08)
    }

    Illusionary {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(16.31, -0.4, -18.32)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(14.07, -0.4, -18.32)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Wall {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MomentaryRotatingButton {
        body: map.model_64
        targetname: "momwheel"
        target: "momentary"
        position: Qt.vector3d(20.28, -1.07, -13.58)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 115
        speed: 35
        returnspeed: 5
        sounds: 21
        spawnflags: 17
        renderamt: 255
        mins: Qt.vector3d(-1.32, -0.85, -0.64)
        maxs: Qt.vector3d(1.32, 3.07, 0.64)
    }

    MomentaryRotatingButton {
        body: map.model_65
        targetname: "momwheel"
        target: "momentary"
        position: Qt.vector3d(21.33, -1.29, -10.87)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 115
        speed: 35
        returnspeed: 5
        sounds: 21
        spawnflags: 80
        mins: Qt.vector3d(-0.11, -0.11, -0.01)
        maxs: Qt.vector3d(0.11, 0.11, 0.01)
    }

    MomentaryDoor {
        body: map.model_66
        targetname: "momentary"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        mins: Qt.vector3d(18.72, -6.16, -12.44)
        maxs: Qt.vector3d(21.76, -6, -12.36)
    }

    Pushable {
        body: map.model_67
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_69
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_70
        nextMap: "t0a0b1"
        landmark: "t0a0at0a0b"
    }

    InfoLandmark {
        targetname: "t0a0at0a0b"
        position: Qt.vector3d(14.64, -0.36, -18.36)
    }

    OnceTrigger {
        body: map.model_71
        target: "laddermm"
    }

    MultiManager {
        targetname: "laddermm"
        position: Qt.vector3d(-2.04, 0.36, -6.08)
        targets: [{ name: "sent_ladder", delay: 0 }]
    }

    ScriptedSentence {
        targetname: "sent_ladder"
        position: Qt.vector3d(-2.04, 0.36, -5.88)
        entity: "ladderholo"
        sentence: "!HOLO_LADDER"
        duration: 5
        radius: 5.12
        soundLength: 7.8
    }

    ScriptedSentence {
        targetname: "sent_3jumps"
        position: Qt.vector3d(-3.8, 2.08, 0.4)
        entity: "3jumpholo"
        sentence: "!HOLO_3JUMPS"
        duration: 12
        radius: 5.12
        soundLength: 12.6
    }

    OnceTrigger {
        body: map.model_72
        target: "sent_3jumps"
    }

    OnceTrigger {
        body: map.model_73
        target: "sent_keeptrying"
    }

    AmbientGeneric {
        targetname: "sent_keeptrying"
        position: Qt.vector3d(-5.28, 2.08, 1.08)
        message: "holo/tr_holo_keeptrying.wav"
        soundLength: 1.7
        health: 9
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "sent_fallshort"
        position: Qt.vector3d(-13.68, 2.08, 1.08)
        message: "holo/tr_holo_fallshort.wav"
        soundLength: 3.6
        health: 9
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_74
        target: "sent_fallshort"
    }

    AmbientGeneric {
        targetname: "sent_greatwork"
        position: Qt.vector3d(-18.76, 2.08, 0.52)
        message: "holo/tr_holo_greatwork.wav"
        soundLength: 4.4
        health: 9
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_75
        target: "sent_greatwork"
    }

    ScriptedSentence {
        targetname: "sent_longjump"
        position: Qt.vector3d(-16.84, 2.08, 6.16)
        entity: "module"
        sentence: "!HOLO_LONGJUMP"
        duration: 21
        radius: 5.12
        soundLength: 14.4
    }

    AmbientGeneric {
        targetname: "sent_nicejob2"
        position: Qt.vector3d(-4.6, 2.88, 5.76)
        message: "holo/tr_holo_nicejob.wav"
        soundLength: 1
        health: 9
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_76
        target: "sent_nicejob2"
    }

    ScriptedSentence {
        targetname: "sent_startlift"
        position: Qt.vector3d(12.76, -1.4, 1.2)
        entity: "towerholo"
        sentence: "!HOLO_STARTLIFT"
        duration: 5
        radius: 5.12
        volume: 10
        soundLength: 5.1
    }

    OnceTrigger {
        body: map.model_77
        target: "elemm"
    }

    AmbientGeneric {
        targetname: "sent_jumpdown"
        position: Qt.vector3d(17.2, 1.56, 1.28)
        message: "holo/tr_holo_jumpdown.wav"
        soundLength: 12.6
        health: 9
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_78
        target: "sent_jumpdown"
    }

    ScriptedSentence {
        targetname: "sent_medkit"
        position: Qt.vector3d(25.52, -1.2, -7.8)
        entity: "sc2"
        sentence: "!HOLO_MEDKIT"
        duration: 18
        radius: 5.12
        volume: 10
        soundLength: 18.1
    }

    ScriptedSentence {
        targetname: "sent_spinbridge"
        position: Qt.vector3d(19.36, -1.4, -9.64)
        entity: "momholo"
        sentence: "!HOLO_SPINBRIDGE"
        duration: 7
        radius: 5.12
        soundLength: 4.4
    }

    OnceTrigger {
        body: map.model_79
        target: "mommm"
    }

    OnceTrigger {
        body: map.model_80
        target: "sent_fantastic"
    }

    AmbientGeneric {
        targetname: "sent_fantastic"
        position: Qt.vector3d(20, -1.4, -17.96)
        message: "holo/tr_holo_fantastic.wav"
        soundLength: 1.1
        health: 9
        spawnflags: 49
    }

    HealthCharger {
        body: map.model_81
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(18.52, -1.32, -9.88)
        maxs: Qt.vector3d(18.6, -0.84, -9.56)
    }

    InfoDecal {
        position: Qt.vector3d(-17.8, 3.56, 0.55)
        source: "decals/_med%23s1.png"
    }

    Light {
        targetname: "3jumpa"
        position: Qt.vector3d(-17.76, 3.54, 0.56)
        style: 35
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "3jumpa"
        position: Qt.vector3d(-7.16, 2.88, 0)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "3jumpb"
        position: Qt.vector3d(-11.48, 2.88, 0)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    AmbientGeneric {
        targetname: "3jumpc"
        position: Qt.vector3d(-15.44, 2.88, 0)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    Light {
        targetname: "3jumpb"
        position: Qt.vector3d(-17.76, 3.54, 0)
        style: 36
        spawnflags: 1
    }

    Light {
        targetname: "3jumpc"
        position: Qt.vector3d(-17.76, 3.54, -0.56)
        style: 37
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-17.8, 3.56, 0)
        source: "decals/_med%23s2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-17.8, 3.56, -0.57)
        source: "decals/_med%23s3.png"
    }

    OnceTrigger {
        body: map.model_82
        target: "3jumpa"
    }

    OnceTrigger {
        body: map.model_83
        target: "3jumpb"
    }

    OnceTrigger {
        body: map.model_84
        target: "3jumpc"
    }

    InfoDecal {
        position: Qt.vector3d(-5.06, 4.48, 5.53)
        source: "decals/_med%23s1.png"
    }

    Light {
        targetname: "ljump1"
        position: Qt.vector3d(-5.1, 4.46, 5.52)
        style: 38
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "ljump1"
        position: Qt.vector3d(-5.68, 3.8, 5.52)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    OnceTrigger {
        body: map.model_85
        target: "ljump1"
    }

    InfoDecal {
        position: Qt.vector3d(21.3, 0.44, 0.65)
        source: "decals/_med%23s1.png"
    }

    Light {
        targetname: "tower1"
        position: Qt.vector3d(21.26, 0.42, 0.64)
        style: 39
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "tower1"
        position: Qt.vector3d(20.92, -0.24, 0.64)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "tower2"
        position: Qt.vector3d(20.92, -0.24, 1.32)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 56
    }

    Light {
        targetname: "tower2"
        position: Qt.vector3d(21.26, 0.46, 1.32)
        style: 40
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(21.3, 0.44, 1.34)
        source: "decals/_med%23s2.png"
    }

    OnceTrigger {
        body: map.model_86
        target: "tower1"
    }

    OnceTrigger {
        body: map.model_87
        target: "tower2"
    }

    AmbientGeneric {
        targetname: "mom1"
        position: Qt.vector3d(20.4, -0.48, -16.64)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 56
    }

    InfoDecal {
        position: Qt.vector3d(20.41, 0.2, -17.02)
        source: "decals/_med%23s1.png"
    }

    Light {
        targetname: "mom1"
        position: Qt.vector3d(20.4, 0.18, -16.98)
        style: 41
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_88
        target: "mom1"
    }

    Button {
        body: map.model_89
        target: "laddermm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-1.45, -0.08, -5.76)
        maxs: Qt.vector3d(-1.35, 0.1, -5.64)
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "ladderholo"
        position: Qt.vector3d(-1.44, 0, -5.28)
        eulerRotation: Qt.vector3d(0, 21, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Button {
        body: map.model_91
        target: "sent_3jumps"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-3.68, 1.96, 0.65)
        maxs: Qt.vector3d(-3.56, 2.14, 0.75)
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "3jumpholo"
        position: Qt.vector3d(-4, 2.04, 0.68)
        eulerRotation: Qt.vector3d(0, -73, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Button {
        body: map.model_93
        target: "jmodule2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-17.28, 1.96, 5.47)
        maxs: Qt.vector3d(-17.16, 2.14, 5.57)
    }

    Wall {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_95
        target: "sent_startlift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(13.32, -1.24, 0.31)
        maxs: Qt.vector3d(13.44, -1.06, 0.41)
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "towerholo"
        position: Qt.vector3d(13.68, -1.16, 0.36)
        eulerRotation: Qt.vector3d(0, 105, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Button {
        body: map.model_97
        target: "mm_medkit2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(26.03, -1.24, -7.72)
        maxs: Qt.vector3d(26.13, -1.06, -7.6)
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_99
        target: "sent_spinbridge"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(19.63, -1.48, -9.44)
        maxs: Qt.vector3d(19.73, -1.3, -9.32)
    }

    Wall {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "momholo"
        position: Qt.vector3d(19.68, -1.4, -9.66)
        eulerRotation: Qt.vector3d(0, -152, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    EnvSound {
        position: Qt.vector3d(-1.88, 0.36, -8.8)
        radius: 1.28
        roomtype: 27
    }

    EnvSound {
        position: Qt.vector3d(-1.76, 0.36, -6.84)
        radius: 0.52
        roomtype: 27
    }

    EnvSound {
        position: Qt.vector3d(-1.76, 0.36, -6.08)
        radius: 1.28
        roomtype: 26
    }

    EnvSound {
        position: Qt.vector3d(-1.76, 2.64, -3.8)
        radius: 1.28
        roomtype: 26
    }

    EnvSound {
        position: Qt.vector3d(-1.76, 2.68, -2.6)
        radius: 1.28
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-4.44, 2.68, -1.28)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-6.32, 2.08, 0)
        radius: 1.28
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(-4.88, 2.08, -0.04)
        radius: 0.64
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(-18.28, 2.68, 0)
        radius: 1.28
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-16.8, 2.08, 0)
        radius: 1.28
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(-20.68, 2.68, 1.36)
        radius: 1.28
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(-20.64, 2.68, 2.76)
        radius: 1.28
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(-19.04, 2.68, 5.48)
        radius: 1.28
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(1.32, 2.48, 9.08)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(1.32, 2.48, 8.12)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(1.4, 2.48, 3.68)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(1.4, 2.48, 2.72)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(8.32, 2.48, 0.88)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(9.6, 2.48, 0.96)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(11.12, 1.4, 0.96)
        radius: 1.28
        roomtype: 27
    }

    EnvSound {
        position: Qt.vector3d(11.12, -0.16, 0.96)
        radius: 0.64
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(20.88, -0.84, 1)
        radius: 0.64
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(22, -0.84, 1)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(20.24, -2.48, -5.44)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(20.24, -1.8, -7.36)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(18.44, -1.24, -18.28)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(16.88, -1.24, -18.28)
        radius: 0.64
        roomtype: 2
    }

    Button {
        body: map.model_101
        target: "mm_longjump"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(-10.12, 3, 5.19)
        maxs: Qt.vector3d(-10, 3.18, 5.29)
    }

    Wall {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_103
        targetname: "fallcrate3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(17.52, -1.52, -0.8)
        maxs: Qt.vector3d(18.48, -0.24, 0.16)
    }

    Breakable {
        body: map.model_104
        targetname: "fallcrate2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 100
        material: 1
        mins: Qt.vector3d(16.96, -1.52, 1.96)
        maxs: Qt.vector3d(17.92, -0.24, 2.92)
    }

    Breakable {
        body: map.model_105
        targetname: "fallcrate1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 125
        material: 1
        mins: Qt.vector3d(18.28, -1.52, 1.72)
        maxs: Qt.vector3d(19.24, -0.56, 2.68)
    }

    OnceTrigger {
        body: map.model_106
        target: "fallcrate1"
    }

    OnceTrigger {
        body: map.model_107
        target: "fallcrate2"
    }

    OnceTrigger {
        body: map.model_108
        target: "fallcrate3"
    }

    Illusionary {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    EnvSound {
        position: Qt.vector3d(-17.84, 2.68, 5.48)
        radius: 1.28
        roomtype: 12
    }

    OnceTrigger {
        body: map.model_110
        target: "mm_longjump"
    }

    Wall {
        body: map.model_111
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_112
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-1.77, 1.68, 0)
        source: "decals/_turn2b.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.81, 0.09, -1.87)
        source: "decals/_arrow2b.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.8, 0.09, 1.79)
        source: "decals/_arrow2b.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.4, 0.09, 1.85)
        source: "decals/_arrow2b.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.41, 0.09, -1.81)
        source: "decals/_arrow2b.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.29, 2.72, 5.55)
        source: "decals/_turn1c.png"
    }

    InfoDecal {
        position: Qt.vector3d(-0.32, 1.68, 9.07)
        source: "decals/_turn2a.png"
    }

    Light {
        targetname: "tower2"
        position: Qt.vector3d(24, -0.64, 0.96)
        style: 40
        spawnflags: 1
    }

    Door {
        body: map.model_113
        targetname: "tower2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(24.08, -1.52, 0.48)
        maxs: Qt.vector3d(24.16, -0.56, 1.44)
    }

    MultiManager {
        targetname: "jmodule2"
        position: Qt.vector3d(-16.44, 2.4, 6.16)
        targets: [{ name: "LJUMPTEXT", delay: 0.5 }, { name: "sent_longjump", delay: 0 }, { name: "module_off", delay: 15 }, { name: "module_on", delay: 0 }]
    }

    Light {
        targetname: "ladderdone"
        position: Qt.vector3d(-1.76, 3.62, -3.82)
        style: 42
        spawnflags: 1
    }

    InfoDecal {
        position: Qt.vector3d(-1.77, 3.64, -3.78)
        source: "decals/_med%23s1.png"
    }

    AmbientGeneric {
        targetname: "ladderdone"
        position: Qt.vector3d(-1.76, 2.96, -4)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    Cockroach {
        position: Qt.vector3d(30.48, -3.08, -9.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(30.8, -3.08, -9.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        targetname: "medsprite"
        position: Qt.vector3d(25.44, -0.72, -8.48)
        source: "sprites/flare6.png"
        frameCount: 20
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 110
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "momsprite"
        position: Qt.vector3d(21.36, -1.2, -10.8)
        source: "sprites/flare6.png"
        frameCount: 20
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 110
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "mommm"
        position: Qt.vector3d(19.88, -1.34, -9.32)
        targets: [{ name: "momsprite", delay: 2.5 }, { name: "sent_spinbridge", delay: 0 }]
    }

    Sprite {
        targetname: "elesprite"
        position: Qt.vector3d(16.48, -0.64, 0.96)
        source: "sprites/flare6.png"
        frameCount: 20
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 110
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "elemm"
        position: Qt.vector3d(13.32, -1.1, 0.56)
        targets: [{ name: "sent_startlift", delay: 0 }, { name: "elesprite", delay: 2 }]
    }

    Sprite {
        targetname: "modsprite"
        position: Qt.vector3d(-16.76, 2.4, 5.92)
        source: "sprites/flare6.png"
        frameCount: 20
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 110
        rendercolor: "#000000"
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_114
        target: "ladderdone"
    }

    OnceTrigger {
        body: map.model_115
        target: "LADDERTEXT"
    }

    OnceTrigger {
        body: map.model_116
        target: "LJUMPTEXT"
    }

    OnceTrigger {
        body: map.model_117
        target: "LJUMPTEXT"
    }

    OnceTrigger {
        body: map.model_118
        target: "LADDERTEXT"
    }

    OnceTrigger {
        body: map.model_119
        target: "BUTTONTEXT"
    }

    OnceTrigger {
        body: map.model_120
        target: "MEDKITTEXT"
    }

    OnceTrigger {
        body: map.model_121
        target: "MOMENTTEXT"
    }

    Wall {
        body: map.model_122
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_123
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-11.59, 1.68, -0.01)
        source: "decals/_arrow2a.png"
    }

    Render {
        targetname: "ljumpon"
        target: "longjumper"
        position: Qt.vector3d(-10.44, 3.14, 5.28)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        rendercolor: "#000000"
    }

    Render {
        targetname: "ljumpoff"
        target: "longjumper"
        position: Qt.vector3d(-10.76, 3.14, 5.28)
        rendermode: 2
        renderamt: 0
        renderfx: 6
        rendercolor: "#000000"
    }

    HurtTrigger {
        body: map.model_124
        dmg: 350
        damagetype: 32
    }

    WallToggle {
        body: map.model_125
        targetname: "block"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(15.2, -1.32, 0.04)
        maxs: Qt.vector3d(15.28, 0.04, 1.88)
    }

    MultiManager {
        targetname: "liftmm"
        position: Qt.vector3d(16.48, -0.64, 1.12)
        targets: [{ name: "floathumanlift", delay: 0 }, { name: "block", delay: 0 }]
        spawnflags: 2
    }

    Message {
        targetname: "LADDERTEXT"
        position: Qt.vector3d(-1.92, 0.64, -5.12)
        message: "HZLADDER"
    }

    Message {
        targetname: "LJUMPTEXT"
        position: Qt.vector3d(-16.36, 2.56, 5.76)
        message: "HZLJUMP"
    }

    Message {
        targetname: "LADDERTEXT"
        position: Qt.vector3d(9.92, 2.24, 0.64)
        message: "HZLADDER"
    }

    Message {
        targetname: "BUTTONTEXT"
        position: Qt.vector3d(14.4, -0.64, 2.56)
        message: "HZBUTTON2"
    }

    Message {
        targetname: "MEDKITTEXT"
        position: Qt.vector3d(25.28, -0.64, -7.04)
        message: "HZMEDKIT"
    }

    Message {
        targetname: "MOMENTTEXT"
        position: Qt.vector3d(19.84, -0.64, -10.56)
        message: "HZMOMENT"
    }

    Illusionary {
        body: map.model_126
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_127
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_128
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_129
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_130
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MultipleTrigger {
        body: map.model_131
        target: "reminder"
        wait: 10
    }

    Message {
        targetname: "reminder"
        position: Qt.vector3d(-7.44, 2.56, 5.56)
        message: "HZLMOD"
        spawnflags: 1
    }
}
