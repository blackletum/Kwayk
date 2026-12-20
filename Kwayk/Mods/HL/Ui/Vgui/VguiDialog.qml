// SPDX-License-Identifier: GPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Templates as T

T.Dialog {
    id: control

    property bool closeButtonVisible: true
    property bool moveable: true
    property bool sizeable: true
    property url icon
    property int minimumWidth: -1
    property int minimumHeight: -1
    property int maximumWidth: 16777215
    property int maximumHeight: 16777215

    readonly property int contentMinimumWidth: Math.ceil(Math.max(
        implicitBackgroundWidth + leftInset + rightInset,
        implicitContentWidth + leftPadding + rightPadding,
        implicitHeaderWidth,
        implicitFooterWidth + leftPadding + rightPadding))
    readonly property int contentMinimumHeight: Math.ceil(Math.max(
        implicitBackgroundHeight + topInset + bottomInset,
        implicitContentHeight + topPadding + bottomPadding
            + (implicitHeaderHeight > 0 ? implicitHeaderHeight + spacing : 0)
            + (implicitFooterHeight > 0 ? implicitFooterHeight + spacing : 0)))
    readonly property int effectiveMinimumWidth: minimumWidth < 0 ? contentMinimumWidth : minimumWidth
    readonly property int effectiveMinimumHeight: minimumHeight < 0 ? contentMinimumHeight : minimumHeight

    font: VguiScheme.font
    modal: true
    dim: true
    focus: true
    padding: 8
    spacing: 8
    closePolicy: Popup.CloseOnEscape
    parent: Overlay.overlay
    popupType: Popup.Item
    clip: true

    implicitWidth: clampWidth(contentMinimumWidth)
    implicitHeight: clampHeight(contentMinimumHeight)

    background: Rectangle {
        id: bg
        implicitWidth: 200
        implicitHeight: 100
        color: VguiScheme.controlBg

        VguiBevel {
            anchors.fill: parent
        }

        Item {
            id: gripLayer
            z: 10000
            visible: control.sizeable
            enabled: control.sizeable

            Component.onCompleted: control.placeGrips()

            ResizeGrip {
                x: 15
                y: 0
                width: Math.max(0, parent.width - 30)
                height: 5
                mw: 0
                mh: -1
            }
            ResizeGrip {
                x: 15
                y: parent.height - 5
                width: Math.max(0, parent.width - 30)
                height: 5
                mw: 0
                mh: 1
            }
            ResizeGrip {
                x: 0
                y: 15
                width: 5
                height: Math.max(0, parent.height - 30)
                mw: -1
                mh: 0
            }
            ResizeGrip {
                x: parent.width - 5
                y: 15
                width: 5
                height: Math.max(0, parent.height - 30)
                mw: 1
                mh: 0
            }
            ResizeGrip {
                x: 0
                y: 0
                width: 15
                height: 15
                mw: -1
                mh: -1
            }
            ResizeGrip {
                x: parent.width - 15
                y: 0
                width: 15
                height: 15
                mw: 1
                mh: -1
            }
            ResizeGrip {
                x: 0
                y: parent.height - 15
                width: 15
                height: 15
                mw: -1
                mh: 1
            }
            ResizeGrip {
                x: parent.width - 15
                y: parent.height - 15
                width: 15
                height: 15
                mw: 1
                mh: 1
            }
        }
    }

    header: Item {
        implicitHeight: 28
        implicitWidth: 120

        DragHandler {
            id: captionDrag
            enabled: control.moveable
            target: null
            acceptedButtons: Qt.LeftButton

            property real startX: 0
            property real startY: 0

            onActiveChanged: {
                if (active) {
                    startX = control.x
                    startY = control.y
                }
            }

            onTranslationChanged: {
                if (!active)
                    return
                control.x = startX + translation.x
                control.y = startY + translation.y
            }
        }

        Image {
            id: titleIcon
            visible: control.icon.toString().length > 0
            x: 8
            width: 16
            height: 16
            anchors.verticalCenter: parent.verticalCenter
            source: control.icon
            smooth: false
            mipmap: false
            fillMode: Image.PreserveAspectFit
        }

        Text {
            id: titleLabel
            x: titleIcon.visible ? titleIcon.x + titleIcon.width + 4 : 8
            width: Math.max(0, parent.width - x - (closeBtn.visible ? closeBtn.width + 12 : 8))
            anchors.verticalCenter: parent.verticalCenter
            text: control.title
            font: control.font
            color: control.enabled ? VguiScheme.titleText : VguiScheme.titleDimText
            elide: Text.ElideRight
        }

        AbstractButton {
            id: closeBtn

            visible: control.closeButtonVisible
            width: 18
            height: 18
            anchors.right: parent.right
            anchors.rightMargin: 8
            anchors.verticalCenter: parent.verticalCenter
            focusPolicy: Qt.NoFocus
            hoverEnabled: true
            onClicked: control.reject()

            background: Rectangle {
                color: VguiScheme.controlBg

                VguiBevel {
                    anchors.fill: parent
                    sunken: closeBtn.down
                }
            }

            contentItem: Canvas {
                id: closeMark
                anchors.fill: parent
                anchors.margins: 4
                antialiasing: false

                property color strokeColor: {
                    if (!closeBtn.enabled)
                        return VguiScheme.disabledText1
                    if (closeBtn.hovered || closeBtn.down)
                        return VguiScheme.brightBaseText
                    return VguiScheme.borderBright
                }

                onStrokeColorChanged: requestPaint()
                onWidthChanged: requestPaint()
                onHeightChanged: requestPaint()

                onPaint: {
                    const ctx = getContext("2d")
                    ctx.reset()
                    if (width < 2 || height < 2)
                        return
                    ctx.strokeStyle = closeMark.strokeColor
                    ctx.lineWidth = 1
                    ctx.beginPath()
                    ctx.moveTo(0.5, 0.5)
                    ctx.lineTo(width - 0.5, height - 0.5)
                    ctx.moveTo(width - 0.5, 0.5)
                    ctx.lineTo(0.5, height - 0.5)
                    ctx.stroke()
                }
            }
        }
    }

    onWidthChanged: {
        let w = clampWidth(width)
        if (width !== w)
            width = w
    }

    onHeightChanged: {
        let h = clampHeight(height)
        if (height !== h)
            height = h
    }

    function clampWidth(w) {
        return Math.round(Math.min(control.maximumWidth, Math.max(control.effectiveMinimumWidth, w)))
    }

    function clampHeight(h) {
        return Math.round(Math.min(control.maximumHeight, Math.max(control.effectiveMinimumHeight, h)))
    }

    function placeGrips() {
        const p = bg.parent
        if (!p)
            return
        gripLayer.parent = p
        gripLayer.anchors.fill = p
        gripLayer.z = 10000
    }

    component ResizeGrip: MouseArea {
        required property int mw
        required property int mh

        hoverEnabled: true
        preventStealing: true
        cursorShape: {
            if (mw !== 0 && mh !== 0)
                return (mw === mh) ? Qt.SizeFDiagCursor : Qt.SizeBDiagCursor
            if (mw !== 0)
                return Qt.SizeHorCursor
            return Qt.SizeVerCursor
        }

        property real pressX: 0
        property real pressY: 0
        property real startX: 0
        property real startY: 0
        property real startW: 0
        property real startH: 0

        onPressed: function(mouse) {
            const p = mapToItem(control.parent, mouse.x, mouse.y)
            pressX = p.x
            pressY = p.y
            startX = control.x
            startY = control.y
            startW = control.width
            startH = control.height
        }

        onPositionChanged: function(mouse) {
            if (!pressed)
                return
            const p = mapToItem(control.parent, mouse.x, mouse.y)
            const dx = p.x - pressX
            const dy = p.y - pressY
            let cw = startW
            let ch = startH
            if (mw !== 0)
                cw = control.clampWidth(startW + dx * mw)
            if (mh !== 0)
                ch = control.clampHeight(startH + dy * mh)
            control.width = cw
            control.height = ch
            if (mw < 0)
                control.x = startX + startW - cw
            if (mh < 0)
                control.y = startY + startH - ch
        }
    }

    Component.onCompleted: placeGrips()
}
