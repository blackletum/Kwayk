// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Item {
    id: root

    property string name: ""
    property var monster: null
    property var channels: []
    property bool running: false
    property int priority: 0
    property real yawSpeed: 0

    signal finished()
    signal failed(string reason)

    function start(params) {
    }

    function update(dt) {
    }

    function stop() {
    }

    function finish() {
        if (!running)
            return
        monster.releaseAction(root)
        finished()
    }

    function fail(reason) {
        if (!running)
            return
        monster.releaseAction(root)
        failed(reason)
    }
}
