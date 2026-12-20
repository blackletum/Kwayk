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
        value: Qt.resolvedUrl("../Assets/maps/c1a4b/maps/lightmap.png")
    }

    Assets.C1a4b_map {
        id: map
    }

    Assets.C1a4b_map_hull0 {
        id: hull
    }

    Assets.C1a4b_map_clip {}

    NavigationMesh {
        source: Qt.resolvedUrl("../Assets/maps/c1a4b/meshes/solid_0_hull0_mesh.mesh")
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
        targetname: "c1a4idoor1"
        netname: "c1a4idoor1cl"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 2
        lip: 0
        wait: -1
        dmg: 500
        movesnd: 1
        stopsnd: 6
        spawnflags: 33
        mins: Qt.vector3d(9.9, -10.16, 0.45)
        maxs: Qt.vector3d(10.54, -9.08, 0.53)
    }

    Wall {
        body: map.model_7
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_8
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_9
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_10
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_11
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    ChangeLevelTrigger {
        body: map.model_12
        nextMap: "c1a4d"
        landmark: "c1a4atod"
    }

    InfoLandmark {
        targetname: "c1a4atod"
        position: Qt.vector3d(8.74, -10.22, 26.49)
    }

    ChangeLevelTrigger {
        body: map.model_13
        nextMap: "c1a4f"
        landmark: "c1a4btoc"
    }

    Wall {
        body: map.model_14
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_15
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_16
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_17
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 100
        rendercolor: "#0080c0"
    }

    Wall {
        body: map.model_18
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 1
        renderamt: 100
        rendercolor: "#0080c0"
    }

    Wall {
        body: map.model_19
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Door {
        body: map.model_20
        targetname: "c1a4bdoor3"
        netname: "c1a4bdoor3cl"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(1, 0, 0)
        speed: 2
        lip: 0
        wait: -1
        dmg: 500
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(10.4, -12.04, 11.96)
        maxs: Qt.vector3d(11.04, -10.96, 12.04)
    }

    Door {
        body: map.model_21
        targetname: "c1a4bdoor5"
        netname: "c1a4bdoor5cl"
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, 1)
        speed: 2
        lip: 0
        wait: -1
        dmg: 500
        movesnd: 1
        stopsnd: 6
        spawnflags: 32
        mins: Qt.vector3d(5.29, -14.12, 4.64)
        maxs: Qt.vector3d(5.37, -13.04, 5.28)
    }

    ChangeLevelTrigger {
        body: map.model_22
        targetname: "c1a4bdoor3cl"
        nextMap: "c1a4i"
        landmark: "c1a4btoi3"
        changetarget: "c1a4bdoor3"
        changedelay: 1
    }

    RotatingButton {
        body: map.model_23
        target: "c1a4bdoor3"
        position: Qt.vector3d(11.79, -11.57, 11.91)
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
        body: map.model_24
        targetname: "c1a4bdoor5cl"
        nextMap: "c1a4i"
        landmark: "c1a4btoi5"
        changetarget: "c1a4bdoor5"
        changedelay: 1
    }

    RotatingButton {
        body: map.model_25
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

    ChangeLevelTrigger {
        body: map.model_26
        targetname: "c1a4idoor1cl"
        nextMap: "c1a4i"
        landmark: "c1a4btoi1"
        changetarget: "c1a4idoor1"
        changedelay: 1
    }

    RotatingButton {
        body: map.model_27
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

    AmbientGeneric {
        position: Qt.vector3d(-0.2, -12.65, 3.84)
        message: "ambience/breather.wav"
        looped: true
        health: 1
    }

    Houndeye {
        position: Qt.vector3d(-7.6, -13.84, -9.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Houndeye {
        position: Qt.vector3d(-8.02, -13.84, -10.4)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Houndeye {
        position: Qt.vector3d(-8.68, -13.84, -9.62)
        eulerRotation: Qt.vector3d(0, -127, 0)
    }

    Player {
        id: player
        position: Qt.vector3d(32.96, -9.24, 6.4)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    InfoLandmark {
        targetname: "c1a4btoc"
        position: Qt.vector3d(-8.74, -11.32, 1.72)
    }

    Wall {
        body: map.model_28
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_29
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_30
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_31
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_32
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_33
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Illusionary {
        body: map.model_34
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_35
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_36
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-9.1, -13.78, 1.4)
        message: "ambience/breather.wav"
        looped: true
        health: 1
    }

    Rotating {
        body: map.model_37
        targetname: "dials"
        position: Qt.vector3d(-9.29, -13.4, 2.49)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 150
        fanfriction: 20
        volume: 10
        spawnflags: 8
    }

    Pendulum {
        body: map.model_38
        targetname: "dials"
        position: Qt.vector3d(-9.29, -13.1, 2.49)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 22
        spawnflags: 128
    }

    Pendulum {
        body: map.model_39
        targetname: "dials"
        position: Qt.vector3d(-9.29, -13.09, 2.79)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 15
        speed: 50
        spawnflags: 128
    }

    Rotating {
        body: map.model_40
        targetname: "dials"
        position: Qt.vector3d(-9.29, -13.4, 2.79)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 10
        spawnflags: 8
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(-9.02, -13.22, 2.48)
        message: "ambience/techamb2.wav"
        looped: true
        health: 7
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(-9, -13.5, 1.2)
        message: "ambience/breather.wav"
        looped: true
        health: 5
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(-8.92, -13.22, -4.2)
        message: "ambience/techamb2.wav"
        looped: true
        health: 7
        spawnflags: 20
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(-8.9, -13.5, -5.48)
        message: "ambience/breather.wav"
        looped: true
        health: 5
        spawnflags: 20
    }

    Illusionary {
        body: map.model_41
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Wall {
        body: map.model_42
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_43
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(-9.1, -13.78, -5.36)
        message: "ambience/breather.wav"
        looped: true
        health: 1
    }

    Rotating {
        body: map.model_44
        targetname: "dials"
        position: Qt.vector3d(-9.29, -13.4, -4.26)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 150
        fanfriction: 20
        volume: 10
        spawnflags: 8
    }

    Pendulum {
        body: map.model_45
        targetname: "dials"
        position: Qt.vector3d(-9.29, -13.1, -4.26)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 90
        speed: 22
        spawnflags: 128
    }

    Pendulum {
        body: map.model_46
        targetname: "dials"
        position: Qt.vector3d(-9.29, -13.09, -3.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        distance: 15
        speed: 50
        spawnflags: 128
    }

    Rotating {
        body: map.model_47
        targetname: "dials"
        position: Qt.vector3d(-9.29, -13.4, -3.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 20
        fanfriction: 20
        volume: 10
        spawnflags: 8
    }

    MultiSource {
        targetname: "mspower"
        target: "dials"
        position: Qt.vector3d(-8.6, -13.18, -5.06)
        globalstate: "c1a4fpower"
    }

    AmbientGeneric {
        position: Qt.vector3d(-11.88, -12.58, -10.8)
        message: "ambience/techamb1.wav"
        looped: true
        health: 3
    }

    AmbientGeneric {
        targetname: "dials"
        position: Qt.vector3d(-11.9, -12.78, -10.8)
        message: "ambience/dronemachine1.wav"
        looped: true
        health: 5
        spawnflags: 20
    }

    Wall {
        body: map.model_48
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_49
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
        body: map.model_50
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    AutoTrigger {
        target: "mspower"
        position: Qt.vector3d(-8.4, -12.8, 6.4)
        triggerstate: 1
        globalstate: "c1a4fpower"
        spawnflags: 1
    }

    AutoTrigger {
        target: "oxy"
        position: Qt.vector3d(13.94, -10.12, 27.25)
        triggerstate: 1
        globalstate: "c1a4doxy"
        spawnflags: 1
    }

    AutoTrigger {
        target: "fuel"
        position: Qt.vector3d(13.94, -10.33, 27.25)
        triggerstate: 1
        globalstate: "c1a4dfuel"
        spawnflags: 1
    }

    Render {
        targetname: "initialize2"
        target: "oxycycler"
        position: Qt.vector3d(11.81, -11.18, 26.53)
        rendermode: 5
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "oxy"
        target: "oxycycler"
        position: Qt.vector3d(12.43, -11.16, 26.53)
        rendermode: 5
        renderamt: 110
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "fuel"
        target: "fuelcycler"
        position: Qt.vector3d(12.43, -11.49, 26.53)
        rendermode: 5
        renderamt: 110
        renderfx: 0
        rendercolor: "#000000"
    }

    Render {
        targetname: "initialize2"
        target: "fuelcycler"
        position: Qt.vector3d(11.81, -11.51, 26.53)
        rendermode: 5
        renderamt: 0
        renderfx: 0
        rendercolor: "#000000"
    }

    AutoTrigger {
        target: "initialize2"
        position: Qt.vector3d(12.1, -11.17, 26.39)
        triggerstate: 1
        spawnflags: 1
    }

    AutoTrigger {
        target: "oxy"
        position: Qt.vector3d(12.1, -11.15, 26.64)
        triggerstate: 1
        globalstate: "c1a4doxy"
        spawnflags: 1
    }

    AutoTrigger {
        target: "fuel"
        position: Qt.vector3d(12.1, -11.34, 26.64)
        triggerstate: 1
        globalstate: "c1a4dfuel"
        spawnflags: 1
    }

    TransitionTrigger {
        body: map.model_51
        targetname: "c1a4btoi5"
    }

    TransitionTrigger {
        body: map.model_52
        targetname: "c1a4btoi3"
    }

    TransitionTrigger {
        body: map.model_53
        targetname: "c1a4btoi1"
    }

    TransitionTrigger {
        body: map.model_54
        targetname: "c1a4btoi1"
    }

    Headcrab {
        position: Qt.vector3d(11.8, -10.16, -0.09)
        eulerRotation: Qt.vector3d(0, -68, 0)
    }

    Headcrab {
        position: Qt.vector3d(12.56, -10.16, 0.2)
        eulerRotation: Qt.vector3d(0, -29, 0)
    }

    Houndeye {
        position: Qt.vector3d(12.24, -9.51, -8.12)
        eulerRotation: Qt.vector3d(0, -154, 0)
    }

    Zombie {
        position: Qt.vector3d(12.54, -11.71, 16.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Houndeye {
        position: Qt.vector3d(23.68, -9.51, 1.28)
        eulerRotation: Qt.vector3d(0, -152, 0)
    }

    PathCorner {
        targetname: "lift_2"
        target: "lift_1"
        position: Qt.vector3d(35.76, -10.13, 6.36)
        spawnflags: 1
    }

    ChangeLevelTrigger {
        body: map.model_55
        nextMap: "c1a4k"
        landmark: "c1a4k_to_c1a4b"
    }

    InfoLandmark {
        targetname: "c1a4k_to_c1a4b"
        position: Qt.vector3d(35.63, -11.38, 6.36)
    }

    Train {
        body: map.model_56
        targetname: "lift"
        target: "lift_2"
        globalname: "c1a4h_lift"
        eulerRotation: Qt.vector3d(0, 0, 0)
        speed: 1
        movesnd: 1
        stopsnd: 6
        mins: Qt.vector3d(2.59, -28.96, 4.98)
        maxs: Qt.vector3d(5.49, -28.24, 7.42)
    }

    Wall {
        body: map.model_57
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    Wall {
        body: map.model_58
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 4
        renderamt: 255
    }

    MultiSource {
        targetname: "enable_catwalk_break"
        target: "enable_catwalk_break_relay"
        position: Qt.vector3d(19.76, -9.61, 4.06)
    }

    RelayTrigger {
        targetname: "enable_catwalk_break_relay"
        position: Qt.vector3d(19.76, -9.6, 3.78)
        killtarget: "ladder"
    }

    InfoLandmark {
        targetname: "c1a4atod"
        position: Qt.vector3d(8.74, -10.22, 26.49)
    }

    Illusionary {
        body: map.model_59
        eulerRotation: Qt.vector3d(0, 0, 0)
        rendermode: 2
        renderamt: 0
    }

    Houndeye {
        position: Qt.vector3d(12.96, -9.51, -8.8)
        eulerRotation: Qt.vector3d(0, -143, 0)
    }

    Bullsquid {
        position: Qt.vector3d(-2.28, -13.53, 5.6)
        eulerRotation: Qt.vector3d(0, -50, 0)
    }

    RelayTrigger {
        targetname: "barrel_explosion_1d"
        target: "barrel_explosion_2d"
        position: Qt.vector3d(2.02, -13.92, 4.41)
        delay: 0.3
    }

    RelayTrigger {
        targetname: "barrel_explosion_2d"
        target: "barrel_explosion_1d"
        position: Qt.vector3d(2.23, -13.92, 4.41)
        delay: 0.5
    }

    RelayTrigger {
        targetname: "kill_barrel_explosion_1d"
        position: Qt.vector3d(2.01, -13.92, 3.84)
        killtarget: "barrel_explosion_1d"
        delay: 0.3
    }

    RelayTrigger {
        targetname: "kill_barrel_explosion_2d"
        position: Qt.vector3d(2.19, -13.92, 3.84)
        killtarget: "barrel_explosion_2d"
        delay: 0.3
    }

    RelayTrigger {
        targetname: "barrel_explosion_1d"
        target: "kill_barrel_explosion_1d"
        position: Qt.vector3d(2.01, -13.92, 4.09)
        delay: 2
    }

    RelayTrigger {
        targetname: "barrel_explosion_2d"
        target: "kill_barrel_explosion_2d"
        position: Qt.vector3d(2.19, -13.92, 4.09)
        delay: 1
    }

    Shake {
        targetname: "barrel_explosion_1d"
        position: Qt.vector3d(1.77, -13.9, 5.3)
        amplitude: 8
        frequency: 40
        duration: 0.4
        radius: 5
    }

    Explosion {
        targetname: "barrel_explosion_1d"
        position: Qt.vector3d(1.76, -13.77, 4.86)
        magnitude: 100
    }

    Breakable {
        body: map.model_60
        target: "barrel_explosion_1d"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(1.61, -14.12, 4.89)
        maxs: Qt.vector3d(1.91, -13.68, 5.19)
    }

    Shake {
        targetname: "barrel_explosion_2d"
        position: Qt.vector3d(2.74, -13.9, 4.9)
        amplitude: 8
        frequency: 40
        duration: 0.4
        radius: 5
    }

    Explosion {
        targetname: "barrel_explosion_2d"
        position: Qt.vector3d(2.73, -13.77, 4.46)
        magnitude: 100
    }

    Breakable {
        body: map.model_61
        target: "barrel_explosion_2d"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(2.58, -14.12, 4.49)
        maxs: Qt.vector3d(2.88, -13.68, 4.79)
    }

    Breakable {
        body: map.model_62
        targetname: "barrel_explosion_1d"
        target: "fuel_catwalk_shardsd"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        spawnflags: 1
        mins: Qt.vector3d(0.43, -14.22, 4.24)
        maxs: Qt.vector3d(3.32, -14.02, 5.52)
    }

    WallToggle {
        body: map.model_63
        targetname: "fuel_catwalk_shardsd"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(0.43, -14.22, 4.24)
        maxs: Qt.vector3d(3.32, -14.12, 5.52)
    }

    Wall {
        body: map.model_64
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_65
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Houndeye {
        position: Qt.vector3d(12.07, -9.51, -9.01)
        eulerRotation: Qt.vector3d(0, -143, 0)
    }

    ScientistDead {
        position: Qt.vector3d(28, -10.06, 4.19)
        eulerRotation: Qt.vector3d(0, 135, 0)
        pose: 2
    }

    InfoDecal {
        position: Qt.vector3d(27.92, -10.06, 4.27)
        source: "decals/_bigblood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(27.27, -9.92, 4.38)
        source: "decals/_blood1.png"
    }

    InfoDecal {
        position: Qt.vector3d(27.96, -9.92, 4.89)
        source: "decals/_blood1.png"
    }

    ScriptedSequence {
        targetname: "alien_squid_walk1"
        target: "alien_squid_walk2"
        position: Qt.vector3d(27.68, -10.06, 4.51)
        entity: "eating_squid"
        idle: "eat"
        moveTo: 4
        radius: 5.12
        angle: 315
    }

    Bullsquid {
        targetname: "eating_squid"
        position: Qt.vector3d(26.58, -9.9, 5.39)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_66
        target: "squid_barrel_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(27.14, -10.06, 4.04)
        maxs: Qt.vector3d(27.44, -9.62, 4.34)
    }

    Explosion {
        targetname: "squid_barrel_1"
        position: Qt.vector3d(27.29, -9.61, 4.19)
        magnitude: 100
    }

    Breakable {
        body: map.model_67
        target: "squid_barrel_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(26.76, -10.06, 4.04)
        maxs: Qt.vector3d(27.06, -9.62, 4.34)
    }

    Explosion {
        targetname: "squid_barrel_2"
        position: Qt.vector3d(26.91, -9.62, 4.19)
        magnitude: 100
    }

    Shake {
        targetname: "squid_barrel_1"
        position: Qt.vector3d(27.29, -9.25, 4.18)
        amplitude: 6
        frequency: 40
        duration: 1
        radius: 5
    }

    Shake {
        targetname: "squid_barrel_2"
        position: Qt.vector3d(26.91, -9.25, 4.19)
        amplitude: 6
        frequency: 40
        duration: 1
        radius: 5
    }

    OnceTrigger {
        body: map.model_68
        targetname: "squid_alert_1"
        target: "alien_squid_walk1"
        delay: 1
    }

    ScriptedSequence {
        targetname: "alien_squid_walk2"
        position: Qt.vector3d(27.68, -10.06, 4.91)
        entity: "eating_squid"
        moveTo: 5
        radius: 5.12
        angle: 180
    }

    RelayTrigger {
        targetname: "barrel_explosion_1e"
        target: "barrel_explosion_2e"
        position: Qt.vector3d(13.43, -9.96, -2.48)
        delay: 0.3
    }

    RelayTrigger {
        targetname: "barrel_explosion_2e"
        target: "barrel_explosion_1e"
        position: Qt.vector3d(13.43, -9.96, -2.69)
        delay: 0.5
    }

    RelayTrigger {
        targetname: "kill_barrel_explosion_1e"
        position: Qt.vector3d(12.86, -9.96, -2.47)
        killtarget: "barrel_explosion_1e"
        delay: 0.3
    }

    RelayTrigger {
        targetname: "kill_barrel_explosion_2e"
        position: Qt.vector3d(12.86, -9.96, -2.65)
        killtarget: "barrel_explosion_2e"
        delay: 0.3
    }

    RelayTrigger {
        targetname: "barrel_explosion_1e"
        target: "kill_barrel_explosion_1e"
        position: Qt.vector3d(13.11, -9.96, -2.47)
        delay: 1
    }

    RelayTrigger {
        targetname: "barrel_explosion_2e"
        target: "kill_barrel_explosion_2e"
        position: Qt.vector3d(13.11, -9.96, -2.65)
        delay: 2.5
    }

    Shake {
        targetname: "barrel_explosion_1e"
        position: Qt.vector3d(14.32, -9.94, -2.23)
        amplitude: 8
        frequency: 40
        duration: 0.4
        radius: 5
    }

    Explosion {
        targetname: "barrel_explosion_1e"
        position: Qt.vector3d(13.88, -9.81, -2.22)
        magnitude: 100
    }

    Breakable {
        body: map.model_69
        target: "barrel_explosion_1e"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(13.91, -10.16, -2.37)
        maxs: Qt.vector3d(14.21, -9.72, -2.07)
    }

    Shake {
        targetname: "barrel_explosion_2e"
        position: Qt.vector3d(13.92, -9.94, -3.2)
        amplitude: 8
        frequency: 40
        duration: 0.4
        radius: 5
    }

    Explosion {
        targetname: "barrel_explosion_2e"
        position: Qt.vector3d(13.48, -9.81, -3.19)
        magnitude: 100
    }

    Breakable {
        body: map.model_70
        target: "barrel_explosion_2e"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 7
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(13.51, -10.16, -3.34)
        maxs: Qt.vector3d(13.81, -9.72, -3.04)
    }

    Breakable {
        body: map.model_71
        targetname: "barrel_explosion_1e"
        target: "fuel_catwalk_shardse"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(13.26, -10.26, -3.69)
        maxs: Qt.vector3d(14.54, -10.06, -1.53)
    }

    WallToggle {
        body: map.model_72
        targetname: "fuel_catwalk_shardse"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(13.26, -10.26, -3.69)
        maxs: Qt.vector3d(14.54, -10.16, -1.53)
    }

    Houndeye {
        position: Qt.vector3d(13.91, -9.59, -2.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Breakable {
        body: map.model_73
        target: "squid_barrel_1x"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(14.9, -10.06, -8.88)
        maxs: Qt.vector3d(15.2, -9.62, -8.58)
    }

    Explosion {
        targetname: "squid_barrel_1x"
        position: Qt.vector3d(15.05, -9.61, -8.73)
        magnitude: 100
    }

    Breakable {
        body: map.model_74
        target: "squid_barrel_2x"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(14.52, -10.06, -8.88)
        maxs: Qt.vector3d(14.82, -9.62, -8.58)
    }

    Explosion {
        targetname: "squid_barrel_2x"
        position: Qt.vector3d(14.67, -9.62, -8.73)
        magnitude: 100
    }

    Shake {
        targetname: "squid_barrel_1x"
        position: Qt.vector3d(15.05, -9.25, -8.74)
        amplitude: 6
        frequency: 40
        duration: 1
        radius: 5
    }

    Shake {
        targetname: "squid_barrel_2x"
        position: Qt.vector3d(14.67, -9.25, -8.73)
        amplitude: 6
        frequency: 40
        duration: 1
        radius: 5
    }

    Healthkit {
        position: Qt.vector3d(14.14, -9.85, -8.99)
    }

    Healthkit {
        position: Qt.vector3d(14.45, -9.85, -9.2)
    }

    ScientistDead {
        position: Qt.vector3d(14.8, -10.06, -9.31)
        eulerRotation: Qt.vector3d(0, 135, 0)
        pose: 1
    }

    Houndeye {
        position: Qt.vector3d(15.05, -9.51, -9.26)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    AmbientGeneric {
        position: Qt.vector3d(20.48, -6.24, 6.24)
        message: "ambience/wind1.wav"
        looped: true
        health: 8
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(7.68, -6.24, 14.88)
        message: "ambience/wind1.wav"
        looped: true
        health: 8
        spawnflags: 8
    }

    AmbientGeneric {
        position: Qt.vector3d(6.56, -6.24, -1.44)
        message: "ambience/wind1.wav"
        looped: true
        health: 8
        spawnflags: 8
    }

    RelayTrigger {
        targetname: "barrel_explosion_1"
        target: "barrel_explosion_2"
        position: Qt.vector3d(12.09, -11.84, 16.97)
        delay: 0.3
    }

    RelayTrigger {
        targetname: "barrel_explosion_2"
        target: "barrel_explosion_1"
        position: Qt.vector3d(12.09, -11.84, 16.76)
        delay: 0.5
    }

    RelayTrigger {
        targetname: "kill_barrel_explosion_1"
        position: Qt.vector3d(11.52, -11.84, 16.98)
        killtarget: "barrel_explosion_1"
        delay: 0.3
    }

    RelayTrigger {
        targetname: "kill_barrel_explosion_2"
        position: Qt.vector3d(11.52, -11.84, 16.8)
        killtarget: "barrel_explosion_2"
        delay: 0.3
    }

    RelayTrigger {
        targetname: "barrel_explosion_1"
        target: "kill_barrel_explosion_1"
        position: Qt.vector3d(11.77, -11.84, 16.98)
        delay: 1
    }

    RelayTrigger {
        targetname: "barrel_explosion_2"
        target: "kill_barrel_explosion_2"
        position: Qt.vector3d(11.77, -11.84, 16.8)
        delay: 2.5
    }

    Shake {
        targetname: "barrel_explosion_1"
        position: Qt.vector3d(12.98, -11.82, 17.23)
        amplitude: 8
        frequency: 40
        duration: 0.4
        radius: 5
    }

    Explosion {
        targetname: "barrel_explosion_1"
        position: Qt.vector3d(12.54, -11.69, 17.23)
        magnitude: 100
    }

    Breakable {
        body: map.model_75
        target: "barrel_explosion_1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(12.57, -12.04, 17.08)
        maxs: Qt.vector3d(12.87, -11.6, 17.38)
    }

    Shake {
        targetname: "barrel_explosion_2"
        position: Qt.vector3d(12.58, -11.82, 16.26)
        amplitude: 8
        frequency: 40
        duration: 0.4
        radius: 5
    }

    Explosion {
        targetname: "barrel_explosion_2"
        position: Qt.vector3d(12.14, -11.69, 16.26)
        magnitude: 100
    }

    Breakable {
        body: map.model_76
        target: "barrel_explosion_2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 10
        material: 2
        spawnflags: 128
        mins: Qt.vector3d(12.17, -12.04, 16.11)
        maxs: Qt.vector3d(12.47, -11.6, 16.41)
    }

    Breakable {
        body: map.model_77
        targetname: "barrel_explosion_1"
        target: "fuel_catwalk_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 1
        material: 2
        spawnflags: 1
        mins: Qt.vector3d(11.92, -12.14, 14.8)
        maxs: Qt.vector3d(13.2, -11.94, 18.56)
    }

    WallToggle {
        body: map.model_78
        targetname: "fuel_catwalk_shards"
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
        mins: Qt.vector3d(11.92, -12.14, 14.8)
        maxs: Qt.vector3d(13.2, -12.04, 18.56)
    }

    Trigger {
        body: map.model_79
    }

    Breakable {
        body: map.model_80
        target: "exploding_crate1"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 15
        material: 1
        mins: Qt.vector3d(-3.52, -14.02, 4.13)
        maxs: Qt.vector3d(-2.88, -13.38, 4.77)
    }

    Explosion {
        targetname: "exploding_crate1"
        position: Qt.vector3d(-3.2, -13.36, 4.45)
        magnitude: 150
    }

    Shooter {
        targetname: "exploding_crate1"
        position: Qt.vector3d(-3.2, -13.7, 4.45)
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
        body: map.model_81
        target: "exploding_crate2"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(9.35, -11.94, 21.19)
        maxs: Qt.vector3d(9.99, -11.3, 21.83)
    }

    Explosion {
        targetname: "exploding_crate2"
        position: Qt.vector3d(9.68, -11.29, 21.51)
        magnitude: 150
    }

    Shooter {
        targetname: "exploding_crate2"
        position: Qt.vector3d(9.67, -11.62, 21.51)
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
        body: map.model_82
        target: "exploding_crate3"
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        mins: Qt.vector3d(9.35, -11.94, 20.21)
        maxs: Qt.vector3d(9.99, -11.3, 20.85)
    }

    Explosion {
        targetname: "exploding_crate3"
        position: Qt.vector3d(9.68, -11.29, 20.53)
        magnitude: 150
    }

    Shooter {
        targetname: "exploding_crate3"
        position: Qt.vector3d(9.67, -11.62, 20.53)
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
        body: map.model_83
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(10.41, -11.94, 21.19)
        maxs: Qt.vector3d(11.05, -11.3, 21.83)
    }

    Breakable {
        body: map.model_84
        eulerRotation: Qt.vector3d(0, 0, 0)
        health: 30
        material: 1
        spawnobject: 2
        mins: Qt.vector3d(11.25, -11.94, 21.19)
        maxs: Qt.vector3d(11.89, -11.3, 21.83)
    }

    MultiManager {
        targetname: "drip_mm"
        position: Qt.vector3d(-8.53, -12.05, -3.58)
        targets: [{ name: "drip3", delay: 2 }, { name: "loop_drip_mm", delay: 2 }, { name: "drip2", delay: 1.5 }, { name: "drip1", delay: 0 }]
    }

    MultiManager {
        targetname: "loop_drip_mm"
        position: Qt.vector3d(-8.53, -12.05, -3.82)
        targets: [{ name: "drip_mm", delay: 2 }]
    }

    AutoTrigger {
        target: "drip_mm"
        position: Qt.vector3d(-7.91, -12.1, -3.46)
        triggerstate: 1
        spawnflags: 1
    }

    Wall {
        body: map.model_85
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Water {
        body: map.model_86
        eulerRotation: Qt.vector3d(0, 0, 0)
        movedir: Qt.vector3d(0, 0, -1)
        speed: 1
        lip: 0
        wait: 4
        skin: -3
        fogColor: "#215a73"
        fogDensity: 0.06
        mins: Qt.vector3d(-9.36, -14.02, -7.24)
        maxs: Qt.vector3d(-7.16, -14.01, -3.41)
    }

    Shooter {
        targetname: "drip1"
        position: Qt.vector3d(-8.25, -11.99, -3.76)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 1
        variance: 0.15
        life: 1
        shot: Drip {
            source: "sprites/glow01.png"
            spriteScale: 0.25
            rendermode: 5
            renderamt: 200
            rendercolor: "#0066cc"
        }
    }

    Shooter {
        targetname: "drip2"
        position: Qt.vector3d(-8.24, -11.99, -4.44)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 1
        variance: 0.15
        life: 1
        shot: Drip {
            source: "sprites/glow01.png"
            spriteScale: 0.25
            rendermode: 5
            renderamt: 200
            rendercolor: "#0066cc"
        }
    }

    Shooter {
        targetname: "drip3"
        position: Qt.vector3d(-7.91, -11.99, -6.37)
        movedir: Qt.vector3d(0, 0, -1)
        spawnflags: 1
        count: 1
        variance: 0.15
        life: 1
        shot: Drip {
            source: "sprites/glow01.png"
            spriteScale: 0.25
            rendermode: 5
            renderamt: 200
            rendercolor: "#0066cc"
        }
    }

    HurtTrigger {
        body: map.model_87
        targetname: "electrified_water"
        dmg: 75
        damagetype: 256
        spawnflags: 2
    }

    Beam {
        targetname: "water_zap"
        position: Qt.vector3d(-9.34, -13.7, -4.31)
        source: "sprites/laserbeam.png"
        lightningStart: "water_zap"
        lightningEnd: "water_zap_end"
        life: 0.5
        strikeTime: 0.5
        boltWidth: 5
        noiseAmplitude: 60
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#0000ff"
        spawnflags: 32
    }

    MultiManager {
        targetname: "gen"
        position: Qt.vector3d(-8.53, -13.81, -6.92)
        targets: [{ name: "water_zap", delay: 0 }, { name: "electrified_water", delay: 0 }]
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.4, -14.01, -4.06)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.41, -14.01, -4.42)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.64, -14.01, -4.24)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.96, -14.01, -4.9)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.73, -14.01, -5.08)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.72, -14.01, -4.72)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-9.11, -14.01, -4.04)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.88, -14.01, -4.22)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.87, -14.01, -3.86)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.33, -14.01, -4.93)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.1, -14.01, -5.11)
    }

    InfoTarget {
        targetname: "water_zap_end"
        position: Qt.vector3d(-8.09, -14.01, -4.75)
    }

    Beam {
        targetname: "water_zap"
        position: Qt.vector3d(-9.34, -13.7, -4.31)
        source: "sprites/laserbeam.png"
        lightningStart: "water_zap"
        lightningEnd: "water_zap_end"
        life: 0.5
        strikeTime: 0.2
        boltWidth: 6
        noiseAmplitude: 60
        textureScroll: 35
        framestart: 0
        framerate: 0
        renderamt: 255
        radius: 2.56
        rendercolor: "#9b9bff"
        spawnflags: 32
    }

    EnvSound {
        position: Qt.vector3d(25.12, -9.28, 6.4)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(13.92, -9.52, -6.4)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(10.24, -9.52, -0.16)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(10.24, -9.52, 1.28)
        radius: 1.28
    }

    EnvSound {
        position: Qt.vector3d(-0.32, -13.44, 4.8)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(-2.56, -13.44, 6.88)
        radius: 1.28
    }

    EnvSound {
        position: Qt.vector3d(4.8, -13.44, 4.8)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(5.92, -13.44, 4.96)
        radius: 1.28
    }

    EnvSound {
        position: Qt.vector3d(11.04, -11.52, 11.2)
        radius: 1.28
    }

    EnvSound {
        position: Qt.vector3d(10.88, -11.52, 12.8)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(12.64, -11.52, 18.56)
        radius: 1.28
        roomtype: 19
    }

    EnvSound {
        position: Qt.vector3d(13.92, -11.52, 21.92)
        radius: 1.28
    }

    EnvSound {
        position: Qt.vector3d(27.04, -9.28, 6.24)
        radius: 1.28
    }

    EnvSound {
        position: Qt.vector3d(13.76, -9.52, -8.32)
        radius: 1.28
    }

    Wall {
        body: map.model_88
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_89
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_90
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wall {
        body: map.model_91
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Trigger {
        body: map.model_92
    }

    AutoTrigger {
        target: "oxy_fuel_save_ms"
        position: Qt.vector3d(12.8, -11.15, 26.72)
        triggerstate: 1
        globalstate: "c1a4doxy"
        spawnflags: 1
    }

    MultiSource {
        targetname: "oxy_fuel_save_ms"
        position: Qt.vector3d(12.8, -11.2, 26.4)
    }

    Trigger {
        body: map.model_93
    }
}
