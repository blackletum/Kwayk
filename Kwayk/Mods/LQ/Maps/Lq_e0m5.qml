// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.LQ
import Kwayk.Mods.LQ.Assets

Map {
    id: root

    displayName: "Adequate Aquatic Adventure"
    worldtype: 1

    readonly property alias player: player

    Binding {
        target: lightmapTexture
        property: "source"
        value: Qt.resolvedUrl("../Assets/maps/lq_e0m5/maps/lightmap.png")
    }

    Lq_e0m5_map {
        id: map
    }

    Lq_e0m5_map_hull0 {
    }

    Lq_e0m5_map_clip {}

    Player {
        id: player
        position: Qt.vector3d(0, 6, 9.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Button {
        position: Qt.vector3d(8, 0.36, -10.24)
        body: map.model_3
        mins: Qt.vector3d(-0.32, -0.04, -0.32)
        maxs: Qt.vector3d(0.32, 0.04, 0.32)
        movedir: Qt.vector3d(0, -1, 0)
        target: "door_grate1"
        spawnflags: 2048
        wait: -1
        sounds: 2
        lip: 0.04
    }

    OnceTrigger {
        position: Qt.vector3d(6.88, -1.92, 0.08)
        body: map.model_5
        mins: Qt.vector3d(-0.16, -0.8, -0.88)
        maxs: Qt.vector3d(0.16, 0.8, 0.88)
        target: "door_grate2"
        spawnflags: 2048
    }

    OnceTrigger {
        position: Qt.vector3d(-1.96, 3.52, -11.2)
        body: map.model_6
        mins: Qt.vector3d(-1.24, -0.96, -0.64)
        maxs: Qt.vector3d(1.24, 0.96, 0.64)
        target: "plat1"
    }

    OnceTrigger {
        position: Qt.vector3d(0, 8.2, 0)
        body: map.model_8
        mins: Qt.vector3d(-0.8, -0.04, -0.8)
        maxs: Qt.vector3d(0.8, 0.04, 0.8)
        target: "door_grate4_delay"
        spawnflags: 2048
    }

    RelayTrigger {
        position: Qt.vector3d(0.08, 8.48, 0)
        target: "door_grate4"
        targetname: "door_grate4_delay"
        delay: 0.8
    }

    Plat {
        position: Qt.vector3d(0, 5.88, -14.74)
        body: map.model_21
        mins: Qt.vector3d(-1.24, -2.76, -0.94)
        maxs: Qt.vector3d(1.24, 2.76, 0.94)
        targetname: "plat1"
        sounds: 2
    }

    Key2 {
        position: Qt.vector3d(0, -6.8, 0.48)
        spawnflags: 2048
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(0, 1.28, 22.24)
        body: map.model_26
        mins: Qt.vector3d(-0.64, -0.64, -0.16)
        maxs: Qt.vector3d(0.64, 0.64, 0.16)
        map: "lq_e0m6"
    }

    ChangeLevelTrigger {
        position: Qt.vector3d(3.12, 1.28, 20.48)
        body: map.model_29
        mins: Qt.vector3d(-0.08, -0.64, -0.64)
        maxs: Qt.vector3d(0.08, 0.64, 0.64)
        map: "lq_e0m8"
    }

    GrenadeLauncherItem {
        position: Qt.vector3d(-7.52, -2.72, -5.28)
    }

    NailgunItem {
        position: Qt.vector3d(3.84, -2.72, -12.8)
    }

    Shells {
        position: Qt.vector3d(15.84, 0.32, -6.08)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(14.88, 0.32, -5.28)
    }

    Spikes {
        position: Qt.vector3d(15.84, 0.32, -7.04)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(15.84, 0.32, -7.52)
        spawnflags: 1
    }

    SuperShotgunItem {
        position: Qt.vector3d(0, 5.6, 1.92)
    }

    Shells {
        position: Qt.vector3d(2.4, 5.6, -0.8)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(-2.08, 5.6, -0.8)
        spawnflags: 1
    }

    Rockets {
        position: Qt.vector3d(-4.32, -3.36, -11.36)
        spawnflags: 1
    }

    Rockets {
        position: Qt.vector3d(-4.8, -3.36, -11.36)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(-11.04, -3.36, -11.2)
        spawnflags: 1
    }

    Armor {
        position: Qt.vector3d(-12.16, 1.28, -14.08)
        skin: 0
    }

    Shells {
        position: Qt.vector3d(-11.72, 1.32, -11.68)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(-11.72, 1.32, -16.16)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(10.2, 2.56, -11)
    }

    Spikes {
        position: Qt.vector3d(10.16, 2.56, -10.56)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(10.2, 2.56, -11.44)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(1.76, 3.24, -14.68)
        spawnflags: 1
    }

    Rockets {
        position: Qt.vector3d(0.12, 8.68, -5)
        spawnflags: 1
    }

    Spikes {
        position: Qt.vector3d(-3.76, 8.68, -4.04)
        spawnflags: 1
    }

    Health {
        position: Qt.vector3d(2.24, 8.64, 1.76)
    }

    Health {
        position: Qt.vector3d(-1.92, 8.64, 1.76)
    }

    Spikes {
        position: Qt.vector3d(4.08, 8.68, -3.96)
        spawnflags: 1
    }

    Shells {
        position: Qt.vector3d(2.08, 8.68, -14.52)
    }

    Spikes {
        position: Qt.vector3d(-1.96, 8.68, -14.56)
    }

    Shells {
        position: Qt.vector3d(-2.08, 0.16, -12.2)
    }

    Health {
        position: Qt.vector3d(10.08, 2.56, 1.44)
    }

    InfoIntermission {
        position: Qt.vector3d(0, 2.8, -4.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Health {
        position: Qt.vector3d(-11.04, -3.04, -16.64)
        spawnflags: 1
    }

    TrapSpikeShooter {
        position: Qt.vector3d(2, 9.12, -9.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "spike1_1"
        spawnflags: 1
    }

    TrapSpikeShooter {
        position: Qt.vector3d(2, 9.12, -11.2)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "spike1_3"
        spawnflags: 1
    }

    TrapSpikeShooter {
        position: Qt.vector3d(2, 9.12, -12.48)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "spike1_5"
        spawnflags: 1
    }

    TrapSpikeShooter {
        position: Qt.vector3d(-2, 9.12, -11.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "spike1_4"
        spawnflags: 1
    }

    TrapSpikeShooter {
        position: Qt.vector3d(-2, 9.12, -10.56)
        eulerRotation: Qt.vector3d(0, -90, 0)
        targetname: "spike1_2"
        spawnflags: 1
    }

    RelayTrigger {
        position: Qt.vector3d(2, 8.8, -9.92)
        target: "spike1_2"
        targetname: "spike1_1"
        delay: 0.2
    }

    RelayTrigger {
        position: Qt.vector3d(-2, 8.8, -10.56)
        target: "spike1_3"
        targetname: "spike1_2"
        delay: 0.2
    }

    RelayTrigger {
        position: Qt.vector3d(2, 8.8, -11.2)
        target: "spike1_4"
        targetname: "spike1_3"
        delay: 0.2
    }

    RelayTrigger {
        position: Qt.vector3d(-2, 8.8, -11.84)
        target: "spike1_5"
        targetname: "spike1_4"
        delay: 0.2
    }

    MultipleTrigger {
        position: Qt.vector3d(0.08, 9.04, -11.44)
        body: map.model_31
        mins: Qt.vector3d(-0.88, -0.4, -2)
        maxs: Qt.vector3d(0.88, 0.4, 2)
        target: "spike1_1"
        wait: 2
    }

    Key1 {
        position: Qt.vector3d(4.8, -2.48, 0)
        target: "silver_key_picked_up"
        spawnflags: 2048
    }

    AmbientDrip {
        position: Qt.vector3d(-0.24, 0.4, 1.04)
    }

    Health {
        position: Qt.vector3d(6.24, -3.68, -7.6)
        spawnflags: 1
    }

    Button {
        position: Qt.vector3d(11.56, 4.96, 1.28)
        eulerRotation: Qt.vector3d(0, 90, 0)
        body: map.model_34
        mins: Qt.vector3d(-0.04, -0.16, -0.16)
        maxs: Qt.vector3d(0.04, 0.16, 0.16)
        target: "door_secret_1"
        wait: -1
        sounds: 2
        lip: 0.04
        health: 1
    }

    SuperDamage {
        position: Qt.vector3d(14.4, 2.48, 1.28)
    }

    SecretTrigger {
        position: Qt.vector3d(14.48, 3.12, 1.28)
        body: map.model_36
        mins: Qt.vector3d(-0.56, -0.88, -1.6)
        maxs: Qt.vector3d(0.56, 0.88, 1.6)
    }

    SecretTrigger {
        position: Qt.vector3d(-7.52, 2.24, -4.72)
        body: map.model_37
        mins: Qt.vector3d(-1.12, -0.64, -0.56)
        maxs: Qt.vector3d(1.12, 0.64, 0.56)
    }

    Health {
        position: Qt.vector3d(-7.36, 1.6, -4.64)
        spawnflags: 2
    }

    Button {
        position: Qt.vector3d(-9.56, 1.52, -6.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
        body: map.model_39
        mins: Qt.vector3d(-0.04, -0.08, -0.16)
        maxs: Qt.vector3d(0.04, 0.08, 0.16)
        target: "door_secret_2"
        wait: -1
        sounds: 2
        lip: 0.02
    }

    SuperDamage {
        position: Qt.vector3d(-8.96, 4.72, -14.08)
    }

    TeleportDestination {
        position: Qt.vector3d(-6.24, 4.64, -14.08)
        eulerRotation: Qt.vector3d(0, 90, 0)
        targetname: "tele_secret_1"
    }

    TeleportTrigger {
        position: Qt.vector3d(-0.56, 0.72, -17.92)
        body: map.model_40
        mins: Qt.vector3d(-0.08, -0.56, -0.32)
        maxs: Qt.vector3d(0.08, 0.56, 0.32)
        target: "tele_secret_1"
    }

    SecretTrigger {
        position: Qt.vector3d(-6.32, 4.96, -14)
        body: map.model_42
        mins: Qt.vector3d(-0.56, -0.48, -0.4)
        maxs: Qt.vector3d(0.56, 0.48, 0.4)
    }

    RocketLauncherItem {
        position: Qt.vector3d(8, 2.56, -7.04)
        spawnflags: 1792
    }

    Rockets {
        position: Qt.vector3d(7.68, 2.56, -7.84)
        spawnflags: 1793
    }

    Rockets {
        position: Qt.vector3d(8.48, 2.56, -7.84)
        spawnflags: 1793
    }

    SuperShotgunItem {
        position: Qt.vector3d(14.72, 0.32, -6.72)
        spawnflags: 1792
    }

    NailgunItem {
        position: Qt.vector3d(0, 8.64, 3.2)
        spawnflags: 1792
    }

    SuperShotgunItem {
        position: Qt.vector3d(3.52, 1.28, 6.72)
        spawnflags: 1792
    }

    // doors
    Door {
        position: Qt.vector3d(8, -1.28, -4)
        objectName: "door_1"
        body: map.model_1
        mins: Qt.vector3d(-0.56, -1.12, -0.08)
        maxs: Qt.vector3d(0.56, 1.12, 0.08)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "door_grate1"
        spawnflags: 2048
        wait: -1
        sounds: 4
        lip: 1.28
        dmg: 99999
        ownerName: "door_1"
        enemyName: "door_1"
    }

    Door {
        position: Qt.vector3d(4, -1.92, 0)
        objectName: "door_2"
        body: map.model_2
        mins: Qt.vector3d(-0.08, -0.52, -0.56)
        maxs: Qt.vector3d(0.08, 0.52, 0.56)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "door_grate2"
        spawnflags: 2048
        wait: -1
        sounds: 4
        lip: 0.04
        ownerName: "door_2"
        enemyName: "door_2"
    }

    Door {
        position: Qt.vector3d(-4, -1.92, 0)
        objectName: "door_4"
        body: map.model_4
        mins: Qt.vector3d(-0.08, -0.52, -0.56)
        maxs: Qt.vector3d(0.08, 0.52, 0.56)
        movedir: Qt.vector3d(0, 1, 0)
        spawnflags: 2064
        wait: -1
        sounds: 4
        lip: 0.04
        ownerName: "door_4"
        enemyName: "door_4"
    }

    Door {
        position: Qt.vector3d(0, -4, 0)
        eulerRotation: Qt.vector3d(0, 180, 0)
        objectName: "door_7"
        body: map.model_7
        mins: Qt.vector3d(-0.56, -0.08, -0.52)
        maxs: Qt.vector3d(0.56, 0.08, 0.52)
        targetname: "door_grate4"
        wait: -1
        speed: 0.5
        sounds: 4
        lip: 0.04
        ownerName: "door_7"
        enemyName: "door_7"
    }

    Door {
        position: Qt.vector3d(-0.32, 9.28, -8.64)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_9"
        body: map.model_9
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_9"
        enemyName: "door_10"
    }

    Door {
        position: Qt.vector3d(0.32, 9.28, -8.64)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_10"
        body: map.model_10
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_9"
        enemyName: "door_9"
    }

    Door {
        position: Qt.vector3d(-0.32, 1.92, -5.44)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_11"
        body: map.model_11
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_11"
        enemyName: "door_12"
    }

    Door {
        position: Qt.vector3d(0.32, 1.92, -5.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_12"
        body: map.model_12
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_11"
        enemyName: "door_11"
    }

    Door {
        position: Qt.vector3d(-8.64, 1.92, -17.6)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_13"
        body: map.model_13
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_13"
        enemyName: "door_14"
    }

    Door {
        position: Qt.vector3d(-8, 1.92, -17.6)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_14"
        body: map.model_14
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_13"
        enemyName: "door_13"
    }

    Door {
        position: Qt.vector3d(7.68, 3.2, -3.84)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_15"
        body: map.model_15
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_15"
        enemyName: "door_16"
    }

    Door {
        position: Qt.vector3d(8.32, 3.2, -3.84)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_16"
        body: map.model_16
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_15"
        enemyName: "door_15"
    }

    Door {
        position: Qt.vector3d(-0.32, 1.92, 5.44)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_17"
        body: map.model_17
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_17"
        enemyName: "door_18"
    }

    Door {
        position: Qt.vector3d(0.32, 1.92, 5.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_18"
        body: map.model_18
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_17"
        enemyName: "door_17"
    }

    Door {
        position: Qt.vector3d(-0.32, 6.24, 5.44)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_19"
        body: map.model_19
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_19"
        enemyName: "door_20"
    }

    Door {
        position: Qt.vector3d(0.32, 6.24, 5.44)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_20"
        body: map.model_20
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_19"
        enemyName: "door_19"
    }

    Door {
        position: Qt.vector3d(-0.32, 9.28, -2.88)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_22"
        body: map.model_22
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_22"
        enemyName: "door_23"
    }

    Door {
        position: Qt.vector3d(0.32, 9.28, -2.88)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_23"
        body: map.model_23
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_22"
        enemyName: "door_22"
    }

    Door {
        position: Qt.vector3d(7.68, 3.2, -9.92)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_24"
        body: map.model_24
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_24"
        enemyName: "door_25"
    }

    Door {
        position: Qt.vector3d(8.32, 3.2, -9.92)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_25"
        body: map.model_25
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_24"
        enemyName: "door_24"
    }

    Door {
        position: Qt.vector3d(0, -0.64, 17.28)
        objectName: "door_27"
        body: map.model_27
        mins: Qt.vector3d(-1.12, -1.28, -1.76)
        maxs: Qt.vector3d(1.12, 1.28, 1.76)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "bridge_exit"
        spawnflags: 5
        wait: -1
        sounds: 4
        lip: 0.32
        dmg: 500
        ownerName: "door_27"
        enemyName: "door_27"
    }

    Door {
        position: Qt.vector3d(0, 0.68, 14.88)
        objectName: "door_28"
        body: map.model_28
        mins: Qt.vector3d(-0.16, -0.04, -0.16)
        maxs: Qt.vector3d(0.16, 0.04, 0.16)
        movedir: Qt.vector3d(0, -1, 0)
        target: "bridge_exit"
        spawnflags: 12
        wait: -1
        sounds: 1
        lip: 0.02
        ownerName: "door_28"
        enemyName: "door_28"
    }

    Door {
        position: Qt.vector3d(2.64, 1.28, 20.48)
        objectName: "door_30"
        body: map.model_30
        mins: Qt.vector3d(-0.08, -0.64, -0.64)
        maxs: Qt.vector3d(0.08, 0.64, 0.64)
        movedir: Qt.vector3d(0, -1, 0)
        targetname: "bridge_exit"
        spawnflags: 1
        wait: -1
        speed: 0.25
        sounds: 1
        ownerName: "door_30"
        enemyName: "door_30"
    }

    Door {
        position: Qt.vector3d(-7.84, 1.92, -10.56)
        eulerRotation: Qt.vector3d(0, 90, 0)
        objectName: "door_32"
        body: map.model_32
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_32"
        enemyName: "door_33"
    }

    Door {
        position: Qt.vector3d(-7.2, 1.92, -10.56)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_33"
        body: map.model_33
        mins: Qt.vector3d(-0.32, -0.64, -0.08)
        maxs: Qt.vector3d(0.32, 0.64, 0.08)
        sounds: 1
        ownerName: "door_32"
        enemyName: "door_32"
    }

    SecretDoor {
        position: Qt.vector3d(13.6, 3.2, 1.28)
        objectName: "door_35"
        body: map.model_35
        mins: Qt.vector3d(-0.16, -0.96, -1.6)
        maxs: Qt.vector3d(0.16, 0.96, 1.6)
        movedir: Qt.vector3d(0, 1, 0)
        targetname: "door_secret_1"
        wait: -1
        sounds: 1
    }

    SecretDoor {
        position: Qt.vector3d(-7.52, 2.24, -5.6)
        eulerRotation: Qt.vector3d(0, -90, 0)
        objectName: "door_38"
        body: map.model_38
        mins: Qt.vector3d(-1.12, -0.64, -0.16)
        maxs: Qt.vector3d(1.12, 0.64, 0.16)
        targetname: "door_secret_2"
        wait: -1
        sounds: 1
    }

    SecretDoor {
        position: Qt.vector3d(-1.2, 0.72, -17.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
        objectName: "door_41"
        body: map.model_41
        mins: Qt.vector3d(-0.08, -0.56, -0.32)
        maxs: Qt.vector3d(0.08, 0.56, 0.32)
        sounds: 1
    }

    DoorTrigger {
        ownerName: "door_9"
    }

    DoorTrigger {
        ownerName: "door_11"
    }

    DoorTrigger {
        ownerName: "door_13"
    }

    DoorTrigger {
        ownerName: "door_15"
    }

    DoorTrigger {
        ownerName: "door_17"
    }

    DoorTrigger {
        ownerName: "door_19"
    }

    DoorTrigger {
        ownerName: "door_22"
    }

    DoorTrigger {
        ownerName: "door_24"
    }

    DoorTrigger {
        ownerName: "door_32"
    }


    Flame {
        position: Qt.vector3d(1.12, 9.4, -9)
    }

    Flame {
        position: Qt.vector3d(-1.12, 9.4, -9)
    }

    Flame {
        position: Qt.vector3d(0, 9.4, -15.64)
    }

    Flame {
        position: Qt.vector3d(0, 9.4, 3.8)
    }

    Flame {
        position: Qt.vector3d(1.12, 9.24, -2.52)
    }

    Flame {
        position: Qt.vector3d(-1.12, 9.24, -2.52)
    }

    Flame {
        position: Qt.vector3d(3.16, 3.32, -12.48)
    }

    Flame {
        position: Qt.vector3d(3.16, 3.32, -9.92)
    }

    Flame {
        position: Qt.vector3d(-3.16, 3.96, -9.92)
    }

    Flame {
        position: Qt.vector3d(-3.16, 3.96, -13.12)
    }

    Flame {
        position: Qt.vector3d(0.96, 3.32, -8.36)
    }

    Flame {
        position: Qt.vector3d(2.52, 6.2, 1.28)
    }

    Flame {
        position: Qt.vector3d(-2.52, 6.2, 1.28)
    }

    Flame {
        position: Qt.vector3d(1.88, 6.2, 8.96)
    }

    Flame {
        position: Qt.vector3d(-1.88, 6.2, 8.96)
    }

    Flame {
        position: Qt.vector3d(-1.28, 2.04, -5.08)
    }

    Flame {
        position: Qt.vector3d(1.28, 2.04, 5.08)
    }

    Flame {
        position: Qt.vector3d(1.28, 2.04, -5.08)
    }

    Flame {
        position: Qt.vector3d(-1.28, 2.04, 5.08)
    }

    Flame {
        position: Qt.vector3d(-3.88, 0.76, -15.04)
    }

    Flame {
        position: Qt.vector3d(-3.88, 0.76, -13.12)
    }

    Flame {
        position: Qt.vector3d(-7.2, 1.88, -17.24)
    }

    Flame {
        position: Qt.vector3d(-9.44, 1.88, -17.24)
    }

    Flame {
        position: Qt.vector3d(-6.4, 1.88, -10.92)
    }

    Flame {
        position: Qt.vector3d(-8.64, 1.88, -10.92)
    }

    Flame {
        position: Qt.vector3d(10.2, 0.76, -8.16)
    }

    Flame {
        position: Qt.vector3d(5.8, 3.32, -6.88)
    }

    Flame {
        position: Qt.vector3d(-1.88, 2.04, 6.72)
    }

    Flame {
        position: Qt.vector3d(4.32, 2.04, 5.8)
    }

    Flame {
        position: Qt.vector3d(8.92, 2.04, 6.72)
    }

    Flame {
        position: Qt.vector3d(8, 0.92, -12.12)
    }

    Flame {
        position: Qt.vector3d(11.52, 0.92, -9.96)
    }

    Flame {
        position: Qt.vector3d(14.72, 0.92, -12.12)
    }

    Flame {
        position: Qt.vector3d(14.72, 0.92, -5.16)
    }

    Flame {
        position: Qt.vector3d(10.24, 3.32, -11.2)
    }

    Flame {
        position: Qt.vector3d(4.64, 3.32, -12.12)
    }

    Flame {
        position: Qt.vector3d(1.8, 2.04, -6.72)
    }

    Flame {
        position: Qt.vector3d(-3.68, 2.04, -7.64)
    }

    Flame {
        position: Qt.vector3d(-9.56, 2.04, -6.72)
    }

    Flame {
        position: Qt.vector3d(-2.24, 0.92, -12.2)
    }

    Flame {
        position: Qt.vector3d(-2.24, 0.92, -19.8)
    }

    Flame {
        position: Qt.vector3d(-9.88, 1.88, -18.88)
    }

    Flame {
        position: Qt.vector3d(-2.52, 6.2, 3.2)
    }

    Flame {
        position: Qt.vector3d(2.52, 6.2, 3.2)
    }

    Flame {
        position: Qt.vector3d(-2.52, 6.2, -0.64)
    }

    Flame {
        position: Qt.vector3d(2.52, 6.2, -0.64)
    }

    Flame {
        position: Qt.vector3d(6.44, 3.32, -0.32)
    }

    Flame {
        position: Qt.vector3d(12.16, 3.32, 3.8)
    }

    Flame {
        position: Qt.vector3d(7.08, 3.32, -2.72)
    }

    Flame {
        position: Qt.vector3d(6.44, 2.2, 2.88)
    }

    Flame {
        position: Qt.vector3d(12.16, 3.32, -1.24)
    }

    Flame {
        position: Qt.vector3d(1.6, 9.4, -6.44)
    }

    Flame {
        position: Qt.vector3d(-1.6, 9.4, -5.08)
    }

    Flame {
        position: Qt.vector3d(-1.28, 1.4, 21.72)
    }

    Flame {
        position: Qt.vector3d(1.28, 1.4, 21.72)
    }

    Flame {
        position: Qt.vector3d(-1.28, 1.4, 17.28)
    }

    Flame {
        position: Qt.vector3d(1.24, 1.4, 17.28)
    }

    Flame {
        position: Qt.vector3d(-2.52, 1.4, 11.76)
    }

    Flame {
        position: Qt.vector3d(2.52, 1.4, 11.76)
    }

    Flame {
        position: Qt.vector3d(11.84, 0.92, -8.12)
    }

    Flame {
        position: Qt.vector3d(-1.6, 9.4, -6.44)
    }

    Flame {
        position: Qt.vector3d(1.6, 9.4, -5.08)
    }

    Flame {
        position: Qt.vector3d(-12.12, 2.04, -11.84)
    }

    Flame {
        position: Qt.vector3d(-12.12, 2.04, -16.32)
    }

    Flame {
        position: Qt.vector3d(0, 6.2, -2.52)
    }

    Flame {
        position: Qt.vector3d(10.2, 0.76, -5.6)
    }

    Flame {
        position: Qt.vector3d(-6.24, 2.04, -7.64)
    }

    Flame {
        position: Qt.vector3d(-5.76, 1.88, -19.8)
    }

    Flame {
        position: Qt.vector3d(-6.28, 2.04, -9.12)
    }

    // monsters

    Ogre {
        position: Qt.vector3d(7.52, 2.96, 1.44)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Crucified {
        position: Qt.vector3d(0, 2.4, 21.75)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(0, 8.88, -14.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(13.92, 0.56, -10.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(14.4, 0.56, -11.36)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Knight {
        position: Qt.vector3d(14.56, 0.56, -10.72)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    HellKnight {
        position: Qt.vector3d(10.56, 0.56, -10.56)
        eulerRotation: Qt.vector3d(0, -75, 0)
        spawnflags: 257
    }

    Fish {
        position: Qt.vector3d(-1.28, -2.8, 3.2)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Fish {
        position: Qt.vector3d(2.24, -2.8, 3.84)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Fish {
        position: Qt.vector3d(0.96, -2.8, -3.2)
        eulerRotation: Qt.vector3d(0, 180, 0)
    }

    Fish {
        position: Qt.vector3d(9.12, -2.16, -4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Fish {
        position: Qt.vector3d(6.08, -2.16, -4.8)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Ogre {
        position: Qt.vector3d(8, 0.72, -11.68)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(0.32, 3.28, 4.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 256
    }

    Wizard {
        position: Qt.vector3d(-1.12, 3.28, 4.32)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-8.16, -2.8, -15.84)
        eulerRotation: Qt.vector3d(0, -135, 0)
        spawnflags: 256
    }

    Zombie {
        position: Qt.vector3d(-5.12, -2.8, -15.84)
        eulerRotation: Qt.vector3d(0, 135, 0)
    }

    Zombie {
        position: Qt.vector3d(-6.56, -2.8, -14.56)
        eulerRotation: Qt.vector3d(0, 150, 0)
    }

    Zombie {
        position: Qt.vector3d(-8.64, -2.8, -13.92)
        eulerRotation: Qt.vector3d(0, -165, 0)
    }

    Ogre {
        position: Qt.vector3d(-2.24, 0.4, -18.88)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-8.32, 1.52, -19.04)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-7.68, 1.52, -18.4)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(-8.24, 1.52, -18.4)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(-7.52, 1.52, -19.2)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(-7.52, 1.52, -9.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Demon {
        position: Qt.vector3d(1.28, 1.52, -6.68)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    HellKnight {
        position: Qt.vector3d(5, 1.52, 6.76)
        eulerRotation: Qt.vector3d(0, 105, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(5.52, 1.52, 7.36)
        eulerRotation: Qt.vector3d(0, 75, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(5.68, 1.52, 6.92)
        eulerRotation: Qt.vector3d(0, 75, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(5.48, 1.52, 6.4)
        eulerRotation: Qt.vector3d(0, 75, 0)
        spawnflags: 1
    }

    Demon {
        position: Qt.vector3d(1.96, 2.8, -11.2)
        eulerRotation: Qt.vector3d(0, -105, 0)
        spawnflags: 256
    }

    Ogre {
        position: Qt.vector3d(2.36, 3.44, -14.24)
        eulerRotation: Qt.vector3d(0, -150, 0)
        spawnflags: 1
    }

    HellKnight {
        position: Qt.vector3d(-2.52, 3.44, -10.72)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Knight {
        position: Qt.vector3d(2.44, 2.84, -8.68)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(1.48, 2.84, -8.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(2, 2.84, -8.52)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(-0.64, 2.28, 9.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Wizard {
        position: Qt.vector3d(0.88, 2.28, 9.12)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 257
    }

    Fish {
        position: Qt.vector3d(-0.08, -6.28, 8.92)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Fish {
        position: Qt.vector3d(0.04, -2.72, 12.56)
        eulerRotation: Qt.vector3d(0, 0, 0)
        spawnflags: 1
    }

    Shambler {
        position: Qt.vector3d(0.2, 9.04, 2.48)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(-8.28, 1.56, -16.76)
        eulerRotation: Qt.vector3d(0, 180, 0)
        spawnflags: 1
    }

    Ogre {
        position: Qt.vector3d(3.68, 8.88, -7.36)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Ogre {
        position: Qt.vector3d(-3.72, 8.88, -7.36)
        eulerRotation: Qt.vector3d(0, -90, 0)
    }

    Fish {
        position: Qt.vector3d(-11.11, -1.68, -13.07)
        eulerRotation: Qt.vector3d(0, -120, 0)
        spawnflags: 256
    }

    Fish {
        position: Qt.vector3d(-4.68, -1.68, -13.12)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Fish {
        position: Qt.vector3d(-11.31, -1.68, -12.41)
        eulerRotation: Qt.vector3d(0, -120, 0)
    }

    Knight {
        position: Qt.vector3d(12.8, 2.32, 2.56)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 257
    }

    Knight {
        position: Qt.vector3d(12.64, 2.32, 3.04)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Knight {
        position: Qt.vector3d(12.32, 2.32, 2.24)
        eulerRotation: Qt.vector3d(0, 90, 0)
        spawnflags: 1
    }

    Fish {
        position: Qt.vector3d(-4.68, -1.68, -15.04)
        eulerRotation: Qt.vector3d(0, 90, 0)
    }

    Zombie {
        position: Qt.vector3d(0.48, 1.04, 17.44)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Zombie {
        position: Qt.vector3d(-0.64, 1.04, 16.96)
        eulerRotation: Qt.vector3d(0, 0, 0)
    }

    Ogre {
        position: Qt.vector3d(-11.36, 1.68, -13.92)
        eulerRotation: Qt.vector3d(0, -75, 0)
        spawnflags: 257
    }

    HellKnight {
        position: Qt.vector3d(-1.44, 3.2, -12.64)
        eulerRotation: Qt.vector3d(0, -135, 0)
        spawnflags: 256
    }

    Ogre {
        position: Qt.vector3d(1.44, 3.81, 6.72)
        eulerRotation: Qt.vector3d(0, -60, 0)
        spawnflags: 1
    }

}
