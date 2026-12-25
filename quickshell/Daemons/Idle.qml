pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Services.Mpris
import Quickshell.Wayland
import qs.services
import qs.config

Scope {
    id: root

	property bool inhibit: false
    property bool somePlaying: Mpris.players.values.some(p => p.isPlaying)

    IdleInhibitor {
        enabled: root.inhibit || root.somePlaying
        window: PanelWindow {
            implicitWidth: 0
            implicitHeight: 0
            color: "transparent"
            mask: Region {}
        }
    }

    function handleIdle(action): void {
        if (!action) return;

        switch (action) {
			case "lowBrightness": BrightnessService.low(); break;
			case "restoreBrightness": BrightnessService.restore(); break;
			case "lock": SessionService.lock(); break;
			case "suspend": SessionService.suspend(); break;
			default: console.warn(`Unknown action: ${action}`);
        }
    }

    Variants {
        model: [
            { timeout: Config.idle.lowBrightness,	action: "lowBrightness", returnAction: "restoreBrightness" },
            { timeout: Config.idle.lock,			action: "lock" },
            { timeout: Config.idle.suspend,			action: "suspend" }
        ]

        delegate: IdleMonitor {
            required property var modelData

            timeout: modelData.timeout
			respectInhibitors: true
            onIsIdleChanged: root.handleIdle(isIdle ? modelData.action : modelData.returnAction)
        }
    }
}
