// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL
import Kwayk.Mods.HL.Assets as Assets

import "qrc:/Kwayk/Core/js/math.js" as M

Shooter {
    classname: "gibshooter"

    shot: Gib {
        model: hgibs
        part: 1 + Math.floor(Math.random() * 5)
        avelocity: Qt.vector3d(M.crandom(), M.crandom(), M.crandom()).times(10)
    }

    Component {
        id: hgibs
        Assets.Hgibs {}
    }
}
