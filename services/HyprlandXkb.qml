pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import qs.modules.common

/**
 * Distribución de teclado activa en Hyprland (nombre + código) y
 * función para pasar a la siguiente. Solo Hyprland.
 */
Singleton {
    id: root

    property list<string> layoutCodes: []
    property var cachedLayoutCodes: ({})
    property string currentLayoutName: ""
    property string currentLayoutCode: ""
    property string baseLayoutFilePath: "/usr/share/X11/xkb/rules/base.lst"
    property bool needsLayoutRefresh: false

    // Pasa a la siguiente distribución en todos los teclados
    function switchNext() {
        if (layoutCodes.length <= 1) {
            console.warn("HyprlandXkb: solo hay una distribución configurada en Hyprland (kb_layout)");
            return;
        }
        switchProc.running = true;
    }

    onCurrentLayoutNameChanged: updateLayoutCode()

    function updateLayoutCode() {
        if (currentLayoutName.length === 0)
            return;

        if (cachedLayoutCodes.hasOwnProperty(currentLayoutName)) {
            currentLayoutCode = cachedLayoutCodes[currentLayoutName];
            return;
        }

        getLayoutProc.running = true;
    }

    Process {
        id: switchProc
        command: ["hyprctl", "switchxkblayout", "all", "next"]
        onExited: (exitCode, exitStatus) => {
            if (exitCode !== 0)
                console.warn("HyprlandXkb: switchxkblayout falló, código", exitCode);
        }
    }

    // Convierte el nombre largo que da Hyprland ("English (US)") en código ("us")
    Process {
        id: getLayoutProc
        command: ["cat", root.baseLayoutFilePath]

        stdout: StdioCollector {
            id: layoutCollector

            onStreamFinished: {
                const target = root.currentLayoutName;
                const lines = layoutCollector.text.split("\n");
                let section = "";
                let foundCode = "";

                for (const rawLine of lines) {
                    const line = rawLine.trim();
                    if (!line)
                        continue;

                    if (line.startsWith("!")) {
                        section = line.substring(1).trim();
                        continue;
                    }

                    if (section === "layout") {
                        const m = line.match(/^(\S+)\s+(.+)$/);
                        if (m && m[2].trim() === target) {
                            foundCode = m[1];
                            break;
                        }
                    } else if (section === "variant") {
                        // formato: "intl   us: English (US, intl., with dead keys)"
                        const m = line.match(/^(\S+)\s+(\S+):\s+(.+)$/);
                        if (m && m[3].trim() === target) {
                            foundCode = m[2];
                            break;
                        }
                    }
                }

                if (foundCode.length > 0) {
                    root.cachedLayoutCodes[target] = foundCode;
                    root.currentLayoutCode = foundCode;
                } else {
                    console.warn("HyprlandXkb: no se pudo resolver el código para", target);
                    root.currentLayoutCode = target;
                }
            }
        }
    }

    // Layouts disponibles y activo actual (al iniciar y tras recargar la config)
    Process {
        id: fetchLayoutsProc
        running: true
        command: ["hyprctl", "-j", "devices"]

        stdout: StdioCollector {
            id: devicesCollector

            onStreamFinished: {
                try {
                    const parsed = JSON.parse(devicesCollector.text);
                    const keyboard = parsed.keyboards.find(kb => kb.main === true) ?? parsed.keyboards[0];

                    if (!keyboard) {
                        console.warn("HyprlandXkb: no se encontró ningún teclado");
                        return;
                    }

                    root.layoutCodes = keyboard.layout.split(",");
                    root.currentLayoutName = keyboard.active_keymap;
                } catch (error) {
                    console.warn("HyprlandXkb: error leyendo hyprctl devices:", error);
                }
            }
        }
    }

    Connections {
        target: Hyprland

        function onRawEvent(event) {
            if (event.name === "activelayout") {
                if (root.needsLayoutRefresh) {
                    root.needsLayoutRefresh = false;
                    fetchLayoutsProc.running = true;
                }

                if (root.layoutCodes.length <= 1)
                    return;

                // data = "nombre-del-teclado,Nombre de la distribución"
                const comma = event.data.indexOf(",");
                if (comma < 0)
                    return;

                root.currentLayoutName = event.data.substring(comma + 1).trim();

                if (Config.options?.osk)
                    Config.options.osk.layout = root.currentLayoutName.split(" (")[0];
            } else if (event.name === "configreloaded") {
                root.needsLayoutRefresh = true;
                fetchLayoutsProc.running = true;
            }
        }
    }
}
