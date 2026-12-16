pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Polkit

Singleton {
    id: root
    property alias agent: polkitAgent
    property alias active: polkitAgent.isActive

    property alias flow: polkitAgent.flow

    property bool checking: false

    function cancel() {
        flow.cancelAuthenticationRequest();
    }

    function submit(pass: string) {
        flow.submit(pass);
        root.checking = true;
    }

    Connections {
        target: root.flow
        function onAuthenticationFailed() {
            root.checking = false;
        }
    }

    PolkitAgent {
        id: polkitAgent
        onAuthenticationRequestStarted: {
            root.checking = false;
        }
    }
}
