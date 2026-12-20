import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Surface Tension"
    skyname: "desert"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c2a5b/maps/lightmap.png")
    }

    Assets.C2a5b_map {
        id: map
    }

    Assets.C2a5b_map_hull0 {
        id: hull
    }

    Assets.C2a5b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c2a5b/meshes/solid_0_hull0_mesh.mesh")
    }

    Player {
        id: player
        position: Qt.vector3d(-5.92, -0.8, -0.48)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, -51, 0)
    }

    Water {
        body: map.model_1
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        rendermode: 2
        renderamt: 120
        mins: Qt.vector3d(-6.24, -1.6, -4.8)
        maxs: Qt.vector3d(3.92, -1.36, 2.88)
    }

    Wall {
        body: map.model_2
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_3
        mins: Qt.vector3d(2.92, -1.52, -4.76)
        maxs: Qt.vector3d(3.16, 0, -4.74)
    }

    Ladder {
        brush: map.model_4
        mins: Qt.vector3d(-5.88, -0.64, 2.36)
        maxs: Qt.vector3d(-5.72, -0.32, 2.52)
    }

    Ladder {
        brush: map.model_5
        mins: Qt.vector3d(10.75, -0.48, 0)
        maxs: Qt.vector3d(10.77, 0, 0.16)
    }

    Wall {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ladder {
        brush: map.model_10
        mins: Qt.vector3d(4.2, -0.48, -6.28)
        maxs: Qt.vector3d(4.36, 0, -6.12)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Ladder {
        brush: map.model_12
        mins: Qt.vector3d(-5.48, -0.48, -5.64)
        maxs: Qt.vector3d(-5.33, 0, -5.49)
    }

    Wall {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Illusionary {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    HumanGrunt {
        netname: "bunker_grunts"
        position: Qt.vector3d(-5.12, -0.32, -3.68)
        eulerRotation: Qt.vector3d(0, -159, 0)
        weapons: 3
    }

    HumanGrunt {
        netname: "bunker_grunts"
        position: Qt.vector3d(-0.48, -0.32, -5.52)
        eulerRotation: Qt.vector3d(0, -141, 0)
    }

    HumanGrunt {
        netname: "bunker_grunts"
        position: Qt.vector3d(-3.9, -0.32, 1.29)
        eulerRotation: Qt.vector3d(0, -39, 0)
    }

    HumanGrunt {
        netname: "bunker_grunts"
        position: Qt.vector3d(2.16, 0.08, 2.96)
        eulerRotation: Qt.vector3d(0, 44, 0)
        weapons: 3
        spawnflags: 32
    }

    EnvSound {
        position: Qt.vector3d(-6.08, -0.32, -0.48)
        radius: 1.28
        roomtype: 25
    }

    Button {
        body: map.model_16
        target: "out"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 1
        lip: 0
        wait: -1
        sounds: 9
        spawnflags: 1
        mins: Qt.vector3d(2.48, 0.56, 3.4)
        maxs: Qt.vector3d(2.62, 0.8, 3.44)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_19
        targetname: "out"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(-1, 0, 0)
        speed: 0.6
        lip: 0.16
        wait: -1
        movesnd: 3
        stopsnd: 8
        spawnflags: 544
        mins: Qt.vector3d(-0.8, 0, 3.64)
        maxs: Qt.vector3d(1.12, 1.92, 3.8)
    }

    Battery {
        position: Qt.vector3d(11.76, 0.88, -7.84)
    }

    EnvSound {
        position: Qt.vector3d(-1.6, -0.32, 2.08)
        radius: 1.28
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(3.76, -0.32, -4)
        radius: 1.28
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(5.44, -0.88, -4)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(5.44, -0.88, -6.4)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(4.48, 0.16, -6.4)
        radius: 1.28
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-5.6, 0.16, -5.76)
        radius: 1.28
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-6, 0.16, 2.64)
        radius: 1.28
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(10.48, 0.16, 0.08)
        radius: 1.28
        roomtype: 25
    }

    EnvSound {
        position: Qt.vector3d(-7.36, -0.88, -5.76)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(-7.36, -0.88, -3.6)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(-7.36, -0.88, -1.12)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(-5.6, -0.88, 4.24)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(-1.6, -0.88, 3.92)
        radius: 1.28
        roomtype: 5
    }

    EnvSound {
        position: Qt.vector3d(9.52, -0.88, 0.08)
        radius: 1.28
        roomtype: 5
    }

    Wall {
        body: map.model_20
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    ChangeLevelTrigger {
        body: map.model_21
        nextMap: "c2a5a"
        landmark: "c2a5b"
    }

    InfoLandmark {
        targetname: "c2a5b"
        position: Qt.vector3d(-11.04, -0.88, -1.8)
    }

    MonsterMaker {
        targetname: "grunt1"
        position: Qt.vector3d(3.04, -0.96, -4)
        eulerRotation: Qt.vector3d(0, 133, 0)
        monstertype: "monster_human_grunt"
        monsterComponent: HumanGrunt {}
        monstercount: 1
        maxLiveChildren: 5
        delay: 5
    }

    OnceTrigger {
        body: map.model_22
        target: "grunt1"
    }

    AmbientGeneric {
        position: Qt.vector3d(-1.12, -0.8, -2.24)
        message: "ambience/drips.wav"
        looped: true
        health: 2
        spawnflags: 4
    }

    Mp5clipItem {
        position: Qt.vector3d(-4.74, 0.16, -3.48)
    }

    Mp5clipItem {
        position: Qt.vector3d(-3.68, -0.32, 1.44)
        eulerRotation: Qt.vector3d(0, -118, 0)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-0.64, -0.32, -6.56)
        eulerRotation: Qt.vector3d(0, -118, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, -51, 0)
    }

    ChangeLevelTrigger {
        body: map.model_23
        targetname: "c2a5bexit"
        nextMap: "c2a5c"
        landmark: "c2a5_c"
        spawnflags: 2
    }

    InfoLandmark {
        targetname: "c2a5_c"
        position: Qt.vector3d(-24.32, 0.4, 22.56)
    }

    Mp5grenadesItem {
        position: Qt.vector3d(-0.64, -0.32, -6.24)
        eulerRotation: Qt.vector3d(0, -118, 0)
    }

    Trigger {
        body: map.model_24
    }

    HealthCharger {
        body: map.model_25
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(5.92, 0.32, -6.16)
        maxs: Qt.vector3d(6, 0.8, -5.84)
    }

    HealthCharger {
        body: map.model_26
        eulerRotation: Qt.vector3d(0, 0, 0)
        mins: Qt.vector3d(9.12, 0.32, -6.16)
        maxs: Qt.vector3d(9.2, 0.8, -5.84)
    }

    Breakable {
        body: map.model_27
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 16
        spawnflags: 256
        mins: Qt.vector3d(5.92, 0, -2.72)
        maxs: Qt.vector3d(6.56, 1.12, -2.08)
    }

    Breakable {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 19
        spawnflags: 256
        mins: Qt.vector3d(5.92, 0, -3.36)
        maxs: Qt.vector3d(6.56, 0.48, -2.72)
    }

    Breakable {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 19
        spawnflags: 256
        mins: Qt.vector3d(6.56, 0, -3.36)
        maxs: Qt.vector3d(7.2, 0.48, -2.72)
    }

    Pushable {
        body: map.model_30
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    Pushable {
        body: map.model_31
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    HumanGrunt {
        position: Qt.vector3d(4.32, 0, 3.2)
        eulerRotation: Qt.vector3d(0, 44, 0)
        weapons: 3
    }

    AmbientGeneric {
        targetname: "tank_wav"
        position: Qt.vector3d(9.76, 0.48, 0.32)
        message: "ambience/tankidle2.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    MultiManager {
        targetname: "tank_break_mm"
        position: Qt.vector3d(8.8, 0.32, 1.44)
        targets: [{ name: "tank_turret", delay: 0 }, { name: "tank_fire_wav1", delay: 0.5 }, { name: "tank_break_fire3", delay: 0.8 }, { name: "tank_break_fire2", delay: 0.6 }, { name: "tank_break_fire1", delay: 0.4 }, { name: "tank_decals", delay: 0.4 }, { name: "tank_break_explo2", delay: 0.4 }, { name: "tank_break_explo3", delay: 0.8 }, { name: "tank_break_explo1", delay: 0.2 }, { name: "tank_break_explo", delay: 0 }, { name: "tank_break_relay", delay: 0.1 }, { name: "tank_wav", delay: 0 }]
    }

    RelayTrigger {
        targetname: "tank_break_relay"
        position: Qt.vector3d(8.8, 0.32, 1.76)
        triggerstate: 1
        killtarget: "tank_turret"
    }

    Explosion {
        targetname: "tank_break_explo"
        position: Qt.vector3d(7.2, 0.96, 0.64)
        magnitude: 150
    }

    Explosion {
        targetname: "tank_break_explo1"
        position: Qt.vector3d(8, 1.28, -0.32)
        magnitude: 150
    }

    Explosion {
        targetname: "tank_break_explo2"
        position: Qt.vector3d(8.8, 1.28, 0.64)
        magnitude: 150
    }

    Explosion {
        targetname: "tank_break_explo3"
        position: Qt.vector3d(9.76, 0.96, -0.16)
        magnitude: 150
    }

    AmbientGeneric {
        targetname: "tank_fire_wav"
        position: Qt.vector3d(8.48, 0.48, 1.76)
        message: "ambience/biggun3.wav"
        soundLength: 2.6
        health: 10
        spawnflags: 49
    }

    TankMortar {
        body: map.model_32
        targetname: "tank_turret"
        target: "tank_fire_wav"
        position: Qt.vector3d(8.44, 0.9, 0.2)
        eulerRotation: Qt.vector3d(0, 90, 0)
        yawrate: 10
        yawrange: 25
        pitchrate: 4
        pitchrange: 5
        firerate: 0.8
        spritescale: 3
        bullet_damage: 0
        persistence: 2
        yawtolerance: 10
        pitchtolerance: 10
        firespread: 2
        magnitude: 60
        barrel: 2.72
        barrely: 0
        barrelz: 0
        spriteflash: "sprites/muz3.png"
        flashFrames: 1
        spritesmoke: "sprites/steam1.png"
        smokeFrames: 16
        spawnflags: 3
        mins: Qt.vector3d(-0.05, -0.05, -2.76)
        maxs: Qt.vector3d(0.07, 0.06, -0.8)
    }

    Tank {
        body: map.model_33
        targetname: "tank_turret"
        position: Qt.vector3d(8.44, 1.56, 0.2)
        eulerRotation: Qt.vector3d(0, 90, 0)
        yawrate: 10
        yawrange: 25
        pitchrate: 0
        pitchrange: 0
        firerate: 0.8
        spritescale: 1
        bullet_damage: 0
        persistence: 2
        yawtolerance: 10
        pitchtolerance: 0
        bullet: 0
        firespread: 3
        barrel: 2.72
        barrely: 0
        barrelz: 0
        rotatesound: "ambience/turretrot1.wav"
        spawnflags: 3
        mins: Qt.vector3d(-0.92, -0.89, -1.02)
        maxs: Qt.vector3d(0.94, -0.53, 1.24)
    }

    HumanGrunt {
        position: Qt.vector3d(7.36, 0, -5.76)
        eulerRotation: Qt.vector3d(0, -156, 0)
    }

    Breakable {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 15
        spawnflags: 256
        mins: Qt.vector3d(7.52, 0, -4)
        maxs: Qt.vector3d(8.16, 0.48, -3.36)
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(6.24, 0.32, -3.68)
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

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(6.24, 0.32, -3.68)
        magnitude: 150
    }

    Breakable {
        body: map.model_35
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(5.92, 0, -4)
        maxs: Qt.vector3d(6.56, 0.64, -3.36)
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(6.24, 0.32, -1.76)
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

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(6.24, 0.32, -1.76)
        magnitude: 150
    }

    Breakable {
        body: map.model_36
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(5.92, 0, -2.08)
        maxs: Qt.vector3d(6.56, 0.64, -1.44)
    }

    Wall {
        body: map.model_37
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    RpgclipItem {
        position: Qt.vector3d(6.88, 0, -1.6)
    }

    RpgclipItem {
        position: Qt.vector3d(6.88, 0, -1.92)
    }

    RpgclipItem {
        position: Qt.vector3d(6.88, 0, -2.24)
    }

    RpgclipItem {
        position: Qt.vector3d(6.88, 0, -2.56)
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(8.18, 0.6, 0.14)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(9.07, 0.61, -0.11)
        source: "decals/_scorch2.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(8.89, 0.59, 0.57)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(8.07, 0.59, 0.79)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(8.26, 0.59, -0.4)
        source: "decals/_scorch1.png"
    }

    Sprite {
        targetname: "tank_break_explo2"
        position: Qt.vector3d(8.32, 1.76, 0.32)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 4
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Breakable {
        body: map.model_38
        targetname: "tank_break_explo"
        target: "tank_break_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 300
        material: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(7.2, 0.64, -0.8)
        maxs: Qt.vector3d(9.76, 1.12, 1.44)
    }

    WallToggle {
        body: map.model_39
        targetname: "tank_break_explo"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(7.6, 0.56, -0.32)
        maxs: Qt.vector3d(8.8, 0.8, 0.88)
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(7.68, 0.59, 0.8)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(7.52, 0.59, 0.53)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(7.44, 0.59, -0.11)
        source: "decals/_scorch1.png"
    }

    InfoDecal {
        targetname: "tank_decals"
        position: Qt.vector3d(7.59, 0.59, -0.35)
        source: "decals/_scorch1.png"
    }

    Sprite {
        targetname: "tank_break_fire3"
        position: Qt.vector3d(8.32, 0.76, 0.56)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 13
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "tank_break_fire1"
        position: Qt.vector3d(7.84, 0.76, 0.24)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 12
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "tank_break_fire2"
        position: Qt.vector3d(8.36, 0.76, 0.08)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "tank_fire_wav1"
        position: Qt.vector3d(8.2, 0.92, 0.32)
        message: "ambience/burning1.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, -51, 0)
    }

    Breakable {
        body: map.model_40
        targetname: "tank_turret"
        target: "tank_break_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 300
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(7.84, 0.59, -0.4)
        maxs: Qt.vector3d(9.04, 0.68, 0.8)
    }

    Breakable {
        body: map.model_41
        target: "crateexpl1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-5.6, 0, 11.84)
        maxs: Qt.vector3d(-4.96, 0.64, 12.48)
    }

    Explosion {
        targetname: "crateexpl1"
        position: Qt.vector3d(-5.28, 0.96, 12.16)
        magnitude: 50
    }

    Shooter {
        targetname: "crateexpl1"
        position: Qt.vector3d(-5.28, 0.32, 12.16)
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

    Breakable {
        body: map.model_42
        target: "crateexpl3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-9.6, 0, 12)
        maxs: Qt.vector3d(-8.96, 0.64, 12.64)
    }

    Explosion {
        targetname: "crateexpl3"
        position: Qt.vector3d(-9.28, 0.96, 12.32)
        magnitude: 50
    }

    Shooter {
        targetname: "crateexpl3"
        position: Qt.vector3d(-9.28, 0.32, 12.32)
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

    Breakable {
        body: map.model_43
        target: "crateexpl4"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-13.44, 0, 8.96)
        maxs: Qt.vector3d(-12.8, 0.64, 9.6)
    }

    Explosion {
        targetname: "crateexpl4"
        position: Qt.vector3d(-13.12, 0.96, 9.28)
        magnitude: 50
    }

    Shooter {
        targetname: "crateexpl4"
        position: Qt.vector3d(-13.12, 0.32, 9.28)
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

    Breakable {
        body: map.model_44
        target: "crateexpl2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(-6.88, 0, 9.28)
        maxs: Qt.vector3d(-6.24, 0.64, 9.92)
    }

    Explosion {
        targetname: "crateexpl2"
        position: Qt.vector3d(-6.56, 0.96, 9.6)
        magnitude: 50
    }

    Shooter {
        targetname: "crateexpl2"
        position: Qt.vector3d(-6.56, 0.32, 9.6)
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

    Breakable {
        body: map.model_45
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-8.96, 0, 11.84)
        maxs: Qt.vector3d(-8.32, 1.12, 13.12)
    }

    Breakable {
        body: map.model_46
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-8.32, 0, 11.68)
        maxs: Qt.vector3d(-7.68, 0.48, 12.32)
    }

    Breakable {
        body: map.model_47
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnobject: 17
        spawnflags: 256
        mins: Qt.vector3d(-6.24, 0, 9.12)
        maxs: Qt.vector3d(-4.96, 1.12, 9.76)
    }

    Breakable {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-6.24, 0, 8.48)
        maxs: Qt.vector3d(-5.6, 0.48, 9.12)
    }

    Breakable {
        body: map.model_49
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        mins: Qt.vector3d(-12.8, 0, 8.48)
        maxs: Qt.vector3d(-11.52, 0.64, 9.12)
    }

    Breakable {
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnobject: 17
        spawnflags: 256
        mins: Qt.vector3d(-7.04, 0, 12.16)
        maxs: Qt.vector3d(-6.4, 1.12, 12.8)
    }

    Breakable {
        body: map.model_51
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-10.88, 0, 9.12)
        maxs: Qt.vector3d(-10.24, 0.48, 10.4)
    }

    Breakable {
        body: map.model_52
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-12.16, 0, 12.16)
        maxs: Qt.vector3d(-11.52, 0.48, 13.28)
    }

    Breakable {
        body: map.model_53
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 40
        material: 1
        spawnflags: 256
        mins: Qt.vector3d(-12.8, 0, 12.64)
        maxs: Qt.vector3d(-12.16, 0.48, 13.28)
    }

    Wall {
        body: map.model_54
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Breakable {
        body: map.model_55
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 17
        spawnflags: 256
        mins: Qt.vector3d(-20.96, -3.68, 1.44)
        maxs: Qt.vector3d(-20.32, -2.56, 2.08)
    }

    Breakable {
        body: map.model_56
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 19
        spawnflags: 256
        mins: Qt.vector3d(-20.16, -3.68, 0.8)
        maxs: Qt.vector3d(-19.52, -3.2, 1.44)
    }

    Breakable {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 19
        spawnflags: 256
        mins: Qt.vector3d(-20.8, -3.68, 0.8)
        maxs: Qt.vector3d(-20.16, -3.2, 1.44)
    }

    HumanGrunt {
        position: Qt.vector3d(-22.08, -3.2, 0.96)
        eulerRotation: Qt.vector3d(0, 172, 0)
    }

    HumanGrunt {
        position: Qt.vector3d(-16.16, -3.2, 0)
        eulerRotation: Qt.vector3d(0, 156, 0)
    }

    Healthkit {
        position: Qt.vector3d(-19.84, -3.2, 1.28)
    }

    Healthkit {
        position: Qt.vector3d(-20.8, -3.2, 1.28)
    }

    Breakable {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-14.72, -3.84, 0.16)
        maxs: Qt.vector3d(-14.08, -3.36, 0.8)
    }

    Breakable {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 1
        spawnflags: 256
        mins: Qt.vector3d(-14.88, -3.84, 0.8)
        maxs: Qt.vector3d(-14.24, -2.88, 1.44)
    }

    Breakable {
        body: map.model_60
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 11
        spawnflags: 256
        mins: Qt.vector3d(-15.84, -3.84, 1.44)
        maxs: Qt.vector3d(-14.56, -3.36, 2.08)
    }

    Breakable {
        body: map.model_61
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 90
        material: 1
        spawnobject: 9
        spawnflags: 256
        mins: Qt.vector3d(-15.52, -3.84, -1.44)
        maxs: Qt.vector3d(-14.88, -2.88, -0.8)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, -51, 0)
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-60, -51, 0)
    }

    Door {
        body: map.model_62
        targetname: "enddoor"
        netname: "c2a5bexit"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 1, 0)
        speed: 1.5
        lip: 0.16
        wait: 1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(-25.28, -2.08, 19.2)
        maxs: Qt.vector3d(-23.36, -0.16, 19.36)
    }

    MultipleTrigger {
        body: map.model_63
        targetname: "c2a5bexit"
        target: "enddoor"
        wait: 6
    }

    TransitionTrigger {
        body: map.model_64
        targetname: "c2a5_c"
    }

    TankRocket {
        body: map.model_65
        targetname: "brad_turret"
        target: "rocket_wav"
        position: Qt.vector3d(-21.12, 0, 11)
        eulerRotation: Qt.vector3d(0, -90, 0)
        yawrate: 20
        yawrange: 360
        pitchrate: 0
        pitchrange: 0
        firerate: 0.7
        spritescale: 3
        bullet_damage: 0
        persistence: 1
        yawtolerance: 5
        pitchtolerance: 15
        firespread: 2
        barrel: 1.16
        barrely: -0.48
        barrelz: 0
        rotatesound: "ambience/turretrot1.wav"
        spritesmoke: "sprites/steam1.png"
        smokeFrames: 16
        spawnflags: 3
        mins: Qt.vector3d(-0.61, -0.17, -1.16)
        maxs: Qt.vector3d(0.46, 0.9, 0.5)
    }

    AmbientGeneric {
        targetname: "rocket_wav"
        position: Qt.vector3d(-20.48, -0.8, 10.08)
        message: "weapons/rocketfire1.wav"
        soundLength: 0.5
        health: 10
        spawnflags: 56
    }

    RelayTrigger {
        targetname: "brad_break_relay"
        position: Qt.vector3d(-18.96, -0.48, 11.12)
        triggerstate: 1
        killtarget: "brad_turret"
    }

    MultiManager {
        targetname: "brad_break_mm"
        position: Qt.vector3d(-18.96, -0.48, 10.8)
        targets: [{ name: "brad_turret", delay: 0 }, { name: "brad_break_wreck", delay: 0 }, { name: "brad_break_sprite", delay: 0.5 }, { name: "brad_break_explo", delay: 0 }, { name: "brad_break_relay", delay: 0.2 }]
    }

    Breakable {
        body: map.model_66
        target: "brad_break_mm"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 300
        material: 2
        rendermode: 2
        renderamt: 0
        mins: Qt.vector3d(-21.68, -0.16, 10.4)
        maxs: Qt.vector3d(-20.56, 0.16, 11.52)
    }

    Explosion {
        targetname: "brad_break_explo"
        position: Qt.vector3d(-21.12, 0.32, 11.04)
        magnitude: 100
    }

    Sprite {
        targetname: "brad_break_sprite"
        position: Qt.vector3d(-21.76, 0.32, 10.72)
        source: "sprites/cexplo.png"
        frameCount: 25
        spriteScale: 3
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "brad_break_sprite"
        position: Qt.vector3d(-20.32, 0.32, 11.2)
        source: "sprites/fexplo.png"
        frameCount: 30
        spriteScale: 4
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
        spawnflags: 2
    }

    Shake {
        targetname: "brad_break_explo"
        position: Qt.vector3d(-19.28, -0.48, 11.12)
        amplitude: 16
        frequency: 255
        duration: 3
        radius: 5
    }

    WallToggle {
        body: map.model_67
        targetname: "brad_break_wreck"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(-21.6, -0.19, 10.45)
        maxs: Qt.vector3d(-20.64, 0.05, 11.41)
    }

    Sprite {
        targetname: "brad_break_wreck"
        position: Qt.vector3d(-21.44, 0.01, 10.85)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 12
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "brad_break_wreck"
        position: Qt.vector3d(-20.96, 0.01, 11.17)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 2
        framerate: 13
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    Sprite {
        targetname: "brad_break_wreck"
        position: Qt.vector3d(-20.92, 0.01, 10.69)
        source: "sprites/xffloor.png"
        frameCount: 14
        spriteScale: 1.5
        framerate: 10
        rendermode: 5
        renderamt: 255
        rendercolor: "#000000"
    }

    AmbientGeneric {
        targetname: "brad_break_wreck"
        position: Qt.vector3d(-20.96, -0.04, 11.04)
        message: "ambience/burning1.wav"
        looped: true
        health: 10
        spawnflags: 24
    }

    Trigger {
        body: map.model_68
    }

    MusicTarget {
        position: Qt.vector3d(-10.4, -0.88, -3.6)
        health: 10
        radius: 2.56
    }
}
