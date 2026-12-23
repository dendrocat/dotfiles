pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland

Singleton {
    id: root

    property string layout: "Eng";
	property string fullLayout: "English (US)"

    Connections {
        target: Hyprland;
        function onRawEvent(event: HyprlandEvent) {
            if (event.name !== "activelayout") return;

            const data = event.data;
            root.fullLayout = data.slice(data.indexOf(",") + 1);
			root.layout = root.fullLayout.slice(0, 3)
        }
    }
}
