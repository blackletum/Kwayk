// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

WalkingMonster {
    readonly property int genericNotSolid: 4

    classname: "monster_generic"
    solid: !(spawnflags & genericNotSolid)
}
