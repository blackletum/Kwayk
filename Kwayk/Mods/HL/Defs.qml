// Adapted from Xash3D FWGS, original code Copyright (C) 2007 Uncle Mike
// SPDX-License-Identifier: GPL-3.0-or-later

pragma Singleton

import QtQuick

QtObject {
    readonly property int itCrowbar: 1
    readonly property int itGlock: 2
    readonly property int itEgon: 4
    readonly property int itMp5: 8
    readonly property int itPython: 16
    readonly property int itShotgun: 32
    readonly property int itCrossbow: 64
    readonly property int itRpg: 128
    readonly property int itGauss: 256
    readonly property int itHgun: 512
    readonly property int itTripmine: 1024
    readonly property int itHandGrenade: 2048
    readonly property int itSuit: 4096
    readonly property int itSatchel: 8192
    readonly property int itSnark: 16384

    readonly property real attnNone: 0
    readonly property real attnSmall: 2
    readonly property real attnMedium: 1.25
    readonly property real attnNorm: 0.8
    readonly property real attnFar: 0.5
    readonly property real attnBlast: 0.3

    readonly property int chanWeapon: 1
    readonly property int chanVoice: 2
    readonly property int chanItem: 3
    readonly property int chanBody: 4
    readonly property int materialGlass: 0
    readonly property int materialWood: 1
    readonly property int materialMetal: 2
    readonly property int materialFlesh: 3
    readonly property int materialCinderBlock: 4
    readonly property int materialCeilingTile: 5
    readonly property int materialComputer: 6
    readonly property int materialUnbreakableGlass: 7
    readonly property int materialRocks: 8
    readonly property int materialNone: 9

    // Adapted from xash3d-fwgs (GPLv3): engine/server/sv_phys.c, base velocity mark.
    readonly property int flBaseVelocity: 1

    readonly property int contentsEmpty: -1
    readonly property int contentsSolid: -2
    readonly property int contentsWater: -3
    readonly property int contentsSlime: -4
    readonly property int contentsLava: -5
    readonly property int contentsSky: -6

    readonly property int navigationMonsterClip: 2
    readonly property int navigationLockedDoor: 4

    readonly property color hudAmber: "#ffa000"
    readonly property color hudHealthRed: "#fa0000"
    readonly property color hudRed: "#ff1010"
    readonly property color hudGreen: "#00a000"
}
