import QtQuick

// True translucent material. No wallpaper file, screenshot, or QML texture capture.
// Hyprland supplies the live backdrop blur for this surface, clipped by this item alpha.
Item {
    id: root
    // Compatibility only: old call sites may pass this, but it is never sampled.
    property Item blurSource: null
    property real cardRadius: 30
    property real topLeftRadius: cardRadius
    property real topRightRadius: cardRadius
    property real bottomRightRadius: cardRadius
    property real bottomLeftRadius: cardRadius
    property color tint: "#242531"
    property real tintOpacity: 0.26
    property real trackX: 0
    property real trackY: 0
    property real flareLeft: 0
    property real flareRight: 0
    property real hangLeft: 0
    property real hangRight: 0
    property int edge: 0

    readonly property real materialAlpha: Math.max(0, Math.min(1, root.tintOpacity * root.tint.a))

    Rectangle {
        anchors.fill: parent
        radius: root.cardRadius
        topLeftRadius: root.topLeftRadius
        topRightRadius: root.topRightRadius
        bottomRightRadius: root.bottomRightRadius
        bottomLeftRadius: root.bottomLeftRadius
        antialiasing: true
        color: Qt.rgba(root.tint.r, root.tint.g, root.tint.b, root.materialAlpha)
    }

}
