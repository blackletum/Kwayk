// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    readonly property real edge: 640 - 16

    readonly property real scaleTo: Math.min(width / 640, height / 480) * scaleFactor
    readonly property int places: Math.min(12, Math.floor((height / scaleTo - 100 - 122) / 50) + 1)
    property real now: 0

    anchors.fill: parent

    // a model, not an array: the delegates move smoothly
    ListModel {
        id: entries
    }

    Connections {
        target: player

        function onAmmoPickedUp(type, count) {
            const owner = player.viewModel.weapons.find(next => next.ammoType === type || next.ammo2Type === type)
            const icon = owner.ammoType === type ? owner.ammoIcon : owner.ammo2Icon
            root.add("640hud7.png", icon, 0, 0, count)
        }

        function onWeaponPickedUp(item) {
            const weapon = player.viewModel.findWeapon(item)
            root.add(weapon.weaponSprite, weapon.weaponRect, 0, item, 0)
        }

        function onItemPickedUp(icon) {
            root.add("640hud2.png", icon, 10, 0, 0)
        }
    }

    Item {
        width: 640
        height: 480

        anchors.right: parent.right
        anchors.bottom: parent.bottom

        scale: root.scaleTo
        transformOrigin: Item.BottomRight

        Repeater {
            model: entries

            Item {
                id: entry

                required property int index
                required property string sprite
                required property rect icon
                required property real margin
                required property int item
                required property int count
                required property real end

                readonly property real brightness: Math.min(255, (end - root.now) / 3.2 * 255)
                readonly property bool ready: !item || !!player?.viewModel.findWeapon(item).hasAmmo

                y: 480 - 122 - 50 * index
                Behavior on y {
                    NumberAnimation {
                        duration: 200
                        easing.type: Easing.OutQuad
                    }
                }

                Game.HudSprite {
                    id: iconSprite
                    x: root.edge - entry.icon.width - entry.margin
                    sprite: entry.sprite
                    rect: entry.icon
                    color: entry.ready ? Game.Defs.hudAmber : Game.Defs.hudRed
                    brightness: entry.brightness
                }

                // white: the layer gives the shape
                Text {
                    visible: entry.count > 0
                    x: iconSprite.x - 14 - width
                    text: entry.count
                    font.family: "Trebuchet MS"
                    font.bold: true
                    font.pixelSize: 16
                    color: "white"

                    layer.enabled: visible
                    layer.textureSize: Qt.size(width * root.scaleTo, height * root.scaleTo)
                    layer.smooth: true
                    layer.effect: ShaderEffect {
                        readonly property color color: Game.Defs.hudAmber
                        readonly property real brightness: entry.brightness
                        fragmentShader: Qt.resolvedUrl("shaders/hudsprite.frag.qsb")
                    }
                }
            }
        }
    }

    function add(sprite, icon, margin, item, count) {
        if (!visible)
            return

        while (entries.count >= places)
            entries.remove(0)
        entries.append({ sprite: sprite, icon: icon, margin: margin, item: item, count: count, end: time + 5 })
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
