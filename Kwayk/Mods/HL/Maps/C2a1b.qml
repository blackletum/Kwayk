import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Power Up"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a1b/maps/lightmap.png")
    }

    Assets.C2a1b_map {
        id: map
    }

    Assets.C2a1b_map_hull0 {
        id: hull
    }

    Assets.C2a1b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a1b/meshes/solid_0_hull0_mesh.mesh")
    }

    MomentaryDoor {
        body: map.model_1
        targetname: "shaft_door_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0.7071, 0, 0.7071)
        speed: 0.5
        lip: 0.16
        movesnd: 6
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-10.68, -1.92, -5.4)
        maxs: Qt.vector3d(-10.2, -0.64, -4.92)
    }

    Ladder {
        brush: map.model_2
        mins: Qt.vector3d(-9.84, -1.6, -8.12)
        maxs: Qt.vector3d(-9.82, 0.32, -7.88)
    }

    Ladder {
        brush: map.model_3
        mins: Qt.vector3d(-6.18, 0.32, -8.12)
        maxs: Qt.vector3d(-6.16, 3.68, -7.88)
    }

    ChangeLevelTrigger {
        body: map.model_4
        nextMap: "c2a1a"
        landmark: "lm1"
    }

    InfoLandmark {
        targetname: "lm1"
        position: Qt.vector3d(-16.64, 4.16, -9.92)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Friction {
        body: map.model_7
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-14.32, -1.92, 5.2)
        maxs: Qt.vector3d(-13.44, -1.91, 7.48)
    }

    Friction {
        body: map.model_8
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-15.36, -1.92, 6.28)
        maxs: Qt.vector3d(-14.48, -1.91, 8.56)
    }

    Friction {
        body: map.model_9
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-15.36, -1.92, 5.6)
        maxs: Qt.vector3d(-15.04, -1.91, 6.4)
    }

    AmbientGeneric {
        position: Qt.vector3d(-13.76, -1.28, 6.72)
        message: "ambience/drips.wav"
        looped: true
        health: 8
        spawnflags: 2
    }

    Friction {
        body: map.model_10
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-15.36, -1.92, 9.41)
        maxs: Qt.vector3d(-14.48, -1.91, 11.39)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.68, -0.96, -2.56)
        message: "ambience/industrial4.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.68, -0.96, 0.64)
        message: "ambience/industrial4.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    Friction {
        body: map.model_13
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-12.08, -1.92, -3.28)
        maxs: Qt.vector3d(-11.2, -1.91, -1)
    }

    Friction {
        body: map.model_14
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-13.36, -1.92, -0.96)
        maxs: Qt.vector3d(-12.48, -1.91, 0.24)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MomentaryDoor {
        body: map.model_17
        targetname: "shaft_door_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-0.7071, 0, -0.7071)
        speed: 0.5
        lip: 0.16
        movesnd: 6
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(-11.08, -1.92, -5.8)
        maxs: Qt.vector3d(-10.6, -0.64, -5.32)
    }

    Friction {
        body: map.model_18
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-11.12, -1.92, 14.08)
        maxs: Qt.vector3d(-10.24, -1.91, 15.28)
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.52, -0.96, 11.76)
        message: "ambience/industrial4.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    InfoDecal {
        position: Qt.vector3d(-14.55, -1.53, 11.99)
        source: "decals/_dent3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.39, -1.52, 14.79)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -0.88, 3.35)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.33, 0.73)
        source: "decals/_moss001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.28, 0.48)
        source: "decals/_moss004.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.27, 0.32)
        source: "decals/_moss002.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.27, -2.85)
        source: "decals/_moss002.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.36, -2.69)
        source: "decals/_moss004.png"
    }

    InfoDecal {
        position: Qt.vector3d(-11.2, -1.33, -2.44)
        source: "decals/_moss001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-12.4, -1.92, 1.08)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-10.44, -0.84, 10.88)
        source: "decals/_crack3.png"
    }

    Ladder {
        brush: map.model_19
        mins: Qt.vector3d(-7.64, -4.32, -6.82)
        maxs: Qt.vector3d(-7.4, -1.76, -6.78)
    }

    HumanGrunt {
        targetname: "rushgrunt1_grunt"
        position: Qt.vector3d(-8, 3.2, -5.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-7.04, 3.56, -4.83)
        source: "decals/_drip4.png"
    }

    EnvSound {
        position: Qt.vector3d(-8, 2.08, -8)
        radius: 0.8
        roomtype: 24
    }

    InfoDecal {
        position: Qt.vector3d(-15.36, -0.84, 4.72)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-15.36, -0.68, 6.24)
        source: "decals/_rust002.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.44, -0.87, 7.44)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.84, 0.13, 10.24)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.53, 0.13, 10.24)
        source: "decals/_rust001.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.52, 0.3, 12.32)
        source: "decals/_rust002.png"
    }

    InfoDecal {
        position: Qt.vector3d(-13.83, 0.3, 12.32)
        source: "decals/_rust001.png"
    }

    MomentaryRotatingButton {
        body: map.model_21
        target: "shaft_door_1"
        position: Qt.vector3d(-12.41, -1.43, -4.71)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        returnspeed: 0
        sounds: 21
        spawnflags: 64
        mins: Qt.vector3d(-0.11, -0.11, 0.01)
        maxs: Qt.vector3d(0.11, 0.11, 0.03)
    }

    MomentaryRotatingButton {
        body: map.model_22
        target: "shaft_door_1"
        position: Qt.vector3d(-8.79, -1.27, -6.18)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 50
        returnspeed: 0
        sounds: 21
        spawnflags: 64
        mins: Qt.vector3d(-0.11, -0.11, -0.03)
        maxs: Qt.vector3d(0.11, 0.11, -0.01)
    }

    Wall {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Water {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#7ba56b"
        fogDensity: 0.2875
        rendermode: 2
        renderamt: 190
        rendercolor: "#a08214"
        mins: Qt.vector3d(-9.28, -4.48, -9.28)
        maxs: Qt.vector3d(-6.72, -3.84, -6.72)
    }

    ScriptedSequence {
        targetname: "rushgrunt1"
        target: "grunt20"
        position: Qt.vector3d(-8, 3.36, -6.56)
        entity: "rushgrunt1_grunt"
        moveTo: 2
        radius: 5.12
        angle: 0
    }

    OnceTrigger {
        body: map.model_27
        target: "rushgrunt1"
    }

    InfoDecal {
        position: Qt.vector3d(-11.98, -1.92, -2.91)
        source: "decals/_bigblood2.png"
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 55
        material: 1
        spawnobject: 11
        spawnflags: 128
        mins: Qt.vector3d(-7.04, 3.2, -1.6)
        maxs: Qt.vector3d(-6.4, 3.84, -0.96)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 55
        material: 1
        spawnflags: 128
        mins: Qt.vector3d(-9.92, 3.2, -2.56)
        maxs: Qt.vector3d(-9.28, 3.84, -1.92)
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 55
        material: 1
        spawnobject: 13
        spawnflags: 128
        mins: Qt.vector3d(-10.72, 3.2, -2.72)
        maxs: Qt.vector3d(-10.08, 3.84, -2.08)
    }

    Pushable {
        body: map.model_31
        target: "models/mil_crategibs.mdl"
        mins: Qt.vector3d(-0.8, -0.48, -0.48)
        maxs: Qt.vector3d(0.8, 0.48, 0.48)
    }

    Pushable {
        body: map.model_32
        mins: Qt.vector3d(-0.4, -0.48, -0.32)
        maxs: Qt.vector3d(0.4, 0.48, 0.32)
    }

    Pushable {
        body: map.model_33
        mins: Qt.vector3d(-0.32, -0.48, -0.24)
        maxs: Qt.vector3d(0.32, 0.48, 0.24)
    }

    Pushable {
        body: map.model_34
        mins: Qt.vector3d(-0.32, -0.48, -0.24)
        maxs: Qt.vector3d(0.32, 0.48, 0.24)
    }

    AmbientGeneric {
        position: Qt.vector3d(-10.4, -1.28, 14.4)
        message: "ambience/drips.wav"
        looped: true
        health: 8
        spawnflags: 2
    }

    HumanGrunt {
        targetname: "dragguy"
        position: Qt.vector3d(-11.43, 0, -11.66)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    OnceTrigger {
        body: map.model_35
        target: "dragmm"
    }

    ScriptedSequence {
        targetname: "drag"
        position: Qt.vector3d(-11.43, 0, -11.66)
        entity: "dragguy"
        play: "draghole"
        idle: "dragholeidle"
        moveTo: 4
        radius: 5.12
        angle: 225
        spawnflags: 40
    }

    InfoDecal {
        targetname: "legbreak"
        position: Qt.vector3d(-11.73, 0.3, -12.27)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        targetname: "legbreak"
        position: Qt.vector3d(-11.84, 0.19, -12.29)
        source: "decals/_blood2.png"
    }

    InfoDecal {
        targetname: "legbreak"
        position: Qt.vector3d(-11.83, 0, -12.03)
        source: "decals/_blood1.png"
    }

    MultiManager {
        targetname: "dragmm"
        position: Qt.vector3d(-11.21, 0.72, -10.81)
        targets: [{ name: "killrelay", delay: 3.7 }, { name: "scare", delay: 3 }, { name: "drag", delay: 0 }, { name: "legbreak", delay: 2.3 }]
    }

    Bullsquid {
        targetname: "scarey"
        position: Qt.vector3d(-12.52, 0, -12.74)
        eulerRotation: Qt.vector3d(0, -135, 0)
        spawnflags: 16
    }

    ScriptedSequence {
        targetname: "drag"
        target: "idle"
        position: Qt.vector3d(-12.22, 0, -12.47)
        entity: "scarey"
        play: "draggrunt"
        idle: "draggruntidle"
        moveTo: 4
        radius: 5.12
        angle: 225
    }

    ScriptedSequence {
        targetname: "scare"
        position: Qt.vector3d(-13.06, 0, -13.16)
        entity: "scarey"
        play: "scare"
        radius: 5.12
        angle: 225
        spawnflags: 34
    }

    ScriptedSequence {
        targetname: "idle"
        position: Qt.vector3d(-13.06, 0, -13.16)
        entity: "scarey"
        play: "idle"
        moveTo: 2
        radius: 5.12
        angle: 225
    }

    HumanGrunt {
        targetname: "grunt_run1"
        position: Qt.vector3d(-12.48, 3.2, -7.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 131
    }

    Player {
        id: player
        position: Qt.vector3d(-14.24, -1.44, 4.48)
        eulerRotation: Qt.vector3d(0, -13, 0)
    }

    Spark {
        position: Qt.vector3d(-11.32, -0.04, -0.88)
    }

    AlienSlave {
        position: Qt.vector3d(-12.32, -1.92, -2.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Glow {
        position: Qt.vector3d(-11.32, -0.04, 0.96)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-11.32, -0.04, -2.88)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-12.8, -0.04, -4.68)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-14.28, -0.04, -2.88)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(-14.28, -0.04, -0.96)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 150
        rendercolor: "#aa7828"
        renderfx: 14
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.2, 4.8, -8)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 9
        spawnflags: 2
    }

    Breakable {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-9.04, 3.2, -2.56)
        maxs: Qt.vector3d(-8, 3.61, -1.92)
    }

    Breakable {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-8, 3.21, -2.08)
        maxs: Qt.vector3d(-7.36, 3.62, -0.88)
    }

    ShotgunItem {
        position: Qt.vector3d(-8.48, 3.76, -2.4)
    }

    Mp5clipItem {
        position: Qt.vector3d(-8.96, 3.76, -2.48)
    }

    Mp5clipItem {
        position: Qt.vector3d(-7.68, 3.76, -2)
    }

    HealthCharger {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-12.24, -1.6, 9.28)
        maxs: Qt.vector3d(-11.92, -1.12, 9.36)
    }

    HealthCharger {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-8.96, 3.44, -5.28)
        maxs: Qt.vector3d(-8.88, 3.92, -4.96)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-10, 0, -9.76)
    }

    Wall {
        body: map.model_40
        targetname: "cavein1_pipe1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_41
        targetname: "cavein1_pipe1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    AmbientGeneric {
        position: Qt.vector3d(-9.12, 0.88, 10.56)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    Shake {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-8.96, -0.88, 9.76)
        amplitude: 8
        frequency: 64
        duration: 1
        radius: 5
    }

    AmbientGeneric {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-9.2, -0.88, 9.76)
        message: "debris/concrete1.wav"
        soundLength: 0.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-9.2, -0.88, 10)
        message: "debris/concrete2.wav"
        soundLength: 0.8
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-8.96, -0.88, 10)
        message: "debris/concrete3.wav"
        soundLength: 0.5
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein1_rumble2"
        position: Qt.vector3d(-9.2, -0.88, 10.24)
        message: "doors/doorstop1.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein4_sound2"
        position: Qt.vector3d(-8.24, 3.84, -7.28)
        message: "garg/gar_stomp1.wav"
        soundLength: 1.9
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "cavein4_sound1"
        position: Qt.vector3d(-8.24, 3.84, -7.6)
        message: "garg/gar_alert3.wav"
        soundLength: 2.1
        health: 10
        spawnflags: 49
    }

    MultiManager {
        targetname: "cavein4_mm"
        position: Qt.vector3d(-8.56, 3.84, -7.6)
        targets: [{ name: "xxx", delay: 1 }, { name: "cavein4_ceil", delay: 1 }, { name: "cavein4_sound2", delay: 1 }, { name: "cavein4_sound1", delay: 0 }]
    }

    Breakable {
        body: map.model_42
        targetname: "cavein4_ceil"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 4
        spawnflags: 1
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-9.28, 9.52, -9.28)
        maxs: Qt.vector3d(-6.72, 10.08, -6.72)
    }

    OnceTrigger {
        body: map.model_43
        target: "cavein4_mm"
    }

    Shake {
        targetname: "xxx"
        position: Qt.vector3d(-7.92, 3.84, -7.6)
        amplitude: 16
        frequency: 2.5
        duration: 3
        radius: 5
        spawnflags: 1
    }

    HurtTrigger {
        body: map.model_44
        dmg: 10
        damagetype: 131072
    }

    AmbientGeneric {
        targetname: "scares1_sound2"
        position: Qt.vector3d(-8.8, 3.76, -3.36)
        message: "garg/gar_step1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "scares1_sound2"
        position: Qt.vector3d(-8.8, 3.76, -3.52)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "scares1_sound1"
        position: Qt.vector3d(-9.12, 3.76, -3.52)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "scares1_sound1"
        position: Qt.vector3d(-9.12, 3.76, -3.36)
        message: "garg/gar_step2.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    MultiManager {
        targetname: "scares1_mm"
        position: Qt.vector3d(-8.96, 3.76, -3.04)
        targets: [{ name: "scares1_bellow2", delay: 6 }, { name: "scares1_bellow", delay: 0 }, { name: "scares1_sound2#2", delay: 9.5 }, { name: "scares1_sound1#2", delay: 8 }, { name: "scares1_sound2#1", delay: 6.5 }, { name: "scares1_sound1#1", delay: 5 }, { name: "scares1_sound2", delay: 3.5 }, { name: "scares1_sound1", delay: 2 }]
    }

    OnceTrigger {
        body: map.model_45
        target: "scares1_mm"
        master: "garg_scares_ms"
    }

    AmbientGeneric {
        targetname: "scares1_bellow"
        position: Qt.vector3d(-8.96, 3.76, -3.84)
        message: "garg/gar_idle1.wav"
        soundLength: 2.7
        health: 10
        spawnflags: 49
    }

    ChangeLevelTrigger {
        body: map.model_46
        nextMap: "c2a1"
        landmark: "c2a1c2a1b"
    }

    AmbientGeneric {
        targetname: "scares1_bellow2"
        position: Qt.vector3d(-8.96, 3.76, -4.16)
        message: "garg/gar_alert3.wav"
        soundLength: 2.1
        health: 10
        spawnflags: 49
    }

    Shooter {
        targetname: "slimeshoot"
        position: Qt.vector3d(-7.84, -3.68, -8)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 1
        count: 10
        speed: 8
        variance: 0.15
        life: 4
        shootsounds: 3
        shot: Drip {
            source: "sprites/flare3.png"
            spriteScale: 0.3
            rendermode: 5
            renderamt: 100
            rendercolor: "#05aa1e"
        }
    }

    AutoTrigger {
        target: "slimeshoot_mm"
        position: Qt.vector3d(-7.84, -4.16, -8.32)
        triggerstate: 1
    }

    MultiManager {
        targetname: "slimeshoot_mma"
        position: Qt.vector3d(-8.16, -4.16, -8.32)
        targets: [{ name: "slimeshoot_mm", delay: 0 }]
    }

    MultiManager {
        targetname: "slimeshoot_mm"
        position: Qt.vector3d(-7.52, -4.16, -8.32)
        targets: [{ name: "slimeshoot", delay: 0 }, { name: "slimeshoot_mma", delay: 5 }]
    }

    MonsterMaker {
        position: Qt.vector3d(-13.92, -1.6, 3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_cockroach"
        monsterComponent: Cockroach {}
        mins: Qt.vector3d(-0.01, 0, -0.01)
        maxs: Qt.vector3d(0.01, 0.02, 0.01)
        monstercount: 10
        maxLiveChildren: 15
        delay: 5
        spawnflags: 1
    }

    Trigger {
        body: map.model_47
    }

    MonsterMaker {
        targetname: "restock"
        position: Qt.vector3d(-12, -1.28, 0.48)
        eulerRotation: Qt.vector3d(0, -4, 0)
        monstertype: "monster_alien_slave"
        monsterComponent: AlienSlave {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    AlienSlave {
        position: Qt.vector3d(-11.68, -1.92, -1.44)
        eulerRotation: Qt.vector3d(0, -148, 0)
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "killrelay"
        position: Qt.vector3d(-11.21, 0.72, -11.2)
        triggerstate: 1
        killtarget: "dragguy"
    }

    Sprite {
        position: Qt.vector3d(-13.32, 1, 9.72)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-13.24, 0.96, 9.68)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-13.16, 0.92, 9.64)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "cavein3_light"
        position: Qt.vector3d(-13.2, 1.12, 9.76)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 8
        spawnflags: 4
    }

    Sprite {
        position: Qt.vector3d(-9, 0.88, 10.56)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-9.08, 0.92, 10.56)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(-9.16, 0.96, 10.56)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    ExplosiveBarrel {
        body: map.model_48
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_52
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_57
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_58
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_59
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-10.72, 0, -11.12)
    }

    ScriptedSequence {
        targetname: "grunt_run1_seq"
        position: Qt.vector3d(-12, 3.2, -4.64)
        entity: "grunt_run1"
        moveTo: 2
        radius: 5.12
        angle: 270
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_60
        target: "grunt_run1_seq"
    }

    Sentry {
        position: Qt.vector3d(-5.6, 3.2, -1.92)
        eulerRotation: Qt.vector3d(0, 56, 0)
        spawnflags: 32
    }

    Wall {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-8.08, -1.59, 14.08)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-7.55, -1.53, 15.68)
        source: "decals/_drip2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-8.43, -1.36, 15.68)
        source: "decals/_drip4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-9.86, -1.36, 15.68)
        source: "decals/_drip4.png"
    }

    Spark {
        position: Qt.vector3d(-8.96, -0.96, 15.56)
    }

    Friction {
        body: map.model_62
        modifier: 30
        rendermode: 2
        renderamt: 32
        mins: Qt.vector3d(-8.16, -1.92, 14.32)
        maxs: Qt.vector3d(-7.28, -1.91, 15.52)
    }

    MultiSource {
        targetname: "garg_scares_ms"
        position: Qt.vector3d(-9.92, 3.76, -3.52)
        spawnflags: 1
    }

    InfoLandmark {
        targetname: "c2a1c2a1b"
        position: Qt.vector3d(-14.24, -1.28, 7.36)
    }

    Breakable {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 2
        mins: Qt.vector3d(-5.52, 3.21, -3.32)
        maxs: Qt.vector3d(-5.12, 4.16, -2.2)
    }

    Shooter {
        targetname: "killrelay"
        position: Qt.vector3d(-12.16, 0.16, -12.48)
        movedir: Qt.vector3d(0.5878, 0, 0.809)
        count: 10
        speed: 2
        variance: 0.25
        life: 4
        shootsounds: 3
        shot: Debris {
            model: Component {
                Assets.Fleshgibs {}
            }
            part: Math.floor(Math.random() * 4)
            hitSoundChance: 1 / 3
        }
    }

    Breakable {
        body: map.model_64
        target: "radio_relay"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 6
        mins: Qt.vector3d(-5.52, 3.52, -3.8)
        maxs: Qt.vector3d(-5.28, 4.46, -3.48)
    }

    RelayTrigger {
        targetname: "radio_relay"
        target: "radio_wav"
        position: Qt.vector3d(-5.76, 4, -3.52)
    }

    AmbientGeneric {
        targetname: "radio_wav"
        position: Qt.vector3d(-5.76, 4, -3.36)
        message: "ambience/deadsignal2.wav"
        looped: true
        health: 10
        spawnflags: 2
    }

    RelayTrigger {
        targetname: "radio_wav"
        position: Qt.vector3d(-5.92, 4, -3.52)
        killtarget: "radio_wav"
    }
}
