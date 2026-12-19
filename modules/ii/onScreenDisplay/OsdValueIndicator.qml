import qs.modules.common
import qs.modules.common.widgets
import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets

Item {
    id: root
    required property real value
    required property string icon
    required property string name
    property bool rotateIcon: false
    property bool scaleIcon: false
    property alias from: valueProgressBar.from
    property alias to: valueProgressBar.to
    property color surfaceColor: Qt.rgba(Appearance.colors.colUiBackground.r, Appearance.colors.colUiBackground.g, Appearance.colors.colUiBackground.b, 0.20)
    property color glassTint: root.surfaceColor
    property color iconBackgroundColor: Appearance.colors.colSecondaryContainer
    property color iconColor: Appearance.colors.colOnSecondaryContainer
    property color sliderHighlightColor: Appearance.colors.colPrimary
    property color sliderTrackColor: Appearance.colors.colSecondaryContainer
    property color sliderHandleColor: Appearance.colors.colPrimary
    property color sliderDotColor: Appearance.m3colors.m3onSecondaryContainer
    property color sliderDotColorHighlighted: Appearance.m3colors.m3onPrimary
    property color valueBackgroundColor: Appearance.colors.colTertiaryContainer
    property color valueColor: Appearance.colors.colOnTertiaryContainer

    implicitWidth: Appearance.sizes.osdWidth + 4 * Appearance.sizes.elevationMargin + 80
    implicitHeight: valueIndicator.implicitHeight + 2 * Appearance.sizes.elevationMargin

    Rectangle {
        id: valueIndicator
        WindowGlass {
            anchors.fill: parent
            glassEnabled: root.surfaceColor.a > 0
            cardRadius: parent?.radius ?? 0
            tint: root.glassTint
        }
        anchors {
            fill: parent
            margins: Appearance.sizes.elevationMargin
        }
        radius: Appearance.rounding.full
        color: root.surfaceColor
        implicitWidth: valueRow.implicitWidth
        implicitHeight: valueRow.implicitHeight

        RowLayout { 
            id: valueRow
            anchors.fill: parent
            anchors.margins: 6
            spacing: 8

            Rectangle {
                id: iconBg
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignVCenter
                width: 40
                radius: height / 2
                color: root.iconBackgroundColor

                MaterialSymbol {
                    id: iconSymbol
                    anchors.centerIn: parent
                    color: root.iconColor
                    renderType: Text.QtRendering
                    text: root.icon
                    iconSize: 25
                    rotation: 180 * (root.rotateIcon ? value : 0)

                    Behavior on iconSize {
                        animation: Appearance.animation.elementMoveEnter.numberAnimation.createObject(this)
                    }
                    Behavior on rotation {
                        animation: Appearance.animation.elementMoveEnter.numberAnimation.createObject(this)
                    }
                }
            }

            StyledSlider {
                id: valueProgressBar
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignVCenter
                configuration: StyledSlider.Configuration.M
                stopIndicatorValues: []
                value: root.value
                highlightColor: root.sliderHighlightColor
                trackColor: root.sliderTrackColor
                handleColor: root.sliderHandleColor
                dotColor: root.sliderDotColor
                dotColorHighlighted: root.sliderDotColorHighlighted
            }

            Rectangle {
                id: valueTextBg
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignVCenter
                width: 46
                radius: height / 2
                color: root.valueBackgroundColor

                StyledText { 
                    id: valueText
                    anchors.centerIn: parent
                    color: root.valueColor
                    font.pixelSize: Appearance.font.pixelSize.normal
                    font.features: { "tnum": 1 }
                    font.letterSpacing: 0.2
                    text: Math.round(root.value * 100)
                }
            }
        }
    }
}