// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property real fade: 0

    property real brightness: 100
    property var weapon: null
    property int clip: -1
    property int ammo: 0
    property int ammo2: 0

    anchors.fill: parent

    Item {
        width: 640
        height: 480

        anchors.right: parent.right
        anchors.bottom: parent.bottom

        scale: Math.min(parent.width / 640, parent.height / 480) * scaleFactor
        transformOrigin: Item.BottomRight

        Item {
            id: ammoRow
            visible: (root.weapon?.maxAmmo ?? 0) > 0

            readonly property rect icon: root.weapon?.ammoIcon ?? Qt.rect(0, 0, 0, 0)

            Game.Num {
                id: clipNum
                visible: root.clip >= 0
                x: 640 - 160 - ammoRow.icon.width
                y: 440
                digits: 3
                str: root.clip >= 0 ? root.clip : ""
                brightness: root.brightness
            }

            Game.HudFill {
                id: divider
                visible: root.clip >= 0
                x: clipNum.x + 70
                y: 440
                width: 2
                height: 24
                brightness: root.brightness
            }

            Game.Num {
                id: ammoNum
                x: root.clip >= 0 ? divider.x + 12 : 640 - 80 - ammoRow.icon.width
                y: 440
                digits: 3
                str: root.ammo
                brightness: root.brightness
            }

            Game.HudSprite {
                id: ammoIcon
                x: ammoNum.x + 60
                y: 462 - (root.weapon?.ammoIconBottom ?? 24)
                sprite: "640hud7.png"
                rect: ammoRow.icon
                brightness: root.brightness
            }
        }

        // 30 higher
        Item {
            id: ammo2Row
            visible: (root.weapon?.maxAmmo2 ?? 0) > 0 && root.ammo2 > 0

            readonly property rect icon: root.weapon?.ammo2Icon ?? Qt.rect(0, 0, 0, 0)

            Game.Num {
                id: ammo2Num
                x: 640 - 80 - ammo2Row.icon.width
                y: 410
                digits: 3
                str: root.ammo2
                brightness: root.brightness
            }

            Game.HudSprite {
                id: ammo2Icon
                x: ammo2Num.x + 60
                y: 432 - (root.weapon?.ammo2IconBottom ?? 24)
                sprite: "640hud7.png"
                rect: ammo2Row.icon
                brightness: root.brightness
            }
        }
    }

    function update() {
        if (!visible) {
            clear()
            return
        }

        const current = player.viewModel.current
        if (weapon && (current !== weapon || current.clip !== clip || current.ammo !== ammo || current.ammo2 !== ammo2))
            fade = 5
        fade = Math.max(0, fade - frameTime)

        weapon = current
        clip = current.clip
        ammo = current.ammo
        ammo2 = current.ammo2

        brightness = 100 + fade / 5 * 100
    }

    function clear() {
        weapon = null
        fade = 0
    }
}
