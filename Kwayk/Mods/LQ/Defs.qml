// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

pragma Singleton

import QtQuick

QtObject {
    id: defs

    readonly property int itShotgun: 1
    readonly property int itSuperShotgun: 2
    readonly property int itNailgun: 4
    readonly property int itSuperNailgun: 8
    readonly property int itGrenadeLauncher: 16
    readonly property int itRocketLauncher: 32
    readonly property int itLightning: 64
    readonly property int itSuperLightning: 128
    readonly property int itShells: 256
    readonly property int itNails: 512
    readonly property int itRockets: 1024
    readonly property int itCells: 2048
    readonly property int itAxe: 4096
    readonly property int itArmor1: 8192
    readonly property int itArmor2: 16384
    readonly property int itArmor3: 32768
    readonly property int itSuperHealth: 65536
    readonly property int itKey1: 131072
    readonly property int itKey2: 262144
    readonly property int itInvisibility: 524288
    readonly property int itInvulnerability: 1048576
    readonly property int itSuit: 2097152
    readonly property int itQuad: 4194304
    readonly property int itSigil1: (1 << 28)
    readonly property int itSigil2: (1 << 29)
    readonly property int itSigil3: (1 << 30)
    readonly property int itSigil4: (1 << 31)

    readonly property int efBrightfield: 1
    readonly property int efMuzzleflash: 2
    readonly property int efBrightlight: 4
    readonly property int efDimlight: 8

    readonly property int contentsEmpty: -1
    readonly property int contentsSolid: -2
    readonly property int contentsWater: -3
    readonly property int contentsSlime: -4
    readonly property int contentsLava: -5
    readonly property int contentsSky: -6
}
