// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick3D

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

Item {
    classname: "weapon_python"
    componentUrl: Qt.resolvedUrl("PythonItem.qml")
    weapon: Defs.itPython
    ammo: 6
    touch: weaponTouch

    model: Assets.W_357 {}
}
