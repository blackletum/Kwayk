// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

import Kwayk.Mods.HL as Game

Item {
    id: root

    property var selected: null
    readonly property var openSlot: selected ? slotOf(selected) : null

    anchors.fill: parent

    visible: selected

    Item {
        width: 640
        height: 480

        anchors.left: parent.left
        anchors.top: parent.top

        scale: Math.min(parent.width / 640, parent.height / 480) * scaleFactor
        transformOrigin: Item.TopLeft

        Row {
            x: 10
            y: 10
            spacing: 5

            Repeater {
                model: player?.viewModel.slots ?? []

                Item {
                    id: slot

                    required property var modelData
                    required property int index
                    readonly property bool open: modelData === root.openSlot

                    width: open ? 170 : 20
                    height: 20

                    // bucket1…bucket5
                    Game.HudSprite {
                        sprite: "640hud7.png"
                        rect: Qt.rect(168 + 20 * (slot.index % 3), 72 + 20 * Math.floor(slot.index / 3), 20, 20)
                    }

                    Column {
                        y: 20
                        spacing: 5

                        Repeater {
                            model: slot.modelData.weapons.filter(weapon => player.items & weapon.item)

                            Item {
                                id: entry

                                required property var modelData
                                readonly property bool picked: modelData === root.selected
                                readonly property bool ready: modelData.hasAmmo

                                width: slot.open ? 170 : 20
                                height: slot.open ? 45 : 20

                                Game.HudFill {
                                    visible: !slot.open
                                    width: 20
                                    height: 20
                                    color: entry.ready ? Game.Defs.hudAmber : Game.Defs.hudRed
                                    brightness: entry.ready ? 128 : 96
                                }

                                Game.HudSprite {
                                    visible: slot.open
                                    sprite: entry.picked ? entry.modelData.weaponSelectedSprite : entry.modelData.weaponSprite
                                    rect: entry.modelData.weaponRect
                                    color: entry.picked || entry.ready ? Game.Defs.hudAmber : Game.Defs.hudRed
                                    brightness: entry.picked ? 255 : entry.ready ? 192 : 128
                                }

                                // selection
                                Game.HudSprite {
                                    visible: entry.picked
                                    sprite: "640hud3.png"
                                    rect: Qt.rect(0, 180, 170, 45)
                                }

                                Game.AmmoBar {
                                    visible: slot.open && entry.modelData.maxAmmo > 0
                                    x: 10
                                    fraction: (Math.max(0, entry.modelData.clip) + entry.modelData.ammo)
                                              / (entry.modelData.clipSize + entry.modelData.maxAmmo)
                                }

                                Game.AmmoBar {
                                    visible: slot.open && entry.modelData.maxAmmo2 > 0
                                    x: 35
                                    fraction: entry.modelData.ammo2 / entry.modelData.maxAmmo2
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    function command(name) {
        if (!player || !canSelect())
            return

        if (name.startsWith("slot"))
            selectSlot(parseInt(name.slice(4)))
        else
            selectNext(name === "invnext" ? 1 : -1)
    }

    function selectSlot(number) {
        const slot = player.viewModel.slots.find(candidate => candidate.number === number)
        const weapons = slot ? slot.weapons.filter(weapon => player.weaponReady(weapon)) : []
        if (!weapons.length) {
            selected = null
            return
        }

        if (slot === openSlot) {
            selected = weapons[(weapons.indexOf(selected) + 1) % weapons.length]
            return
        }

        if (weapons.length === 1) {
            selected = null
            player.weaponSelect = weapons[0].item
            return
        }

        selected = weapons[0]
    }

    function selectNext(step) {
        const weapons = player.viewModel.weapons
        const count = weapons.length
        const start = selected ?? player.viewModel.current
        const from = start ? weapons.indexOf(start) + step : (step > 0 ? 0 : count - 1)
        for (let i = 0; i < count; ++i) {
            const next = weapons[((from + step * i) % count + count) % count]
            if (player.weaponReady(next)) {
                selected = next
                return
            }
        }
        selected = null
    }

    function slotOf(weapon) {
        return player.viewModel.slots.find(slot => slot.weapons.includes(weapon)) ?? null
    }

    function canSelect() {
        return currentState === gameState && player.health > 0 && (player.items & Game.Defs.itSuit)
                && !player.weaponHolstered()
    }

    function update() {
        if (!selected)
            return

        if (!canSelect()) {
            clear()
            return
        }

        if (playerController.button0) {
            player.weaponSelect = selected.item
            selected = null
            playerController.releaseAttack()
        }
    }

    function clear() {
        selected = null
    }
}
