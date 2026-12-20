// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL

Entity {
    id: root

    readonly property int nodeRun: 1
    readonly property int nodeWait: 2

    property real radius: 0
    property real reachdelay: 0
    property string presequence: ""
    property string reachsequence: ""
    property string reachtarget: ""
    property real angle: 0

    classname: "info_bigmomma"
    solid: false
}
