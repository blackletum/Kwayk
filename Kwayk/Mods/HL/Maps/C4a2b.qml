import QtQuick
import QtQuick3D
import QtQuick3D.RecastNavigation

import Kwayk.Core
import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Map {
    id: root

    displayName: "Gonarch's Lair"
    skyname: "neb6"

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/c4a2b/maps/lightmap.png")
    }

    Assets.C4a2b_map {
        id: map
    }

    Assets.C4a2b_map_hull0 {
        id: hull
    }

    Assets.C4a2b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c4a2b/meshes/solid_0_hull0_mesh.mesh")
    }

    Door {
        body: map.model_1
        targetname: "web3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        movesnd: 1
        stopsnd: 6
        spawnflags: 8
        rendermode: 4
        renderamt: 255
        mins: Qt.vector3d(-10.96, -0.12, -3.84)
        maxs: Qt.vector3d(-3.28, -0.08, 3.84)
    }

    MonsterClip {
        body: map.model_2
        targetname: "c4a2_mammaclip"
        spawnflags: 8
        floor: true
    }

    XenSporeSmall {
        position: Qt.vector3d(-7.84, 5.1, 0.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-6.4, 5.1, 0.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-5.68, 5.1, -1.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(-6.8, 5.1, 0.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-6.64, 5.1, 1.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-5.92, 5.1, 0.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(-5.02, 5.1, -1.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-5.44, 5.1, -1.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-7.84, 5.1, 1.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-8.84, 5.1, -1.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-8.84, 5.1, -1.88)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeMedium {
        position: Qt.vector3d(-8.24, 5.1, -1.6)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-9.44, -2.56, 0.48)
        eulerRotation: Qt.vector3d(0, 75, 0)
    }

    XenSporeSmall {
        position: Qt.vector3d(-8.8, -2.56, 0.96)
        eulerRotation: Qt.vector3d(0, 174, 0)
    }

    Player {
        id: player
        position: Qt.vector3d(3.36, 4.32, -0.48)
        eulerRotation: Qt.vector3d(0, 93, 0)
    }

    InfoLandmark {
        targetname: "c4a2_ab"
        position: Qt.vector3d(4.96, 3.12, 0)
    }

    ChangeLevelTrigger {
        body: map.model_3
        nextMap: "c4a2a"
        landmark: "c4a2_ab"
    }

    Light {
        targetname: "c4a2_light10"
        position: Qt.vector3d(-7.12, -1.8, -2.48)
        style: 32
    }

    XenPlantLight {
        target: "c4a2_light10"
        position: Qt.vector3d(-7.12, -2.6, -2.48)
        eulerRotation: Qt.vector3d(0, 171, 0)
        glowColor: "#02fdb8"
        glowAmount: 200
    }

    XenPlantLight {
        target: "c4a2_light11"
        position: Qt.vector3d(-8.48, 5.08, 1.76)
        eulerRotation: Qt.vector3d(0, 129, 0)
        glowColor: "#02fdb8"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light11"
        position: Qt.vector3d(-8.48, 4.28, 1.76)
        style: 33
    }

    Light {
        targetname: "c4a2_light09"
        position: Qt.vector3d(-6.72, 4.28, -0.96)
        style: 34
    }

    XenPlantLight {
        target: "c4a2_light09"
        position: Qt.vector3d(-6.72, 5.08, -0.96)
        eulerRotation: Qt.vector3d(0, 139, 0)
        glowColor: "#02fdb8"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light03"
        position: Qt.vector3d(-5.96, -1.8, 2.84)
        style: 35
    }

    XenPlantLight {
        target: "c4a2_light03"
        position: Qt.vector3d(-5.96, -2.52, 2.84)
        eulerRotation: Qt.vector3d(0, 56, 0)
        glowColor: "#02fdb8"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light01"
        position: Qt.vector3d(-11.36, -1.8, -1.32)
        style: 36
    }

    XenPlantLight {
        target: "c4a2_light01"
        position: Qt.vector3d(-11.36, -2.6, -1.32)
        eulerRotation: Qt.vector3d(0, -149, 0)
        glowColor: "#02fdb8"
        glowAmount: 200
    }

    Light {
        targetname: "c4a2_light3"
        position: Qt.vector3d(-7.04, 2.24, 0)
        style: 37
    }

    MommaNode {
        targetname: "goose10"
        target: "goose11"
        position: Qt.vector3d(-3.28, 2.56, -0.16)
        radius: 0.64
        reachdelay: 2
        reachsequence: "jump"
        angle: 90
    }

    MommaNode {
        targetname: "goose11"
        target: "goose11b"
        position: Qt.vector3d(-6.88, -0.04, 1.12)
        radius: 0.64
        health: 250
        angle: 90
    }

    MommaNode {
        targetname: "goose12"
        target: "goose13"
        position: Qt.vector3d(-5.92, -0.04, -0.8)
        radius: 0.64
        reachtarget: "falltodeath_mm"
        angle: 115
        spawnflags: 1
    }

    MultiManager {
        targetname: "falltodeath_mm"
        position: Qt.vector3d(-7.52, 0.8, 0.32)
        targets: [{ name: "c4a2_gibs", delay: 0 }, { name: "finalpush#1", delay: 0.6 }, { name: "finalpush", delay: 0.1 }, { name: "web3_tr", delay: 0 }, { name: "monsterclip_tr", delay: 0 }]
    }

    RelayTrigger {
        targetname: "monsterclip_tr"
        position: Qt.vector3d(-7.04, 0.8, -0.64)
        killtarget: "c4a2_mammaclip"
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.72, 1.44, -0.48)
        message: "ambience/aliencave1.wav"
        looped: true
        health: 10
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(4.24, 6.96, 0.08)
        message: "ambience/alienvoices1.wav"
        looped: true
        health: 9
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(4.24, 6.96, -0.24)
        message: "ambience/alienwind1.wav"
        looped: true
        health: 4
        spawnflags: 2
    }

    EnvSound {
        position: Qt.vector3d(4.16, 6.56, -0.16)
        radius: 3
        roomtype: 24
    }

    RelayTrigger {
        targetname: "web3_tr"
        position: Qt.vector3d(-7.04, 0.8, -0.96)
        killtarget: "web3"
    }

    PushTrigger {
        brush: map.model_4
        targetname: "finalpush"
        movedir: Qt.vector3d(0, 1, 0)
        speed: 0.01
        spawnflags: 2
        mins: Qt.vector3d(-10.96, -0.16, -3.84)
        maxs: Qt.vector3d(-3.28, 0.72, 3.84)
    }

    XenTree {
        position: Qt.vector3d(-6.08, -2.56, -2.64)
        eulerRotation: Qt.vector3d(0, -122, 0)
    }

    XenTree {
        position: Qt.vector3d(-6.56, -2.56, -2.64)
        eulerRotation: Qt.vector3d(0, 160, 0)
    }

    MommaNode {
        targetname: "goose9"
        target: "goose10"
        position: Qt.vector3d(-1.44, 2.72, -0.16)
        angle: 90
    }

    ChangeLevelTrigger {
        body: map.model_5
        targetname: "change"
        nextMap: "c4a1a"
        landmark: "c4a1a"
        spawnflags: 2
    }

    Light {
        targetname: "c4a2_light22"
        position: Qt.vector3d(-7.3, -4.09, 0.32)
        style: 38
    }

    XenPlantLight {
        target: "c4a2_light22"
        position: Qt.vector3d(-7.3, -4.89, 0.32)
        eulerRotation: Qt.vector3d(0, -149, 0)
        glowColor: "#02fdb8"
        glowAmount: 200
    }

    Sprite {
        targetname: "hs1_1"
        position: Qt.vector3d(-6.08, -4.52, 1.96)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.4, -3.84, 1.48)
        message: "ambience/alien_beacon.wav"
        looped: true
        health: 6
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_2"
        position: Qt.vector3d(-6.72, -4.04, 1.48)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    Sprite {
        targetname: "hs1_3"
        position: Qt.vector3d(-5.92, -3.76, 1.32)
        source: "sprites/xspark2.png"
        frameCount: 11
        framerate: 10
        rendermode: 5
        renderamt: 160
        rendercolor: "#000000"
        spawnflags: 2
    }

    MultiManager {
        targetname: "heal_2"
        position: Qt.vector3d(-7.28, -4.44, 2.49)
        targets: [{ name: "hs1_3", delay: 1 }, { name: "hs1_2", delay: 0.5 }, { name: "hs1_1", delay: 0 }, { name: "relay_2", delay: 2 }]
    }

    MultiManager {
        targetname: "relay_2"
        position: Qt.vector3d(-7.28, -4.44, 2.01)
        targets: [{ name: "heal_2", delay: 0 }]
    }

    AutoTrigger {
        target: "heal_2"
        position: Qt.vector3d(-6.96, -4.2, 2.25)
        triggerstate: 1
        spawnflags: 1
    }

    Water {
        body: map.model_6
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#97c3c2"
        fogDensity: 0.3375
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-7, -4.88, 0.96)
        maxs: Qt.vector3d(-5.4, -4.82, 2)
    }

    HurtTrigger {
        body: map.model_7
        dmg: -2
    }

    Sprite {
        targetname: "psp_1"
        position: Qt.vector3d(-6.02, -6.34, -0.82)
        source: "sprites/portal1.png"
        frameCount: 30
        spriteScale: 2
        framerate: 10
        rendermode: 5
        renderamt: 210
        rendercolor: "#000000"
        renderfx: 4
        spawnflags: 1
    }

    AmbientGeneric {
        targetname: "zap_1"
        position: Qt.vector3d(-6.02, -5.98, -0.82)
        message: "debris/beamstart10.wav"
        soundLength: 0.9
        health: 10
        spawnflags: 53
    }

    InfoLandmark {
        targetname: "c4a1a"
        position: Qt.vector3d(-6.02, -5.9, -0.82)
    }

    AmbientGeneric {
        position: Qt.vector3d(-6.02, -6.38, -0.82)
        message: "ambience/alien_cycletone.wav"
        looped: true
        health: 8
        fadein: 1
        fadeout: 3
        spawnflags: 2
    }

    AmbientGeneric {
        targetname: "zap_2"
        position: Qt.vector3d(-6.02, -5.98, -0.82)
        message: "ambience/port_suckout1.wav"
        soundLength: 3.7
        health: 10
        spawnflags: 53
    }

    TransitionTrigger {
        body: map.model_8
        targetname: "c4a1a"
    }

    OnceTrigger {
        body: map.model_9
        targetname: "c4a1b"
        target: "go"
    }

    Fade {
        targetname: "flash_1"
        position: Qt.vector3d(-5.28, -6.18, -0.38)
        rendercolor: "#5cad2c"
        renderamt: 200
        holdtime: 0.5
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "flash_3"
        position: Qt.vector3d(-5.28, -6.18, -0.2)
        rendercolor: "#1fa96b"
        renderamt: 255
        holdtime: 0.1
        duration: 0.5
        spawnflags: 1
    }

    Fade {
        targetname: "flash_2"
        position: Qt.vector3d(-5.28, -6.18, -0.02)
        rendercolor: "#000000"
        renderamt: 255
        holdtime: 8
        duration: 0.5
    }

    MultiManager {
        targetname: "go"
        position: Qt.vector3d(-5.28, -6.1, -0.56)
        targets: [{ name: "flash_3#1", delay: 1.3 }, { name: "flash_1#1", delay: 1.2 }, { name: "zap_1", delay: 0 }, { name: "blocker", delay: 0 }, { name: "flash_3", delay: 0.8 }, { name: "flash_1", delay: 0.5 }, { name: "flash_2", delay: 1.5 }, { name: "zap_2", delay: 0 }, { name: "change", delay: 3 }]
    }

    Water {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#97c3c2"
        fogDensity: 0.3375
        rendermode: 2
        renderamt: 64
        mins: Qt.vector3d(-6.72, -6.88, -1.6)
        maxs: Qt.vector3d(-5.12, -6.72, 0.24)
    }

    Battery {
        position: Qt.vector3d(-11.52, -2.24, 2.24)
        eulerRotation: Qt.vector3d(0, 123, 0)
    }

    Battery {
        position: Qt.vector3d(-11.2, -2.24, 2.08)
        eulerRotation: Qt.vector3d(0, 62, 0)
    }

    Battery {
        position: Qt.vector3d(-10.88, -2.24, 2.24)
        eulerRotation: Qt.vector3d(0, -61, 0)
    }

    Battery {
        position: Qt.vector3d(-11.2, -2.24, 2.4)
        eulerRotation: Qt.vector3d(0, -107, 0)
    }

    WeaponBox {
        position: Qt.vector3d(-11.36, -2.48, -0.64)
        eulerRotation: Qt.vector3d(0, 147, 0)
        contents: ({ ammoBolts: 12, handGrenadeAmmo: 10, egonAmmo: 25 })
    }

    LightEnvironment {
        eulerRotation: Qt.vector3d(-5, 60, 0)
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_12
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_13
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 8
        delay: 1
        spawnflags: 2
        mins: Qt.vector3d(-10, -0.48, -2.56)
        maxs: Qt.vector3d(-8.72, 0, 1.6)
    }

    MommaNode {
        targetname: "goose11b"
        target: "goose12"
        position: Qt.vector3d(-8.24, -0.04, -0.72)
        radius: 0.64
        health: 250
        angle: 90
    }

    Shake {
        targetname: "c4a2_mshake"
        position: Qt.vector3d(-6.32, -2.96, -0.48)
        amplitude: 8
        frequency: 128
        duration: 5
        radius: 5
    }

    Shooter {
        targetname: "c4a2_gibs"
        position: Qt.vector3d(-5.36, 0.24, 0.56)
        movedir: Qt.vector3d(0, 0, -1)
        count: 11
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 3
        shot: Debris {
            model: Component {
                Assets.Webgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "c4a2_gibs"
        position: Qt.vector3d(-8.4, 0.24, -0.72)
        movedir: Qt.vector3d(0, 0, -1)
        count: 11
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 3
        shot: Debris {
            model: Component {
                Assets.Webgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "c4a2_gibs"
        position: Qt.vector3d(-6.56, 0.24, -0.32)
        movedir: Qt.vector3d(0, 0, -1)
        count: 11
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 3
        shot: Debris {
            model: Component {
                Assets.Webgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "c4a2_gibs"
        position: Qt.vector3d(-6.16, 0.24, -1.68)
        movedir: Qt.vector3d(0, 0, -1)
        count: 11
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 3
        shot: Debris {
            model: Component {
                Assets.Webgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "c4a2_gibs"
        position: Qt.vector3d(-5.28, 0.24, -0.56)
        movedir: Qt.vector3d(0, 0, -1)
        count: 11
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 3
        shot: Debris {
            model: Component {
                Assets.Webgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    Shooter {
        targetname: "c4a2_gibs"
        position: Qt.vector3d(-8.72, 0.24, 1.2)
        movedir: Qt.vector3d(0, 0, -1)
        count: 11
        speed: 2
        variance: 0.15
        life: 4
        shootsounds: 3
        shot: Debris {
            model: Component {
                Assets.Webgibs {}
            }
            part: Math.floor(Math.random() * 3)
            hitSoundChance: 1 / 3
        }
    }

    MommaNode {
        targetname: "goose8b"
        target: "goose9"
        position: Qt.vector3d(6.48, 8.96, -0.08)
        radius: 0.64
        reachsequence: "jump"
        reachtarget: "bm_fall1"
        angle: 90
        spawnflags: 1
    }

    MommaNode {
        targetname: "goose13"
        target: "goose14"
        position: Qt.vector3d(-7.68, -2.08, -0.16)
        radius: 0.64
        health: 100
        angle: 90
        spawnflags: 1
    }

    MommaNode {
        targetname: "goose14"
        target: "end"
        position: Qt.vector3d(-5.76, -2.08, -0.8)
        radius: 0.64
        reachtarget: "falltodeath2_mm"
        angle: -90
        spawnflags: 1
    }

    MultiManager {
        targetname: "falltodeath2_mm"
        position: Qt.vector3d(-5.84, -2.96, -0.8)
        targets: [{ name: "momma_blood", delay: 4.5 }, { name: "babies#1", delay: 5 }, { name: "babies", delay: 4.6 }, { name: "c4a2_fade1", delay: 4.2 }, { name: "momma_sound01", delay: 2.1 }, { name: "momma_tr", delay: 4.7 }, { name: "death", delay: 0 }, { name: "c4a2_light3", delay: 4.3 }, { name: "c4a2_light11", delay: 4.3 }, { name: "c4a2_light09", delay: 4.3 }, { name: "c4a2_explosion2", delay: 4.5 }, { name: "c4a2_explosion1", delay: 4.1 }, { name: "mammagibs", delay: 4.6 }, { name: "c4a2_wayout", delay: 5.5 }, { name: "c4a2_mshake", delay: 3 }]
    }

    Explosion {
        targetname: "c4a2_explosion1"
        position: Qt.vector3d(-6.16, -2.32, -0.72)
        magnitude: 100
        spawnflags: 53
    }

    Friction {
        body: map.model_14
        modifier: 1
        rendermode: 1
        renderamt: 0
        mins: Qt.vector3d(-4.08, 2.24, -2.16)
        maxs: Qt.vector3d(2.72, 3.76, 1.76)
    }

    Explosion {
        targetname: "c4a2_explosion2"
        position: Qt.vector3d(-6.32, -2.32, -0.72)
        magnitude: 280
        spawnflags: 53
    }

    Shooter {
        targetname: "mammagibs"
        position: Qt.vector3d(-6.24, -2.4, -0.8)
        movedir: Qt.vector3d(0, 1, 0)
        count: 5
        speed: 6
        variance: 0.55
        life: 4
        shootsounds: 3
        shot: ModelShot {
            hull: Qt.resolvedUrl("../Assets/models/bm_leg/meshes/parts_0_mesh.mesh")
            hitSoundChance: 1 / 3

            Assets.Bm_leg {}
        }
    }

    Shooter {
        targetname: "mammagibs"
        position: Qt.vector3d(-6, -2.4, -1.12)
        movedir: Qt.vector3d(0, 1, 0)
        count: 1
        speed: 6
        variance: 0.55
        life: 5
        shootsounds: 3
        shot: ModelShot {
            hull: Qt.resolvedUrl("../Assets/models/bm_shell/meshes/parts_0_mesh.mesh")
            hitSoundChance: 1 / 3

            Assets.Bm_shell {}
        }
    }

    Shooter {
        targetname: "mammagibs"
        position: Qt.vector3d(-6, -2.4, -0.4)
        movedir: Qt.vector3d(0, 1, 0)
        count: 1
        speed: 6
        variance: 0.55
        life: 4
        shootsounds: 3
        shot: ModelShot {
            hull: Qt.resolvedUrl("../Assets/models/bm_sack/meshes/parts_0_mesh.mesh")
            hitSoundChance: 1 / 3

            Assets.Bm_sack {}
        }
    }

    ScriptedSequence {
        targetname: "death"
        position: Qt.vector3d(-6.24, -2.56, -0.48)
        entity: "big_momma"
        play: "falldeath"
        moveTo: 2
        radius: 5.12
        angle: 150
        spawnflags: 96
    }

    RelayTrigger {
        targetname: "momma_tr"
        position: Qt.vector3d(-6.72, -2.96, -0.32)
        killtarget: "big_momma"
    }

    AmbientGeneric {
        targetname: "momma_sound01"
        position: Qt.vector3d(-6.08, -2.96, 0.08)
        message: "Gonarch/gon_die1.wav"
        soundLength: 8.8
        health: 10
        volstart: 10
        spawnflags: 17
    }

    Fade {
        targetname: "c4a2_fade1"
        position: Qt.vector3d(-6.4, -3.36, -0.08)
        rendercolor: "#fbd155"
        renderamt: 128
        holdtime: 0.4
        duration: 0.5
    }

    MonsterClip {
        body: map.model_15
    }

    MonsterClip {
        body: map.model_16
    }

    MonsterClip {
        body: map.model_17
    }

    MonsterClip {
        body: map.model_18
    }

    MonsterClip {
        body: map.model_19
    }

    MonsterClip {
        body: map.model_20
    }

    MonsterClip {
        body: map.model_21
    }

    MonsterClip {
        body: map.model_22
    }

    MonsterClip {
        body: map.model_23
    }

    MonsterClip {
        body: map.model_24
    }

    MonsterClip {
        body: map.model_25
    }

    MonsterClip {
        body: map.model_26
    }

    Breakable {
        body: map.model_27
        targetname: "c4a2_wayout"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1000
        material: 8
        mins: Qt.vector3d(-7.44, -3.24, -1.92)
        maxs: Qt.vector3d(-4.8, -2.56, 0.4)
        floor: true
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-4.64, -2.16, -0.64)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-7.68, -2.16, 0.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-5.44, -2.16, 1.12)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-6.88, -2.16, 1.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-7.2, -2.16, 1.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-8.16, -2.16, 1.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-6.72, -2.16, 0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-4.8, -2.16, 0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-8.64, -2.16, 0.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    MonsterMaker {
        targetname: "babies"
        position: Qt.vector3d(-8.64, -2.16, -1.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        monstertype: "monster_babycrab"
        monsterComponent: Babycrab {}
        mins: Qt.vector3d(-0.12, 0, -0.12)
        maxs: Qt.vector3d(0.12, 0.24, 0.12)
        monstercount: 3
        maxLiveChildren: 2
        delay: 1
    }

    Blood {
        targetname: "momma_blood"
        position: Qt.vector3d(-6.24, -1.76, -0.64)
        color: 1
        amount: 2000
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 13
    }

    MonsterClip {
        body: map.model_28
    }

    MonsterClip {
        body: map.model_29
    }

    MonsterClip {
        body: map.model_30
    }

    MonsterClip {
        body: map.model_31
    }

    MommaNode {
        targetname: "end"
        position: Qt.vector3d(-8.96, 4.8, 0)
        radius: 0.02
        angle: -90
        spawnflags: 1
    }

    MonsterClip {
        body: map.model_32
    }

    MonsterClip {
        body: map.model_33
    }

    BigMomma {
        targetname: "big_momma"
        netname: "goose9"
        position: Qt.vector3d(-0.64, 2.8, -0.16)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 4
    }
}
