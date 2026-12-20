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
        value: Qt.resolvedUrl("../Assets/maps/c2a1a/maps/lightmap.png")
    }

    Assets.C2a1a_map {
        id: map
    }

    Assets.C2a1a_map_hull0 {
        id: hull
    }

    Assets.C2a1a_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a1a/meshes/solid_0_hull0_mesh.mesh")
    }

    Rotating {
        body: map.model_1
        targetname: "p_fan"
        position: Qt.vector3d(-21.44, -3.56, -8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 300
        fanfriction: 10
        dmg: 300
        sounds: 2
        looped: true
        volume: 7
        spawnflags: 304
    }

    Rotating {
        body: map.model_2
        position: Qt.vector3d(-21.44, -3.56, -0.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 300
        fanfriction: 10
        sounds: 2
        looped: true
        volume: 7
        spawnflags: 305
    }

    Breakable {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 7
        spawnflags: 1
        rendermode: 2
        renderamt: 64
        rendercolor: "#003232"
        mins: Qt.vector3d(-18.4, -3.04, -3.12)
        maxs: Qt.vector3d(-16.96, -1.92, -2.4)
    }

    Breakable {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 7
        spawnflags: 1
        rendermode: 2
        renderamt: 64
        rendercolor: "#003232"
        mins: Qt.vector3d(-18.4, -3.04, -6.56)
        maxs: Qt.vector3d(-16.96, -1.92, -5.84)
    }

    Door {
        body: map.model_5
        targetname: "lift1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 1
        lip: 2.08
        wait: 4
        dmg: 1000
        movesnd: 2
        stopsnd: 2
        mins: Qt.vector3d(-28.24, -1.92, 1.52)
        maxs: Qt.vector3d(-26.8, 3.84, 2.96)
    }

    Water {
        body: map.model_6
        targetname: "p_water"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.04
        lip: 1.12
        wait: -1
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 64
        rendercolor: "#5c4d0a"
        mins: Qt.vector3d(-31.68, -4.64, -5.76)
        maxs: Qt.vector3d(-26.88, -4.24, -3.2)
    }

    Button {
        body: map.model_7
        targetname: "lift_button"
        target: "lift1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.05
        lip: 0.1
        wait: 15
        sounds: 8
        delay: 2
        spawnflags: 1
        mins: Qt.vector3d(-27.6, 0.52, 0.56)
        maxs: Qt.vector3d(-27.44, 0.76, 0.64)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-21.36, 5.6, -8.48)
        message: "ambience/industrial4.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-21.36, 5.6, -0.64)
        message: "ambience/industrial4.wav"
        looped: true
        health: 6
        spawnflags: 4
    }

    AmbientGeneric {
        position: Qt.vector3d(-20.16, 3.2, -4.32)
        message: "ambience/pounder.wav"
        looped: true
        health: 8
        spawnflags: 8
    }

    Button {
        body: map.model_9
        targetname: "lift_button"
        target: "lift1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.05
        lip: 0.1
        wait: 15
        sounds: 8
        delay: 2
        spawnflags: 1
        mins: Qt.vector3d(-26, 4.2, 3.6)
        maxs: Qt.vector3d(-25.84, 4.44, 3.68)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiSource {
        targetname: "p_mm1"
        position: Qt.vector3d(-20.68, -3.72, -4.48)
    }

    EnvSound {
        position: Qt.vector3d(-16.16, 4.96, -4.48)
        radius: 7.2
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-16.48, 4.96, -7.2)
        radius: 1.28
        roomtype: 8
    }

    EnvSound {
        position: Qt.vector3d(-16.16, 4.8, -2.08)
        radius: 1.28
        roomtype: 8
    }

    EnvSound {
        position: Qt.vector3d(-25.12, 4.96, -7.52)
        radius: 1.28
        roomtype: 8
    }

    EnvSound {
        position: Qt.vector3d(-24.64, -1.44, -4.48)
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(-21.44, 4.8, -4.48)
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-21.28, -2.72, -7.36)
        roomtype: 18
    }

    EnvSound {
        position: Qt.vector3d(-21.28, -2.72, -1.28)
        roomtype: 18
    }

    HumanGrunt {
        targetname: "balconygrunt2"
        netname: "squad_back"
        position: Qt.vector3d(-16.32, 3.84, -7.04)
        eulerRotation: Qt.vector3d(0, -69, 0)
        spawnflags: 162
    }

    Breakable {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 70
        material: 1
        mins: Qt.vector3d(-27.36, 3.84, -3.84)
        maxs: Qt.vector3d(-26.72, 4.8, -2.88)
    }

    Breakable {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 1
        mins: Qt.vector3d(-27.31, 3.84, -3.16)
        maxs: Qt.vector3d(-26.52, 4.32, -2.45)
    }

    HumanGrunt {
        targetname: "grunt2"
        netname: "squad_initial"
        position: Qt.vector3d(-25.92, 4.08, -5.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 130
    }

    HumanGrunt {
        netname: "squad_lift"
        position: Qt.vector3d(-24, 4, 2.72)
        eulerRotation: Qt.vector3d(0, -13, 0)
        spawnflags: 3
    }

    Houndeye {
        target: "hound1a"
        position: Qt.vector3d(-22.72, 0.16, 6.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Houndeye {
        target: "hound2a"
        position: Qt.vector3d(-27.52, 0.16, 4.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    InfoDecal {
        position: Qt.vector3d(-20.83, 5.73, 0.48)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22.01, 5.73, 0.48)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.15, 5.88, 0.48)
        source: "decals/_drip4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.75, 5.88, 0.48)
        source: "decals/_drip4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-22.13, 5.84, -9.44)
        source: "decals/_drip3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.89, 5.86, -9.44)
        source: "decals/_drip3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.12, 5.78, -9.44)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-21.82, 5.88, -9.44)
        source: "decals/_drip4.png"
    }

    HumanGrunt {
        targetname: "grunt1"
        netname: "squad_initial"
        position: Qt.vector3d(-25.92, 4, -2.24)
        eulerRotation: Qt.vector3d(0, 173, 0)
        spawnflags: 130
    }

    InfoDecal {
        position: Qt.vector3d(-20.81, -3.2, -4.75)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-20.66, -1.12, -4.92)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-25.22, -1.36, -5.28)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-24.56, -1.36, -5.28)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-24.88, -1.22, -5.28)
        source: "decals/_drip4.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.84, -2.16, -5.12)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-23.84, -2.16, -3.84)
        source: "decals/_drips1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-24.88, -3.68, -3.68)
        source: "decals/_water3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-27.09, 2.56, 3.88)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-29, 2.56, 2.48)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-28.73, 2.56, 0.78)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-26.26, 2.56, 1.05)
        source: "decals/_crack1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-26.09, 2.56, 2.55)
        source: "decals/_crack3.png"
    }

    InfoDecal {
        position: Qt.vector3d(-28.32, 3.45, 2.27)
        source: "decals/_crack2.png"
    }

    InfoDecal {
        position: Qt.vector3d(-27.52, 2.69, 1.44)
        source: "decals/_crack1.png"
    }

    AmbientGeneric {
        position: Qt.vector3d(-23.52, 5.6, -12)
        message: "ambience/industrial4.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "radio1_wav"
        position: Qt.vector3d(-24.48, 4.48, 3.36)
        message: "ambience/signalgear2.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "radio4_wav"
        position: Qt.vector3d(-24.48, 4.32, -6.8)
        message: "ambience/deadsignal2.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    Button {
        body: map.model_13
        targetname: "p_power"
        target: "poweron"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 1
        spawnflags: 1
        mins: Qt.vector3d(-15.62, -1.68, -4.32)
        maxs: Qt.vector3d(-15.6, -1.36, -3.68)
    }

    InfoDecal {
        position: Qt.vector3d(-19.36, -4.16, -4.85)
        source: "decals/_water1.png"
    }

    InfoDecal {
        position: Qt.vector3d(-19.36, -4.15, -3.96)
        source: "decals/_water2.png"
    }

    Breakable {
        body: map.model_14
        target: "p_mm1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-20.42, -4.64, -4.88)
        maxs: Qt.vector3d(-20.08, -4.36, -4.36)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        netname: "squad_initial"
        position: Qt.vector3d(-20.88, 2.56, -4.52)
        eulerRotation: Qt.vector3d(0, -80, 0)
        triggerCondition: 1
        triggerTarget: "grunt1seq"
        spawnflags: 33
    }

    Breakable {
        body: map.model_16
        target: "crateexpl1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-22.4, 2.56, -4.32)
        maxs: Qt.vector3d(-21.76, 3.84, -3.04)
    }

    Breakable {
        body: map.model_17
        targetname: "crateexpl2"
        target: "crateexpl2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-22.64, 2.56, -5.6)
        maxs: Qt.vector3d(-22, 3.84, -4.96)
    }

    RotatingDoor {
        body: map.model_18
        targetname: "p_power"
        position: Qt.vector3d(-15.61, -2.52, -4.46)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 28
        wait: -1
        spawnflags: 162
    }

    Breakable {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-15.69, -2.56, -5.12)
        maxs: Qt.vector3d(-15.67, -1.92, -3.84)
    }

    Player {
        id: player
        position: Qt.vector3d(-14.08, 3.84, -7.36)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Bubbles {
        body: map.model_20
        targetname: "p_bubbles"
        density: 20
        mins: Qt.vector3d(-18, -5.12, -8.4)
        maxs: Qt.vector3d(-16.56, -3.76, -7.28)
    }

    Train {
        body: map.model_21
        targetname: "pump"
        target: "c1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.48
        mins: Qt.vector3d(-20.1, -3.8, -5.36)
        maxs: Qt.vector3d(-19.96, -3.6, -5.2)
    }

    Train {
        body: map.model_22
        targetname: "pump"
        target: "d1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.48
        mins: Qt.vector3d(-19.94, -3.8, -5.36)
        maxs: Qt.vector3d(-19.8, -3.6, -5.2)
    }

    Train {
        body: map.model_23
        targetname: "pump"
        target: "pump1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.5
        mins: Qt.vector3d(-20.3, -4.44, -5.12)
        maxs: Qt.vector3d(-19.98, -4.12, -3.92)
    }

    Train {
        body: map.model_24
        targetname: "pump"
        target: "pump2b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 0.5
        dmg: 200
        mins: Qt.vector3d(-19.94, -4.44, -5.12)
        maxs: Qt.vector3d(-19.62, -4.12, -3.92)
    }

    PathCorner {
        targetname: "pump1a"
        target: "pump1b"
        position: Qt.vector3d(-20.14, -4.28, -4.6)
    }

    PathCorner {
        targetname: "pump2a"
        target: "pump2b"
        position: Qt.vector3d(-19.78, -4.28, -4.6)
    }

    PathCorner {
        targetname: "pump2b"
        target: "pump2a"
        position: Qt.vector3d(-19.78, -4.28, -4.32)
    }

    PathCorner {
        targetname: "pump1b"
        target: "pump1a"
        position: Qt.vector3d(-20.14, -4.28, -4.32)
    }

    PathCorner {
        targetname: "d2"
        target: "d1"
        position: Qt.vector3d(-19.88, -3.8, -5.28)
    }

    PathCorner {
        targetname: "c1"
        target: "c2"
        position: Qt.vector3d(-20.04, -3.8, -5.28)
    }

    PathCorner {
        targetname: "c2"
        target: "c1"
        position: Qt.vector3d(-20.04, -3.98, -5.28)
    }

    PathCorner {
        targetname: "d1"
        target: "d2"
        position: Qt.vector3d(-19.88, -3.98, -5.28)
    }

    Rotating {
        body: map.model_25
        targetname: "pump"
        position: Qt.vector3d(-20.53, -4.24, -5.36)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 250
        fanfriction: 50
        message: "ambience/industrial4.wav"
        looped: true
        volume: 6
        spawnflags: 280
    }

    Rotating {
        body: map.model_26
        targetname: "pump"
        position: Qt.vector3d(-20.53, -4.33, -5.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 250
        fanfriction: 50
        message: "ambience/industrial4.wav"
        looped: true
        volume: 0
        spawnflags: 26
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    OnceTrigger {
        body: map.model_29
        target: "p_1"
    }

    Breakable {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-20.9, -4.64, -5.04)
        maxs: Qt.vector3d(-20.36, -4.12, -4.7)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    MultiManager {
        targetname: "p_mm1"
        position: Qt.vector3d(-20.52, -4, -4.2)
        targets: [{ name: "p_bubbles", delay: 0 }, { name: "p_ms1", delay: 5 }, { name: "p_water", delay: 2 }, { name: "pump", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "pump"
        position: Qt.vector3d(-20.6, -4.24, -4.52)
        message: "ambience/pumper.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "p_power"
        position: Qt.vector3d(-17.28, -2.56, -6.72)
        message: "ambience/breather.wav"
        looped: true
        health: 7
        preset: 4
        fadein: 2
        spawnflags: 18
    }

    MultiSource {
        targetname: "p_ms2"
        position: Qt.vector3d(-16.44, -2.82, -5.22)
        globalstate: "c2a1a_power_master"
    }

    OnceTrigger {
        body: map.model_32
        target: "p_g"
    }

    Water {
        body: map.model_33
        targetname: "p_water"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.04
        lip: 1.12
        wait: -1
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 120
        rendercolor: "#5c4d0a"
        mins: Qt.vector3d(-19.04, -6.32, -8.96)
        maxs: Qt.vector3d(-15.36, -4.24, -5.44)
    }

    Water {
        body: map.model_34
        targetname: "p_water"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.04
        lip: 1.12
        wait: -1
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 64
        rendercolor: "#5c4d0a"
        mins: Qt.vector3d(-23.52, -6.08, -9.12)
        maxs: Qt.vector3d(-19.36, -4.24, 0.16)
    }

    Water {
        body: map.model_35
        targetname: "p_water"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.04
        lip: 1.12
        wait: -1
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 64
        rendercolor: "#5c4d0a"
        mins: Qt.vector3d(-26.88, -4.64, -5.28)
        maxs: Qt.vector3d(-23.52, -4.24, -3.68)
    }

    Illusionary {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_37
        nextMap: "c2a1b"
        landmark: "lm1"
    }

    InfoLandmark {
        targetname: "lm1"
        position: Qt.vector3d(-12.16, 4.16, -8.64)
    }

    MultiManager {
        targetname: "p_mm2"
        position: Qt.vector3d(-16.48, -2.82, -4.96)
        targets: [{ name: "pumpon_save", delay: 0 }, { name: "gen_biglaser_trig1", delay: 0 }, { name: "gen_sparks", delay: 0 }, { name: "gen_laser4", delay: 0 }, { name: "gen_laser3", delay: 0 }, { name: "gen_laser2", delay: 0 }, { name: "gruntspawn", delay: 0 }, { name: "global1", delay: 0 }, { name: "p_power", delay: 1 }, { name: "p_fan", delay: 1 }, { name: "p_ms2", delay: 0 }]
    }

    EnvGlobal {
        targetname: "global1"
        position: Qt.vector3d(-16.48, -2.82, -4.64)
        globalstate: "c2a1_train_power"
        triggermode: 1
    }

    Wall {
        body: map.model_38
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    PushTrigger {
        brush: map.model_40
        targetname: "p_fan"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 14
        spawnflags: 2
        mins: Qt.vector3d(-22.4, -3.2, -8.96)
        maxs: Qt.vector3d(-20.48, -0.48, -7.04)
    }

    PushTrigger {
        brush: map.model_41
        movedir: Qt.vector3d(0, 1, 0)
        speed: 14
        mins: Qt.vector3d(-22.4, -3.2, -1.92)
        maxs: Qt.vector3d(-20.48, -0.48, 0)
    }

    ScriptedSequence {
        targetname: "grunt1seqa"
        position: Qt.vector3d(-22.4, 2.56, -6.24)
        entity: "grunt2"
        moveTo: 2
        radius: 5.12
        angle: 233
        spawnflags: 2
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Water {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.04
        wait: -1
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 120
        rendercolor: "#5c4d0a"
        mins: Qt.vector3d(-29.44, -1.28, 0)
        maxs: Qt.vector3d(-24.96, -0.96, 7.04)
    }

    EnvSound {
        position: Qt.vector3d(-27.52, 0.64, 4.32)
        radius: 1.28
        roomtype: 17
    }

    Ladder {
        brush: map.model_44
        mins: Qt.vector3d(-28.24, -1.12, 5.8)
        maxs: Qt.vector3d(-28.2, 0.16, 6.04)
    }

    Wall {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoDecal {
        position: Qt.vector3d(-23.52, -3.68, -3.35)
        source: "decals/_water2.png"
    }

    ScriptedSequence {
        targetname: "balconygrunts"
        position: Qt.vector3d(-18.08, 3.84, -6.08)
        entity: "balconygrunt2"
        moveTo: 2
        radius: 5.12
        angle: 95
        spawnflags: 98
    }

    OnceTrigger {
        body: map.model_46
        target: "balconygrunts"
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.72, 4.8, -6.72)
        message: "ambience/mechwhine.wav"
        looped: true
        health: 9
        spawnflags: 2
    }

    PathCorner {
        targetname: "hound2a"
        target: "hound2b"
        position: Qt.vector3d(-27.52, 0.32, 3.68)
    }

    PathCorner {
        targetname: "hound2b"
        target: "hound2c"
        position: Qt.vector3d(-27.52, 0.32, 6.08)
    }

    PathCorner {
        targetname: "hound2c"
        target: "hound2d"
        position: Qt.vector3d(-24.8, 0.32, 6.08)
    }

    PathCorner {
        targetname: "hound2d"
        target: "hound2a"
        position: Qt.vector3d(-27.36, 0.32, 6.08)
    }

    PathCorner {
        targetname: "hound1a"
        target: "hound1b"
        position: Qt.vector3d(-24.48, 0.32, 6.08)
    }

    PathCorner {
        targetname: "hound1b"
        target: "hound1c"
        position: Qt.vector3d(-21.44, 0.32, 6.08)
    }

    PathCorner {
        targetname: "hound1c"
        target: "hound1d"
        position: Qt.vector3d(-21.44, 0.32, 5.12)
    }

    PathCorner {
        targetname: "hound1d"
        target: "hound1e"
        position: Qt.vector3d(-21.44, -0.64, 2.24)
    }

    PathCorner {
        targetname: "hound1e"
        target: "hound1f"
        position: Qt.vector3d(-21.44, 0.32, 5.12)
    }

    PathCorner {
        targetname: "hound1f"
        target: "hound1a"
        position: Qt.vector3d(-21.6, 0.32, 6.08)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-12.16, 1.76, -5.28)
    }

    HandgrenadeItem {
        position: Qt.vector3d(-12.48, 1.76, -5.28)
    }

    HealthCharger {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-12.72, 2, -3.28)
        maxs: Qt.vector3d(-12.4, 2.48, -3.2)
    }

    HealthCharger {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-22.4, -2.88, -2.64)
        maxs: Qt.vector3d(-22.08, -2.4, -2.56)
    }

    Breakable {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 2
        mins: Qt.vector3d(-23.22, 4.16, 2.38)
        maxs: Qt.vector3d(-22.98, 5.1, 2.7)
    }

    Breakable {
        body: map.model_50
        target: "radio1_relay"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        mins: Qt.vector3d(-24.88, 4.16, 3.52)
        maxs: Qt.vector3d(-24.24, 4.8, 3.76)
    }

    Breakable {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 2
        mins: Qt.vector3d(-24.24, 4.16, 3.52)
        maxs: Qt.vector3d(-23.92, 5.1, 3.76)
    }

    Breakable {
        body: map.model_52
        target: "radio4_relay"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 2
        mins: Qt.vector3d(-24.32, 4.16, -6.96)
        maxs: Qt.vector3d(-24.08, 5.1, -6.64)
    }

    Breakable {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(-18.72, 3.84, -1.12)
        maxs: Qt.vector3d(-18.08, 4.32, -0.48)
    }

    Breakable {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 1
        mins: Qt.vector3d(-24.65, 3.85, -7.67)
        maxs: Qt.vector3d(-24.33, 4.09, -7.35)
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 1
        spawnobject: 4
        mins: Qt.vector3d(-24.33, 3.85, -7.35)
        maxs: Qt.vector3d(-24.01, 4.33, -7.03)
    }

    Breakable {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 1
        spawnobject: 4
        mins: Qt.vector3d(-24.33, 3.85, -7.67)
        maxs: Qt.vector3d(-24.01, 4.33, -7.35)
    }

    Trigger {
        body: map.model_57
    }

    Explosion {
        targetname: "radio1_relay"
        position: Qt.vector3d(-24.64, 4.48, 3.52)
        magnitude: 60
    }

    Breakable {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-18.88, 3.04, -8.48)
        maxs: Qt.vector3d(-18.24, 4, -7.84)
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 6
        mins: Qt.vector3d(-19.2, 3.04, -9.76)
        maxs: Qt.vector3d(-18.56, 3.52, -8.48)
    }

    Breakable {
        body: map.model_60
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-19.84, 3.04, -9.76)
        maxs: Qt.vector3d(-19.2, 3.68, -9.12)
    }

    AmbientGeneric {
        targetname: "comp_break1"
        position: Qt.vector3d(-26.72, 4.64, -10.72)
        message: "ambience/computalk2.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "comp_break2"
        position: Qt.vector3d(-24.16, 4.64, -12.48)
        message: "ambience/computalk2.wav"
        looped: true
        health: 5
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-26.4, 5.04, -3.28)
        message: "ambience/industrial4.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    MonsterMaker {
        targetname: "gruntspawn"
        position: Qt.vector3d(-24.8, 4, 0.96)
        eulerRotation: Qt.vector3d(0, 113, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 5
    }

    MonsterMaker {
        targetname: "gruntspawn"
        position: Qt.vector3d(-26.24, 4, -5.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 5
    }

    MonsterMaker {
        targetname: "gruntspawn"
        position: Qt.vector3d(-14.4, 3.36, -3.84)
        eulerRotation: Qt.vector3d(0, 85, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 5
    }

    ArmorCharger {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(-21.6, 4.16, 2.48)
        maxs: Qt.vector3d(-21.28, 4.64, 2.56)
    }

    Houndeye {
        position: Qt.vector3d(-24.48, -0.64, -1.6)
        eulerRotation: Qt.vector3d(0, 176, 0)
    }

    Houndeye {
        position: Qt.vector3d(-18.24, -0.64, -5.12)
        eulerRotation: Qt.vector3d(0, 176, 0)
    }

    Houndeye {
        position: Qt.vector3d(-21.28, -0.96, -4.96)
        eulerRotation: Qt.vector3d(0, 176, 0)
    }

    Explosion {
        targetname: "crateexpl1"
        position: Qt.vector3d(-22.08, 3.04, -3.68)
        magnitude: 150
    }

    Explosion {
        targetname: "crateexpl2"
        position: Qt.vector3d(-22.32, 3.04, -5.28)
        magnitude: 150
    }

    Breakable {
        body: map.model_62
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 18
        mins: Qt.vector3d(-22.88, 2.56, -4.48)
        maxs: Qt.vector3d(-22.4, 3.04, -3.84)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(-19.52, 3.36, -9.44)
        magnitude: 150
    }

    Breakable {
        body: map.model_63
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 6
        mins: Qt.vector3d(-25.6, 3.84, -12.96)
        maxs: Qt.vector3d(-24.64, 5.12, -12.64)
    }

    Breakable {
        body: map.model_64
        target: "comp_break2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 45
        material: 6
        mins: Qt.vector3d(-24.64, 3.84, -12.96)
        maxs: Qt.vector3d(-23.68, 5.12, -12.64)
    }

    Breakable {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 35
        material: 6
        mins: Qt.vector3d(-23.68, 3.84, -12.96)
        maxs: Qt.vector3d(-22.72, 5.12, -12.64)
    }

    Breakable {
        body: map.model_66
        target: "duct_crab"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        mins: Qt.vector3d(-23.2, 5.44, -12.32)
        maxs: Qt.vector3d(-23.04, 5.92, -11.68)
    }

    MonsterMaker {
        targetname: "duct_crab"
        position: Qt.vector3d(-23.36, 5.6, -12)
        eulerRotation: Qt.vector3d(0, 96, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 6
        delay: 1.5
        spawnflags: 2
    }

    Shooter {
        targetname: "crateexpl2"
        position: Qt.vector3d(-22.32, 3.36, -5.28)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "crateexpl1"
        position: Qt.vector3d(-22.08, 3.36, -3.68)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 1
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(-19.52, 3.36, -9.44)
        movedir: Qt.vector3d(0, 1, 0)
        count: 10
        speed: 4
        variance: 0.55
        life: 1
        shootsounds: 2
        shot: Debris {
            model: Component {
                Assets.Woodgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    HumanGrunt {
        targetname: "balconygrunt2"
        netname: "squad_back"
        position: Qt.vector3d(-18.16, 3.12, -8.8)
        eulerRotation: Qt.vector3d(0, 37, 0)
        spawnflags: 3
    }

    Breakable {
        body: map.model_67
        targetname: "duct_crab2_break"
        target: "duct_crab2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        delay: 0.5
        mins: Qt.vector3d(-26.64, 5.2, -3.6)
        maxs: Qt.vector3d(-26.16, 5.28, -2.96)
    }

    MonsterMaker {
        targetname: "duct_crab2"
        position: Qt.vector3d(-26.4, 5.28, -3.28)
        eulerRotation: Qt.vector3d(0, -157, 0)
        monstertype: "monster_headcrab"
        monsterComponent: Headcrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 6
        maxLiveChildren: 1
        delay: 1
        spawnflags: 2
    }

    HumanGrunt {
        netname: "squad_lift"
        position: Qt.vector3d(-24.8, 4, 2)
        eulerRotation: Qt.vector3d(0, -13, 0)
        spawnflags: 35
    }

    Breakable {
        body: map.model_68
        target: "comp_break1_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 6
        mins: Qt.vector3d(-27.04, 4, -11.2)
        maxs: Qt.vector3d(-26.88, 5.12, -10.24)
    }

    Breakable {
        body: map.model_69
        targetname: "comp_break1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 6
        spawnflags: 1
        mins: Qt.vector3d(-27.2, 3.84, -11.2)
        maxs: Qt.vector3d(-26.88, 5.12, -10.24)
    }

    MultiManager {
        targetname: "comp_break1_mm"
        position: Qt.vector3d(-26.56, 4.64, -11.04)
        targets: [{ name: "overheadpipes1", delay: 4 }, { name: "comp_break1_beam#1", delay: 3 }, { name: "comp_break1_beam", delay: 0 }, { name: "comp_break1_beams", delay: 3 }, { name: "comp_break1_spark2#1", delay: 4 }, { name: "comp_break1", delay: 3 }, { name: "comp_break1_spark2", delay: 3 }, { name: "comp_break1_spark1", delay: 0 }]
    }

    Spark {
        targetname: "comp_break1_spark1"
        position: Qt.vector3d(-27, 4.88, -10.84)
        spawnflags: 32
    }

    Spark {
        targetname: "comp_break1_spark1"
        position: Qt.vector3d(-27, 4.96, -10.44)
        spawnflags: 32
    }

    Spark {
        targetname: "comp_break1_spark2"
        position: Qt.vector3d(-27, 4.2, -10.72)
        spawnflags: 32
    }

    Explosion {
        targetname: "comp_break1"
        position: Qt.vector3d(-26.84, 4.2, -10.72)
        magnitude: 50
    }

    Beam {
        targetname: "comp_break1_beams"
        position: Qt.vector3d(-25.84, 4.1, -10.88)
        source: "sprites/xbeam3.png"
        lightningStart: "comp_break1_beams_1a"
        lightningEnd: "comp_break1_beams_1b"
        life: 0
        strikeTime: 1
        boltWidth: 50
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 250
        radius: 2.56
        rendercolor: "#f78217"
        spawnflags: 256
    }

    InfoTarget {
        targetname: "comp_break1_beams_1a"
        position: Qt.vector3d(-26.97, 4.1, -10.75)
    }

    InfoTarget {
        targetname: "comp_break1_beams_1b"
        position: Qt.vector3d(-25.58, 4.1, -10.06)
    }

    Beam {
        targetname: "comp_break1_beams"
        position: Qt.vector3d(-25.52, 4.1, -10.88)
        source: "sprites/xbeam3.png"
        lightningStart: "comp_break1_beams_1a"
        lightningEnd: "comp_break1_beams_1c"
        life: 0
        strikeTime: 1
        boltWidth: 50
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#ffffff"
        spawnflags: 256
    }

    InfoTarget {
        targetname: "comp_break1_beams_1c"
        position: Qt.vector3d(-26.54, 4.1, -10.54)
    }

    Beam {
        targetname: "comp_break1_beam"
        position: Qt.vector3d(-26.16, 4.1, -10.88)
        source: "sprites/fire.png"
        frameCount: 15
        lightningStart: "comp_break1_beams_1a"
        lightningEnd: "comp_break1_beams_1b"
        life: 0
        strikeTime: 1
        boltWidth: 30
        noiseAmplitude: 0
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 150
        radius: 2.56
        rendercolor: "#092c88"
        spawnflags: 256
    }

    Sprite {
        targetname: "comp_break1"
        position: Qt.vector3d(-26.64, 4.56, -10.56)
        source: "sprites/gexplo.png"
        frameCount: 23
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Breakable {
        body: map.model_70
        targetname: "overheadpipes1"
        target: "overheadpipes1_targ"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 5
        material: 2
        mins: Qt.vector3d(-26.84, 5.28, -10.82)
        maxs: Qt.vector3d(-26.16, 5.8, -10.5)
    }

    Sprite {
        targetname: "overheadpipes1_spr"
        position: Qt.vector3d(-26.6, 5.56, -10.52)
        source: "sprites/eexplo.png"
        frameCount: 25
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "overheadpipes1_targ"
        position: Qt.vector3d(-26.68, 5.48, -11.24)
        targets: [{ name: "overheadpipes1_wav#1", delay: 2 }, { name: "overheadpipes1_wav", delay: 0 }, { name: "overheadpipes1_mma", delay: 4 }, { name: "overheadpipes1_spr", delay: 0 }]
    }

    MultiManager {
        targetname: "overheadpipes1_mma"
        position: Qt.vector3d(-26.52, 5.48, -11.24)
        targets: [{ name: "overheadpipes1_targ", delay: 3 }]
    }

    AmbientGeneric {
        targetname: "overheadpipes1_wav"
        position: Qt.vector3d(-26.56, 5.48, -10.84)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 20
    }

    InfoDecal {
        targetname: "comp_break1_beams"
        position: Qt.vector3d(-25.52, 4.09, -10)
        source: "decals/_smscorch1.png"
    }

    HumanGrunt {
        netname: "squad_lift"
        position: Qt.vector3d(-21.92, 4, 1.6)
        eulerRotation: Qt.vector3d(0, 64, 0)
        spawnflags: 3
    }

    HumanGrunt {
        netname: "squad_lift"
        position: Qt.vector3d(-20.8, 4, 1.12)
        eulerRotation: Qt.vector3d(0, 64, 0)
        spawnflags: 3
    }

    TripmineMine {
        position: Qt.vector3d(-22.4, 3.44, -11.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_71
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 9
        mins: Qt.vector3d(-25.28, 3.04, -8.8)
        maxs: Qt.vector3d(-24.64, 4, -8.16)
    }

    Breakable {
        body: map.model_72
        target: "ammo3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-25.28, 3.04, -9.44)
        maxs: Qt.vector3d(-24.64, 4, -8.8)
    }

    Breakable {
        body: map.model_73
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 18
        mins: Qt.vector3d(-24.64, 3.04, -10.08)
        maxs: Qt.vector3d(-24, 3.52, -9.44)
    }

    Breakable {
        body: map.model_74
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 18
        mins: Qt.vector3d(-24.64, 3.04, -8.64)
        maxs: Qt.vector3d(-24, 3.52, -8)
    }

    Breakable {
        body: map.model_75
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 17
        mins: Qt.vector3d(-23.84, 3.04, -10.88)
        maxs: Qt.vector3d(-23.2, 4, -10.24)
    }

    Breakable {
        body: map.model_76
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 18
        mins: Qt.vector3d(-23.2, 3.04, -10.88)
        maxs: Qt.vector3d(-22.56, 4, -10.24)
    }

    AmbientGeneric {
        targetname: "comp_break1_beams"
        position: Qt.vector3d(-26.56, 4.16, -10.84)
        message: "ambience/burning3.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    HurtTrigger {
        body: map.model_77
        targetname: "comp_break1_beams"
        dmg: 150
        damagetype: 8
        spawnflags: 2
    }

    Explosion {
        targetname: "comp_break2"
        position: Qt.vector3d(-24.16, 4.36, -12.48)
        magnitude: 50
    }

    Breakable {
        body: map.model_78
        target: "overheadpipes2_targ"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(-23.76, 4.24, -10.36)
        maxs: Qt.vector3d(-21.76, 5.28, -9.96)
    }

    AmbientGeneric {
        targetname: "overheadpipes2_wav"
        position: Qt.vector3d(-23.44, 4.92, -9.92)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 20
    }

    MultiManager {
        targetname: "overheadpipes2_mma"
        position: Qt.vector3d(-23.44, 4.92, -9.52)
        targets: [{ name: "overheadpipes2_targ", delay: 3 }]
    }

    MultiManager {
        targetname: "overheadpipes2_targ"
        position: Qt.vector3d(-23.6, 4.92, -9.52)
        targets: [{ name: "overheadpipes2_wav", delay: 0 }, { name: "overheadpipes2_wav#1", delay: 2 }, { name: "overheadpipes2_mma", delay: 4 }, { name: "overheadpipes2_spr", delay: 0 }]
    }

    Sprite {
        targetname: "overheadpipes2_spr"
        position: Qt.vector3d(-23.52, 4.6, -10.16)
        source: "sprites/eexplo.png"
        frameCount: 25
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Explosion {
        targetname: "overheadpipes2_expl"
        position: Qt.vector3d(-22.88, 4.44, -10.16)
        magnitude: 50
    }

    Breakable {
        body: map.model_79
        target: "overheadpipes3_targ"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(-21.2, 4.24, -10.36)
        maxs: Qt.vector3d(-19.2, 5.28, -9.96)
    }

    Explosion {
        targetname: "overheadpipes3_expl"
        position: Qt.vector3d(-20.08, 4.44, -10.16)
        magnitude: 50
    }

    AmbientGeneric {
        targetname: "overheadpipes3_wav"
        position: Qt.vector3d(-19.36, 4.92, -9.92)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 20
    }

    MultiManager {
        targetname: "overheadpipes3_mma"
        position: Qt.vector3d(-19.52, 4.92, -9.52)
        targets: [{ name: "overheadpipes3_targ", delay: 3 }]
    }

    MultiManager {
        targetname: "overheadpipes3_targ"
        position: Qt.vector3d(-19.36, 4.92, -9.52)
        targets: [{ name: "overheadpipes3_wav", delay: 0 }, { name: "overheadpipes3_wav#1", delay: 2 }, { name: "overheadpipes3_mma", delay: 5 }, { name: "overheadpipes3_spr", delay: 0 }]
    }

    Breakable {
        body: map.model_80
        target: "overheadpipes4_targ"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        mins: Qt.vector3d(-18.76, 4.08, -9.84)
        maxs: Qt.vector3d(-18.36, 5.28, -8.17)
    }

    Explosion {
        targetname: "overheadpipes4_expl"
        position: Qt.vector3d(-18.56, 4.28, -8.74)
        magnitude: 50
    }

    Sprite {
        targetname: "overheadpipes3_spr"
        position: Qt.vector3d(-19.52, 4.6, -10.16)
        source: "sprites/eexplo.png"
        frameCount: 25
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "overheadpipes4_spr"
        position: Qt.vector3d(-18.56, 4.68, -9.56)
        source: "sprites/eexplo.png"
        frameCount: 25
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "overheadpipes4_targ"
        position: Qt.vector3d(-18, 4.92, -9.04)
        targets: [{ name: "overheadpipes4_wav", delay: 0 }, { name: "overheadpipes4_wav#1", delay: 2 }, { name: "overheadpipes4_mma", delay: 4 }, { name: "overheadpipes4_spr", delay: 0 }]
    }

    MultiManager {
        targetname: "overheadpipes4_mma"
        position: Qt.vector3d(-18.16, 4.92, -9.04)
        targets: [{ name: "overheadpipes4_targ", delay: 4 }]
    }

    AmbientGeneric {
        targetname: "overheadpipes4_wav"
        position: Qt.vector3d(-18.16, 4.92, -9.44)
        message: "ambience/steamburst1.wav"
        soundLength: 1.3
        health: 10
        spawnflags: 20
    }

    RelayTrigger {
        targetname: "overheadpipes4_targ"
        target: "overheadpipes4_expl"
        position: Qt.vector3d(-18, 4.92, -9.44)
        triggerstate: 1
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "overheadpipes3_targ"
        target: "overheadpipes3_expl"
        position: Qt.vector3d(-19.52, 4.92, -9.92)
        triggerstate: 1
        spawnflags: 1
    }

    RelayTrigger {
        targetname: "overheadpipes2_targ"
        target: "overheadpipes2_expl"
        position: Qt.vector3d(-23.6, 4.92, -9.92)
        triggerstate: 1
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "comp_break1_beam"
        position: Qt.vector3d(-26.4, 4.16, -10.88)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 10
        spawnflags: 20
    }

    Sprite {
        targetname: "crateexpl1"
        position: Qt.vector3d(-22.08, 3.48, -3.68)
        source: "sprites/eexplo.png"
        frameCount: 25
        spriteScale: 2
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "crateexpl2"
        position: Qt.vector3d(-22.32, 3.48, -5.28)
        source: "sprites/dexplo.png"
        frameCount: 26
        spriteScale: 3
        framerate: 18
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Trigger {
        body: map.model_81
    }

    Illusionary {
        body: map.model_82
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Rotating {
        body: map.model_83
        position: Qt.vector3d(-19.28, -2.8, -2.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1000
        fanfriction: 20
        volume: 10
        spawnflags: 9
    }

    Spark {
        targetname: "gen_sparks"
        position: Qt.vector3d(-19.48, -2.68, -5.64)
        spawnflags: 64
    }

    Spark {
        targetname: "gen_sparks"
        position: Qt.vector3d(-20.16, -2.96, -5.76)
        spawnflags: 64
    }

    Illusionary {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Rotating {
        body: map.model_85
        position: Qt.vector3d(-19.28, -2.8, -6.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1000
        fanfriction: 20
        volume: 10
        spawnflags: 9
    }

    Laser {
        targetname: "gen_laser"
        position: Qt.vector3d(-20.2, -2.8, -5.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "houndzap"
        damage: 1200
        width: 10
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        renderamt: 250
        rendercolor: "#0606bb"
        spawnflags: 32
    }

    Beam {
        targetname: "gen_laser2"
        position: Qt.vector3d(-19.4, -2.96, -5.57)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "gen_laser2"
        life: 1.5
        strikeTime: 2
        boltWidth: 20
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 250
        radius: 2.56
        rendercolor: "#0606bb"
        spawnflags: 37
    }

    Laser {
        targetname: "gen_laser"
        position: Qt.vector3d(-20.2, -2.8, -5.56)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "houndzap"
        damage: 1200
        width: 40
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        renderamt: 150
        rendercolor: "#e0e0fe"
        spawnflags: 32
    }

    MultiManager {
        targetname: "gen_biglaser_trig1"
        position: Qt.vector3d(-20.16, -2.56, -4.48)
        targets: [{ name: "shakelaser_wav", delay: 0 }, { name: "shakelaser_mma", delay: 2 }, { name: "shake", delay: 0 }, { name: "gen_laser#1", delay: 0.7 }, { name: "gen_laser", delay: 0 }]
    }

    Headcrab {
        targetname: "houndzap"
        position: Qt.vector3d(-18.96, -2.96, -4.48)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Beam {
        targetname: "gen_laser3"
        position: Qt.vector3d(-20.04, -2.8, -5.56)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "gen_laser3"
        life: 0.6
        strikeTime: 1.7
        boltWidth: 20
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 250
        radius: 2.56
        rendercolor: "#0606bb"
        spawnflags: 37
    }

    Beam {
        targetname: "gen_laser4"
        position: Qt.vector3d(-19.56, -2.68, -5.56)
        source: "sprites/lgtning.png"
        frameCount: 3
        lightningStart: "gen_laser4"
        life: 1.5
        strikeTime: 2
        boltWidth: 20
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 250
        radius: 2.56
        rendercolor: "#0606bb"
        spawnflags: 37
    }

    Shake {
        targetname: "shake"
        position: Qt.vector3d(-20.36, -2.56, -4.48)
        amplitude: 4
        frequency: 128
        duration: 1
        radius: 3.2
    }

    MultiManager {
        targetname: "shakelaser_mma"
        position: Qt.vector3d(-20.16, -2.56, -4.72)
        targets: [{ name: "shakelaser_wav", delay: 0 }, { name: "shakelaser#1", delay: 0.7 }, { name: "shake", delay: 0 }, { name: "shakelaser_mmb", delay: 2.5 }, { name: "shakelaser", delay: 0 }]
    }

    Laser {
        targetname: "shakelaser"
        position: Qt.vector3d(-20.2, -2.8, -6.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "shakelaser_targ"
        damage: 1200
        width: 10
        noiseAmplitude: 255
        textureScroll: 35
        framestart: 0
        renderamt: 250
        rendercolor: "#0606bb"
        spawnflags: 32
    }

    Laser {
        targetname: "shakelaser"
        position: Qt.vector3d(-20.2, -2.8, -6.06)
        source: "sprites/lgtning.png"
        frameCount: 3
        laserTarget: "shakelaser_targ"
        damage: 1200
        width: 40
        noiseAmplitude: 20
        textureScroll: 35
        framestart: 0
        renderamt: 150
        rendercolor: "#e0e0fe"
        spawnflags: 32
    }

    InfoTarget {
        targetname: "shakelaser_targ"
        position: Qt.vector3d(-20.16, -2.8, -3.39)
    }

    MultiManager {
        targetname: "shakelaser_mmb"
        position: Qt.vector3d(-20.16, -2.56, -4.96)
        targets: [{ name: "shakelaser_mma", delay: 0 }]
    }

    AmbientGeneric {
        position: Qt.vector3d(-20, -2.76, -6.08)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-19.92, -2.76, -2.88)
        message: "ambience/labdrone2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "shakelaser_wav"
        position: Qt.vector3d(-20.56, -2.56, -5.52)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 3
        spawnflags: 52
    }

    AmbientGeneric {
        targetname: "shakelaser_wav"
        position: Qt.vector3d(-20.72, -2.56, -5.52)
        message: "debris/zap1.wav"
        soundLength: 1.4
        health: 10
        spawnflags: 52
    }

    TripmineMine {
        position: Qt.vector3d(-29.36, 0.32, 3.12)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-25.68, 0.96, 3.12)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-29.36, 0.32, 1.36)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    TripmineMine {
        position: Qt.vector3d(-25.68, 0.96, 1.36)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    ExplosiveBarrel {
        body: map.model_86
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_87
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_88
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    ExplosiveBarrel {
        body: map.model_89
        mins: Qt.vector3d(-0.24, -0.32, -0.24)
        maxs: Qt.vector3d(0.24, 0.32, 0.24)
    }

    OnceTrigger {
        body: map.model_90
        target: "liftgrunts_mm"
        master: "p_mm1"
    }

    MultiManager {
        targetname: "liftgrunts_mm"
        position: Qt.vector3d(-24, 0.8, 6.4)
        targets: [{ name: "lift1", delay: 0 }, { name: "lift_grunt_maker", delay: 0.5 }]
    }

    MonsterMaker {
        targetname: "lift_grunt_maker"
        position: Qt.vector3d(-27.84, 4.64, 2.56)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MonsterMaker {
        targetname: "lift_grunt_maker"
        position: Qt.vector3d(-27.2, 4.64, 2.32)
        eulerRotation: Qt.vector3d(0, 180, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 1
        delay: 1
    }

    MultiManager {
        targetname: "duct_crab2_break"
        position: Qt.vector3d(-26.8, 4.4, -4.08)
        targets: [{ name: "scares1_bellow2", delay: 6 }, { name: "scares1_bellow", delay: 0 }, { name: "scares1_sound1#2", delay: 7 }, { name: "scares1_sound2#1", delay: 5.5 }, { name: "scares1_sound1#1", delay: 4 }, { name: "scares1_sound2", delay: 2.5 }, { name: "scares1_sound1", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "scares1_sound1"
        position: Qt.vector3d(-26.96, 4.4, -4.4)
        message: "garg/gar_step2.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "scares1_sound1"
        position: Qt.vector3d(-26.96, 4.4, -4.56)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "scares1_sound2"
        position: Qt.vector3d(-26.64, 4.4, -4.56)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "scares1_sound2"
        position: Qt.vector3d(-26.64, 4.4, -4.4)
        message: "garg/gar_step1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "scares1_bellow"
        position: Qt.vector3d(-26.8, 4.4, -4.88)
        message: "garg/gar_idle2.wav"
        soundLength: 4.4
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "scares1_bellow2"
        position: Qt.vector3d(-26.8, 4.4, -5.2)
        message: "garg/gar_pain3.wav"
        soundLength: 2.2
        health: 10
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_91
        target: "scares2_mm"
        master: "p_mm1"
    }

    MultiManager {
        targetname: "scares2_mm"
        position: Qt.vector3d(-21.04, 0.88, 4.24)
        targets: [{ name: "scares2_bellow2", delay: 6 }, { name: "scares2_bellow", delay: 0 }, { name: "scares2_sound1#2", delay: 7 }, { name: "scares2_sound2#1", delay: 5.5 }, { name: "scares2_sound1#1", delay: 4 }, { name: "scares2_sound2", delay: 2.5 }, { name: "scares2_sound1", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "scares2_sound1"
        position: Qt.vector3d(-21.2, 0.88, 3.92)
        message: "garg/gar_step2.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    Shake {
        targetname: "scares2_sound1"
        position: Qt.vector3d(-21.2, 0.88, 3.76)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    Shake {
        targetname: "scares2_sound2"
        position: Qt.vector3d(-20.88, 0.88, 3.76)
        amplitude: 2
        frequency: 64
        duration: 1
        radius: 5
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "scares2_sound2"
        position: Qt.vector3d(-20.88, 0.88, 3.92)
        message: "garg/gar_step1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 49
    }

    AmbientGeneric {
        targetname: "scares2_bellow"
        position: Qt.vector3d(-21.04, 0.88, 3.44)
        message: "garg/gar_idle2.wav"
        soundLength: 4.4
        health: 10
        spawnflags: 17
    }

    AmbientGeneric {
        targetname: "scares2_bellow2"
        position: Qt.vector3d(-21.04, 0.88, 3.12)
        message: "garg/gar_pain3.wav"
        soundLength: 2.2
        health: 10
        spawnflags: 17
    }

    Wall {
        body: map.model_92
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ScriptedSequence {
        targetname: "grunt1seqb"
        position: Qt.vector3d(-24.48, 3.84, -3.52)
        entity: "grunt1"
        moveTo: 2
        radius: 5.12
        angle: 270
        delay: 1
        spawnflags: 2
    }

    MultiManager {
        targetname: "grunt1seq"
        position: Qt.vector3d(-20.8, 2.56, -4.96)
        targets: [{ name: "grunt_seqb", delay: 1 }, { name: "grunt_seqa", delay: 0 }]
        spawnflags: 33
    }

    Breakable {
        body: map.model_93
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(-25.44, 3.84, -10.72)
        maxs: Qt.vector3d(-24.8, 4.8, -10.08)
    }

    Breakable {
        body: map.model_94
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(-24.96, 3.84, -11.36)
        maxs: Qt.vector3d(-24.32, 4.32, -10.72)
    }

    Explosion {
        targetname: "crateexpl02"
        position: Qt.vector3d(-13.76, 3.68, -3.36)
        magnitude: 150
    }

    Breakable {
        body: map.model_95
        targetname: "crateexpl02"
        target: "crateexpl02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-14.08, 3.2, -3.68)
        maxs: Qt.vector3d(-13.44, 4.48, -3.04)
    }

    Breakable {
        body: map.model_96
        targetname: "crateexpl02"
        target: "crateexpl02"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-14.72, 3.2, -3.68)
        maxs: Qt.vector3d(-14.08, 3.84, -3.04)
    }

    Trigger {
        body: map.model_97
    }

    Wall {
        body: map.model_98
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_99
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_100
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        body: map.model_101
        targetname: "p_power"
        target: "poweron"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 0.05
        lip: 0
        wait: -1
        sounds: 1
        spawnflags: 1
        mins: Qt.vector3d(-17.38, -1.72, -6.32)
        maxs: Qt.vector3d(-17.06, -1.56, -6.3)
    }

    Button {
        body: map.model_102
        target: "p_mm2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: -1
        lockedSound: 2
        unlockedSound: 3
        master: "p_mm1"
        spawnflags: 1
        mins: Qt.vector3d(-16.2, -2.8, -5.36)
        maxs: Qt.vector3d(-15.96, -2.44, -5.12)
    }

    Leech {
        position: Qt.vector3d(-24.8, -4.48, -4.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-24.32, -4.48, -4.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-27.2, -4.48, -4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-22.08, -4.48, -3.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-22.4, -4.48, -5.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-21.28, -4.48, -4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-21.28, -4.48, -5.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-22.24, -4.48, -6.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-22.56, -4.48, -4.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-25.92, -4.48, -4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-28, -4.48, -4)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Leech {
        position: Qt.vector3d(-28.48, -4.48, -5.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-28.6, -4.6, -3.68)
        eulerRotation: Qt.vector3d(0, -56, 0)
        spawnflags: 3
    }

    RelayTrigger {
        targetname: "radio1_relay"
        target: "radio1_wav"
        position: Qt.vector3d(-24.32, 4.48, 3.2)
    }

    RelayTrigger {
        targetname: "radio1_wav"
        position: Qt.vector3d(-24.16, 4.48, 3.2)
        killtarget: "radio1_wav"
    }

    RelayTrigger {
        targetname: "radio4_relay"
        target: "radio4_wav"
        position: Qt.vector3d(-24.72, 4.72, -7.12)
    }

    RelayTrigger {
        targetname: "radio4_wav"
        position: Qt.vector3d(-24.56, 4.72, -7.12)
        killtarget: "radio4_wav"
    }

    Trigger {
        body: map.model_103
    }
}
