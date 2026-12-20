// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Layouts

import Kwayk.Mods.HL as HL
import "qrc:/Kwayk/Core/js/keys.js" as Key

HL.VguiTab {
    id: root

    property var changes: ({})
    property int captureIndex: -1
    readonly property bool capturing: captureIndex >= 0

    signal defaultsRequested()

    title: qsTr("Keyboard")

    ListModel {
        id: actions
    }

    Component.onCompleted: {
        const movement = qsTr("Movement")
        const combat = qsTr("Combat")
        const other = qsTr("Other")
        actions.append([
            { section: movement, action: qsTr("Move forward"), command: "+forward" },
            { section: movement, action: qsTr("Move back"), command: "+back" },
            { section: movement, action: qsTr("Move left"), command: "+moveleft" },
            { section: movement, action: qsTr("Move right"), command: "+moveright" },
            { section: movement, action: qsTr("Jump"), command: "+jump" },
            { section: movement, action: qsTr("Duck"), command: "+duck" },
            { section: movement, action: qsTr("Walk"), command: "+speed" },
            { section: movement, action: qsTr("Turn left"), command: "+left" },
            { section: movement, action: qsTr("Turn right"), command: "+right" },
            { section: movement, action: qsTr("Strafe modifier"), command: "+strafe" },
            { section: movement, action: qsTr("Look up"), command: "+lookup" },
            { section: movement, action: qsTr("Look down"), command: "+lookdown" },
            { section: movement, action: qsTr("Swim up"), command: "+moveup" },
            { section: movement, action: qsTr("Swim down"), command: "+movedown" },
            { section: combat, action: qsTr("Primary attack"), command: "+attack" },
            { section: combat, action: qsTr("Secondary attack"), command: "+attack2" },
            { section: combat, action: qsTr("Reload"), command: "+reload" },
            { section: combat, action: qsTr("Previous weapon"), command: "invprev" },
            { section: combat, action: qsTr("Next weapon"), command: "invnext" },
            { section: combat, action: qsTr("Last weapon used"), command: "lastinv" },
            { section: combat, action: qsTr("Weapon slot 1"), command: "slot1" },
            { section: combat, action: qsTr("Weapon slot 2"), command: "slot2" },
            { section: combat, action: qsTr("Weapon slot 3"), command: "slot3" },
            { section: combat, action: qsTr("Weapon slot 4"), command: "slot4" },
            { section: combat, action: qsTr("Weapon slot 5"), command: "slot5" },
            { section: other, action: qsTr("Use"), command: "+use" },
            { section: other, action: qsTr("Toggle flashlight"), command: "impulse 100" },
            { section: other, action: qsTr("Toggle console"), command: "toggleconsole" }
        ].map(action => Object.assign(action, { key: "", alternate: "" })))
        refresh()
    }

    onVisibleChanged: {
        if (!visible)
            cancelCapture()
    }

    Connections {
        target: cmds
        function onBindFinished() { root.refresh() }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 8
        spacing: 8

        HL.VguiListPanel {
            id: bindings

            Layout.fillWidth: true
            Layout.fillHeight: true
            model: actions
            sectionProperty: "section"
            columns: [
                { role: "action" },
                { role: "key", title: qsTr("Key / button") },
                { role: "alternate", title: qsTr("Alternate") }
            ]

            onItemDoubleClicked: index => root.startCapture(index)

            Keys.onShortcutOverride: event => {
                if (root.capturing)
                    event.accepted = true
            }

            Keys.onPressed: event => {
                if (root.capturing) {
                    if (event.key === Qt.Key_Escape)
                        root.cancelCapture()
                    else if (!event.isAutoRepeat)
                        root.captureKey(event.key)
                } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                    if (!event.isAutoRepeat)
                        root.startCapture(currentIndex)
                } else if (event.key === Qt.Key_Backspace) {
                    root.clearBinding()
                } else if (event.key === Qt.Key_Up || event.key === Qt.Key_Down) {
                    const step = event.key === Qt.Key_Up ? -1 : 1
                    currentIndex = Math.max(0, Math.min(count - 1, currentIndex + step))
                } else {
                    return
                }
                event.accepted = true
            }

            MouseArea {
                anchors.fill: parent
                enabled: root.capturing
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

                onPressed: event => root.captureKey(Key.mouseButtonToKeynum(event.button))
                onWheel: event => {
                    event.accepted = true
                    root.captureKey(Key.wheelToKeynum(event.angleDelta.y))
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true

            HL.VguiButton {
                text: qsTr("Use Default")
                enabled: !root.capturing
                onClicked: root.defaultsRequested()
            }

            HL.VguiLabel {
                Layout.fillWidth: true
                wrapMode: Text.WordWrap
                text: root.capturing ? qsTr("Press a key or click. Esc cancels.") : ""
            }

            HL.VguiButton {
                text: qsTr("Edit Key")
                enabled: !root.capturing && bindings.currentIndex >= 0
                onClicked: root.startCapture(bindings.currentIndex)
            }

            HL.VguiButton {
                text: qsTr("Clear Key")
                enabled: !root.capturing && bindings.currentIndex >= 0
                onClicked: root.clearBinding()
            }
        }
    }

    function keysFor(bindings, command) {
        return Object.keys(bindings).filter(key => bindings[key] === command)
    }

    function refresh() {
        const current = Object.assign({}, keyBindings, changes)
        for (let index = 0; index < actions.count; ++index) {
            const keys = keysFor(current, actions.get(index).command)
            const primary = keys.length ? Key.keynumToString(Number(keys[0])) : ""
            actions.setProperty(index, "key", index === captureIndex ? "…" : primary)
            actions.setProperty(index, "alternate", keys.length > 1 ? Key.keynumToString(Number(keys[1])) : "")
        }
    }

    function reset() {
        captureIndex = -1
        changes = ({})
        refresh()
    }

    function restoreDefaults() {
        const config = cmds.scripts["default.cfg"]
        if (!config)
            return

        const defaults = {}
        for (const key of Object.keys(keyBindings))
            defaults[key] = null

        for (const line of config.split("\n")) {
            const [operation, name, command] = cmds.tokenizeString(line)
            if (operation !== "bind" || !name || !command)
                continue
            const key = Key.stringToKeynum(name)
            if (key !== null)
                defaults[key] = command
        }
        changes = defaults
        refresh()
    }

    function focusBindings() {
        bindings.forceActiveFocus()
    }

    function startCapture(index) {
        if (index < 0)
            return
        captureIndex = index
        focusBindings()
        refresh()
    }

    function cancelCapture() {
        if (!capturing)
            return
        captureIndex = -1
        refresh()
    }

    function captureKey(key) {
        if (!Key.keyNames.some(entry => entry.keyNum === key))
            return
        const command = actions.get(captureIndex).command
        const current = Object.assign({}, keyBindings, changes)
        if (current[key] !== command) {
            const keys = keysFor(current, command)
            if (keys.length >= 2) {
                for (const oldKey of keys)
                    changes[oldKey] = null
            }
            changes[key] = command
        }
        cancelCapture()
    }

    function clearBinding() {
        if (bindings.currentIndex < 0)
            return
        const command = actions.get(bindings.currentIndex).command
        const current = Object.assign({}, keyBindings, changes)
        for (const key of keysFor(current, command))
            changes[key] = null
        focusBindings()
        refresh()
    }

    function apply() {
        const pending = changes
        reset()
        for (const key of Object.keys(pending)) {
            const previous = keyBindings[key]
            const command = pending[key]
            if (previous === command)
                continue
            if (keysDown[key] && previous?.startsWith("+"))
                cmds.command = `-${previous.substring(1)} ${key}\n`
            const name = Key.keynumToString(Number(key))
            if (command)
                cmds.bind(["bind", name, command])
            else
                cmds.unbind(["unbind", name])
        }
    }
}
