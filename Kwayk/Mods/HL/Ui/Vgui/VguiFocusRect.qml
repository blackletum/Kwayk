// SPDX-License-Identifier: GPL-3.0-or-later

import QtQuick

Canvas {
    id: root

    property bool active: false
    property color lineColor: VguiScheme.borderSelection

    visible: active
    antialiasing: false

    onWidthChanged: requestPaint()
    onHeightChanged: requestPaint()
    onVisibleChanged: if (visible) requestPaint()
    onActiveChanged: if (active) requestPaint()

    onPaint: {
        if (width < 2 || height < 2)
            return
        const ctx = getContext("2d")
        ctx.reset()
        ctx.strokeStyle = root.lineColor
        ctx.lineWidth = 1
        ctx.setLineDash([1, 1])
        ctx.strokeRect(0.5, 0.5, width - 1, height - 1)
    }
}
