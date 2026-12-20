// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Item {
    property string name: ""
    property var monster: null

    signal sensed(var data)

    function saveState() {
        return null
    }

    function restoreState(state) {
    }
}
