// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Volley {
    name: "single"
    sequenceName: "attack1_open"
    eventShot: 6
    shots: 1

    function shoot() {
        throwBall(monster.modelItem.rightHand)
    }
}
