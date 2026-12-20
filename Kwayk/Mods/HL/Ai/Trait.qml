// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as HL

Item {
    id: root

    property var monster: null
    property list<HL.Sense> senses
    property list<HL.Action> actions

    Component.onCompleted: {
        for (const sense of senses)
            sense.sensed.connect(data => root.sensed(sense, data))
        for (const action of actions) {
            action.finished.connect(() => root.actionFinished(action))
            action.failed.connect(reason => root.actionFailed(action, reason))
        }
    }

    function saveState() {
        return null
    }

    function restoreState(state) {
    }

    function sense(name) {
        for (const sense of senses) {
            if (sense.name === name)
                return sense
        }
        return null
    }

    function action(name) {
        for (const action of actions) {
            if (action.name === name)
                return action
        }
        return null
    }

    function sensed(sense, data) {
    }

    function actionFinished(action) {
    }

    function actionFailed(action, reason) {
    }
}
