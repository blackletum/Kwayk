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
    chaptertitle: "C2A2TITLE"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a2/maps/lightmap.png")
    }

    Assets.C2a2_map {
        id: map
    }

    Assets.C2a2_map_hull0 {
        id: hull
    }

    Assets.C2a2_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a2/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        body: hull.waterHull
        skin: -3
        fogColor: "#252834"
        fogDensity: 0.32
    }

    TrackChange {
        body: map.model_1
        targetname: "c2a1lift"
        position: Qt.vector3d(34.12, -16.76, 16.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        toptrack: "c2a1lifttop"
        bottomtrack: "c2a1liftbottom"
        train: "train"
        angle: 180
        height: 6
        speed: 0.75
        movesnd: 8
        stopsnd: 4
        volume: 0.85
        spawnflags: 3
        mins: Qt.vector3d(-1.44, -3.08, -1.28)
        maxs: Qt.vector3d(1.44, 3.24, 1.28)
    }

    InfoDecal {
        position: Qt.vector3d(34.17, -11.4, 18.36)
        source: "decals/_large%23s2.png"
    }

    PathTrack {
        targetname: "c2a1lifttop"
        target: "train13"
        position: Qt.vector3d(34.12, -13.52, 16.44)
        netname: "c2a1liftmm"
    }

    Barnacle {
        position: Qt.vector3d(34.12, -9.92, 17.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(34.12, -9.92, 15.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(33.68, -9.92, 16.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barnacle {
        position: Qt.vector3d(33.56, -9.92, 17.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_2
        nextMap: "c2a1"
        landmark: "c2a1-c2a2"
    }

    EnvSound {
        position: Qt.vector3d(30.84, -12.88, 16.36)
        radius: 0.32
        roomtype: 13
    }

    AmbientGeneric {
        position: Qt.vector3d(30.12, -12.88, 16.36)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    Beam {
        position: Qt.vector3d(23.24, -18.32, 12.96)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "flood7b"
        lightningEnd: "flood7a"
        life: 2
        strikeTime: 5
        boltWidth: 16
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#1478c8"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "flood7b"
        position: Qt.vector3d(22.64, -19.28, 13.48)
    }

    PathTrack {
        targetname: "flood7a"
        position: Qt.vector3d(21.95, -18.16, 12.82)
    }

    EnvSound {
        position: Qt.vector3d(23.64, -18.88, 10.92)
        radius: 0.32
        roomtype: 24
    }

    AmbientGeneric {
        position: Qt.vector3d(22.84, -18.88, 10.92)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(27.68, -18.88, 16.44)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    PathTrack {
        targetname: "c2a2track2"
        target: "c2a2track3"
        position: Qt.vector3d(17.56, -19.52, 16.44)
        altpath: "z3track3m"
        spawnflags: 4
    }

    PathTrack {
        targetname: "c2a2track3"
        target: "c2a2track4"
        position: Qt.vector3d(16.28, -19.52, 15.8)
    }

    PathTrack {
        targetname: "c2a2track4"
        target: "c2a2track5"
        position: Qt.vector3d(15.64, -19.52, 14.52)
        altpath: "z3trackend2"
    }

    Beam {
        position: Qt.vector3d(15.96, -18.32, 12.96)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "flood7b"
        lightningEnd: "flood7a"
        life: 2
        strikeTime: 5
        boltWidth: 16
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#1478c8"
        spawnflags: 1
    }

    InfoTarget {
        targetname: "flood7b"
        position: Qt.vector3d(15.36, -19.28, 13.48)
    }

    InfoTarget {
        targetname: "flood7a"
        position: Qt.vector3d(14.67, -18.16, 12.82)
    }

    EnvSound {
        position: Qt.vector3d(16.36, -18.88, 10.92)
        radius: 0.32
        roomtype: 24
    }

    AmbientGeneric {
        position: Qt.vector3d(15.56, -18.88, 10.92)
        message: "ambience/drips.wav"
        looped: true
        health: 3
        spawnflags: 2
    }

    InfoLandmark {
        targetname: "c2a2c2a2a"
        position: Qt.vector3d(15.64, -19.04, 12.24)
    }

    PathTrack {
        targetname: "c2a2track5"
        target: "z3track2k"
        position: Qt.vector3d(15.64, -19.52, -7.08)
    }

    PathTrack {
        targetname: "z3track2k"
        target: "z3track2l"
        position: Qt.vector3d(15.64, -18.04, -14.04)
    }

    PathTrack {
        targetname: "flood8a"
        position: Qt.vector3d(15.24, -17.6, -2.28)
    }

    Beam {
        position: Qt.vector3d(16.28, -18.32, -3.36)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "flood8b"
        lightningEnd: "flood8a"
        life: 3
        strikeTime: 5
        boltWidth: 24
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#5078c8"
        spawnflags: 1
    }

    PathTrack {
        targetname: "flood8b"
        position: Qt.vector3d(14.88, -19.28, -2.04)
    }

    PathTrack {
        targetname: "flood9a"
        position: Qt.vector3d(16.2, -17.6, -2.04)
    }

    PathTrack {
        targetname: "flood9b"
        position: Qt.vector3d(16.48, -19.28, -2.44)
    }

    Beam {
        position: Qt.vector3d(16.64, -18.32, -3.38)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "flood9b"
        lightningEnd: "flood9a"
        life: 3
        strikeTime: 5
        boltWidth: 24
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#5078c8"
        spawnflags: 1
    }

    PathTrack {
        targetname: "flood10b"
        position: Qt.vector3d(16.04, -19.28, -7.68)
    }

    PathTrack {
        targetname: "flood10a"
        position: Qt.vector3d(16.64, -17.84, -8.88)
    }

    Beam {
        position: Qt.vector3d(15.35, -18.32, -8.76)
        source: "sprites/plasma.png"
        frameCount: 3
        lightningStart: "flood10b"
        lightningEnd: "flood10a"
        life: 2
        strikeTime: 5
        boltWidth: 16
        noiseAmplitude: 350
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        rendercolor: "#1478c8"
        spawnflags: 1
    }

    HurtTrigger {
        body: map.model_3
        dmg: 10
        damagetype: 256
    }

    ChangeLevelTrigger {
        body: map.model_4
        nextMap: "c2a2a"
        landmark: "c2a2c2a2a"
    }

    Player {
        id: player
        position: Qt.vector3d(31.12, -13.12, 17.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    PathTrack {
        targetname: "tracks03"
        target: "tracks04"
        position: Qt.vector3d(6.08, -13.52, 31.8)
    }

    PathTrack {
        targetname: "tracks02"
        target: "tracks03"
        position: Qt.vector3d(5.44, -13.52, 33.08)
    }

    InfoLandmark {
        targetname: "c2a1-c2a2"
        position: Qt.vector3d(22.08, -12.4, 21.88)
    }

    PathTrack {
        targetname: "tracks04"
        target: "tracks05"
        position: Qt.vector3d(7.36, -13.52, 31.16)
    }

    PathTrack {
        targetname: "tracks05"
        target: "tracks06"
        position: Qt.vector3d(11.36, -13.52, 31.16)
        message: "crate_barrier"
    }

    PathTrack {
        targetname: "tracks06"
        target: "tracks07"
        position: Qt.vector3d(20.16, -13.52, 31.16)
    }

    PathTrack {
        targetname: "tracks07"
        target: "tracks08"
        position: Qt.vector3d(21.44, -13.52, 30.52)
    }

    PathTrack {
        targetname: "tracks08"
        target: "tracks09"
        position: Qt.vector3d(22.08, -13.52, 29.24)
    }

    PathTrack {
        targetname: "tracks09"
        target: "tracks10"
        position: Qt.vector3d(22.08, -13.52, 18.36)
    }

    PathTrack {
        targetname: "tracks10"
        target: "tracks11"
        position: Qt.vector3d(22.72, -13.52, 17.08)
    }

    PathTrack {
        targetname: "tracks11"
        target: "tracks12a"
        position: Qt.vector3d(24, -13.52, 16.44)
    }

    PathTrack {
        targetname: "tracks12"
        target: "c2a1lifttop"
        position: Qt.vector3d(32.28, -13.52, 16.44)
        spawnflags: 1
    }

    Glow {
        position: Qt.vector3d(10.24, -11.04, 31.16)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(17.28, -11.04, 31.16)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(22.08, -11.04, 23.8)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(26.88, -11.04, 16.44)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    RotatingDoor {
        body: map.model_5
        targetname: "crate_barrier"
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 22
        speed: 300
        wait: -1
        movesnd: 1
        stopsnd: 6
        spawnflags: 2
    }

    RotatingDoor {
        body: map.model_6
        targetname: "crate_barrier"
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 22
        speed: 300
        wait: -1
        movesnd: 1
        stopsnd: 6
    }

    HurtTrigger {
        body: map.model_7
        dmg: 20
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_8
        dmg: 10
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_9
        dmg: 10
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_10
        dmg: 10
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_11
        dmg: 20
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_12
        dmg: 20
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_13
        dmg: 20
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_14
        dmg: 20
        damagetype: 256
    }

    HurtTrigger {
        body: map.model_15
        dmg: 20
        damagetype: 256
    }

    MonsterClip {
        body: map.model_16
    }

    Glow {
        position: Qt.vector3d(5.44, -11.04, 35.96)
        source: "sprites/glow02.png"
        rendermode: 3
        renderamt: 155
        rendercolor: "#a0aac8"
        renderfx: 14
    }

    HurtTrigger {
        body: map.model_17
        dmg: 20
        damagetype: 256
    }

    MonsterClip {
        body: map.model_18
    }

    EnvSound {
        position: Qt.vector3d(29.36, -18.84, 16.44)
        radius: 0.32
        roomtype: 12
    }

    AmbientGeneric {
        position: Qt.vector3d(30.08, -18.84, 16.44)
        message: "ambience/wind2.wav"
        looped: true
        health: 2
        spawnflags: 2
    }

    PathTrack {
        targetname: "c2a1liftbottom"
        target: "c2a2track1"
        position: Qt.vector3d(34.12, -19.52, 16.44)
        netname: "c2a1liftmm"
    }

    PathTrack {
        targetname: "c2a2track1"
        target: "c2a2track2"
        position: Qt.vector3d(32.52, -19.52, 16.44)
    }

    MultiManager {
        targetname: "c2a1liftmm"
        position: Qt.vector3d(32.52, -18.88, 16.16)
        targets: [{ name: "c2a1lift", delay: 0 }]
    }

    EnvSound {
        position: Qt.vector3d(30.8, -18.84, 16.44)
        radius: 0.32
        roomtype: 13
    }

    RotatingDoor {
        body: map.model_19
        targetname: "blocktrack"
        position: Qt.vector3d(28.04, -12.98, 17.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 50
        speed: 25
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 12
        spawnflags: 674
    }

    PathTrack {
        targetname: "tracks12a"
        target: "tracks12"
        position: Qt.vector3d(26.4, -13.52, 16.44)
    }

    Barney {
        targetname: "barney1"
        position: Qt.vector3d(28, -13.52, 15.32)
        eulerRotation: Qt.vector3d(0, 95, 0)
        spawnflags: 2
    }

    ScriptedSequence {
        targetname: "c2a2briefing"
        position: Qt.vector3d(27.28, -13.52, 15.36)
        entity: "monster_barney"
        play: "barn_wave"
        moveTo: 1
        radius: 5.12
        angle: 132
        spawnflags: 96
    }

    OnceTrigger {
        body: map.model_20
        target: "c2a2briefing"
    }

    Button {
        body: map.model_21
        targetname: "trainarmswitch"
        target: "liftgatesmm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, -1, 0)
        speed: 0.45
        lip: -0.06
        wait: 4
        sounds: 9
        spawnflags: 32
        mins: Qt.vector3d(28.87, -13.02, 14.6)
        maxs: Qt.vector3d(28.97, -13, 14.66)
    }

    MultiManager {
        targetname: "liftgatesmm"
        position: Qt.vector3d(28.74, -13.1, 14.62)
        targets: [{ name: "relay_killc2a2armlift", delay: 0 }, { name: "tracks12", delay: 0 }, { name: "blocktrack", delay: 0 }]
    }

    ScriptedSequence {
        targetname: "c2a2armlift"
        position: Qt.vector3d(28.92, -13.52, 14.84)
        entity: "monster_barney"
        play: "trackswitch"
        moveTo: 1
        radius: 5.12
        angle: 0
        spawnflags: 64
    }

    MultiManager {
        targetname: "liftbarney"
        position: Qt.vector3d(26.92, -13.1, 15.28)
        targets: [{ name: "c2a2briefingspeech", delay: 3 }, { name: "c2a2armlift", delay: 32 }]
    }

    ScriptedSentence {
        targetname: "c2a2briefingspeech"
        position: Qt.vector3d(27.6, -13.48, 15.36)
        entity: "barney1"
        sentence: "!BA_LAUNCH"
        listener: "player"
        duration: 29
        refire: 29
        radius: 5.12
        attenuation: 1
        volume: 10
        soundLength: 29.1
        spawnflags: 5
    }

    TrackTrain {
        body: map.model_22
        targetname: "train"
        target: "tracks09"
        globalname: "zone3train1"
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
        body: map.model_23
    }

    OnceTrigger {
        body: map.model_24
        target: "liftbarney"
    }

    MusicTrigger {
        body: map.model_25
        health: 14
    }

    Healthkit {
        position: Qt.vector3d(27.68, -13.5, 14.8)
    }

    Healthkit {
        position: Qt.vector3d(27.2, -13.5, 14.72)
    }

    RelayTrigger {
        targetname: "relay_killc2a2armlift"
        position: Qt.vector3d(28.48, -13.08, 14.64)
        killtarget: "liftbarney"
    }
}
