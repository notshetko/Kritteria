import QtQuick
import qs.modules.common

// Backwards-compatible surface adapter.
// All live backdrop blur is owned by Hyprland; this QML item only supplies tint.
Item {
    id: root

    property real cardRadius: 0
    property real topLeftRadius: cardRadius
    property real topRightRadius: cardRadius
    property real bottomRightRadius: cardRadius
    property real bottomLeftRadius: cardRadius
    property color tint: "transparent"
    property bool glassEnabled: true
    property bool fullscreenSurface: false
    property real tintStrength: 0.18

    // Compatibility properties. The compositor, not QML, handles blur geometry.
    property real flareLeft: 0
    property real flareRight: 0
    property real hangLeft: 0
    property real hangRight: 0
    property int edge: 0

    readonly property real materialAlpha: Math.max(
        0,
        Math.min(1, root.tint.a * root.tintStrength)
    )
    readonly property bool materialVisible: root.glassEnabled
        && (Config.options?.background?.widgets?.glass?.enable ?? false)
        && root.materialAlpha > 0.005

    FrostedGlass {
        anchors.fill: parent
        materialEnabled: root.materialVisible
        tint: root.tint
        tintOpacity: root.tintStrength
        cardRadius: root.cardRadius
        topLeftRadius: root.topLeftRadius
        topRightRadius: root.topRightRadius
        bottomRightRadius: root.bottomRightRadius
        bottomLeftRadius: root.bottomLeftRadius

        flareLeft: root.flareLeft
        flareRight: root.flareRight
        hangLeft: root.hangLeft
        hangRight: root.hangRight
        edge: root.edge
    }
}
