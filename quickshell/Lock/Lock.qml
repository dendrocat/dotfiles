pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.services

Scope {
	id: root
	readonly property LockContext context: LockContext {
		onUnlocked: {
			SessionService.unlock();
		}
	}

    property Component sessionLockSurface: WlSessionLockSurface {
        id: lockSurface
        color: "transparent"

        Loader {
            active: SessionService.locked
			anchors.fill: parent
            sourceComponent: LockSurface {
                context: root.context
            }
        }
    }

    WlSessionLock {
        id: lock
        surface: root.sessionLockSurface
        locked: SessionService.locked
    }
}
