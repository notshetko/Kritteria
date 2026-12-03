import QtQuick

// Compositor-backed glass surface.
// This item only draws translucent color and rounded geometry.
// Hyprland owns the backdrop blur through layer rules. No QML capture,
// ShaderEffectSource, wallpaper sampling, FastBlur, masks, or text processing.
Item {
    id: root

    property color tint: "#242531"
    property real tintOpacity: 0.18
    property real cardRadius: 30
    property real topLeftRadius: cardRadius
    property real topRightRadius: cardRadius
    property real bottomRightRadius: cardRadius
    property real bottomLeftRadius: cardRadius
    property bool materialEnabled: true

    // Kept as inert compatibility inputs for older call sites.
    // They never trigger a capture or a second blur implementation.
    property Item blurSource: null
    property real trackX: 0
    property real trackY: 0
    property real flareLeft: 0
    property real flareRight: 0
    property real hangLeft: 0
    property real hangRight: 0
    property int edge: 0

    readonly property real effectiveTintOpacity: Math.max(
        0,
        Math.min(1, root.tintOpacity * root.tint.a)
    )

    Rectangle {
        anchors.fill: parent

        radius: root.cardRadius
        topLeftRadius: root.topLeftRadius
        topRightRadius: root.topRightRadius
        bottomRightRadius: root.bottomRightRadius
        bottomLeftRadius: root.bottomLeftRadius

        antialiasing: true
        border.width: 0
        visible: root.materialEnabled && root.effectiveTintOpacity > 0.005
        color: Qt.rgba(
            root.tint.r,
            root.tint.g,
            root.tint.b,
            root.effectiveTintOpacity
        )
    }
}
