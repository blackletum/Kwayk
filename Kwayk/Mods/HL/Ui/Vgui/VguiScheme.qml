// SPDX-License-Identifier: GPL-3.0-or-later

pragma Singleton
import QtQuick

QtObject {
    readonly property color baseText: "#d8ded3"
    readonly property color brightBaseText: "#ffffff"
    readonly property color selectedText: "#ffffff"
    readonly property color dimBaseText: "#a0aa95"
    readonly property color labelDimText: "#a0aa95"
    readonly property color controlText: "#d8ded3"
    readonly property color brightControlText: "#c4b550"
    readonly property color disabledText1: "#75806f"
    readonly property color disabledText2: "#282e22"
    readonly property color dimListText: "#758666"

    readonly property color controlBg: "#4d533c"
    readonly property color controlDarkBg: "#5a6a50"
    readonly property color windowBg: "#3e4637"
    readonly property color selectionBg: "#958831"
    readonly property color selectionBg2: "#282e22"
    readonly property color listBg: "#3e4637"

    readonly property color titleText: "#ffffff"
    readonly property color titleDimText: "#889180"

    readonly property color sliderTick: "#7f8c7f"
    readonly property color sliderTrack: "#1f1f1f"

    readonly property color borderBright: "#889180"
    readonly property color borderDark: "#282e22"
    readonly property color borderSelection: "#000000"

    readonly property color checkBoxBg: "#333725"
    readonly property color checkBoxBorder: "#808365"
    readonly property color checkMark: "#e2e5c9"
    readonly property color checkBoxText: "#e2b442"

    readonly property font font: Qt.font({
        family: "Tahoma",
        pixelSize: 12,
        weight: 200
    })
}
