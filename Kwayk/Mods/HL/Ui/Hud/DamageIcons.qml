// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    readonly property real blinkTime: 1.6

    readonly property real scaleTo: Math.min(width / 640, height / 480) * scaleFactor

    readonly property var icons: ({
        poison: { sprite: "640hud8.png", x: 128 },
        acid: { sprite: "640hud8.png", x: 0 },
        freeze: { sprite: "640hud9.png", x: 64 },
        drown: { sprite: "640hud8.png", x: 64 },
        fire: { sprite: "640hud9.png", x: 128 },
        gas: { sprite: "640hud9.png", x: 0 },
        radiation: { sprite: "640hud9.png", x: 192 },
        shock: { sprite: "640hud8.png", x: 192 }
    })

    property real now: 0
    readonly property real blink: 255 * (1 - Math.abs(2 * (now % blinkTime) / blinkTime - 1))

    anchors.fill: parent

    // a model, not an array: the delegates move smoothly
    ListModel {
        id: entries
    }

    Connections {
        target: player

        function onDamaged(source, kind) {
            root.add(kind)
        }
    }

    Item {
        width: 640
        height: 480

        anchors.left: parent.left
        anchors.bottom: parent.bottom

        scale: root.scaleTo
        transformOrigin: Item.BottomLeft

        Repeater {
            model: entries

            Game.HudSprite {
                required property int index
                required property string kind
                required property real end

                x: 8
                y: 480 - 128 - 64 * index
                sprite: root.icons[kind].sprite
                rect: Qt.rect(root.icons[kind].x, 0, 64, 64)
                brightness: root.blink * Math.min(1, Math.max(0, end - root.now) / 1.5)

                Behavior on y {
                    NumberAnimation {
                        duration: 200
                        easing.type: Easing.OutQuad
                    }
                }
            }
        }
    }

    function add(kind) {
        if (!visible || !icons[kind])
            return

        for (let i = 0; i < entries.count; ++i) {
            if (entries.get(i).kind === kind) {
                entries.setProperty(i, "end", time + 2)
                return
            }
        }
        entries.insert(0, { kind: kind, end: time + 2 })
    }

    function update() {
        if (!visible) {
            clear()
            return
        }

        now = time
        for (let i = entries.count - 1; i >= 0; --i) {
            if (entries.get(i).end <= time)
                entries.remove(i)
        }
    }

    function clear() {
        if (entries.count)
            entries.clear()
    }
}
