// Adapted from Quake, original code Copyright (C) 1996-2001 Id Software, Inc.
// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../../Controls" as C

Item {
    id: root

    readonly property var currentMod: {
        if (listView.currentIndex < 0 || listView.currentIndex >= modSystem.mods.length)
            return null;
        return modSystem.mods[listView.currentIndex];
    }

    Image {
        source: Qt.resolvedUrl("../../../Assets/images/qplaque.png")
        x: 16
        y: 4
    }

    Image {
        source: Qt.resolvedUrl("../../../Assets/images/p_mods.png")
        x: 160 - implicitWidth / 2
        y: 4
    }

    ListView {
        id: listView

        x: 70
        y: 40

        width: 110
        height: 176 - y

        contentWidth: width - 8

        boundsBehavior: Flickable.StopAtBounds
        boundsMovement: Flickable.StopAtBounds

        clip: true

        model: modSystem.mods
        delegate: C.Label {
            width: ListView.view.width
            required property var modelData
            text: modelData.name
        }

        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onPressed: enter()
            onPositionChanged: (mouse) => {
                const index = listView.indexAt(listView.contentX + mouse.x, listView.contentY + mouse.y);
                if (index < 0)
                    return;
                listView.currentIndex = index;
            }
        }
    }

    Column {
        id: infoPanel

        visible: root.currentMod !== null
        x: 190
        y: 40
        width: 120
        spacing: 4
        clip: true

        C.Label {
            text: root.currentMod?.version ? ("v" + root.currentMod.version) : ""
            light: true
            visible: text.length > 0
        }

        C.Label {
            text: "Active"
            light: true
            visible: root.currentMod?.running ?? false
        }

        C.Label {
            width: parent.width
            wrap: true
            text: root.currentMod?.description ?? ""
            light: true
            visible: text.length > 0
        }
    }

    C.Label {
        visible: listView.count === 0
        text: "No mods"
        light: true
        x: 70
        y: 40
    }

    C.Label {
        text: "Escape: Back"
        light: true
        x: 16
        y: 200 - implicitHeight
    }

    C.Label {
        text: "Enter: Select"
        light: true
        x: 320 - implicitWidth
        y: 200 - implicitHeight
        visible: listView.count > 0
    }

    C.Label {
        text: "\r"
        visible: listView.count > 0
        x: 62
        y: listView.currentItem ? 40 + listView.currentItem.y - listView.contentY : 0

        SequentialAnimation on opacity {
            loops: Animation.Infinite
            NumberAnimation { from: 0; to: 1; duration: 250 }
            NumberAnimation { from: 1; to: 0; duration: 250 }
        }
    }

    function enter() {
        const mod = root.currentMod;
        if (!mod)
            return;

        menu2Sound.stop();
        menu2Sound.play();

        if (!modSystem.start(mod.id))
            return;

        stackView.popToIndex(0, StackView.Immediate);
    }

    function processInput() {
        if (currentKey === Qt.Key_Up) {
            if (listView.count === 0)
                return;
            menu1Sound.stop();
            menu1Sound.play();
            listView.decrementCurrentIndex();
            return
        }

        if (currentKey === Qt.Key_Down) {
            if (listView.count === 0)
                return;
            menu1Sound.stop();
            menu1Sound.play();
            listView.incrementCurrentIndex();
            return;
        }

        if (currentKey === Qt.Key_Return) {
            enter();
            return;
        }

        if (currentKey === Qt.Key_Escape) {
            stackView.pop();
            return;
        }
    }
}
