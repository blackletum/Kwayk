// SPDX-License-Identifier: GPL-3.0-or-later

pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import Kwayk.Mods.HL as HL

HL.VguiTab {
    id: root

    readonly property bool choosing: resolution.popup.visible || windowMode.choosing
                                     || antialiasing.choosing || antialiasingQuality.choosing || shadowQuality.choosing

    readonly property var resolutionPresets: [
        [640, 480], [800, 600], [1024, 768], [1152, 864], [1280, 600], [1280, 720], [1280, 768],
        [1280, 800], [1280, 960], [1280, 1024], [1360, 768], [1366, 768], [1400, 1050],
        [1440, 900], [1600, 900], [1680, 1050], [1920, 1080]
    ]

    property var resolutions: []

    property var changes: ({})

    component ChoiceRow: RowLayout {
        id: row

        required property string label
        required property string setting
        required property var choices
        readonly property bool choosing: selector.popup.visible

        Layout.fillWidth: true
        spacing: 10

        HL.VguiLabel {
            Layout.preferredWidth: 152
            text: row.label
        }

        HL.VguiComboBox {
            id: selector

            Layout.fillWidth: true
            Layout.maximumWidth: 220
            Accessible.name: row.label
            model: row.choices
            currentIndex: {
                const value = root.valueFor(row.setting)
                if (row.setting === "v_fullscreen")
                    return value === 0 ? 0 : 1
                return Number.isInteger(value) && value >= 0 && value < count ? value : count - 1
            }
            onActivated: index => root.stage(row.setting, index)
        }

        Item { Layout.fillWidth: true }
    }

    title: qsTr("Display")

    Flickable {
        id: viewport

        anchors.fill: parent
        anchors.margins: 1
        clip: true
        contentWidth: width
        contentHeight: form.implicitHeight + 32
        flickableDirection: Flickable.VerticalFlick
        boundsBehavior: Flickable.StopAtBounds

        ScrollBar.vertical: HL.VguiScrollBar { id: scrollBar }

        ColumnLayout {
            id: form

            x: 16
            y: 16
            width: Math.max(0, viewport.width - 32 - (scrollBar.size < 1 ? scrollBar.width : 0))
            spacing: 8

            HL.VguiSection {
                Layout.fillWidth: true
                text: qsTr("Video")
            }

            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                HL.VguiLabel {
                    id: resolutionLabel
                    Layout.preferredWidth: 152
                    text: qsTr("Render Resolution")
                }

                HL.VguiComboBox {
                    id: resolution

                    Layout.fillWidth: true
                    Layout.maximumWidth: 220
                    Accessible.name: resolutionLabel.text
                    model: root.resolutions.map(size => `${size[0]} × ${size[1]}`)
                    currentIndex: root.resolutionIndex(root.valueFor("v_width"), root.valueFor("v_height"))
                    onActivated: index => {
                        const size = root.resolutions[index]
                        root.changes = Object.assign({}, root.changes, { v_width: size[0], v_height: size[1] })
                    }
                }

                Item { Layout.fillWidth: true }
            }

            ChoiceRow {
                id: windowMode
                label: qsTr("Window Mode")
                setting: "v_fullscreen"
                choices: [qsTr("Windowed"), qsTr("Fullscreen")]
            }

            HL.VguiSection {
                Layout.fillWidth: true
                text: qsTr("Image")
            }

            Repeater {
                model: [
                    { label: qsTr("Brightness"), setting: "r_brightness", from: 0, to: 20, step: 1 },
                    { label: qsTr("Exposure"), setting: "r_exposure", from: 0, to: 20, step: 1 },
                    { label: qsTr("Contrast"), setting: "r_contrast", from: 0, to: 20, step: 1 },
                    { label: qsTr("Saturation"), setting: "r_saturation", from: 0, to: 20, step: 1 },
                    { label: qsTr("Field of View"), setting: "r_fov", from: 70, to: 130, step: 5 }
                ]

                RowLayout {
                    id: sliderRow
                    required property var modelData

                    Layout.fillWidth: true
                    spacing: 10

                    HL.VguiLabel {
                        Layout.preferredWidth: 152
                        text: sliderRow.modelData.label
                    }

                    HL.VguiSlider {
                        Layout.fillWidth: true
                        Layout.maximumWidth: 220
                        Accessible.name: sliderRow.modelData.label
                        from: sliderRow.modelData.from
                        to: sliderRow.modelData.to
                        stepSize: sliderRow.modelData.step
                        snapMode: Slider.SnapAlways
                        tickCount: (to - from) / stepSize + 1
                        value: root.valueFor(sliderRow.modelData.setting)
                        onMoved: root.stage(sliderRow.modelData.setting, value)
                    }

                    HL.VguiLabel {
                        Layout.minimumWidth: 32
                        horizontalAlignment: Text.AlignRight
                        text: root.valueFor(sliderRow.modelData.setting)
                    }

                    Item { Layout.fillWidth: true }
                }
            }

            HL.VguiSection {
                Layout.fillWidth: true
                text: qsTr("Graphics Effects")
            }

            ChoiceRow {
                id: antialiasing
                label: qsTr("Antialiasing")
                setting: "r_antialiasing"
                choices: [qsTr("Off"), "SSAA", "MSAA", qsTr("Progressive AA")]
            }

            ChoiceRow {
                id: antialiasingQuality
                label: qsTr("Antialiasing Quality")
                setting: "r_antialiasingquality"
                choices: [qsTr("Medium"), qsTr("High"), qsTr("Very High")]
            }

            ChoiceRow {
                id: shadowQuality
                label: qsTr("Shadow Map Quality")
                setting: "r_shadowmapquality"
                choices: [qsTr("Low"), qsTr("Medium"), qsTr("High"), qsTr("Very High"), qsTr("Ultra")]
            }

            GridLayout {
                Layout.fillWidth: true
                columns: 2

                Repeater {
                    model: [
                        { label: "FXAA", setting: "r_fxaa" },
                        { label: qsTr("HDR Bloom and Tonemapping"), setting: "r_hdrbloomtonemap" },
                        { label: qsTr("Ambient Occlusion"), setting: "r_ambientocclusion" },
                        { label: qsTr("Dithering"), setting: "r_dithering" },
                        { label: qsTr("Decals"), setting: "r_decals" },
                        { label: qsTr("Dynamic Shadows"), setting: "r_dynamicshadows" }
                    ]

                    HL.VguiCheckBox {
                        required property var modelData

                        Layout.fillWidth: true
                        text: modelData.label
                        checked: root.valueFor(modelData.setting) !== 0
                        onToggled: root.stage(modelData.setting, checked ? 1 : 0)
                    }
                }
            }
        }
    }

    function valueFor(name) {
        return changes[name] ?? Number(vars.vars[name]?.value ?? 0)
    }

    function stage(name, value) {
        changes = Object.assign({}, changes, { [name]: value })
    }

    function resolutionIndex(width, height) {
        return resolutions.findIndex(size => size[0] === width && size[1] === height)
    }

    function reset() {
        changes = ({})
        const width = valueFor("v_width")
        const height = valueFor("v_height")
        resolutions = resolutionPresets
        if (width > 0 && height > 0 && resolutionIndex(width, height) < 0)
            resolutions = resolutionPresets.concat([[width, height]])
    }

    function apply() {
        for (const name of Object.keys(changes))
            vars.val = { name, value: changes[name] }
        reset()
    }
}
