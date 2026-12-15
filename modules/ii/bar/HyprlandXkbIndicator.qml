import QtQuick
import QtQuick.Layouts
import qs.services
import qs.modules.common
import qs.modules.common.widgets

// Indicador de distribución de teclado. Clic izquierdo = siguiente distribución.
Loader {
    id: root

    property bool vertical: false
    property color color: Appearance.colors.colOnSurfaceVariant
    // Se mantienen por compatibilidad con quien los asigne desde la barra
    property color contentColor: Appearance.colors.colOnLayer0
    property bool contentColorOverridden: false

    sourceComponent: Item {
        implicitWidth: layoutCodeText.implicitWidth + 8
        implicitHeight: layoutCodeText.implicitHeight + 6

        StyledText {
            id: layoutCodeText
            anchors.centerIn: parent
            horizontalAlignment: Text.AlignHCenter
            text: HyprlandXkb.currentLayoutCode
            font.pixelSize: Appearance.font.pixelSize.small
            color: root.contentColorOverridden ? root.contentColor : root.color
            animateChange: true
        }

        TapHandler {
            acceptedButtons: Qt.LeftButton
            onTapped: HyprlandXkb.switchNext()
        }
    }
}
