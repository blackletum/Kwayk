// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Mods.LQ.Assets

Map {
    id: root

    displayName: "Mountainous Mining Menace"
    worldtype: 0

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/lq_e0m3/maps/lightmap.png")
    }

    Lq_e0m3_map {
        id: map
    }

    Lq_e0m3_map_hull0 {
    }

    Lq_e0m3_map_clip {}

    Player {
        id: player
        position: Qt.vector3d(29.75, -5.2, 2.22)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(-17.44, 0.8, -25.6)
        body: map.model_1
        mins: Qt.vector3d(-0.16, -0.8, -0.64)
        maxs: Qt.vector3d(0.16, 0.8, 0.64)
        spawnflags: 2048
        map: "lq_e0m4"
    }

    Shells {
        position: Qt.vector3d(-2.08, -5.76, 12.64)
    }

    Health {
        position: Qt.vector3d(-0.72, -5.76, 12.64)
    }

    Shells {
        position: Qt.vector3d(-3.04, -5.76, 1.92)
    }

    SuperShotgunItem {
        position: Qt.vector3d(18.48, -5.36, 1.12)
        target: "wave1"
    }

    Spikes {
        position: Qt.vector3d(5.44, -5.12, -7.04)
    }

    Spikes {
        position: Qt.vector3d(5.44, -5.12, -7.36)
    }

    Shells {
        position: Qt.vector3d(14.08, -5.12, -23.68)
    }

    Shells {
        position: Qt.vector3d(13.44, -5.12, -23.68)
    }

    Armor {
        position: Qt.vector3d(10.24, -2.47, -17.92)
        skin: 0
    }

    Shells {
        position: Qt.vector3d(-2.8, -5.76, -0.32)
    }

    Shells {
        position: Qt.vector3d(-2.44, -5.76, 12.64)
    }

    Shells {
        position: Qt.vector3d(28.48, -5.12, 9.24)
    }

    Health {
        position: Qt.vector3d(8.44, -5.08, -21.6)
    }

    Rockets {
        position: Qt.vector3d(-1.52, -1.92, -33.76)
    }

    Rockets {
        position: Qt.vector3d(-1.52, -1.92, -33.4)
    }

    GrenadeLauncherItem {
        position: Qt.vector3d(0.96, -2.08, -34.16)
    }

    Shells {
        position: Qt.vector3d(5.28, -5.12, -8)
    }

    Spikes {
        position: Qt.vector3d(17.12, -5.12, -13.92)
    }

    Spikes {
        position: Qt.vector3d(17.12, -5.12, -13.44)
    }

    Health {
        position: Qt.vector3d(-2.88, -5.76, -4.8)
    }

    Shells {
        position: Qt.vector3d(-5.96, -4.8, -7.16)
    }

    Shells {
        position: Qt.vector3d(28.16, -5.12, 8.92)
    }

    Shells {
        position: Qt.vector3d(6.4, -3.2, -37.28)
    }

    Health {
        position: Qt.vector3d(-0.96, 0, -25.44)
    }

    Shells {
        position: Qt.vector3d(9.92, -5.12, 7.52)
    }

    SecretTrigger {
        position: Qt.vector3d(10.24, -2.24, -17.92)
        body: map.model_2
        mins: Qt.vector3d(-0.32, -0.32, -0.32)
        maxs: Qt.vector3d(0.32, 0.32, 0.32)
    }

    InfoIntermission {
        position: Qt.vector3d(13.54, -2.64, -12.26)
        eulerRotation: Qt.vector3d(0, 15, 0)
    }

    Health {
        position: Qt.vector3d(20.32, -4.16, -2.88)
    }

    OnceTrigger {
        position: Qt.vector3d(-4.24, -4.6, 9.8)
        body: map.model_4
        mins: Qt.vector3d(-1.2, -1.16, -0.2)
        maxs: Qt.vector3d(1.2, 1.16, 0.2)
        target: "surprise1"
    }

    Health {
        position: Qt.vector3d(9.44, -5.12, 7.6)
    }

    TrapSpikeShooter {
        position: Qt.vector3d(-0.96, -0.6, -30.36)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "spike1"
    }

    MultipleTrigger {
        position: Qt.vector3d(-1.82, -0.6, -30.36)
        body: map.model_5
        mins: Qt.vector3d(-0.94, -0.04, -0.12)
        maxs: Qt.vector3d(0.94, 0.04, 0.12)
        target: "spike1"
        wait: 0.5
    }

    MultipleTrigger {
        position: Qt.vector3d(-1.64, 0, -28.52)
        body: map.model_6
        mins: Qt.vector3d(-0.8, -0.04, -0.12)
        maxs: Qt.vector3d(0.8, 0.04, 0.12)
        target: "spike2"
        wait: 0.5
    }

    TrapSpikeShooter {
        position: Qt.vector3d(-0.92, 0, -28.52)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "spike2"
    }

    Health {
        position: Qt.vector3d(-0.72, -5.76, 14)
    }

    TeleportTrigger {
        position: Qt.vector3d(-18, 11.6, 26.32)
        body: map.model_7
        mins: Qt.vector3d(-0.56, -0.08, -0.56)
        maxs: Qt.vector3d(0.56, 0.08, 0.56)
        target: "surprise2_dest"
        targetname: "surprise2"
        spawnflags: 2
    }

    TeleportDestination {
        position: Qt.vector3d(18.08, -3.84, -2.56)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "surprise2_dest"
    }

    OnceTrigger {
        position: Qt.vector3d(6.8, -3.52, -1.92)
        body: map.model_8
        mins: Qt.vector3d(-0.08, -0.64, -0.64)
        maxs: Qt.vector3d(0.08, 0.64, 0.64)
        target: "surprise2"
    }

    Shells {
        position: Qt.vector3d(-16.64, 0.8, -31.84)
    }

    Rockets {
        position: Qt.vector3d(-6.24, 0.64, -19.52)
    }

    Health {
        position: Qt.vector3d(7.28, -3.2, -27.36)
    }

    TeleportDestination {
        position: Qt.vector3d(-6.88, 0.96, -31.84)
        eulerRotation: Qt.vector3d(0, 150, 0)
        targetname: "dm_dest1"
    }

    TeleportTrigger {
        position: Qt.vector3d(29.68, -4.88, 2.04)
        body: map.model_9
        mins: Qt.vector3d(-0.24, -0.4, -0.04)
        maxs: Qt.vector3d(0.24, 0.4, 0.04)
        target: "dm_dest1"
        spawnflags: 1792
    }

    TeleportTrigger {
        position: Qt.vector3d(29.68, -4.88, 1.8)
        body: map.model_10
        mins: Qt.vector3d(-0.24, -0.4, -0.04)
        maxs: Qt.vector3d(0.24, 0.4, 0.04)
        target: "dm_dest1"
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(29.76, -4.88, 1.92)
        body: map.model_11
        mins: Qt.vector3d(-0.32, -0.4, -0.04)
        maxs: Qt.vector3d(0.32, 0.4, 0.04)
        spawnflags: 1792
    }

    Wall {
        position: Qt.vector3d(19.6, -5.2, 1.12)
        body: map.model_12
        mins: Qt.vector3d(-0.4, -0.24, -0.64)
        maxs: Qt.vector3d(0.4, 0.24, 0.64)
        spawnflags: 1792
    }

    Armor {
        position: Qt.vector3d(34.36, -5.92, 5.84)
        skin: 0
    }

    SecretTrigger {
        position: Qt.vector3d(33.98, -5.52, 5.84)
        body: map.model_13
        mins: Qt.vector3d(-0.02, -0.64, -0.24)
        maxs: Qt.vector3d(0.02, 0.64, 0.24)
    }

    Key1 {
        position: Qt.vector3d(-27.6, -3.52, 3.52)
        spawnflags: 2048
    }

    InfoNotnull {
        position: Qt.vector3d(-1.62, -3.98, -6.44)
        targetname: "rubble_explosion"
        useFunction: "barrel_explode"
    }

    InfoNotnull {
        position: Qt.vector3d(-1.62, -3.66, -5.96)
        targetname: "rubble_explosion2"
        useFunction: "barrel_explode"
    }

    InfoNotnull {
        position: Qt.vector3d(-1.62, -3.66, -6.92)
        targetname: "rubble_explosion3"
        useFunction: "barrel_explode"
    }

    Wall {
        position: Qt.vector3d(-1.14, -3.72, -6.4)
        body: map.model_14
        mins: Qt.vector3d(-0.66, -0.92, -0.96)
        maxs: Qt.vector3d(0.66, 0.92, 0.96)
        targetname: "rubble"
        spawnflags: 2048
    }

    RelayTrigger {
        position: Qt.vector3d(-8.44, -4.22, -7.02)
        target: "rubble_explosion"
        targetname: "rubble_relay"
    }

    RelayTrigger {
        position: Qt.vector3d(-8.44, -3.96, -7.02)
        targetname: "rubble_relay"
        killtarget: "rubble"
        delay: 1
    }

    Shells {
        position: Qt.vector3d(-18.4, -6.32, 5.96)
    }

    Health {
        position: Qt.vector3d(-26.4, -3.92, 5.92)
    }

    AmbientDrip {
        position: Qt.vector3d(-23.6, -2.4, 2.64)
    }

    AmbientDrip {
        position: Qt.vector3d(-5.36, -3.84, 3.12)
    }

    Spikes {
        position: Qt.vector3d(-6.4, -4.8, -7.2)
    }

    Spikes {
        position: Qt.vector3d(-17.6, -6.36, 5.96)
    }

    NailgunItem {
        position: Qt.vector3d(-14.4, -6.4, 0.92)
    }

    Spikes {
        position: Qt.vector3d(-26.96, -4, 5.4)
    }

    Flame {
        position: Qt.vector3d(14.24, -4.6, -20.88)
    }

    Health {
        position: Qt.vector3d(14.64, -4.66, -22.24)
        spawnflags: 1
    }

    RelayTrigger {
        position: Qt.vector3d(-2, -3.6, -6.8)
        target: "rubble_explosion3"
        targetname: "rubble_explosion"
        delay: 1
    }

    RelayTrigger {
        position: Qt.vector3d(-2, -3.76, -6)
        target: "rubble_explosion2"
        targetname: "rubble_explosion"
        delay: 0.5
    }

    // doors
    Door {
        position: Qt.vector3d(-1.12, -5.12, 12.92)
        objectName: "door_3"
        body: map.model_3
        mins: Qt.vector3d(-0.48, -0.64, -0.12)
        maxs: Qt.vector3d(0.48, 0.64, 0.12)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "surprise1"
        wait: -1
        speed: 3
        sounds: 1
        lip: 0.04
        ownerName: "door_3"
        enemyName: "door_3"
    }

    Door {
        position: Qt.vector3d(-8.64, -4.38, -6.45)
        objectName: "door_15"
        body: map.model_15
        mins: Qt.vector3d(-0.08, -0.1, -0.07)
        maxs: Qt.vector3d(0.08, 0.1, 0.07)
        movedir: Qt.vector3d(0, -1, 0)
        target: "rubble_relay"
        spawnflags: 16
        wait: -1
        sounds: 4
        lip: 0.08
        ownerName: "door_15"
        enemyName: "door_15"
    }


    Flame {
        position: Qt.vector3d(-9.1, -4.68, 6.54)
    }

    Flame {
        position: Qt.vector3d(-3.64, -5, 12.76)
    }

    Flame {
        position: Qt.vector3d(-3.06, -5, 7.4)
    }

    Flame {
        position: Qt.vector3d(-2.02, -4.68, 4.12)
    }

    Flame {
        position: Qt.vector3d(0.98, -5, 8.38)
    }

    Flame {
        position: Qt.vector3d(-6.22, -4.68, 9.16)
    }

    Flame {
        position: Qt.vector3d(-8.54, -4.84, 2.06)
    }

    Flame {
        position: Qt.vector3d(-0.52, -3.24, -1.64)
    }

    Flame {
        position: Qt.vector3d(0.68, -3.24, -5.64)
    }

    Flame {
        position: Qt.vector3d(4.36, -3.24, -2.8)
    }

    Flame {
        position: Qt.vector3d(-2.92, -4.68, 2.2)
    }

    Flame {
        position: Qt.vector3d(-2.61, -4.68, -0.95)
    }

    Flame {
        position: Qt.vector3d(-2.74, -4.68, -4.98)
    }

    Flame {
        position: Qt.vector3d(-9.96, -5.32, 1.72)
    }

    Flame {
        position: Qt.vector3d(1.18, -4.68, 1.95)
    }

    Flame {
        position: Qt.vector3d(-13.64, -5.8, -1.96)
    }

    Flame {
        position: Qt.vector3d(-15.16, -5.8, 0.96)
    }

    Flame {
        position: Qt.vector3d(-9.64, -4.4, -3.4)
    }

    Flame {
        position: Qt.vector3d(-7.08, -4.04, -7.4)
    }

    Flame {
        position: Qt.vector3d(-14.28, -5.64, 6.52)
    }

    Flame {
        position: Qt.vector3d(-19.24, -3.88, 1.92)
    }

    Flame {
        position: Qt.vector3d(-22.36, -5.32, 7.16)
    }

    Flame {
        position: Qt.vector3d(-25.8, -4.8, 6.4)
    }

    Flame {
        position: Qt.vector3d(-17.96, -5.72, 5.64)
    }

    Flame {
        position: Qt.vector3d(-23.4, -3.24, -1.72)
    }

    Flame {
        position: Qt.vector3d(-28.12, -3.24, 3.52)
    }

    Flame {
        position: Qt.vector3d(-27.48, -3.24, 0.12)
    }

    Flame {
        position: Qt.vector3d(-3.24, -3.96, -7.16)
    }

    Flame {
        position: Qt.vector3d(12.12, -4.28, -22.68)
    }

    // monsters

    Ogre {
        position: Qt.vector3d(10.56, -4.88, 7.2)
        eulerRotation: Qt.vector3d(0, -30, 0)
        spawnflags: 1
        targetname: "wave1"
    }

    Knight {
        position: Qt.vector3d(11.3, -4.88, -18.26)
        eulerRotation: Qt.vector3d(0, -120, 0)
    }

    Knight {
        position: Qt.vector3d(11.3, -4.88, -17.86)
        eulerRotation: Qt.vector3d(0, -120, 0)
    }

    Knight {
        position: Qt.vector3d(11.17, -4.88, -16.85)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    Ogre {
        position: Qt.vector3d(11.52, -4.88, -16)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Wizard {
        position: Qt.vector3d(10.76, -2.12, 7.32)
        eulerRotation: Qt.vector3d(0, -30, 0)
        spawnflags: 1
        targetname: "wave1"
    }

    Wizard {
        position: Qt.vector3d(10.28, -2.12, 7.32)
        eulerRotation: Qt.vector3d(0, -15, 0)
        spawnflags: 1
        targetname: "wave1"
    }

    Knight {
        position: Qt.vector3d(-5.28, -5.52, 3.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(-5.28, -5.52, 4.44)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(-4.52, -5.52, 4.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(-5.16, -5.52, 5.36)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Ogre {
        position: Qt.vector3d(-5.04, -5.52, -1.52)
        eulerRotation: Qt.vector3d(0, -135, 0)
        spawnflags: 0
    }

    Demon {
        position: Qt.vector3d(6.6, -2.96, -36.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(17.02, -4.88, -15.15)
        eulerRotation: Qt.vector3d(0, -15, 0)
    }

    Knight {
        position: Qt.vector3d(17.01, -4.88, -14.77)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    HellKnight {
        position: Qt.vector3d(0.08, -3.92, -5.84)
        eulerRotation: Qt.vector3d(0, 75, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(9.88, -2.12, 7.32)
        eulerRotation: Qt.vector3d(0, -30, 0)
        spawnflags: 1
        targetname: "wave1"
    }

    Dog {
        position: Qt.vector3d(13.08, -5.52, 0.52)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Dog {
        position: Qt.vector3d(13.52, -5.52, -0.32)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Dog {
        position: Qt.vector3d(5.92, -4.88, -7.32)
        eulerRotation: Qt.vector3d(0, -105, 0)
    }

    Dog {
        position: Qt.vector3d(6.44, -4.88, -8.16)
        eulerRotation: Qt.vector3d(0, -105, 0)
    }

    Knight {
        position: Qt.vector3d(13.04, -4.88, -23.2)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    Knight {
        position: Qt.vector3d(13.44, -4.88, -23.2)
        eulerRotation: Qt.vector3d(0, -45, 0)
    }

    Zombie {
        position: Qt.vector3d(-16.12, 0.88, -30.8)
        eulerRotation: Qt.vector3d(0, -120, 0)
    }

    Zombie {
        position: Qt.vector3d(-15.8, 0.88, -31.36)
        eulerRotation: Qt.vector3d(0, -120, 0)
    }

    Zombie {
        position: Qt.vector3d(-7.2, 0.88, -20.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-8.44, 0.88, -20.72)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Dog {
        position: Qt.vector3d(6.68, -4.88, -6.96)
        eulerRotation: Qt.vector3d(0, -105, 0)
    }

    Knight {
        position: Qt.vector3d(0.16, -3.92, -4.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(-0.32, -3.92, -4.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Wizard {
        position: Qt.vector3d(20.56, -2.52, 3.63)
        eulerRotation: Qt.vector3d(0, 60, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(20.67, -2.52, 3.98)
        eulerRotation: Qt.vector3d(0, 60, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-7.73, -4.72, 8.73)
        eulerRotation: Qt.vector3d(0, -75, 0)
        spawnflags: 256
    }

    Demon {
        position: Qt.vector3d(-12.96, 0.24, -24)
        eulerRotation: Qt.vector3d(0, -60, 0)
    }

    Demon {
        position: Qt.vector3d(-12.96, 0.24, -28.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 256
    }

    Ogre {
        position: Qt.vector3d(-16.32, 0.24, -25.44)
        eulerRotation: Qt.vector3d(0, -75, 0)
    }

    Ogre {
        position: Qt.vector3d(20.48, -3.92, -1.76)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-14.88, 0.24, -24.48)
        eulerRotation: Qt.vector3d(0, -60, 0)
        spawnflags: 256
    }

    Ogre {
        position: Qt.vector3d(10.24, -2.96, -24.96)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(5.6, -4.88, -8.64)
        eulerRotation: Qt.vector3d(0, -120, 0)
    }

    Zombie {
        position: Qt.vector3d(-2.08, 0.24, -26.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-2.72, 0.24, -26.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-2.56, 0.24, -25.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Knight {
        position: Qt.vector3d(-0.32, -5.52, 10.08)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Dog {
        position: Qt.vector3d(2.16, -5.52, 3.12)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    Knight {
        position: Qt.vector3d(0.16, -5.52, 10.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(25.04, -4.16, 1.04)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Dog {
        position: Qt.vector3d(1.28, -5.52, 2.8)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    Dog {
        position: Qt.vector3d(0.48, -5.52, 2.32)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    HellKnight {
        position: Qt.vector3d(-0.88, -5.52, 13.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "surprise1"
    }

    Knight {
        position: Qt.vector3d(-1.32, -5.52, 13.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "surprise1"
    }

    Knight {
        position: Qt.vector3d(-1.32, -5.52, 13.28)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "surprise1"
    }

    Crucified {
        position: Qt.vector3d(-12.39, -5.84, 1.43)
        eulerRotation: Qt.vector3d(0, -75, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-11.92, -5.84, 0.4)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 1
    }

    Zombie {
        position: Qt.vector3d(13.04, -3.44, -18.39)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Demon {
        position: Qt.vector3d(-17.92, 11.92, 26.4)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
        targetname: "surprise2"
    }

    Ogre {
        position: Qt.vector3d(-24.08, -3.64, -1.36)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 256
    }

    HellKnight {
        position: Qt.vector3d(-20.8, -4.4, 2)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-20, -4.4, 0.96)
        eulerRotation: Qt.vector3d(0, 105, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-19.84, -4.4, 3.28)
        eulerRotation: Qt.vector3d(0, 75, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-14.72, -6.16, -3.2)
        eulerRotation: Qt.vector3d(0, -165, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(-23.6, -0.64, 2.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 257
    }

    Wizard {
        position: Qt.vector3d(-23.6, -1.36, 2.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 257
    }

    Ogre {
        position: Qt.vector3d(13.36, -4.72, -21.76)
        eulerRotation: Qt.vector3d(0, 84, 0)
        spawnflags: 1
    }

}
