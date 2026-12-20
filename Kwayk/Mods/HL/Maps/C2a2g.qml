import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "On A Rail"
    skyname: "night"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a2g/maps/lightmap.png")
    }

    Assets.C2a2g_map {
        id: map
    }

    Assets.C2a2g_map_hull0 {
        id: hull
    }

    Assets.C2a2g_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2g/meshes/solid_0_hull0_mesh.mesh")
    }

    PathTrack {
        targetname: "train14"
        target: "train15"
        position: Qt.vector3d(34.12, -7.84, 7.92)
    }

    PathTrack {
        targetname: "train15"
        target: "train16"
        position: Qt.vector3d(33.48, -7.84, 6.64)
    }

    PathTrack {
        targetname: "train16"
        target: "train17"
        position: Qt.vector3d(32.2, -7.84, 6)
    }

    Player {
        id: player
        position: Qt.vector3d(35.68, -7.28, 14.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_2
        targetname: "tblast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.56
        wait: 4
        movesnd: 1
        stopsnd: 6
        master: "trainblastdoorsmaster"
        spawnflags: 544
        mins: Qt.vector3d(12.2, -8, -5.24)
        maxs: Qt.vector3d(14, -4.88, -4.88)
    }

    Door {
        body: map.model_3
        targetname: "tblast2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.56
        wait: 4
        movesnd: 1
        stopsnd: 6
        master: "trainblastdoorsmaster"
        spawnflags: 544
        mins: Qt.vector3d(10.44, -8, -5.24)
        maxs: Qt.vector3d(12.2, -4.88, -4.88)
    }

    HumanGrunt {
        position: Qt.vector3d(22.64, -7.64, 4.4)
        eulerRotation: Qt.vector3d(0, -93, 0)
        weapons: 5
    }

    AmbientGeneric {
        targetname: "radio1"
        position: Qt.vector3d(23.64, -7.2, 2.12)
        message: "ambience/deadsignal2.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    Breakable {
        body: map.model_4
        target: "radio1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 50
        material: 2
        mins: Qt.vector3d(23.8, -7.36, 1.96)
        maxs: Qt.vector3d(24.04, -6.42, 2.28)
    }

    InfoDecal {
        position: Qt.vector3d(24.12, -6.37, 0.55)
        source: "decals/_rust003.png"
    }

    EnvSound {
        position: Qt.vector3d(9, -7.16, -0.52)
        radius: 0.64
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(10.32, -7.16, -0.44)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(17.4, -6.64, 1.04)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(17.4, -6.64, 1.88)
        radius: 0.64
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(22.56, -6.96, 2.52)
        radius: 0.64
        roomtype: 17
    }

    EnvSound {
        position: Qt.vector3d(22.6, -6.96, 3.88)
        radius: 0.64
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(30.84, -6.96, 6)
        radius: 0.64
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(17.96, -6.96, 6)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(12.24, -6.96, -4.2)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(12.24, -6.96, -6.16)
        radius: 0.64
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(12.2, -14.4, -14.28)
        radius: 0.32
        roomtype: 12
    }

    PathTrack {
        targetname: "c2a2trackup"
        position: Qt.vector3d(12.2, -7.84, -9.76)
        netname: "c2a3liftmm"
    }

    PathTrack {
        targetname: "c2a2trackdown"
        target: "a2a3-1"
        position: Qt.vector3d(12.2, -15.04, -9.76)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_6
        mins: Qt.vector3d(9.13, -14.88, -6.84)
        maxs: Qt.vector3d(9.39, -6.4, -6.8)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(12.2, -14.36, -13.84)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(12.2, -14.4, -13.32)
        radius: 0.32
        roomtype: 13
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathTrack {
        targetname: "train17"
        target: "train18"
        position: Qt.vector3d(21, -7.84, 6)
    }

    PathTrack {
        targetname: "train18"
        target: "train19"
        position: Qt.vector3d(14.12, -7.84, 6)
        spawnflags: 1
    }

    EnvSound {
        position: Qt.vector3d(34.2, -7.04, 13.16)
        radius: 0.32
        roomtype: 13
    }

    AmbientGeneric {
        position: Qt.vector3d(34.2, -7.04, 12.44)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(34.2, -7.04, 11.72)
        radius: 0.32
        roomtype: 12
    }

    HurtTrigger {
        body: map.model_9
        dmg: 20
        damagetype: 256
    }

    Wall {
        body: map.model_10
        targetname: "tbgreen"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wall {
        body: map.model_11
        targetname: "tbred"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    PathTrack {
        targetname: "train19"
        target: "train20"
        position: Qt.vector3d(12.84, -7.84, 5.36)
    }

    PathTrack {
        targetname: "train20"
        target: "train21"
        position: Qt.vector3d(12.2, -7.84, 4.08)
    }

    PathTrack {
        targetname: "train21"
        target: "c2a2trackup"
        position: Qt.vector3d(12.2, -7.84, -8)
    }

    PathTrack {
        targetname: "a2a3-1"
        target: "a2a3-2"
        position: Qt.vector3d(12.2, -15.04, -12.72)
    }

    PathTrack {
        targetname: "a2a3-2"
        target: "a2a3-3"
        position: Qt.vector3d(12.2, -15.04, -15.4)
    }

    PathTrack {
        targetname: "a2a3-3"
        target: "a2a3-4"
        position: Qt.vector3d(12.84, -15.04, -16.68)
    }

    PathTrack {
        targetname: "a2a3-4"
        target: "a2a3-5"
        position: Qt.vector3d(14.12, -15.04, -17.32)
    }

    PathTrack {
        targetname: "tracks08"
        target: "z1track8"
        position: Qt.vector3d(12.2, -15.04, -15.4)
    }

    InfoLandmark {
        targetname: "c2a2/3"
        position: Qt.vector3d(17.2, -14.16, -17.32)
    }

    PathTrack {
        targetname: "a2a3-5"
        target: "a2a3-6"
        position: Qt.vector3d(20.28, -15.04, -17.32)
    }

    PathTrack {
        targetname: "tracks08"
        target: "z1track8"
        position: Qt.vector3d(22.2, -15.04, -19.24)
    }

    ChangeLevelTrigger {
        body: map.model_12
        nextMap: "c2a3"
        landmark: "c2a2/3"
    }

    MultiManager {
        targetname: "c2a3liftmm"
        position: Qt.vector3d(12.2, -7.16, -10.2)
        targets: [{ name: "c2a3lift", delay: 0 }]
    }

    Door {
        body: map.model_13
        targetname: "blast1"
        netname: "c2a2gc2a2htrans"
        globalname: "c2a2gblast1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.75
        lip: 0.16
        wait: 4
        movesnd: 7
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(5.56, -7.84, -0.52)
        maxs: Qt.vector3d(5.68, -6.44, 0.76)
    }

    Door {
        body: map.model_14
        targetname: "blast1"
        globalname: "c2a2gblast1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.75
        lip: 0.16
        wait: 4
        movesnd: 7
        stopsnd: 7
        spawnflags: 32
        mins: Qt.vector3d(5.56, -7.84, -1.8)
        maxs: Qt.vector3d(5.68, -6.44, -0.52)
    }

    Button {
        body: map.model_15
        target: "blast1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(6.28, -7.46, 0.74)
        maxs: Qt.vector3d(6.42, -7.24, 0.76)
    }

    TransitionTrigger {
        body: map.model_16
        targetname: "c2a2gc2a2h"
    }

    InfoLandmark {
        targetname: "c2a2gc2a2h"
        position: Qt.vector3d(4.16, -7.15, 0.44)
    }

    ChangeLevelTrigger {
        body: map.model_17
        targetname: "c2a2gc2a2htrans"
        nextMap: "c2a2h"
        landmark: "c2a2gc2a2h"
        changetarget: "blast2"
        spawnflags: 2
    }

    InfoDecal {
        position: Qt.vector3d(32.2, 0.28, 16.39)
        source: "decals/_large%23s2.png"
    }

    PathTrack {
        targetname: "c2a2clinklifttop"
        target: "endtrain8"
        position: Qt.vector3d(34.12, -2, 16.44)
    }

    Zombie {
        position: Qt.vector3d(38.28, -7.64, 16.4)
        eulerRotation: Qt.vector3d(0, 110, 0)
        spawnflags: 3
    }

    InfoDecal {
        position: Qt.vector3d(37.67, -7.68, 14.98)
        source: "decals/_blood5.png"
    }

    InfoDecal {
        position: Qt.vector3d(37.46, -7.68, 15.88)
        source: "decals/_blood6.png"
    }

    InfoDecal {
        position: Qt.vector3d(36.92, -7.41, 14.44)
        source: "decals/_blood1.png"
    }

    EnvSound {
        position: Qt.vector3d(37, -7.16, 18.12)
        radius: 0.32
        roomtype: 4
    }

    EnvSound {
        position: Qt.vector3d(37.48, -7.16, 17.24)
        radius: 0.32
        roomtype: 17
    }

    Ladder {
        brush: map.model_18
        mins: Qt.vector3d(36.9, -7.68, 19.36)
        maxs: Qt.vector3d(37.22, -0.56, 19.4)
    }

    Illusionary {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    InfoLandmark {
        targetname: "c2a2fc2a2g"
        position: Qt.vector3d(37.04, -3.92, 18.96)
    }

    ChangeLevelTrigger {
        body: map.model_20
        nextMap: "c2a2f"
        landmark: "c2a2fc2a2g"
    }

    ChangeLevelTrigger {
        body: map.model_21
        nextMap: "c2a2f"
        landmark: "c2a2fc2a2g2"
    }

    InfoLandmark {
        targetname: "c2a2fc2a2g2"
        position: Qt.vector3d(34.12, -3.88, 16.44)
    }

    Wall {
        body: map.model_22
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_23
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        rendermode: 2
        renderamt: 92
        mins: Qt.vector3d(36.44, -7.28, 14.56)
        maxs: Qt.vector3d(36.48, -6.8, 15.44)
    }

    Breakable {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 20
        rendermode: 2
        renderamt: 92
        mins: Qt.vector3d(36.44, -7.28, 15.6)
        maxs: Qt.vector3d(36.48, -6.8, 16.48)
    }

    Zombie {
        position: Qt.vector3d(36.72, -7.64, 16.4)
        eulerRotation: Qt.vector3d(0, -103, 0)
        spawnflags: 3
    }

    Pushable {
        body: map.model_25
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_26
        mins: Qt.vector3d(-0.24, -0.24, -0.24)
        maxs: Qt.vector3d(0.24, 0.24, 0.24)
    }

    Pushable {
        body: map.model_27
        mins: Qt.vector3d(-0.16, -0.16, -0.16)
        maxs: Qt.vector3d(0.16, 0.16, 0.16)
    }

    Beam {
        targetname: "beam01"
        position: Qt.vector3d(36.72, -7.28, 19.28)
        source: "sprites/laserbeam.png"
        lightningStart: "beam01a"
        lightningEnd: "beam01b"
        life: 0
        strikeTime: 10
        boltWidth: 4
        noiseAmplitude: 0
        textureScroll: 100
        framestart: 0
        framerate: 0
        renderamt: 100
        radius: 2.56
        rendercolor: "#ff0000"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "beam01a"
        position: Qt.vector3d(38, -7.52, 19.28)
    }

    AmbientGeneric {
        targetname: "c2a2d_relay01"
        position: Qt.vector3d(37.04, -7.32, 19.26)
        message: "weapons/mine_activate.wav"
        soundLength: 0.3
        health: 10
        volstart: 10
        spawnflags: 50
    }

    RelayTrigger {
        targetname: "c2a2d_relay01"
        target: "c2a2d_turret01"
        position: Qt.vector3d(37.24, -7.32, 19.26)
        triggerstate: 1
    }

    InfoTarget {
        targetname: "beam01b"
        position: Qt.vector3d(36.52, -7.52, 19.28)
    }

    MultipleTrigger {
        body: map.model_28
        target: "c2a2d_relay01"
        wait: 2
        spawnflags: 5
    }

    Sentry {
        targetname: "c2a2d_turret01"
        position: Qt.vector3d(35.76, -7.68, 19.8)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Sentry {
        targetname: "c2a2d_turret01"
        position: Qt.vector3d(32.52, -7.68, 19.68)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Sentry {
        targetname: "c2a2d_turret01"
        position: Qt.vector3d(32.48, -7.68, 13.64)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Sentry {
        targetname: "c2a2d_turret01"
        position: Qt.vector3d(35.72, -7.68, 13.76)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(20.32, -7.66, 6.02)
        eulerRotation: Qt.vector3d(0, 88, 0)
        triggerCondition: 4
        triggerTarget: "siloguardgun"
        spawnflags: 16
    }

    Tank {
        body: map.model_29
        targetname: "siloguardgun"
        target: "siloguardgunwav"
        position: Qt.vector3d(20.98, -7.12, 6.02)
        eulerRotation: Qt.vector3d(0, -90, 0)
        yawrate: 45
        yawrange: 35
        pitchrate: 45
        pitchrange: 20
        firerate: 5
        spritescale: 0.75
        persistence: 3
        yawtolerance: 15
        pitchtolerance: 5
        bullet: 3
        firespread: 1
        barrel: 0.56
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 3
        mins: Qt.vector3d(-0.27, -0.18, -0.58)
        maxs: Qt.vector3d(0.27, 0.17, 0.35)
    }

    Illusionary {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        targetname: "sniper1_shotwav"
        position: Qt.vector3d(13.92, -4.72, 10.44)
        message: "ambience/rifle1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    Tank {
        body: map.model_31
        targetname: "sniper1"
        target: "sniper1_shotwav"
        position: Qt.vector3d(14.28, -4.58, 10.8)
        eulerRotation: Qt.vector3d(0, 27, 0)
        yawrate: 30
        yawrange: 65
        pitchrate: 10
        pitchrange: 30
        firerate: 2
        spritescale: 0.5
        persistence: 1
        yawtolerance: 0
        pitchtolerance: 0
        bullet: 3
        firespread: 0
        barrel: 0.28
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muzzleflash2.png"
        flashFrames: 2
        spawnflags: 18
        mins: Qt.vector3d(-0.02, -0.01, -0.3)
        maxs: Qt.vector3d(0.02, 0.08, 0.1)
    }

    Breakable {
        body: map.model_32
        target: "sniper_die1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 60
        material: 3
        mins: Qt.vector3d(14.2, -4.8, 10.92)
        maxs: Qt.vector3d(14.44, -4.28, 11)
    }

    MultiManager {
        targetname: "sniper_die1"
        position: Qt.vector3d(13.84, -4.6, 11.08)
        targets: [{ name: "sniper1_die_wav", delay: 0 }, { name: "sniper1", delay: 0 }]
    }

    AmbientGeneric {
        targetname: "sniper1_die_wav"
        position: Qt.vector3d(14, -4.6, 11.08)
        message: "hgrunt/gr_die2.wav"
        soundLength: 2.3
        health: 10
        spawnflags: 56
    }

    RelayTrigger {
        targetname: "sniper_die1"
        position: Qt.vector3d(13.84, -4.6, 11.36)
        triggerstate: 1
        killtarget: "sniper1"
    }

    InfoDecal {
        targetname: "sniper1_die_wav"
        position: Qt.vector3d(14.39, -4.83, 10.6)
        source: "decals/_bigblood2.png"
    }

    OnceTrigger {
        body: map.model_33
        target: "sniper1"
    }

    Wall {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Pushable {
        body: map.model_37
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_38
        mins: Qt.vector3d(-0.32, -0.64, -0.32)
        maxs: Qt.vector3d(0.32, 0.64, 0.32)
    }

    Breakable {
        body: map.model_39
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 150
        material: 1
        mins: Qt.vector3d(29.24, -7.68, 6.92)
        maxs: Qt.vector3d(30.2, -6.4, 7.88)
    }

    InfoDecal {
        position: Qt.vector3d(34.13, -7.31, 16.87)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(33.85, -7.48, 17.44)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(34.94, -8.16, 17.11)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(32.72, -8.16, 16.61)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        position: Qt.vector3d(33.74, -7.54, 16.6)
        source: "decals/_scorch1.png"
    }

    Button {
        body: map.model_40
        target: "blast1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(4.09, -7.46, 0.74)
        maxs: Qt.vector3d(4.23, -7.24, 0.76)
    }

    Healthkit {
        position: Qt.vector3d(10.6, -7.12, 3.04)
    }

    MultiSource {
        targetname: "trainblastdoorsmaster"
        target: "tblast2"
        position: Qt.vector3d(12.2, -6.96, -3.88)
    }

    Pushable {
        body: map.model_41
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_42
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_43
        mins: Qt.vector3d(-0.45, -0.32, -0.45)
        maxs: Qt.vector3d(0.45, 0.32, 0.45)
    }

    Healthkit {
        position: Qt.vector3d(13.68, -14.24, -8.52)
    }

    TripmineItem {
        position: Qt.vector3d(11.16, -14.36, -12.08)
    }

    TripmineItem {
        position: Qt.vector3d(11.16, -14.36, -12.44)
    }

    ShotgunItem {
        position: Qt.vector3d(8.68, -14.24, -8.72)
        eulerRotation: Qt.vector3d(0, 86, 0)
    }

    SatchelItem {
        position: Qt.vector3d(13.32, -14.36, -11.32)
        eulerRotation: Qt.vector3d(0, 139, 0)
    }

    TrackTrain {
        body: map.model_44
        targetname: "crashtrain"
        target: "a2a3-1"
        globalname: "c2a1_train"
        position: Qt.vector3d(-0.64, -0.08, -2.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 5
        height: 0.16
        wheels: 1
        dmg: 1000
        sounds: 1
        volume: 10
    }

    TrainControls {
        body: map.model_45
        target: "crashtrain"
        position: Qt.vector3d(-0.64, 0.24, -1.34)
    }

    AmbientGeneric {
        targetname: "siloguardgunwav"
        position: Qt.vector3d(22, -6.8, 6)
        message: "ambience/biggun1.wav"
        soundLength: 1.1
        health: 10
        spawnflags: 56
    }

    AmbientGeneric {
        position: Qt.vector3d(10.92, -7.6, 1.64)
        message: "ambience/cricket.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    HealthCharger {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(37.32, -7.36, 14.44)
        maxs: Qt.vector3d(37.64, -6.88, 14.52)
    }

    HandgrenadeItem {
        position: Qt.vector3d(36.76, -7.36, 15.8)
    }

    HandgrenadeItem {
        position: Qt.vector3d(36.76, -7.36, 15.48)
    }

    HandgrenadeItem {
        position: Qt.vector3d(36.76, -7.68, 16.08)
    }

    HumanGrunt {
        targetname: "grunt1"
        position: Qt.vector3d(13.88, -7.64, -1.04)
        eulerRotation: Qt.vector3d(0, 52, 0)
        spawnflags: 2
    }

    HumanGrunt {
        targetname: "grunt2"
        position: Qt.vector3d(13.88, -7.64, -2.08)
        eulerRotation: Qt.vector3d(0, 45, 0)
        weapons: 8
        spawnflags: 34
    }

    ScriptedSequence {
        targetname: "guard"
        position: Qt.vector3d(13.88, -7.64, -1.04)
        entity: "grunt1"
        idle: "converse1"
        radius: 5.12
        angle: 330
    }

    ScriptedSequence {
        targetname: "guard"
        position: Qt.vector3d(13.88, -7.64, -2.08)
        entity: "grunt2"
        idle: "converse2"
        moveTo: 4
        radius: 5.12
        angle: 45
    }

    OnceTrigger {
        body: map.model_47
        target: "guard"
    }

    TrackTrain {
        body: map.model_48
        targetname: "z3train1"
        globalname: "zone3train3"
        position: Qt.vector3d(36.66, 1.4, -34.95)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2.5
        height: 0.3
        wheels: 0.5
        dmg: 1000
        sounds: 6
        volume: 10
    }

    Trigger {
        body: map.model_49
    }

    Trigger {
        body: map.model_50
    }

    AutoTrigger {
        target: "trainblastdoorsmaster"
        position: Qt.vector3d(12.04, -6.96, -3.88)
        triggerstate: 1
        globalstate: "c2a2g_trainblastdoors"
        spawnflags: 1
    }

    Healthkit {
        position: Qt.vector3d(21.36, -7.68, 2.24)
    }

    ScriptedSentence {
        targetname: "snooptalk1"
        position: Qt.vector3d(13.32, -6.84, -0.56)
        entity: "grunt1"
        sentence: "!HG_SNOOP1A"
        duration: 3.2
        refire: 3
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 2.7
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "snooptalk2"
        position: Qt.vector3d(13.32, -6.84, -1.08)
        entity: "grunt2"
        sentence: "!HG_SNOOP2A"
        duration: 3.2
        refire: 3
        radius: 5.12
        attenuation: 1
        soundLength: 2
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "snooptalk3"
        position: Qt.vector3d(13.36, -6.84, -1.52)
        entity: "grunt1"
        sentence: "!HG_SNOOP3A"
        duration: 3.2
        refire: 3
        radius: 5.12
        attenuation: 1
        soundLength: 5.1
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "snooptalk4"
        position: Qt.vector3d(13.28, -6.84, -2.11)
        entity: "grunt2"
        sentence: "!HG_SNOOP4A"
        duration: 3.2
        refire: 3
        radius: 5.12
        attenuation: 1
        soundLength: 4.7
        spawnflags: 13
    }

    ScriptedSentence {
        targetname: "snooptalk5"
        position: Qt.vector3d(13.28, -6.84, -2.6)
        entity: "grunt1"
        sentence: "!HG_SNOOP5A"
        duration: 3.2
        refire: 3
        radius: 5.12
        attenuation: 1
        soundLength: 4.6
        spawnflags: 13
    }

    MultiManager {
        targetname: "snooper"
        position: Qt.vector3d(14.48, -6.52, -2.24)
        targets: [{ name: "snooptalk5", delay: 16 }, { name: "snooptalk4", delay: 11.3 }, { name: "snooptalk3", delay: 6.6 }, { name: "snooptalk2", delay: 4.3 }, { name: "snooptalk1", delay: 1 }]
    }

    OnceTrigger {
        body: map.model_51
        target: "snooper"
    }
}
