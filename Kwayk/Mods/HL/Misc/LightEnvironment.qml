// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL

Entity {
    id: root

    classname: "light_environment"
    solid: false

    Component.onCompleted: world.sunDirection = forward.times(-1)
}
