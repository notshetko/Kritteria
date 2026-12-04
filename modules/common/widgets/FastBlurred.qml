import QtQuick

// Compatibility surface for existing widget masks.
// It does not capture, sample, or blur an image.
// Hyprland applies native backdrop blur to the Quickshell layer behind this translucent tint.
Item {
    id: root

    property Item blurSource: null
    property real cardRadius: 30
    property color tint: "white"
    property real tintOpacity: 0.15
    property real blurRadius: 32
    property real trackX: 0
    property real trackY: 0

    Rectangle {
        anchors.fill: parent
        radius: root.cardRadius
        antialiasing: true
        border.width: 0
        color: root.tint
        opacity: Math.max(0, Math.min(1, root.tintOpacity))
    }
}
