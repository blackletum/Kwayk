// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Mods.LQ.Assets

Map {
    id: root

    displayName: "Feint-free funtime"
    worldtype: 0

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/lq_e0m4/maps/lightmap.png")
    }

    Lq_e0m4_map {
        id: map
    }

    Lq_e0m4_map_hull0 {
    }

    Lq_e0m4_map_clip {}

    Player {
        id: player
        position: Qt.vector3d(7.36, 5.04, -16.56)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Key2 {
        position: Qt.vector3d(-8.48, 0.56, 0)
        spawnflags: 2048
    }

    Plat {
        position: Qt.vector3d(3.84, -1.64, 0)
        body: map.model_1
        mins: Qt.vector3d(-0.64, -1.64, -0.64)
        maxs: Qt.vector3d(0.64, 1.64, 0.64)
        targetname: "plat_1"
    }

    OnceTrigger {
        position: Qt.vector3d(2, -2.56, 0)
        body: map.model_2
        mins: Qt.vector3d(-1.2, -0.64, -1.12)
        maxs: Qt.vector3d(1.2, 0.64, 1.12)
        target: "plat_1"
    }

    Plat {
        position: Qt.vector3d(20.48, -2.12, 13.44)
        body: map.model_3
        mins: Qt.vector3d(-0.64, -1.48, -0.64)
        maxs: Qt.vector3d(0.64, 1.48, 0.64)
        targetname: "plat_2"
    }

    OnceTrigger {
        position: Qt.vector3d(20.48, -2.88, 10.4)
        body: map.model_4
        mins: Qt.vector3d(-0.64, -0.64, -0.16)
        maxs: Qt.vector3d(0.64, 0.64, 0.16)
        target: "plat_2"
    }

    Health {
        position: Qt.vector3d(22.08, -3.52, 16.16)
        spawnflags: 2
    }

    OnceTrigger {
        position: Qt.vector3d(15.98, 0.08, 9.12)
        body: map.model_6
        mins: Qt.vector3d(-1.3, -0.88, -0.16)
        maxs: Qt.vector3d(1.3, 0.88, 0.16)
        target: "door_lava"
    }

    OnceTrigger {
        position: Qt.vector3d(20.48, 0.4, 2.88)
        body: map.model_7
        mins: Qt.vector3d(-0.64, -1.04, -0.32)
        maxs: Qt.vector3d(0.64, 1.04, 0.32)
        target: "door_teleport"
    }

    Shells {
        position: Qt.vector3d(0.88, 0.32, -5.32)
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(20.48, 0.48, -11.12)
        body: map.model_8
        mins: Qt.vector3d(-0.96, -1.12, -0.4)
        maxs: Qt.vector3d(0.96, 1.12, 0.4)
        spawnflags: 2048
        map: "lq_e0m5"
    }

    TrapSpikeShooter {
        position: Qt.vector3d(10.96, 0.48, 0.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "spikeshooter_1"
    }

    TrapSpikeShooter {
        position: Qt.vector3d(6.96, 0.48, 0.64)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "spikeshooter_2"
    }

    MultipleTrigger {
        position: Qt.vector3d(6.4, 0.48, 0.64)
        body: map.model_12
        mins: Qt.vector3d(-0.64, -0.24, -0.32)
        maxs: Qt.vector3d(0.64, 0.24, 0.32)
        target: "spikeshooter_2"
        targetname: "trigger_spikeshooter_2"
        wait: 0.5
    }

    MultipleTrigger {
        position: Qt.vector3d(11.52, 0.48, 0.64)
        body: map.model_13
        mins: Qt.vector3d(-0.64, -0.24, -0.32)
        maxs: Qt.vector3d(0.64, 0.24, 0.32)
        target: "spikeshooter_1"
        targetname: "trigger_spikeshooter_1"
        wait: 0.5
    }

    GrenadeLauncherItem {
        position: Qt.vector3d(-4.16, -3.2, 7.2)
    }

    Rockets {
        position: Qt.vector3d(-2.88, -3.2, 7.36)
    }

    Rockets {
        position: Qt.vector3d(-3.2, -3.2, 7.36)
    }

    Health {
        position: Qt.vector3d(-5.12, -3.2, 7.36)
    }

    Shells {
        position: Qt.vector3d(4.62, -1.92, 4.56)
    }

    Shells {
        position: Qt.vector3d(2.74, -2.56, 12.08)
    }

    Shells {
        position: Qt.vector3d(7, 0, 10)
    }

    Spikes {
        position: Qt.vector3d(7, 0, 5.6)
    }

    Health {
        position: Qt.vector3d(-5.2, 0, 7.6)
    }

    Health {
        position: Qt.vector3d(-9.84, 0, 7.6)
    }

    TeleportDestination {
        position: Qt.vector3d(20.48, -0.32, -9.92)
        eulerRotation: Qt.vector3d(0, 180, 0)
        targetname: "teletarget_shambler"
    }

    TeleportTrigger {
        position: Qt.vector3d(35.2, 0.16, -5.76)
        body: map.model_14
        mins: Qt.vector3d(-0.64, -0.16, -0.64)
        maxs: Qt.vector3d(0.64, 0.16, 0.64)
        target: "teletarget_shambler"
        targetname: "tele_shambler"
        spawnflags: 2
    }

    Spikes {
        position: Qt.vector3d(22.56, -1.2, -2.16)
    }

    Spikes {
        position: Qt.vector3d(18.72, -1.2, -2.16)
    }

    Armor {
        position: Qt.vector3d(10.48, -3.52, 8.32)
        skin: 0
    }

    Health {
        position: Qt.vector3d(13.36, 0, 5.84)
    }

    Rockets {
        position: Qt.vector3d(10.08, 0.32, 0.48)
    }

    Rockets {
        position: Qt.vector3d(8.08, 0.32, 0.48)
    }

    Shells {
        position: Qt.vector3d(13.36, 0, 9.92)
    }

    Shells {
        position: Qt.vector3d(22.24, -3.52, 8.48)
    }

    Spikes {
        position: Qt.vector3d(11.2, -3.52, 11.88)
    }

    Shells {
        position: Qt.vector3d(8.04, 0.36, 1.92)
    }

    Shells {
        position: Qt.vector3d(10.16, 0.36, 1.92)
    }

    Shells {
        position: Qt.vector3d(-9.24, 0, 8.68)
    }

    Shells {
        position: Qt.vector3d(-9.24, 0, 8.68)
    }

    Shells {
        position: Qt.vector3d(-9.24, 0, 12.12)
    }

    OnceTrigger {
        position: Qt.vector3d(17.44, -0.32, -6.24)
        body: map.model_15
        mins: Qt.vector3d(-0.8, -0.96, -0.8)
        maxs: Qt.vector3d(0.8, 0.96, 0.8)
        target: "tele_shambler"
        delay: 0.5
    }

    InfoIntermission {
        position: Qt.vector3d(20.56, 1.36, 1.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Shells {
        position: Qt.vector3d(25.44, -1.2, -1.44)
    }

    Shells {
        position: Qt.vector3d(25.44, -1.2, -4.64)
    }

    TrapSpikeShooter {
        position: Qt.vector3d(23.52, 1.5, 7.52)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "spikeshooter_6"
    }

    TrapSpikeShooter {
        position: Qt.vector3d(24.8, 1.5, 8.8)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "spikeshooter_5"
    }

    TrapSpikeShooter {
        position: Qt.vector3d(24.16, 1.5, 10.4)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "spikeshooter_4"
    }

    TrapSpikeShooter {
        position: Qt.vector3d(23.52, 1.5, 11.68)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "spikeshooter_3"
    }

    MultipleTrigger {
        position: Qt.vector3d(23.52, 0.36, 7.52)
        body: map.model_16
        mins: Qt.vector3d(-0.32, -0.68, -0.32)
        maxs: Qt.vector3d(0.32, 0.68, 0.32)
        target: "spikeshooter_6"
        wait: 0.25
    }

    MultipleTrigger {
        position: Qt.vector3d(24.8, 0.36, 8.8)
        body: map.model_17
        mins: Qt.vector3d(-0.32, -0.68, -0.32)
        maxs: Qt.vector3d(0.32, 0.68, 0.32)
        target: "spikeshooter_5"
        wait: 0.25
    }

    MultipleTrigger {
        position: Qt.vector3d(24.16, 0.36, 10.4)
        body: map.model_18
        mins: Qt.vector3d(-0.32, -0.68, -0.32)
        maxs: Qt.vector3d(0.32, 0.68, 0.32)
        target: "spikeshooter_4"
        wait: 0.25
    }

    MultipleTrigger {
        position: Qt.vector3d(23.52, 0.36, 11.68)
        body: map.model_19
        mins: Qt.vector3d(-0.32, -0.68, -0.32)
        maxs: Qt.vector3d(0.32, 0.68, 0.32)
        target: "spikeshooter_3"
        wait: 0.25
    }

    SuperShotgunItem {
        position: Qt.vector3d(15.04, 1.28, -12.48)
    }

    Shells {
        position: Qt.vector3d(12.64, 1.28, -12.8)
    }

    Shells {
        position: Qt.vector3d(15.68, 1.28, -10.72)
    }

    OnceTrigger {
        position: Qt.vector3d(7.36, 4.32, -12.96)
        body: map.model_23
        mins: Qt.vector3d(-1.92, -0.16, -2.72)
        maxs: Qt.vector3d(1.92, 0.16, 2.72)
        target: "door_squisher1"
    }

    Shells {
        position: Qt.vector3d(10, 0, -7.28)
    }

    SecretTrigger {
        position: Qt.vector3d(0.32, -0.8, -2.84)
        body: map.model_24
        mins: Qt.vector3d(-0.32, -0.48, -0.04)
        maxs: Qt.vector3d(0.32, 0.48, 0.04)
    }

    OnceTrigger {
        position: Qt.vector3d(18.08, 0.16, 15.2)
        body: map.model_25
        mins: Qt.vector3d(-0.16, -0.8, -0.8)
        maxs: Qt.vector3d(0.16, 0.8, 0.8)
        target: "knight_joe"
    }

    SecretTrigger {
        position: Qt.vector3d(16, -2.72, 4.72)
        body: map.model_27
        mins: Qt.vector3d(-0.32, -0.48, -0.08)
        maxs: Qt.vector3d(0.32, 0.48, 0.08)
    }

    Button {
        position: Qt.vector3d(6.4, 1.9, 0.64)
        body: map.model_28
        mins: Qt.vector3d(-0.16, -0.02, -0.16)
        maxs: Qt.vector3d(0.16, 0.02, 0.16)
        movedir: Qt.vector3d(0, 1, 0)
        wait: -1
        sounds: 2
        lip: 0.02
        health: 1
    }

    Button {
        position: Qt.vector3d(11.52, 1.9, 0.64)
        body: map.model_29
        mins: Qt.vector3d(-0.16, -0.02, -0.16)
        maxs: Qt.vector3d(0.16, 0.02, 0.16)
        movedir: Qt.vector3d(0, 1, 0)
        wait: -1
        sounds: 2
        lip: 0.02
        health: 1
    }

    SecretTrigger {
        position: Qt.vector3d(16, -3.28, 8.48)
        body: map.model_30
        mins: Qt.vector3d(-0.48, -0.08, -0.16)
        maxs: Qt.vector3d(0.48, 0.08, 0.16)
    }

    NailgunItem {
        position: Qt.vector3d(6.88, 0.32, 7.68)
    }

    Spikes {
        position: Qt.vector3d(7, 0, 6)
    }

    Shells {
        position: Qt.vector3d(0.88, 0.32, -5.96)
    }

    RelayTrigger {
        position: Qt.vector3d(7.2, 5.04, -10)
        target: "door_trapescape"
        targetname: "door_squisher1"
        delay: 4
    }

    Button {
        position: Qt.vector3d(7.36, 4.96, -9.04)
        body: map.model_32
        mins: Qt.vector3d(-0.64, -0.16, -0.24)
        maxs: Qt.vector3d(0.64, 0.16, 0.24)
        movedir: Qt.vector3d(0, -1, 0)
        target: "door_trap1"
        wait: -1
        lip: 0.2
    }

    SuperDamage {
        position: Qt.vector3d(0.32, -1.04, -3.28)
    }

    RocketLauncherItem {
        position: Qt.vector3d(8.96, 2.56, -5.44)
    }

    SecretTrigger {
        position: Qt.vector3d(8.96, 2.72, -5.44)
        body: map.model_35
        mins: Qt.vector3d(-1.12, -0.16, -1.28)
        maxs: Qt.vector3d(1.12, 0.16, 1.28)
    }

    Rockets {
        position: Qt.vector3d(9.12, 2.56, -7.2)
    }

    Rockets {
        position: Qt.vector3d(9.12, 2.56, -7.52)
    }

    Armor {
        position: Qt.vector3d(0.76, 0.32, -5.76)
        skin: 0
    }

    Button {
        position: Qt.vector3d(8.88, 3.5, -6.48)
        body: map.model_37
        mins: Qt.vector3d(-0.16, -0.02, -0.16)
        maxs: Qt.vector3d(0.16, 0.02, 0.16)
        movedir: Qt.vector3d(0, 1, 0)
        target: "counter_secret_ceiling"
        wait: -1
        sounds: 2
        lip: 0.02
        health: 1
    }

    Button {
        position: Qt.vector3d(7.36, 3.82, -10.8)
        body: map.model_38
        mins: Qt.vector3d(-0.16, -0.02, -0.16)
        maxs: Qt.vector3d(0.16, 0.02, 0.16)
        movedir: Qt.vector3d(0, 1, 0)
        target: "counter_secret_ceiling"
        wait: -1
        sounds: 2
        lip: 0.02
        health: 1
    }

    CounterTrigger {
        position: Qt.vector3d(7.72, 3.76, -10.64)
        target: "door_secret_ceiling"
        targetname: "counter_secret_ceiling"
        count: 2
    }

    Armor {
        position: Qt.vector3d(2.88, -2.56, 1.6)
        skin: 0
    }

    SecretTrigger {
        position: Qt.vector3d(2.88, -2.08, 1.92)
        body: map.model_41
        mins: Qt.vector3d(-0.32, -0.48, -0.32)
        maxs: Qt.vector3d(0.32, 0.48, 0.32)
    }

    Spikes {
        position: Qt.vector3d(11.2, -3.52, 12.72)
    }

    Health {
        position: Qt.vector3d(5.28, -1.92, 5.92)
    }

    // doors
    Door {
        position: Qt.vector3d(16, -0.88, 11.68)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_5"
        body: map.model_5
        mins: Qt.vector3d(-1.28, -0.08, -2.4)
        maxs: Qt.vector3d(1.28, 0.08, 2.4)
        targetname: "door_lava"
        wait: -1
        speed: 2
        sounds: 4
        ownerName: "door_5"
        enemyName: "door_5"
    }

    Door {
        position: Qt.vector3d(9.28, 0.96, -3.2)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_9"
        body: map.model_9
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        spawnflags: 2056
        wait: -1
        sounds: 1
        ownerName: "door_9"
        enemyName: "door_10"
    }

    Door {
        position: Qt.vector3d(8.64, 0.96, -3.2)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_10"
        body: map.model_10
        mins: Qt.vector3d(-0.32, -0.96, -0.08)
        maxs: Qt.vector3d(0.32, 0.96, 0.08)
        spawnflags: 2056
        wait: -1
        sounds: 1
        ownerName: "door_9"
        enemyName: "door_9"
    }

    Door {
        position: Qt.vector3d(2.56, -1.67, 8)
        objectName: "door_11"
        body: map.model_11
        mins: Qt.vector3d(-0.56, -0.87, -0.02)
        maxs: Qt.vector3d(0.56, 0.87, 0.02)
        movedir: Qt.vector3d(0, -1, 0)
        wait: 1
        speed: 3.5
        sounds: 4
        dmg: 35
        ownerName: "door_11"
        enemyName: "door_11"
    }

    Door {
        position: Qt.vector3d(7.36, 4, -11.84)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_20"
        body: map.model_20
        mins: Qt.vector3d(-0.64, -0.12, -0.64)
        maxs: Qt.vector3d(0.64, 0.12, 0.64)
        targetname: "door_trap1"
        wait: -1
        speed: 0.2
        sounds: 1
        ownerName: "door_20"
        enemyName: "door_20"
    }

    Door {
        position: Qt.vector3d(4.48, 4.8, -12.96)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_21"
        body: map.model_21
        mins: Qt.vector3d(-0.96, -0.64, -2.72)
        maxs: Qt.vector3d(0.96, 0.64, 2.72)
        spawnflags: 4
        wait: 1
        speed: 0.2
        sounds: 1
        lip: 0.04
        ownerName: "door_21"
        enemyName: "door_22"
    }

    Door {
        position: Qt.vector3d(10.24, 4.8, -12.96)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_22"
        body: map.model_22
        mins: Qt.vector3d(-0.96, -0.64, -2.72)
        maxs: Qt.vector3d(0.96, 0.64, 2.72)
        spawnflags: 4
        wait: 1
        speed: 0.2
        sounds: 1
        lip: 0.04
        ownerName: "door_21"
        enemyName: "door_21"
    }

    SecretDoor {
        position: Qt.vector3d(16, -2.72, 5.02)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_26"
        body: map.model_26
        mins: Qt.vector3d(-0.32, -0.48, -0.08)
        maxs: Qt.vector3d(0.32, 0.48, 0.08)
        sounds: 1
    }

    Door {
        position: Qt.vector3d(7.36, 4.48, -10.08)
        objectName: "door_31"
        body: map.model_31
        mins: Qt.vector3d(-0.64, -0.32, -0.16)
        maxs: Qt.vector3d(0.64, 0.32, 0.16)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "door_trapescape"
        spawnflags: 36
        wait: -1
        speed: 0.2
        sounds: 1
        lip: 0.32
        ownerName: "door_31"
        enemyName: "door_31"
    }

    SecretDoor {
        position: Qt.vector3d(0.32, -0.8, -2.66)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_33"
        body: map.model_33
        mins: Qt.vector3d(-0.32, -0.48, -0.08)
        maxs: Qt.vector3d(0.32, 0.48, 0.08)
        sounds: 1
    }

    SecretDoor {
        position: Qt.vector3d(7.36, 2.4, -10.18)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_36"
        body: map.model_36
        mins: Qt.vector3d(-0.32, -0.48, -0.06)
        maxs: Qt.vector3d(0.32, 0.48, 0.06)
        targetname: "door_secret_ceiling"
        spawnflags: 8
        wait: -1
        sounds: 1
    }

    Door {
        position: Qt.vector3d(20.48, 0.32, -4.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_39"
        body: map.model_39
        mins: Qt.vector3d(-0.96, -0.96, -7.04)
        maxs: Qt.vector3d(0.96, 0.96, 7.04)
        targetname: "door_teleport"
        spawnflags: 2048
        wait: -1
        speed: 6
        sounds: 4
        lip: 0.64
        ownerName: "door_39"
        enemyName: "door_39"
    }

    SecretDoor {
        position: Qt.vector3d(2.24, -2.08, 3.72)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_40"
        body: map.model_40
        mins: Qt.vector3d(-0.32, -0.48, -0.08)
        maxs: Qt.vector3d(0.32, 0.48, 0.08)
        sounds: 1
    }


    Flame {
        position: Qt.vector3d(-6.76, 0.76, 2.52)
    }

    Flame {
        position: Qt.vector3d(-6.76, 0.76, -2.52)
    }

    Flame {
        position: Qt.vector3d(0.96, 0.76, -2.52)
    }

    Flame {
        position: Qt.vector3d(0.96, 0.76, 2.52)
    }

    Flame {
        position: Qt.vector3d(-2.88, -2.76, -2.52)
    }

    Flame {
        position: Qt.vector3d(-2.88, -2.76, 2.52)
    }

    Flame {
        position: Qt.vector3d(-6.36, -2.76, 0)
    }

    Flame {
        position: Qt.vector3d(2.68, -1.8, 3.88)
    }

    Flame {
        position: Qt.vector3d(2.56, -1.8, 12.12)
    }

    Flame {
        position: Qt.vector3d(-10.2, 0.76, 6.08)
    }

    Flame {
        position: Qt.vector3d(-9.56, 0.76, 14.36)
    }

    Flame {
        position: Qt.vector3d(-7.32, 0.76, 17.88)
    }

    Flame {
        position: Qt.vector3d(-3.84, -0.84, 8.36)
    }

    Flame {
        position: Qt.vector3d(-2.6, -0.2, 15.36)
    }

    Flame {
        position: Qt.vector3d(-2.6, -0.84, 11.52)
    }

    Flame {
        position: Qt.vector3d(4.76, 0.76, 0)
    }

    Flame {
        position: Qt.vector3d(5.08, -2.44, 0)
    }

    Flame {
        position: Qt.vector3d(0.36, 1.08, -5.76)
    }

    Flame {
        position: Qt.vector3d(10.56, 0.76, -7.64)
    }

    Flame {
        position: Qt.vector3d(7.36, 0.76, -3.88)
    }

    Flame {
        position: Qt.vector3d(5.8, 0.76, -1.6)
    }

    Flame {
        position: Qt.vector3d(12.12, 0.76, -1.6)
    }

    Flame {
        position: Qt.vector3d(5.8, 0.76, 2.88)
    }

    Flame {
        position: Qt.vector3d(12.12, 0.76, 2.88)
    }

    Flame {
        position: Qt.vector3d(17.92, 0.12, 7.68)
    }

    Flame {
        position: Qt.vector3d(19.88, 0.12, 13.6)
    }

    Flame {
        position: Qt.vector3d(22.36, -2.44, 8.32)
    }

    Flame {
        position: Qt.vector3d(10.28, -2.76, 8.32)
    }

    Flame {
        position: Qt.vector3d(23.04, 0.44, -8.92)
    }

    Flame {
        position: Qt.vector3d(17.92, 0.44, -8.92)
    }

    Flame {
        position: Qt.vector3d(22.4, 0.44, 1.88)
    }

    Flame {
        position: Qt.vector3d(18.56, 0.44, 1.88)
    }

    Flame {
        position: Qt.vector3d(19.24, 0.44, -10.24)
    }

    Flame {
        position: Qt.vector3d(21.72, 0.44, -10.24)
    }

    Flame {
        position: Qt.vector3d(18.56, 0.12, -2.52)
    }

    Flame {
        position: Qt.vector3d(22.4, 0.12, -2.52)
    }

    Flame {
        position: Qt.vector3d(18.56, 0.12, -3.88)
    }

    Flame {
        position: Qt.vector3d(22.4, 0.12, -3.88)
    }

    Flame {
        position: Qt.vector3d(10.56, 0.76, -3.88)
    }

    Flame {
        position: Qt.vector3d(6.44, 1.08, 7.68)
    }

    Flame {
        position: Qt.vector3d(8.96, 1.08, 0.04)
    }

    Flame {
        position: Qt.vector3d(19.52, -2.76, 10.2)
    }

    Flame {
        position: Qt.vector3d(16.64, -2.76, 5.16)
    }

    Flame {
        position: Qt.vector3d(18.6, 0.12, 11.64)
    }

    Flame {
        position: Qt.vector3d(20.48, 0.12, 10.2)
    }

    Flame {
        position: Qt.vector3d(18.6, -2.76, 12.16)
    }

    Flame {
        position: Qt.vector3d(11.52, 0.76, 5.16)
    }

    Flame {
        position: Qt.vector3d(7.36, 0.76, -7.64)
    }

    Flame {
        position: Qt.vector3d(14.68, 0.76, -5.76)
    }

    Flame {
        position: Qt.vector3d(5.48, 2.68, -11.84)
    }

    Flame {
        position: Qt.vector3d(10.56, 2.36, -12.44)
    }

    Flame {
        position: Qt.vector3d(15.32, 2.04, -12.76)
    }

    Flame {
        position: Qt.vector3d(8.92, 5.88, -16.32)
    }

    Flame {
        position: Qt.vector3d(5.8, 5.88, -16.32)
    }

    Flame {
        position: Qt.vector3d(5.48, 5.88, -13.12)
    }

    Flame {
        position: Qt.vector3d(9.24, 5.88, -13.12)
    }

    Flame {
        position: Qt.vector3d(20.8, 0.12, 16.6)
    }

    Flame {
        position: Qt.vector3d(18.56, 0.12, 14.44)
    }

    Flame {
        position: Qt.vector3d(16, 0.12, 16.6)
    }

    Flame {
        position: Qt.vector3d(12.72, -2.76, 11.84)
    }

    Flame {
        position: Qt.vector3d(16, -2.76, 17.24)
    }

    Flame {
        position: Qt.vector3d(20.48, -2.76, 14.44)
    }

    Flame {
        position: Qt.vector3d(14.76, -0.2, 11.52)
    }

    Flame {
        position: Qt.vector3d(-4.16, -2.44, 7.64)
    }

    Flame {
        position: Qt.vector3d(-8.92, 1.08, 0)
    }

    Flame {
        position: Qt.vector3d(-5.16, 0.76, 6.08)
    }

    Flame {
        position: Qt.vector3d(-7.68, 0.76, 5.48)
    }

    Flame {
        position: Qt.vector3d(7.08, 3, -8.32)
    }

    Flame {
        position: Qt.vector3d(4.2, -2.1, 2.56)
    }

    Flame {
        position: Qt.vector3d(10.92, -2.76, 16)
    }

    Flame {
        position: Qt.vector3d(5.4, -1.16, 5.76)
    }

    Flame {
        position: Qt.vector3d(5.4, -1.16, 10.24)
    }

    Flame {
        position: Qt.vector3d(1.32, -1.8, 6.72)
    }

    Flame {
        position: Qt.vector3d(11.2, 0.76, 10.2)
    }

    // monsters

    Ogre {
        position: Qt.vector3d(8.96, 0.56, 0.64)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 256
    }

    Knight {
        position: Qt.vector3d(2.4, 0.24, -0.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(1.76, 0.24, -0.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-5.44, -3.12, -0.64)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 256
    }

    Demon {
        position: Qt.vector3d(-7.64, 0.24, 5.92)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-5.44, 0.24, 14.72)
        eulerRotation: Qt.vector3d(0, -45, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(2.08, -2.32, 5.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Knight {
        position: Qt.vector3d(-0.43, -3.12, 1.72)
        eulerRotation: Qt.vector3d(0, 75, 0)
    }

    Zombie {
        position: Qt.vector3d(-3.4, -3.12, 4.27)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 2
    }

    HellKnight {
        position: Qt.vector3d(1.99, -2.16, 11.31)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 257
    }

    Ogre {
        position: Qt.vector3d(-6.96, 0.24, 10.24)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Zombie {
        position: Qt.vector3d(-0.16, -3.12, -2.08)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    Zombie {
        position: Qt.vector3d(0.08, -3.12, -1.6)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    Zombie {
        position: Qt.vector3d(-0.72, -3.12, -1.6)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    Ogre {
        position: Qt.vector3d(-6.16, 0.24, 4.32)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 1
    }

    Shambler {
        position: Qt.vector3d(35.2, 1.2, -5.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
        targetname: "tele_shambler"
    }

    Knight {
        position: Qt.vector3d(17.52, -3.28, 5.36)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    Knight {
        position: Qt.vector3d(16.72, -3.28, 5.36)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    Knight {
        position: Qt.vector3d(19.92, -0.4, 4.16)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(20.64, -0.4, 4.08)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(19.44, -0.4, 3.6)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(8.88, 0.24, 9.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(9.44, 0.24, 9.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(7.44, 0.24, 9.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(8.96, 0.24, -2.24)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(9.84, 0.24, 9.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Knight {
        position: Qt.vector3d(18.24, -3.28, 5.36)
        eulerRotation: Qt.vector3d(0, 165, 0)
    }

    HellKnight {
        position: Qt.vector3d(-3.76, -0.72, 16.16)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(21.48, -0.4, 2.96)
        eulerRotation: Qt.vector3d(0, 165, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(18.4, -0.96, -0.64)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Knight {
        position: Qt.vector3d(20.32, -0.96, -0.64)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Knight {
        position: Qt.vector3d(19.68, -0.96, -4.16)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Knight {
        position: Qt.vector3d(16.8, -0.96, -2.4)
        eulerRotation: Qt.vector3d(0, -135, 0)
    }

    Zombie {
        position: Qt.vector3d(0.08, -3.12, -0.96)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    Zombie {
        position: Qt.vector3d(-0.72, -3.12, -0.96)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    HellKnight {
        position: Qt.vector3d(20.48, -0.4, 13.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        targetname: "knight_joe"
    }

    Knight {
        position: Qt.vector3d(-0.43, -3.12, 1.08)
        eulerRotation: Qt.vector3d(0, 75, 0)
    }

    Wizard {
        position: Qt.vector3d(-5.76, 3.28, 0.32)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 257
    }

    Wizard {
        position: Qt.vector3d(-5.76, 2.64, -0.32)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(22.08, 2, -6.56)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 257
    }

    Wizard {
        position: Qt.vector3d(18.88, 2, -6.56)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Demon {
        position: Qt.vector3d(3.52, 0.24, -5.76)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(8.08, 0.24, -7.44)
        eulerRotation: Qt.vector3d(0, 150, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(2.72, 0.24, -0.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(2.48, 0.24, -1.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 0
    }

    Knight {
        position: Qt.vector3d(1.92, 0.24, -1.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 0
    }

    Wizard {
        position: Qt.vector3d(-5.76, 2.8, 0.72)
        eulerRotation: Qt.vector3d(0, -90, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(7.52, 4.72, -11.04)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Knight {
        position: Qt.vector3d(20.56, -0.4, 10.8)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(19.76, -0.4, 10.8)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(21.88, -0.4, 15.47)
        eulerRotation: Qt.vector3d(0, 75, 0)
    }

    Knight {
        position: Qt.vector3d(21.44, -3.28, 15.52)
        eulerRotation: Qt.vector3d(0, 75, 0)
        spawnflags: 256
    }

    Knight {
        position: Qt.vector3d(21.44, -3.28, 16.64)
        eulerRotation: Qt.vector3d(0, 75, 0)
        spawnflags: 256
    }

    Knight {
        position: Qt.vector3d(15.2, -0.4, 7.36)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(14.88, -0.4, 8)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Zombie {
        position: Qt.vector3d(5, -1.64, 6.96)
        eulerRotation: Qt.vector3d(0, 45, 0)
    }

    HellKnight {
        position: Qt.vector3d(8.4, 0.24, 9.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 768
    }

    Dog {
        position: Qt.vector3d(35.2, 2.16, -5.76)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1536
        targetname: "tele_shambler"
    }

}
