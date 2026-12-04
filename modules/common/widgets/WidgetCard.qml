import QtQuick
import qs.modules.common

Rectangle {
    id: root
    required property var widget
    property bool blurred: Config.options.background.widgets.blurWidgets
    property bool shadowed: Config.options.background.widgets.shadow
    property color tint: Appearance.colors.colLayer1
    property real tintOpacity: 0.48
    property bool glass: true

    radius: Appearance.rounding?.verylarge ?? 30
    color: root.widget?.configEntryName === "resources"
        && root.glass && Config.options.background.widgets.glass.enable
        ? Qt.rgba(root.tint.r, root.tint.g, root.tint.b, root.tint.a * root.tintOpacity)
        : Appearance.colors.colPrimaryContainer

    StyledRectangularShadow {
        target: root
        z: -2
        visible: root.shadowed
    }
}
