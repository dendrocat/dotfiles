pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.services
import qs.config

Scope {
    id: root

    IdleInhibitor {
        enabled: true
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
			case "lowBrightneess": BrightnessService.low(); break;
			case "lock": SessionService.lock(); break;
			case "suspend": SessionService.suspend(); break;
			case "restoreBrightness": BrightnessService.restore(); break;
			default: console.log(`Unknown action: ${action}`)
        }
    }

    Variants {
        model: [
            { timeout: Config.idle.lowBrightness,	action: "lowBrightneess", returnAction: "restoreBrightness" },
			{ timeout: Config.idle.lock,			action: "lock" },
			{ timeout: Config.idle.sleep,			action: "sleep" }
        ]

        delegate: IdleMonitor {
            required property var modelData

            timeout: modelData.timeout
            onIsIdleChanged: root.handleIdle(isIdle ? modelData.action : modelData.returnAction)
        }
    }
}
