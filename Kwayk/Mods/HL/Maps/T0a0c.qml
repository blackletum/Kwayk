import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Hazard Course"
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/t0a0c/maps/lightmap.png")
    }

    Assets.T0a0c_map {
        id: map
    }

    Assets.T0a0c_map_hull0 {
        id: hull
    }

    Assets.T0a0c_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/t0a0c/meshes/solid_0_hull0_mesh.mesh")
    }

    Water {
        readonly property bool toxicSide: view.camera.position.x > 14.5

        body: hull.waterHull
        skin: -3
        fogColor: toxicSide ? "#7ba56b" : "#252834"
        fogDensity: toxicSide ? 0.2875 : 0.32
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

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Door {
        body: map.model_6
        targetname: "swimblock1"
        globalname: "t0a0bswimdoors1b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 6
        lockedSound: 12
        spawnflags: 33
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(7.28, -3.96, 15.76)
        maxs: Qt.vector3d(7.36, -2.64, 17.28)
    }

    Door {
        body: map.model_7
        targetname: "swimblock1"
        globalname: "t0a0bswimdoors1a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 6
        lockedSound: 12
        spawnflags: 33
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(7.28, -3.96, 17.28)
        maxs: Qt.vector3d(7.36, -2.64, 18.8)
    }

    Door {
        body: map.model_8
        targetname: "swimblock2"
        globalname: "t0a0bswimdoors2b"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 6
        lockedSound: 12
        spawnflags: 288
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(8.44, -3.96, 14.56)
        maxs: Qt.vector3d(9.96, -2.64, 14.64)
    }

    Door {
        body: map.model_9
        targetname: "swimblock2"
        globalname: "t0a0bswimdoors2a"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 6
        lockedSound: 12
        spawnflags: 288
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(9.96, -3.96, 14.56)
        maxs: Qt.vector3d(11.48, -2.64, 14.64)
    }

    OnceTrigger {
        body: map.model_10
        target: "swimblockmm"
    }

    MultiManager {
        targetname: "swimblockmm"
        position: Qt.vector3d(9.96, -0.88, 17.52)
        targets: [{ name: "swimblock2", delay: 0 }, { name: "swimblock1", delay: 0 }]
    }

    OnceTrigger {
        body: map.model_11
        target: "swimblock2"
    }

    Wall {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Glow {
        position: Qt.vector3d(0.69, -1.15, 17.3)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(9.94, -1.06, 13.43)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(9.94, -0.18, 15.21)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 255
        rendercolor: "#000000"
    }

    Glow {
        position: Qt.vector3d(2.16, 2.45, 17.31)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(5.16, 2.45, 17.31)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(9.96, 1.53, 12.27)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(9.96, 1.53, 10.03)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Illusionary {
        body: map.model_13
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_14
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_15
        solid: true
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

    ArmorCharger {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(7.32, 0, 1.28)
        maxs: Qt.vector3d(7.4, 0.48, 1.6)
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

    InfoDecal {
        position: Qt.vector3d(6.14, -0.36, 1.46)
        source: "decals/_arrow2b.png"
    }

    Light {
        targetname: "td12"
        position: Qt.vector3d(11.36, 0.52, 1.44)
        style: 32
        spawnflags: 1
    }

    Door {
        body: map.model_21
        targetname: "td12"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1
        lip: 0.08
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(11.44, -0.36, 0.96)
        maxs: Qt.vector3d(11.52, 0.6, 1.92)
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
    }

    Wall {
        body: map.model_24
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Player {
        id: player
        position: Qt.vector3d(18.68, 0.88, 13.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    HurtTrigger {
        body: map.model_29
        dmg: 10
        damagetype: 262144
        mins: Qt.vector3d(17.08, -1.44, 10.24)
        maxs: Qt.vector3d(20.2, -0.48, 13.12)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    AmbientGeneric {
        position: Qt.vector3d(17.04, -1.12, 0.72)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    Sprite {
        position: Qt.vector3d(17.22, -1.13, 0.92)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.75
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    AmbientGeneric {
        position: Qt.vector3d(18.8, -0.68, 4.88)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    OnceTrigger {
        body: map.model_31
        target: "td12mm"
    }

    AmbientGeneric {
        position: Qt.vector3d(9.56, -0.24, 4.56)
        message: "ambience/steamjet1.wav"
        looped: true
        health: 7
        spawnflags: 2
    }

    Glow {
        position: Qt.vector3d(18.64, 1.28, 6.27)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Glow {
        position: Qt.vector3d(18.64, 1.28, 3.83)
        source: "sprites/flare1.png"
        rendermode: 3
        renderamt: 100
        rendercolor: "#f4f188"
        renderfx: 14
    }

    Sprite {
        position: Qt.vector3d(17.68, 0.52, 4.8)
        source: "sprites/xssmke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
        spawnflags: 1
    }

    Bubbles {
        body: map.model_32
        density: 2
        frequency: 1.5
        mins: Qt.vector3d(9.88, -4.52, 17.24)
        maxs: Qt.vector3d(9.94, -1.32, 17.3)
    }

    Bubbles {
        body: map.model_33
        density: 2
        frequency: 2
        mins: Qt.vector3d(3.92, -4.52, 16.96)
        maxs: Qt.vector3d(3.98, -2.48, 17.02)
    }

    Ladder {
        brush: map.model_34
        mins: Qt.vector3d(18.48, -1.44, 12.36)
        maxs: Qt.vector3d(18.8, 0.44, 12.4)
    }

    Illusionary {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Sprite {
        position: Qt.vector3d(17.22, -1.13, 1)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(17.22, -1.13, 0.84)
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
        position: Qt.vector3d(18.64, -0.69, 4.96)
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
        position: Qt.vector3d(18.72, -0.69, 4.96)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    Sprite {
        position: Qt.vector3d(18.56, -0.69, 4.96)
        source: "sprites/xsmoke1.png"
        frameCount: 15
        spriteScale: 0.5
        framerate: 10
        rendermode: 5
        renderamt: 125
        rendercolor: "#000000"
        spawnflags: 1
    }

    OnceTrigger {
        body: map.model_38
        target: "boom1"
    }

    Explosion {
        targetname: "boom1"
        position: Qt.vector3d(18.34, -0.96, 6.88)
        magnitude: 50
    }

    Breakable {
        body: map.model_39
        targetname: "boom1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 0
        material: 2
        mins: Qt.vector3d(18, -0.6, 6.64)
        maxs: Qt.vector3d(18.2, -0.32, 7.12)
    }

    Sprite {
        targetname: "boom1"
        position: Qt.vector3d(18.08, -0.52, 6.88)
        source: "sprites/zerogxplode.png"
        frameCount: 15
        framerate: 10
        rendermode: 5
        renderamt: 175
        rendercolor: "#000000"
        spawnflags: 2
    }

    InfoTarget {
        targetname: "steam1a"
        position: Qt.vector3d(17.22, -1.12, 2.24)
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

    Illusionary {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    TransitionTrigger {
        body: map.model_43
        targetname: "a1a2"
    }

    OnceTrigger {
        body: map.model_44
        target: "chargermm"
    }

    ScriptedSentence {
        targetname: "sent_charger"
        position: Qt.vector3d(4.28, 0.64, 1.44)
        entity: "suitholo"
        sentence: "!HOLO_CHARGER"
        duration: 17
        radius: 5.12
        soundLength: 17.5
    }

    OnceTrigger {
        body: map.model_45
        target: "sent_steam"
    }

    ScriptedSentence {
        targetname: "sent_steam"
        position: Qt.vector3d(11.96, 0.52, 0.76)
        entity: "steamholo"
        sentence: "!HOLO_STEAM"
        duration: 10
        radius: 5.12
        soundLength: 10.2
    }

    OnceTrigger {
        body: map.model_46
        target: "radmm"
    }

    AmbientGeneric {
        targetname: "sent_radiation"
        position: Qt.vector3d(18.56, 0, 9)
        message: "holo/tr_holo_radiation.wav"
        soundLength: 8.6
        health: 9
        spawnflags: 49
    }

    OnceTrigger {
        body: map.model_47
        target: "sent_injury"
    }

    ScriptedSentence {
        targetname: "sent_injury"
        position: Qt.vector3d(15.2, 0.88, 12.32)
        entity: "healholo"
        sentence: "!HOLO_INJURY"
        duration: 6
        radius: 5.12
        attenuation: 1
        soundLength: 1.9
    }

    AmbientGeneric {
        targetname: "suit1"
        position: Qt.vector3d(10.6, 0.12, 1.4)
        message: "buttons/bell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 56
    }

    InfoDecal {
        position: Qt.vector3d(10.98, 0.8, 1.41)
        source: "decals/_med%23s1.png"
    }

    Light {
        targetname: "suit1"
        position: Qt.vector3d(10.94, 0.78, 1.4)
        style: 33
        spawnflags: 1
    }

    MultiManager {
        targetname: "td12mm"
        position: Qt.vector3d(7.2, 0.12, 0.96)
        targets: [{ name: "td12", delay: 1 }, { name: "suit1", delay: 0 }]
    }

    Button {
        body: map.model_48
        target: "sent_charger"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(4.4, -0.08, 1.39)
        maxs: Qt.vector3d(4.52, 0.1, 1.49)
    }

    Wall {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "suitholo"
        position: Qt.vector3d(4.76, 0, 1.44)
        eulerRotation: Qt.vector3d(0, 90, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Button {
        body: map.model_50
        target: "sent_steam"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 0
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(12.16, -0.08, 0.69)
        maxs: Qt.vector3d(12.28, 0.1, 0.79)
    }

    Wall {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "steamholo"
        position: Qt.vector3d(12.48, 0, 0.74)
        eulerRotation: Qt.vector3d(0, 95, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    Button {
        body: map.model_52
        target: "sent_injury"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(15.15, 0.32, 12.36)
        maxs: Qt.vector3d(15.25, 0.5, 12.48)
    }

    Wall {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "healholo"
        position: Qt.vector3d(15.2, 0.4, 12.16)
        eulerRotation: Qt.vector3d(0, -166, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    ScriptedSequence {
        targetname: "kickup"
        target: "treadwater"
        position: Qt.vector3d(9.96, -2.8, 17.28)
        entity: "holo2"
        play: "kickup"
        radius: 5.12
        angle: 90
        delay: 3
        spawnflags: 4
    }

    Hologram {
        targetname: "holo2"
        position: Qt.vector3d(9.96, -2.48, 17.28)
        eulerRotation: Qt.vector3d(0, 90, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    OnceTrigger {
        body: map.model_54
        target: "kickup"
    }

    EnvSound {
        position: Qt.vector3d(9.96, -1.96, 10.12)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(9.96, -1.28, 5.84)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(9.92, -1.28, 6.92)
        radius: 0.64
        roomtype: 21
    }

    EnvSound {
        position: Qt.vector3d(15.8, -0.84, 1.4)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(16.64, -0.84, 1.44)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(18.6, -0.84, 2.4)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(18.64, -0.84, 3.4)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(18.6, -0.72, 8.12)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(18.6, -0.44, 9.88)
        radius: 0.64
        roomtype: 26
    }

    EnvSound {
        position: Qt.vector3d(18.64, 0.8, 12.96)
        radius: 0.64
        roomtype: 26
    }

    EnvSound {
        position: Qt.vector3d(18.6, 0.8, 14.84)
        radius: 0.64
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(15.16, 0.68, 10.88)
        radius: 0.64
        roomtype: 20
    }

    EnvSound {
        position: Qt.vector3d(15.12, 0.68, 10.08)
        radius: 0.64
        roomtype: 12
    }

    InfoTarget {
        targetname: "steam2a"
        position: Qt.vector3d(19.44, -0.68, 4.92)
    }

    Cockroach {
        position: Qt.vector3d(4.68, -1.87, 4.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(5.24, -1.87, 3.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Cockroach {
        position: Qt.vector3d(6.04, -1.87, 4.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_55
        nextMap: "t0a0b2"
        landmark: "t0a0bt0a0c"
    }

    InfoLandmark {
        targetname: "t0a0bt0a0c"
        position: Qt.vector3d(9.96, -2.36, 12.44)
    }

    InfoLandmark {
        targetname: "t0a0bt0a0c2"
        position: Qt.vector3d(9.96, -2.92, 12.44)
    }

    ChangeLevelTrigger {
        body: map.model_56
        nextMap: "t0a0b2"
        landmark: "t0a0bt0a0c2"
    }

    OnceTrigger {
        body: map.model_57
        target: "ARMORTEXT"
    }

    OnceTrigger {
        body: map.model_58
        target: "DAMAGETEXT"
    }

    OnceTrigger {
        body: map.model_59
        target: "HAZARDTEXT"
    }

    Sprite {
        targetname: "hevsprite"
        position: Qt.vector3d(7.22, 0.32, 1.52)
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
        targetname: "chargermm"
        position: Qt.vector3d(3.44, 0.08, 2.52)
        targets: [{ name: "hevsprite", delay: 2 }, { name: "sent_charger", delay: 0 }]
    }

    Door {
        body: map.model_60
        targetname: "goodoor"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.5
        lip: 0.04
        wait: -1
        movesnd: 1
        stopsnd: 6
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(18.29, -0.86, 10.02)
        maxs: Qt.vector3d(18.99, 0.14, 10.1)
    }

    MultiManager {
        targetname: "radmm"
        position: Qt.vector3d(18.6, -0.72, 7.84)
        targets: [{ name: "goodoor", delay: 8 }, { name: "sent_radiation", delay: 0 }]
    }

    Message {
        targetname: "ARMORTEXT"
        position: Qt.vector3d(5.44, 0.64, 0.96)
        message: "HZARMOR"
    }

    Message {
        targetname: "DAMAGETEXT"
        position: Qt.vector3d(13.76, -0.64, 1.28)
        message: "HZDAMAGE"
    }

    Message {
        targetname: "HAZARDTEXT"
        position: Qt.vector3d(18.88, -0.32, 9.28)
        message: "HZHAZARD"
    }

    HurtTrigger {
        body: map.model_61
        dmg: 10
        damagetype: 8
    }

    HurtTrigger {
        body: map.model_62
        dmg: 10
        damagetype: 8
    }

    EnvSound {
        position: Qt.vector3d(15.08, 0.4, 7.32)
        radius: 2.56
        roomtype: 8
    }

    Shake {
        targetname: "elescreenshake"
        position: Qt.vector3d(16.23, 0.45, 8.45)
        amplitude: 2
        frequency: 1
        duration: 1
        radius: 5
    }

    MultiSource {
        targetname: "button_lock"
        position: Qt.vector3d(16.07, 0.64, 8.63)
    }

    AmbientGeneric {
        targetname: "elemovesound"
        position: Qt.vector3d(16.23, 0.94, 8.45)
        message: "plats/elevmove2.wav"
        looped: true
        health: 8
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "elestartsound"
        position: Qt.vector3d(16.23, 1.12, 8.45)
        message: "plats/talkstop1.wav"
        soundLength: 1
        health: 10
        spawnflags: 50
    }

    MultiManager {
        targetname: "elestartmm"
        position: Qt.vector3d(16.22, 1.13, 7.83)
        targets: [{ name: "startele1", delay: 8.5 }, { name: "eleding", delay: 7 }, { name: "elestartsound#1", delay: 6 }, { name: "elescreenshake#1", delay: 6 }, { name: "elemovesound#1", delay: 6 }, { name: "elestartsound", delay: 1 }, { name: "elescreenshake", delay: 1 }, { name: "elemovesound", delay: 1.5 }]
    }

    MultiManager {
        targetname: "eledoordelaymm"
        position: Qt.vector3d(15.48, 1.28, 8.54)
        targets: [{ name: "changetoc1a2", delay: 1 }]
    }

    AmbientGeneric {
        targetname: "eleding"
        position: Qt.vector3d(15.07, 1.29, 8.59)
        message: "plats/elevbell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    InfoLandmark {
        targetname: "a1a2"
        position: Qt.vector3d(15.04, 0.68, 8.44)
    }

    Button {
        body: map.model_63
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        sounds: 8
        master: "button_lock"
        spawnflags: 1
        mins: Qt.vector3d(15.89, 0.44, 8.7)
        maxs: Qt.vector3d(15.97, 0.6, 8.72)
    }

    Door {
        body: map.model_64
        targetname: "startele1"
        target: "button_lock"
        netname: "eledoordelaymm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(15.08, 0.04, 8.8)
        maxs: Qt.vector3d(15.72, 1, 8.84)
    }

    Door {
        body: map.model_65
        targetname: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.06
        wait: -1
        movesnd: 2
        stopsnd: 5
        spawnflags: 32
        mins: Qt.vector3d(14.44, 0.04, 8.8)
        maxs: Qt.vector3d(15.08, 1, 8.84)
    }

    Button {
        body: map.model_66
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        sounds: 8
        spawnflags: 1
        mins: Qt.vector3d(14.16, 0.44, 8.92)
        maxs: Qt.vector3d(14.24, 0.6, 8.94)
    }

    ChangeLevelTrigger {
        body: map.model_67
        targetname: "changetoc1a2"
        nextMap: "t0a0d"
        landmark: "a1a2"
        changetarget: "elestartmm"
        changedelay: 1
    }

    Wall {
        body: map.model_68
        eulerRotation: Qt.vector3d(0, 0, 0)
    }
}
