import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Blast Pit"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c1a4i/maps/lightmap.png")
    }

    Assets.C1a4i_map {
        id: map
    }

    Assets.C1a4i_map_hull0 {
        id: hull
    }

    Assets.C1a4i_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a4i/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#7ba56b"
        fogDensity: 0.2875
    }

    Wall {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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

    Breakable {
        body: map.model_4
        targetname: "tentacle_glass1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        rendermode: 2
        renderamt: 80
        mins: Qt.vector3d(10.7, -9.24, 10.44)
        maxs: Qt.vector3d(13.62, -8.52, 10.52)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(7.82, -12.86, 3.5)
        message: "ambience/waterfall1.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Player {
        id: player
        position: Qt.vector3d(10.24, -9.44, 1.6)
        eulerRotation: Qt.vector3d(0, -51, 0)
    }

    Door {
        body: map.model_14
        targetname: "c1a4bdoor5"
        netname: "c1a4bdoor5cl"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2
        lip: 0
        wait: -1
        dmg: 500
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(6.32, -14.12, 5.84)
        maxs: Qt.vector3d(6.4, -13.04, 6.48)
    }

    Door {
        body: map.model_15
        targetname: "c1a4idoor1"
        netname: "c1a4idoor1cl"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 2
        lip: 0
        wait: -1
        dmg: 500
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(11.4, -10.16, 1)
        maxs: Qt.vector3d(11.48, -9.08, 1.64)
    }

    ChangeLevelTrigger {
        body: map.model_16
        targetname: "c1a4bdoor3cl"
        nextMap: "c1a4b"
        landmark: "c1a4btoi3"
        changetarget: "c1a4bdoor3"
        changedelay: 1
    }

    RotatingButton {
        body: map.model_17
        target: "c1a4bdoor3"
        position: Qt.vector3d(11.79, -11.57, 11.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 45
        speed: 200
        wait: 3
        sounds: 21
        spawnflags: 98
        mins: Qt.vector3d(-0.08, -0.14, -0.06)
        maxs: Qt.vector3d(0.04, 0.03, -0.01)
    }

    InfoLandmark {
        targetname: "c1a4btoi3"
        position: Qt.vector3d(11.8, -11.08, 11.84)
    }

    ChangeLevelTrigger {
        body: map.model_18
        targetname: "c1a4bdoor5cl"
        nextMap: "c1a4b"
        landmark: "c1a4btoi5"
        changetarget: "c1a4bdoor5"
        changedelay: 1
    }

    RotatingButton {
        body: map.model_19
        target: "c1a4bdoor5"
        position: Qt.vector3d(5.83, -13.65, 4.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 45
        speed: 200
        wait: 3
        sounds: 21
        spawnflags: 98
        mins: Qt.vector3d(-0.08, -0.14, 0.01)
        maxs: Qt.vector3d(0.04, 0.03, 0.06)
    }

    InfoLandmark {
        targetname: "c1a4btoi5"
        position: Qt.vector3d(5.84, -13.16, 4.25)
    }

    Door {
        body: map.model_20
        targetname: "c1a4bdoor3"
        netname: "c1a4bdoor3cl"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
        lip: 0
        wait: 4
        dmg: 500
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(13, -12.04, 10.9)
        maxs: Qt.vector3d(13.08, -10.96, 11.54)
    }

    Ladder {
        brush: map.model_21
        mins: Qt.vector3d(8.03, -9.64, 7.87)
        maxs: Qt.vector3d(8.3, -7.04, 8.14)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_24
        mins: Qt.vector3d(11.94, -11.56, 2.1)
        maxs: Qt.vector3d(12.3, -9.12, 2.12)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_27
        mins: Qt.vector3d(11.94, -14.12, 10.36)
        maxs: Qt.vector3d(12.3, -11.04, 10.38)
    }

    Illusionary {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 200
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_30
        targetname: "c1a4idoor1cl"
        nextMap: "c1a4b"
        landmark: "c1a4btoi1"
        changetarget: "c1a4idoor1"
        changedelay: 1
    }

    RotatingButton {
        body: map.model_31
        target: "c1a4idoor1"
        position: Qt.vector3d(10.99, -9.7, 0.58)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 45
        speed: 200
        wait: 3
        sounds: 21
        spawnflags: 98
        mins: Qt.vector3d(-0.08, -0.13, 0.01)
        maxs: Qt.vector3d(0.04, 0.04, 0.06)
    }

    InfoLandmark {
        targetname: "c1a4btoi1"
        position: Qt.vector3d(11, -9.2, 0.65)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_40
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_44
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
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

    AmbientGeneric {
        targetname: "monitor_spark"
        position: Qt.vector3d(13.02, -8.24, 10.86)
        message: "ambience/crtnoise.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    Door {
        body: map.model_51
        targetname: "testroom1"
        target: "c1a4i_tentacle_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0
        wait: -1
        dmg: 500
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        spawnflags: 32
        mins: Qt.vector3d(15.82, -9.64, 12.42)
        maxs: Qt.vector3d(15.9, -8.56, 13.06)
    }

    RotatingButton {
        body: map.model_52
        target: "testroom1"
        position: Qt.vector3d(15.95, -9.26, 11.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 45
        speed: 100
        wait: -1
        sounds: 21
        spawnflags: 160
        mins: Qt.vector3d(0.01, -0.13, -0.08)
        maxs: Qt.vector3d(0.06, 0.04, 0.04)
    }

    Light {
        targetname: "dials"
        position: Qt.vector3d(11.28, -9.29, 10.74)
        style: 32
        spawnflags: 1
    }

    Wall {
        body: map.model_53
        targetname: "dials"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    Wall {
        body: map.model_54
        targetname: "oxy"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    Wall {
        body: map.model_55
        targetname: "fuel"
        target: "fuell"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 32
    }

    Light {
        targetname: "fuel"
        position: Qt.vector3d(13.46, -9.29, 10.74)
        style: 33
        spawnflags: 1
    }

    Light {
        targetname: "oxy"
        position: Qt.vector3d(13.04, -9.29, 10.74)
        style: 34
        spawnflags: 1
    }

    Button {
        body: map.model_56
        target: "init_rocket_fire"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.15
        lip: 0.08
        wait: -1
        lockedSound: 10
        unlockedSound: 8
        master: "testfire_ms"
        mins: Qt.vector3d(12.14, -9.19, 10.59)
        maxs: Qt.vector3d(12.17, -9.16, 10.71)
    }

    AutoTrigger {
        target: "dials"
        position: Qt.vector3d(11.28, -8.92, 10.9)
        triggerstate: 1
        globalstate: "c1a4fpower"
        spawnflags: 1
    }

    AutoTrigger {
        target: "oxy"
        position: Qt.vector3d(13, -8.92, 10.9)
        triggerstate: 1
        globalstate: "c1a4doxy"
        spawnflags: 1
    }

    AutoTrigger {
        target: "fuel"
        position: Qt.vector3d(13.48, -8.92, 10.88)
        triggerstate: 1
        globalstate: "c1a4dfuel"
        spawnflags: 1
    }

    TransitionTrigger {
        body: map.model_57
        targetname: "c1a4btoi5"
    }

    TransitionTrigger {
        body: map.model_58
        targetname: "c1a4btoi3"
    }

    TransitionTrigger {
        body: map.model_59
        targetname: "c1a4btoi1"
    }

    TransitionTrigger {
        body: map.model_60
        targetname: "c1a4btoi1"
    }

    Breakable {
        body: map.model_61
        targetname: "smash"
        target: "tent_glass_sparks"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        rendermode: 2
        renderamt: 80
        mins: Qt.vector3d(11.97, -9.64, 13.74)
        maxs: Qt.vector3d(12.93, -8.36, 13.82)
    }

    AmbientGeneric {
        position: Qt.vector3d(13.83, -8.79, 13.74)
        message: "ambience/techamb1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(12.18, -8.79, 13.64)
        message: "ambience/techamb1.wav"
        looped: true
        health: 1
        spawnflags: 2
    }

    Breakable {
        body: map.model_62
        targetname: "rocket_push"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        rendermode: 2
        renderamt: 80
        mins: Qt.vector3d(13.57, -9.64, 13.74)
        maxs: Qt.vector3d(14.53, -8.36, 13.82)
    }

    OnceTrigger {
        body: map.model_63
    }

    Scientist {
        targetname: "c1a4i_scientist"
        position: Qt.vector3d(12.7, -9.64, 13.21)
        eulerRotation: Qt.vector3d(0, 149, 0)
        spawnflags: 2
    }

    Tentacle {
        targetname: "tent1"
        position: Qt.vector3d(12.11, -14.12, 6.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Tentacle {
        targetname: "tent3"
        position: Qt.vector3d(12.68, -14.12, 5.92)
        eulerRotation: Qt.vector3d(0, -40, 0)
    }

    Tentacle {
        targetname: "tent2"
        position: Qt.vector3d(11.56, -14.12, 5.92)
        eulerRotation: Qt.vector3d(0, 60, 0)
    }

    ScriptedSequence {
        targetname: "c1a4i_tentacle_grab"
        position: Qt.vector3d(12.64, -9.6, 11.28)
        entity: "c1a4i_scientist"
        play: "tentacle_grab"
        moveTo: 2
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "c1a4i_tentacle_grab"
        position: Qt.vector3d(10.88, -9.6, 11.2)
        entity: "tent1"
        play: "tentacle_grab"
        radius: 5.12
        angle: 180
        spawnflags: 224
    }

    Spark {
        targetname: "tent_glass_sparks"
        position: Qt.vector3d(12.31, -8.54, 13.84)
        spawnflags: 32
    }

    ChangeLevelTrigger {
        body: map.model_64
        nextMap: "c1a4g"
        landmark: "c1a4itoc1a4g"
    }

    InfoLandmark {
        targetname: "c1a4itoc1a4g"
        position: Qt.vector3d(12.22, -21.38, 6.18)
    }

    Wall {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AutoTrigger {
        target: "testfire_ms"
        position: Qt.vector3d(11.74, -8.92, 11.6)
        triggerstate: 1
        globalstate: "c1a4fpower"
        spawnflags: 1
    }

    AutoTrigger {
        target: "testfire_ms"
        position: Qt.vector3d(11.92, -8.92, 11.6)
        triggerstate: 1
        globalstate: "c1a4doxy"
        spawnflags: 1
    }

    AutoTrigger {
        target: "testfire_ms"
        position: Qt.vector3d(12.1, -8.92, 11.6)
        triggerstate: 1
        globalstate: "c1a4dfuel"
        spawnflags: 1
    }

    MultiSource {
        targetname: "testfire_ms"
        position: Qt.vector3d(12.07, -8.96, 11.06)
    }

    InfoDecal {
        position: Qt.vector3d(16.55, -10.16, 6.66)
        source: "decals/_bigblood1.png"
    }

    ScriptedSequence {
        targetname: "dyingstart"
        position: Qt.vector3d(16.53, -10.16, 6.69)
        entity: "runme"
        play: "c1a4_dying_speech"
        idle: "c1a4_wounded_idle"
        moveTo: 4
        radius: 5.12
        angle: 270
        spawnflags: 72
    }

    InfoDecal {
        position: Qt.vector3d(16.36, -10.05, 6.95)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        position: Qt.vector3d(16.36, -9.82, 6.41)
        source: "decals/_blood4.png"
    }

    Scientist {
        targetname: "runme"
        position: Qt.vector3d(16.63, -10.16, 6.2)
        eulerRotation: Qt.vector3d(0, -90, 0)
        modelBody: 3
        spawnflags: 131
    }

    OnceTrigger {
        body: map.model_66
        target: "dyingstart"
    }

    Barnacle {
        position: Qt.vector3d(16.92, -6.18, 8.46)
        eulerRotation: Qt.vector3d(0, 0, 0)
        triggerCondition: 2
        triggerTarget: "barnacle_push"
    }

    HealthCharger {
        body: map.model_67
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(17.7, -7.56, 6.56)
        maxs: Qt.vector3d(17.78, -7.08, 6.88)
    }

    ArmorCharger {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(17.7, -7.56, 6)
        maxs: Qt.vector3d(17.78, -7.08, 6.32)
    }

    Breakable {
        body: map.model_69
        target: "monitor_spark"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(12.79, -8.4, 10.71)
        maxs: Qt.vector3d(13.21, -8.09, 10.77)
    }

    Spark {
        targetname: "monitor_spark"
        position: Qt.vector3d(13.02, -8.28, 10.73)
        spawnflags: 32
    }

    MultiManager {
        targetname: "c1a4i_tentacle_mm"
        position: Qt.vector3d(15.48, -9.12, 13.62)
        targets: [{ name: "tentacle_glass1", delay: 1.6 }, { name: "c1a4i_tentacle_grab", delay: 0.25 }]
    }

    Wall {
        body: map.model_70
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_71
        targetname: "tent_catwalk_break_door1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 4.5
        lip: 15
        wait: -1
        dmg: 5000
        spawnflags: 8
        mins: Qt.vector3d(7.94, -10.56, 9.62)
        maxs: Qt.vector3d(8.6, -9.8, 10.28)
    }

    Breakable {
        body: map.model_72
        targetname: "tent_catwalk_break1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(7.44, -9.84, 9.08)
        maxs: Qt.vector3d(8.96, -9.76, 11.08)
    }

    OnceTrigger {
        body: map.model_73
        target: "tent_catwalk_start_mm"
    }

    WallToggle {
        body: map.model_74
        targetname: "tent_catwalk_break2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(7.33, -14.28, 8.36)
        maxs: Qt.vector3d(10.03, -14.12, 10.85)
    }

    Wall {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_77
        targetname: "tent_catwalk_break2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(8.36, -14.96, 9.5)
        maxs: Qt.vector3d(8.95, -14.85, 10.11)
    }

    Shake {
        targetname: "tent_catwalk_shake1"
        position: Qt.vector3d(8.54, -13.37, 9.69)
        amplitude: 12
        frequency: 100
        duration: 1
        radius: 5
        spawnflags: 1
    }

    MultiManager {
        targetname: "tent_catwalk_mm"
        position: Qt.vector3d(8.66, -11, 9.96)
        targets: [{ name: "tent_catwalk_break_door1", delay: 0 }, { name: "tent_catwalk_shake1#1", delay: 1 }, { name: "tent_catwalk_break2", delay: 1 }, { name: "tent_catwalk_break1", delay: 0 }, { name: "tent_catwalk_shake1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "tentacle_roar1"
        position: Qt.vector3d(8.47, -12.9, 9.78)
        message: "tentacle/te_roar2.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 49
    }

    MultiManager {
        targetname: "tent_catwalk_start_mm"
        position: Qt.vector3d(8, -11.13, 9.96)
        targets: [{ name: "tentacle_roar2", delay: 1 }, { name: "tent_catwalk_mm", delay: 1.2 }, { name: "tentacle_roar1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "tentacle_roar2"
        position: Qt.vector3d(8.47, -12.69, 9.78)
        message: "tentacle/te_strike2.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    HurtTrigger {
        body: map.model_78
        dmg: 20
        damagetype: 262144
        mins: Qt.vector3d(6.44, -23.88, 0.57)
        maxs: Qt.vector3d(17.78, -23.08, 11.93)
    }

    Ladder {
        brush: map.model_79
        mins: Qt.vector3d(6.46, -9.61, 7.53)
        maxs: Qt.vector3d(6.48, -7.72, 7.85)
    }

    Barney {
        targetname: "tent_barney1"
        position: Qt.vector3d(4.79, -7.44, 8.26)
        eulerRotation: Qt.vector3d(0, -58, 0)
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_80
        target: "talking_barney1"
        delay: 1
    }

    ScriptedSentence {
        targetname: "talking_barney1"
        position: Qt.vector3d(4.94, -6.26, 5.64)
        entity: "tent_barney1"
        sentence: "!BA_WHISPER"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 3.1
        spawnflags: 5
    }

    ScriptedSentence {
        targetname: "talking_barney2"
        position: Qt.vector3d(7.03, -6.26, 5.66)
        entity: "tent_barney2"
        sentence: "!BA_TENTACLE"
        listener: "player"
        duration: 3
        refire: 3
        radius: 5.12
        volume: 10
        soundLength: 5.3
        spawnflags: 5
    }

    OnceTrigger {
        body: map.model_81
        target: "talking_barney2"
    }

    AiScriptedSequence {
        targetname: "talking_barney2"
        position: Qt.vector3d(9.08, -7.72, 5.4)
        entity: "tent_barney2"
        moveTo: 2
        radius: 5.12
        angle: 270
    }

    Barnacle {
        position: Qt.vector3d(7.08, -0.66, 7.71)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_83
        targetname: "pit_wall"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(5.03, -6.95, 5.13)
        eulerRotation: Qt.vector3d(0, -130, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(5.66, -7.16, 5.19)
        eulerRotation: Qt.vector3d(0, 104, 0)
    }

    HandgrenadeItem {
        position: Qt.vector3d(5.97, -7.16, 5.14)
        eulerRotation: Qt.vector3d(0, 35, 0)
    }

    Wall {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Light {
        targetname: "rocket_flame_lights"
        position: Qt.vector3d(12, -6.72, 6.24)
        style: 35
        spawnflags: 1
    }

    Light {
        targetname: "rocket_flame_lights"
        position: Qt.vector3d(12, -9.76, 6.24)
        style: 35
        spawnflags: 1
    }

    Sprite {
        targetname: "sprite1"
        position: Qt.vector3d(12, -8.32, 6.24)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "rocket_flame_manager"
        position: Qt.vector3d(11.2, -12.64, 4.32)
        targets: [{ name: "rocket_flame_lights", delay: 1 }, { name: "rocket_spark_shooter", delay: 1 }, { name: "sprite7", delay: 1.2 }, { name: "sprite6", delay: 0.5 }, { name: "sprite4", delay: 0.3 }, { name: "sprite3", delay: 0.2 }, { name: "sprite2", delay: 0.1 }, { name: "sprite1", delay: 0 }]
    }

    Sprite {
        targetname: "sprite2"
        position: Qt.vector3d(12, -8.64, 6.24)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite3"
        position: Qt.vector3d(12, -8.96, 6.24)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite4"
        position: Qt.vector3d(12, -9.28, 6.24)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "sprite5"
        position: Qt.vector3d(12, -9.6, 6.24)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    RelayTrigger {
        targetname: "rocket_flame_lights"
        target: "tent_body_lights"
        position: Qt.vector3d(10.88, -12.64, 3.84)
        triggerstate: 2
    }

    Sprite {
        targetname: "sprite6"
        position: Qt.vector3d(12, -8.48, 6.24)
        source: "sprites/xflare2.png"
        frameCount: 20
        spriteScale: 15
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    RelayTrigger {
        targetname: "explosion_manager"
        target: "tent_body_lights"
        position: Qt.vector3d(10.88, -12.64, 4.16)
        triggerstate: 2
    }

    RelayTrigger {
        targetname: "explosion_manager"
        target: "tent_body_lights_red"
        position: Qt.vector3d(10.69, -12.64, 4.16)
        triggerstate: 2
    }

    RelayTrigger {
        targetname: "explosion_manager"
        target: "tent_body_lights_yel"
        position: Qt.vector3d(10.49, -12.64, 4.16)
        triggerstate: 2
    }

    Sprite {
        targetname: "sprite7"
        position: Qt.vector3d(12, -9.38, 6.24)
        source: "sprites/rjet1.png"
        frameCount: 5
        spriteScale: 13
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "rocket_start_sound1"
        position: Qt.vector3d(12.15, -8.39, 10.28)
        message: "ambience/rocket_groan2.wav"
        soundLength: 1.5
        health: 10
        spawnflags: 56
    }

    MultiManager {
        targetname: "rocket_start_manager"
        position: Qt.vector3d(11.62, -8.25, 10.14)
        targets: [{ name: "tentacle_die_scream", delay: 7.5 }, { name: "tentacle_die", delay: 11 }, { name: "tentacle_thrash", delay: 8 }, { name: "rocket_off_mm", delay: 20 }, { name: "rocket_push", delay: 7 }, { name: "rocket_burn", delay: 7 }, { name: "rocket_start_fireon2", delay: 7 }, { name: "rocket_start_shake2", delay: 6 }, { name: "rocket_start_sound3#1", delay: 6 }, { name: "rocket_start_fireon1", delay: 6 }, { name: "rocket_start_shake1", delay: 2 }, { name: "rocket_start_sound3", delay: 2.5 }, { name: "rocket_flame_manager", delay: 6 }, { name: "rocket_start_sound2", delay: 2 }, { name: "rocket_start_sound1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "rocket_start_sound2"
        position: Qt.vector3d(12.32, -8.39, 10.28)
        message: "ambience/rocket_groan1.wav"
        soundLength: 3.6
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "rocket_start_sound3"
        position: Qt.vector3d(12.48, -8.39, 10.28)
        message: "ambience/rocket_steam1.wav"
        looped: true
        health: 2
        spawnflags: 24
    }

    Shake {
        targetname: "rocket_start_shake1"
        position: Qt.vector3d(12.01, -8.36, 9.48)
        amplitude: 2
        frequency: 200
        duration: 6
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "rocket_start_fireon1"
        position: Qt.vector3d(12, -8.39, 9.99)
        message: "ambience/biggun3.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 56
    }

    Shake {
        targetname: "rocket_start_shake2"
        position: Qt.vector3d(12.24, -8.36, 9.47)
        amplitude: 4
        frequency: 200
        duration: 14
        radius: 5
        spawnflags: 1
    }

    MultiManager {
        targetname: "init_rocket_fire"
        position: Qt.vector3d(11.91, -9.19, 10.79)
        targets: [{ name: "tentacle_dead_ms", delay: 0 }, { name: "testroom2", delay: 0 }, { name: "testroom1", delay: 0 }, { name: "rocket_warn1#1", delay: 8 }, { name: "rocket_start_manager", delay: 2 }, { name: "rocket_warn1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "rocket_warn1"
        position: Qt.vector3d(11.64, -9.13, 10.95)
        message: "ambience/bigwarning.wav"
        looped: true
        health: 2
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "rocket_start_fireon2"
        position: Qt.vector3d(12.35, -8.39, 9.99)
        message: "ambience/rocketflame1.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    HurtTrigger {
        body: map.model_86
        targetname: "rocket_burn"
        dmg: 1
        damagetype: 8
        spawnflags: 2
    }

    PushTrigger {
        brush: map.model_87
        targetname: "rocket_push"
        movedir: Qt.vector3d(0, 0, 1)
        speed: 10
        spawnflags: 3
        mins: Qt.vector3d(9.2, -9.64, 10.41)
        maxs: Qt.vector3d(15.8, -7.88, 12.89)
    }

    Door {
        body: map.model_88
        targetname: "testroom2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0
        wait: -1
        dmg: 500
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        spawnflags: 33
        mins: Qt.vector3d(9.16, -9.64, 12.76)
        maxs: Qt.vector3d(9.24, -8.56, 13.4)
    }

    MultiManager {
        targetname: "rocket_off_mm"
        position: Qt.vector3d(11.17, -8.24, 9.79)
        targets: [{ name: "kill_pit_wall", delay: 0 }, { name: "testroom2", delay: 5 }, { name: "rocket_burn", delay: 1.2 }, { name: "engine_glow", delay: 0.9 }, { name: "rocket_final_shake1", delay: 1.2 }, { name: "rocket_start_fireoff1", delay: 1 }, { name: "rocket_off_burning1", delay: 1.2 }, { name: "rocket_start_fireon2", delay: 1 }, { name: "rocket_flame_lights", delay: 1 }, { name: "sprite7", delay: 1.2 }, { name: "sprite6", delay: 0.5 }, { name: "sprite4", delay: 0.3 }, { name: "sprite3", delay: 0.2 }, { name: "sprite2", delay: 0.1 }, { name: "sprite1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "rocket_off_burning1"
        position: Qt.vector3d(11.99, -8.39, 6.52)
        message: "ambience/burning1.wav"
        looped: true
        health: 3
        spawnflags: 24
    }

    AmbientGeneric {
        targetname: "rocket_off_burning1"
        position: Qt.vector3d(11.99, -8.6, 6.52)
        message: "ambience/rocket_groan4.wav"
        soundLength: 7.8
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        targetname: "rocket_start_fireoff1"
        position: Qt.vector3d(11.41, -8.39, 9.56)
        message: "ambience/biggun3.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 56
    }

    Shake {
        targetname: "rocket_final_shake1"
        position: Qt.vector3d(12.48, -8.36, 9.47)
        amplitude: 8
        frequency: 150
        duration: 2
        radius: 5
        spawnflags: 1
    }

    Sprite {
        targetname: "engine_glow"
        position: Qt.vector3d(12, -7.89, 6.24)
        source: "sprites/glow01.png"
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 100
        rendercolor: "#fd6c02"
        spawnflags: 2
    }

    HurtTrigger {
        body: map.model_89
        targetname: "rocket_burn"
        dmg: 250
        damagetype: 8
        spawnflags: 2
    }

    Zombie {
        position: Qt.vector3d(12.32, -9.6, 1.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_90
        target: "haulmm"
    }

    Scientist {
        targetname: "haulscientist"
        position: Qt.vector3d(6.84, -14.12, 8.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barney {
        targetname: "haulbarney"
        position: Qt.vector3d(7.88, -14.12, 8.72)
        eulerRotation: Qt.vector3d(0, -2, 0)
    }

    Zombie {
        targetname: "haulzombie"
        position: Qt.vector3d(7.36, -14.12, 8.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "haul"
        position: Qt.vector3d(7.2, -14.12, 8.56)
        entity: "haulscientist"
        play: "haulscientist"
        idle: "haulscientist"
        moveTo: 4
        radius: 5.12
        angle: 0
        spawnflags: 8
    }

    ScriptedSequence {
        targetname: "haul"
        position: Qt.vector3d(7.36, -14.12, 8.4)
        entity: "haulzombie"
        play: "haulzombie"
        idle: "haulzombie"
        moveTo: 4
        radius: 5.12
        angle: 0
    }

    ScriptedSequence {
        targetname: "haul"
        position: Qt.vector3d(7.52, -14.12, 8.72)
        entity: "haulbarney"
        play: "haulbarney"
        idle: "haulbarney"
        moveTo: 4
        radius: 5.12
        angle: 0
        spawnflags: 8
    }

    MultiManager {
        targetname: "haulmm"
        position: Qt.vector3d(7.2, -13, 5.32)
        targets: [{ name: "haul", delay: 0 }, { name: "drop", delay: 5.7 }]
    }

    Breakable {
        body: map.model_91
        target: "exploding_box_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(4.59, -7.72, 4.8)
        maxs: Qt.vector3d(5.45, -7.08, 5.5)
    }

    Breakable {
        body: map.model_92
        target: "exploding_box_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(5.47, -7.72, 4.8)
        maxs: Qt.vector3d(6.27, -7.48, 5.28)
    }

    Explosion {
        targetname: "exploding_box_1"
        position: Qt.vector3d(5.06, -7.04, 5.27)
        magnitude: 100
    }

    Explosion {
        targetname: "exploding_box_1"
        position: Qt.vector3d(5.39, -7.04, 5.58)
        magnitude: 200
    }

    Explosion {
        targetname: "exploding_box_1"
        position: Qt.vector3d(4.91, -7.59, 5.55)
        magnitude: 150
    }

    Explosion {
        targetname: "exploding_box_2"
        position: Qt.vector3d(5.8, -7.44, 5.06)
        magnitude: 150
    }

    Trigger {
        body: map.model_93
    }

    RelayTrigger {
        targetname: "tentacle_thrash"
        target: "tent1"
        position: Qt.vector3d(11.34, -8.32, 8.9)
        triggerstate: 2
    }

    RelayTrigger {
        targetname: "tentacle_thrash"
        target: "tent2"
        position: Qt.vector3d(11.34, -8.32, 8.7)
        triggerstate: 2
    }

    RelayTrigger {
        targetname: "tentacle_thrash"
        target: "tent3"
        position: Qt.vector3d(11.34, -8.32, 8.52)
        triggerstate: 2
    }

    RelayTrigger {
        targetname: "tentacle_die"
        target: "tent1"
        position: Qt.vector3d(11.6, -8.32, 8.9)
    }

    RelayTrigger {
        targetname: "tentacle_die"
        target: "tent2"
        position: Qt.vector3d(11.6, -8.32, 8.7)
    }

    RelayTrigger {
        targetname: "tentacle_die"
        target: "tent3"
        position: Qt.vector3d(11.6, -8.32, 8.52)
    }

    AmbientGeneric {
        targetname: "tentacle_die_scream"
        position: Qt.vector3d(12, -6.72, 7.84)
        message: "tentacle/te_death2.wav"
        soundLength: 17.2
        health: 10
        spawnflags: 57
    }

    Barney {
        targetname: "tent_barney2"
        position: Qt.vector3d(7.45, -7.44, 5.39)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    RelayTrigger {
        targetname: "kill_pit_wall"
        position: Qt.vector3d(12.48, -12.64, 4.64)
        killtarget: "pit_wall"
    }

    Ladder {
        brush: map.model_94
        mins: Qt.vector3d(11.93, -16.67, 7.33)
        maxs: Qt.vector3d(12.29, -14.3, 7.35)
    }

    OnceTrigger {
        body: map.model_95
        target: "init_rocket_fire"
    }

    Wall {
        body: map.model_96
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_97
        target: "tentacle_ladder_1"
    }

    RelayTrigger {
        targetname: "tentacle_ladder_1"
        target: "tent2"
        position: Qt.vector3d(12.13, -9.74, 2.22)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "tentacle_ladder_1"
        target: "tent3"
        position: Qt.vector3d(11.97, -9.74, 2.22)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "tentacle_ladder_1"
        target: "tent1"
        position: Qt.vector3d(12.29, -9.74, 2.22)
        triggerstate: 1
    }

    OnceTrigger {
        body: map.model_98
        target: "tentacle_ladder_2"
    }

    RelayTrigger {
        targetname: "tentacle_ladder_2"
        target: "tent3"
        position: Qt.vector3d(11.97, -11.64, 10.26)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "tentacle_ladder_2"
        target: "tent2"
        position: Qt.vector3d(12.13, -11.64, 10.26)
        triggerstate: 1
    }

    RelayTrigger {
        targetname: "tentacle_ladder_2"
        target: "tent1"
        position: Qt.vector3d(12.29, -11.64, 10.26)
        triggerstate: 1
    }

    AutoTrigger {
        target: "c1a4_cd_audio"
        position: Qt.vector3d(11.68, -9.6, 1.76)
        delay: 2
        spawnflags: 1
    }

    MusicTrigger {
        body: map.model_99
        targetname: "c1a4_cd_audio"
        health: 12
    }

    Breakable {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(11.42, -9.64, 2.11)
        maxs: Qt.vector3d(11.74, -9.32, 2.43)
    }

    Breakable {
        body: map.model_101
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(12.35, -9.64, 2.11)
        maxs: Qt.vector3d(12.67, -9.32, 2.43)
    }

    Breakable {
        body: map.model_102
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(11.75, -9.64, 2.29)
        maxs: Qt.vector3d(12.07, -9.32, 2.61)
    }

    Breakable {
        body: map.model_103
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(12.11, -9.64, 2.5)
        maxs: Qt.vector3d(12.43, -9.32, 2.82)
    }

    Breakable {
        body: map.model_104
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(16.36, -11.49, 5.43)
        maxs: Qt.vector3d(16.4, -10.68, 7.19)
    }

    Breakable {
        body: map.model_105
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(16.36, -10.82, 5.69)
        maxs: Qt.vector3d(16.4, -10.23, 6.76)
    }

    Breakable {
        body: map.model_106
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(16.2, -11.56, 5.71)
        maxs: Qt.vector3d(16.24, -11.03, 7.09)
    }

    Breakable {
        body: map.model_107
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(16.2, -11.05, 5.71)
        maxs: Qt.vector3d(16.24, -10.51, 6.89)
    }

    Breakable {
        body: map.model_108
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(16.2, -14.1, 5.59)
        maxs: Qt.vector3d(16.24, -13.57, 6.97)
    }

    Breakable {
        body: map.model_109
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(16.2, -13.59, 5.59)
        maxs: Qt.vector3d(16.24, -13.05, 6.77)
    }

    Breakable {
        body: map.model_110
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(16.36, -14.03, 5.31)
        maxs: Qt.vector3d(16.4, -13.22, 7.07)
    }

    Breakable {
        body: map.model_111
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        mins: Qt.vector3d(16.36, -13.36, 5.57)
        maxs: Qt.vector3d(16.4, -12.77, 6.64)
    }

    LightSpot {
        targetname: "tent_body_lights"
        position: Qt.vector3d(13.03, -16.44, 5.57)
        style: 36
    }

    LightSpot {
        targetname: "tent_body_lights"
        position: Qt.vector3d(12.11, -16.44, 7.4)
        style: 36
    }

    LightSpot {
        targetname: "tent_body_lights"
        position: Qt.vector3d(11.22, -16.44, 5.57)
        style: 36
    }

    HurtTrigger {
        body: map.model_112
        targetname: "rocket_burn"
        dmg: 250
        damagetype: 8
        spawnflags: 2
    }

    Trigger {
        body: map.model_113
    }

    Trigger {
        body: map.model_114
    }

    Trigger {
        body: map.model_115
    }

    Trigger {
        body: map.model_116
    }

    MultiSource {
        targetname: "tentacle_dead_ms"
        position: Qt.vector3d(7.68, -9.28, 12.8)
    }
}
