pragma Singleton

import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property bool locked: false
    function lock() {
        root.locked = true;
    }
    function unlock() {
        root.locked = false;
    }

    function suspend() {
        lock();
        Quickshell.execDetached(["systemctl", "suspend"]);
    }

    function logout() {
        Quickshell.execDetached(["hyprctl", "dispatch", "hl.dsp.exit()"]);
    }
    function shutdown() {
        Quickshell.execDetached(["shutdown", "now"]);
    }
    function reboot() {
        Quickshell.execDetached(["systemctl", "reboot"]);
    }

    IpcHandler {
        target: "session"

        function lock() : void { root.lock(); }
        function suspend() : void { root.suspend(); }
        function logout() : void { root.logout(); }
        function shutdown() : void { root.shutdown(); }
        function reboot() : void { root.reboot(); }
    }
}
