import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Hazard Course"
    skyname: "desert"
    sounds: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/t0a0d/maps/lightmap.png")
    }

    Assets.T0a0d_map {
        id: map
    }

    Assets.T0a0d_map_hull0 {
        id: hull
    }

    Assets.T0a0d_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/t0a0d/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(14.92, 0.52, 7.48)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Breakable {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 25
        rendermode: 2
        renderamt: 92
        mins: Qt.vector3d(9, 0.4, 8.56)
        maxs: Qt.vector3d(9.08, 0.8, 10)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_3
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_4
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_5
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Barney {
        targetname: "bob"
        position: Qt.vector3d(14.08, 0.08, 10.44)
        eulerRotation: Qt.vector3d(0, -15, 0)
        useSentence: "BA_HAZ_OK"
        unUseSentence: "BA_HAZ_WAIT"
        triggerCondition: 4
        triggerTarget: "turret_relay"
        spawnflags: 2
    }

    Scientist {
        position: Qt.vector3d(8.56, 0.08, 8.72)
        eulerRotation: Qt.vector3d(0, -116, 0)
        useSentence: "SC_HAZ_OK"
        unUseSentence: "SC_HAZ_WAIT"
        spawnflags: 18
    }

    Pushable {
        body: map.model_7
        mins: Qt.vector3d(-0.22, -0.27, -0.22)
        maxs: Qt.vector3d(0.22, 0.27, 0.22)
    }

    AmbientGeneric {
        targetname: "blip6"
        position: Qt.vector3d(12.04, 0.59, 4.84)
        message: "buttons/button3.wav"
        soundLength: 0.3
        health: 6
        spawnflags: 18
    }

    Door {
        body: map.model_8
        targetname: "panel1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        mins: Qt.vector3d(12.1, 0.41, 4.74)
        maxs: Qt.vector3d(12.26, 0.65, 4.8)
    }

    Door {
        body: map.model_9
        targetname: "panel2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        lockedSound: 2
        spawnflags: 1
        mins: Qt.vector3d(12, 0.41, 4.78)
        maxs: Qt.vector3d(12.08, 0.5, 4.83)
    }

    Wall {
        body: map.model_10
        targetname: "doorbuttonlight"
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(12.16, 0.59, 4.84)
        message: "ambience/techamb1.wav"
        looped: true
        health: 3
    }

    AmbientGeneric {
        targetname: "blip1"
        position: Qt.vector3d(12.04, 0.59, 4.84)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "blip2"
        position: Qt.vector3d(12.04, 0.59, 4.84)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "blip3"
        position: Qt.vector3d(12.04, 0.59, 4.84)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "blip4"
        position: Qt.vector3d(12.04, 0.59, 4.84)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    AmbientGeneric {
        targetname: "blip5"
        position: Qt.vector3d(12.04, 0.59, 4.84)
        message: "buttons/blip1.wav"
        soundLength: 0.2
        health: 5
        spawnflags: 18
    }

    ScriptedSequence {
        target: "lobbyout"
        position: Qt.vector3d(12.04, 0.04, 5.04)
        entity: "monster_barney"
        play: "intropush"
        moveTo: 1
        radius: 3.5
        angle: 0
        spawnflags: 64
    }

    Door {
        body: map.model_11
        targetname: "lobbyout"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        lip: 0.04
        wait: -1
        lockedSound: 10
        spawnflags: 32
        mins: Qt.vector3d(11.12, 0.04, 4.6)
        maxs: Qt.vector3d(11.76, 1, 4.68)
    }

    Door {
        body: map.model_12
        targetname: "lobbyout"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 1
        lip: 0.04
        wait: -1
        movesnd: 1
        stopsnd: 6
        lockedSound: 10
        spawnflags: 32
        mins: Qt.vector3d(10.48, 0.04, 4.6)
        maxs: Qt.vector3d(11.12, 1, 4.68)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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

    PathTrack {
        targetname: "train1"
        target: "train1a"
        position: Qt.vector3d(10.76, -1.04, -1.84)
    }

    HurtTrigger {
        body: map.model_19
        dmg: 25
        damagetype: 256
    }

    EnvSound {
        position: Qt.vector3d(18, -0.64, -1.84)
        radius: 0.32
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(17.04, -0.64, -1.84)
        radius: 0.32
        roomtype: 4
    }

    Illusionary {
        body: map.model_20
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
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

    LightEnvironment {
        eulerRotation: Qt.vector3d(-40, 90, 0)
    }

    TrackTrain {
        body: map.model_23
        targetname: "trainingtrain"
        target: "train1"
        globalname: "trainingtrain"
        position: Qt.vector3d(8.48, 4.76, -13.41)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 2
        height: 0.4
        wheels: 0.5
        sounds: 6
        volume: 8
    }

    PathTrack {
        targetname: "train1a"
        position: Qt.vector3d(25.24, -1.04, -1.84)
        spawnflags: 8
    }

    Entity {
        body: map.model_24
        solid: false
        visible: false
    }

    Illusionary {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_26
        mins: Qt.vector3d(17.92, -2.08, -2.44)
        maxs: Qt.vector3d(17.96, -1.2, -2.12)
    }

    Illusionary {
        body: map.model_27
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_28
        solid: true
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    OnceTrigger {
        body: map.model_29
        target: "donemm"
    }

    Spark {
        position: Qt.vector3d(12.42, -1.08, -1.62)
        maxDelay: 1
        spawnflags: 64
    }

    Trigger {
        body: map.model_30
    }

    ScriptedSentence {
        targetname: "sent_guard"
        position: Qt.vector3d(14.88, 0.88, 10.2)
        entity: "leadholo"
        sentence: "!HOLO_LEADGUARD"
        duration: 12
        radius: 5.12
        soundLength: 12.7
    }

    OnceTrigger {
        body: map.model_31
        target: "sent_usetrain"
    }

    ScriptedSentence {
        targetname: "sent_usetrain"
        position: Qt.vector3d(8.36, 0.2, -1.84)
        entity: "trainholo"
        sentence: "!HOLO_USETRAIN"
        duration: 7
        radius: 5.12
        soundLength: 11.9
    }

    AmbientGeneric {
        targetname: "sent_done"
        position: Qt.vector3d(24.08, 0.2, -1.88)
        message: "holo/tr_holo_done.wav"
        soundLength: 9.1
        health: 9
        spawnflags: 49
    }

    Button {
        body: map.model_32
        target: "sent_leadguard"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(15.03, 0.36, 10.2)
        maxs: Qt.vector3d(15.13, 0.54, 10.32)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "leadholo"
        position: Qt.vector3d(15.08, 0.44, 10.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2068
    }

    Button {
        body: map.model_34
        target: "sent_usetrain"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.05
        lip: 0
        wait: 3
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(8.56, -0.6, -1.89)
        maxs: Qt.vector3d(8.68, -0.42, -1.79)
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Hologram {
        targetname: "trainholo"
        position: Qt.vector3d(8.88, -0.52, -1.84)
        eulerRotation: Qt.vector3d(0, 90, 0)
        rendermode: 5
        renderamt: 172
        renderfx: 16
        spawnflags: 2052
    }

    EnvSound {
        position: Qt.vector3d(15, 0.56, 9.56)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(12.92, 0.56, 9.72)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(9.56, 0.56, 7.64)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(8.6, 0.56, 7.64)
        radius: 0.64
        roomtype: 2
    }

    EnvSound {
        position: Qt.vector3d(11.16, 0.56, 4.8)
        radius: 0.64
        roomtype: 12
    }

    EnvSound {
        position: Qt.vector3d(11.08, 0.56, 2.04)
        radius: 0.64
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(16.44, -0.4, -1.84)
        radius: 0.64
        roomtype: 22
    }

    EnvSound {
        position: Qt.vector3d(17.76, -0.4, -1.84)
        radius: 0.64
        roomtype: 12
    }

    MiniTurret {
        targetname: "turret"
        position: Qt.vector3d(11.32, 1.24, 5.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        orientation: 1
        spawnflags: 96
    }

    OnceTrigger {
        body: map.model_36
        target: "sent_leadguard"
    }

    OnceTrigger {
        body: map.model_37
        target: "TRAINTEXT"
    }

    MultiManager {
        targetname: "donemm"
        position: Qt.vector3d(24.72, 0.2, -1.84)
        targets: [{ name: "DONETEXT", delay: 1 }, { name: "tr_endchange", delay: 10 }, { name: "sent_done", delay: 0 }]
    }

    EndSectionTrigger {
        body: map.model_38
        targetname: "tr_endchange"
        section: "_oem_end_training"
    }

    InfoLandmark {
        targetname: "done"
        position: Qt.vector3d(24.96, 0.2, -1.84)
    }

    MiniTurret {
        targetname: "turret"
        position: Qt.vector3d(15.08, 1.52, 9.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        orientation: 1
        spawnflags: 96
    }

    TransitionTrigger {
        body: map.model_39
        targetname: "a1a2"
    }

    Beverage {
        targetname: "soda"
        position: Qt.vector3d(11.53, 0.53, 11.26)
        // the can lies across the machine
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Breakable {
        body: map.model_40
        target: "soda_frame_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        mins: Qt.vector3d(11.21, 0.08, 11.18)
        maxs: Qt.vector3d(11.83, 1.03, 11.21)
    }

    RotatingDoor {
        body: map.model_41
        targetname: "soda_frame_1"
        position: Qt.vector3d(11.52, 0.06, 11.19)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 200
        wait: -1
        spawnflags: 152
    }

    Button {
        body: map.model_42
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(11.24, 0.66, 11.18)
        maxs: Qt.vector3d(11.36, 0.74, 11.21)
    }

    Button {
        body: map.model_43
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(11.24, 0.58, 11.18)
        maxs: Qt.vector3d(11.36, 0.66, 11.21)
    }

    Button {
        body: map.model_44
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(11.24, 0.51, 11.18)
        maxs: Qt.vector3d(11.36, 0.58, 11.21)
    }

    Button {
        body: map.model_45
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(11.24, 0.42, 11.18)
        maxs: Qt.vector3d(11.36, 0.51, 11.21)
    }

    Button {
        body: map.model_46
        target: "soda_spawner_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(11.24, 0.34, 11.18)
        maxs: Qt.vector3d(11.36, 0.42, 11.21)
    }

    Beverage {
        targetname: "soda_spawner_2"
        position: Qt.vector3d(11.53, 0.53, 11.26)
        // the can lies across the machine
        eulerRotation: Qt.vector3d(0, 90, 0)
        skin: 6
    }

    RelayTrigger {
        targetname: "soda_frame_1"
        position: Qt.vector3d(11.54, 0.75, 11.45)
        killtarget: "soda_spawner_2"
    }

    Spark {
        targetname: "soda_frame_1"
        position: Qt.vector3d(11.28, 0.78, 11.2)
        spawnflags: 32
    }

    Button {
        body: map.model_47
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(12.01, 0.66, 11.18)
        maxs: Qt.vector3d(12.13, 0.74, 11.22)
    }

    Button {
        body: map.model_48
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(12.01, 0.58, 11.18)
        maxs: Qt.vector3d(12.13, 0.66, 11.22)
    }

    Button {
        body: map.model_49
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(12.01, 0.51, 11.18)
        maxs: Qt.vector3d(12.13, 0.58, 11.22)
    }

    Button {
        body: map.model_50
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(12.01, 0.42, 11.18)
        maxs: Qt.vector3d(12.13, 0.51, 11.22)
    }

    Button {
        body: map.model_51
        target: "soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 0.5
        lip: 0.02
        wait: 10
        sounds: 14
        mins: Qt.vector3d(12.01, 0.34, 11.18)
        maxs: Qt.vector3d(12.13, 0.42, 11.22)
    }

    Breakable {
        body: map.model_52
        target: "busted_soda_spawner_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        mins: Qt.vector3d(12.13, 0.22, 11.18)
        maxs: Qt.vector3d(12.61, 1.04, 11.22)
    }

    Beverage {
        targetname: "soda_spawner_1"
        position: Qt.vector3d(12.3, 0.53, 11.27)
        // the can lies across the machine
        eulerRotation: Qt.vector3d(0, 90, 0)
        movedir: Qt.vector3d(0, 0, -1)
        health: 10
        skin: 6
        spillSounds: 2
    }

    RelayTrigger {
        targetname: "busted_soda_spawner_1"
        target: "soda_spawner_1"
        position: Qt.vector3d(12.3, 0.75, 11.46)
    }

    Message {
        targetname: "barn"
        position: Qt.vector3d(15.68, 0.64, 10.24)
        message: "HZBARNEY"
    }

    Message {
        targetname: "TRAINTEXT"
        position: Qt.vector3d(10.24, 0.32, -3.52)
        message: "HZTRAIN"
    }

    Message {
        targetname: "DONETEXT"
        position: Qt.vector3d(25.6, 0, -2.24)
        message: "HZDONE"
    }

    Fade {
        targetname: "fadeout"
        position: Qt.vector3d(22.88, -1.04, -2.24)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 10
        duration: 3
    }

    OnceTrigger {
        body: map.model_53
        target: "fadeout"
    }

    Button {
        body: map.model_54
        target: "startele1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 0.5
        lip: 0
        wait: 4
        sounds: 8
        spawnflags: 1
        mins: Qt.vector3d(14.16, 0.44, 8.96)
        maxs: Qt.vector3d(14.24, 0.6, 8.98)
    }

    MultiManager {
        targetname: "elestartmm"
        position: Qt.vector3d(16.16, 1.09, 7.72)
        targets: [{ name: "startele1", delay: 8.5 }, { name: "eleding", delay: 7 }, { name: "elestartsound#1", delay: 6 }, { name: "elescreenshake#1", delay: 6 }, { name: "elemovesound#1", delay: 6 }, { name: "elestartsound", delay: 1 }, { name: "elescreenshake", delay: 1 }, { name: "elemovesound", delay: 1.5 }]
    }

    Button {
        body: map.model_55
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

    AmbientGeneric {
        targetname: "elestartsound"
        position: Qt.vector3d(16.17, 1.08, 8.34)
        message: "plats/talkstop1.wav"
        soundLength: 1
        health: 10
        spawnflags: 50
    }

    MultiSource {
        targetname: "button_lock"
        position: Qt.vector3d(16.12, 0.92, 8.57)
    }

    AmbientGeneric {
        targetname: "elemovesound"
        position: Qt.vector3d(16.17, 0.9, 8.34)
        message: "plats/elevmove2.wav"
        looped: true
        health: 8
        spawnflags: 18
    }

    Shake {
        targetname: "elescreenshake"
        position: Qt.vector3d(16.17, 0.41, 8.34)
        amplitude: 2
        frequency: 1
        duration: 1
        radius: 5
    }

    Door {
        body: map.model_56
        targetname: "startele1"
        netname: "startele1mm"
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

    InfoLandmark {
        targetname: "a1a2"
        position: Qt.vector3d(15.04, 0.68, 8.44)
    }

    Door {
        body: map.model_57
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

    MultiManager {
        targetname: "eledoordelaymm"
        position: Qt.vector3d(15.42, 1.24, 8.43)
        targets: [{ name: "changetoc1a1e", delay: 1 }]
    }

    ChangeLevelTrigger {
        body: map.model_58
        targetname: "changetoc1a1e"
        nextMap: "t0a0c"
        landmark: "a1a2"
        changetarget: "elestartmm"
        changedelay: 1
    }

    AmbientGeneric {
        targetname: "eleding"
        position: Qt.vector3d(15.07, 1.4, 8.6)
        message: "plats/elevbell1.wav"
        soundLength: 0.7
        health: 10
        spawnflags: 50
    }

    EnvSound {
        position: Qt.vector3d(15.08, 0.4, 7.32)
        radius: 2.56
        roomtype: 8
    }

    MultiManager {
        targetname: "sent_leadguard"
        position: Qt.vector3d(15.52, 0.64, 10.24)
        targets: [{ name: "barn", delay: 0.05 }, { name: "sent_guard", delay: 0 }]
    }

    Barney {
        targetname: "frank"
        position: Qt.vector3d(8.48, 0.08, 7.28)
        eulerRotation: Qt.vector3d(0, -15, 0)
        useSentence: "BA_HAZ_OK"
        unUseSentence: "BA_HAZ_WAIT"
        triggerCondition: 4
        triggerTarget: "turret_relay"
        spawnflags: 2
    }

    MultiSource {
        targetname: "turret"
        target: "end_sent"
        position: Qt.vector3d(9.28, 0.56, 9.04)
    }

    ScriptedSentence {
        targetname: "end_sent"
        position: Qt.vector3d(9.36, 0.16, 9.28)
        entity: "leadholo"
        sentence: "!HOLO_LEADGUARD"
        duration: 12
        radius: 5.12
        soundLength: 12.7
    }

    RelayTrigger {
        targetname: "turret_relay"
        target: "turret"
        position: Qt.vector3d(9.36, 0.96, 10.4)
        triggerstate: 1
    }
}
