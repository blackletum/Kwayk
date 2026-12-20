// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Text {
    id: control

    property bool highlighted: false

    font: VguiScheme.font
    color: {
        if (!control.enabled)
            return VguiScheme.disabledText1
        if (control.highlighted)
            return VguiScheme.brightControlText
        return VguiScheme.controlText
    }
    horizontalAlignment: Text.AlignLeft
    verticalAlignment: Text.AlignVCenter
    elide: Text.ElideRight
}
