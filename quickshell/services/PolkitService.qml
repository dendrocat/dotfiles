pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Polkit

Singleton {
    id: root
    property alias agent: polkitAgent
    property alias active: polkitAgent.isActive
    readonly property AuthFlow flow: polkitAgent.flow

    readonly property bool responseVisible: PolkitService.flow?.responseVisible ?? false
    readonly property string prompt: {
		const input = root.flow?.inputPrompt.trim() ?? "";
		const cleaned = input.endsWith(':') ? input.slice(0, -1) : input;
		return cleaned || "Password";
    }
    readonly property string message: {
		const msg = root.flow?.message.trim() ?? " ";
		const cleaned = msg.endsWith(":") ? msg.slice(0, -1) : msg;
		return cleaned;
    }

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
