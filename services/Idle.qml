pragma Singleton
import qs.modules.common
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

/**
 * Keeps the session awake through zwp_idle_inhibitor_v1.
 * The persisted value is restored once the state file is available.
 */
Singleton {
    id: root

    property bool inhibit: false

    function syncFromPersistent() {
        root.inhibit = Persistent.states.idle.inhibit;
    }

    Component.onCompleted: {
        if (Persistent.ready)
            root.syncFromPersistent();
    }

    Connections {
        target: Persistent
        function onReadyChanged() {
            if (Persistent.ready)
                root.syncFromPersistent();
        }
    }

    function toggleInhibit(active = null) {
        if (active !== null) {
            root.inhibit = active;
        } else {
            root.inhibit = !root.inhibit;
        }
        Persistent.states.idle.inhibit = root.inhibit;
    }

    IpcHandler {
        target: "idle"

        function status(): string {
            return root.inhibit ? "on" : "off";
        }

        function enable(): void {
            root.toggleInhibit(true);
        }

        function disable(): void {
            root.toggleInhibit(false);
        }

        function toggle(): void {
            root.toggleInhibit();
        }
    }

    IdleInhibitor {
        id: idleInhibitor
        enabled: root.inhibit

        // The inhibitor is attached to this surface. Keep it mapped and
        // non-interactive, but out of the compositor's layout calculations.
        window: PanelWindow {
            visible: true
            implicitWidth: 1
            implicitHeight: 1
            color: "transparent"
            exclusionMode: ExclusionMode.Ignore
            WlrLayershell.layer: WlrLayer.Background
            WlrLayershell.namespace: "quickshell:idleInhibitor"
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

            anchors {
                right: true
                bottom: true
            }

            mask: Region {
                item: null
            }
        }
    }
}