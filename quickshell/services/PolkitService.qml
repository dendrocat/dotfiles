pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Polkit

Singleton {
    id: root
    property alias agent: polkitAgent
    property alias active: polkitAgent.isActive
    readonly property AuthFlow flow: polkitAgent.flow

    readonly property bool responseVisible: root.flow?.responseVisible ?? false
    readonly property bool supplementaryIsError: root.flow?.supplementaryIsError ?? false
    function clean(s): string {
		if (!s) return "";
        const trimmed = s.trim();
        return trimmed.endsWith(':') ? trimmed.slice(0, -1) : trimmed;
    }
    readonly property string prompt: clean(root.flow?.inputPrompt) || "Password"
	readonly property string message: clean(root.flow?.message);
    readonly property string supplementaryMessage: clean(root.flow?.supplementaryMessage)

    property bool checking: false

    function cancel() {
        if (!root.flow) return;
        flow.cancelAuthenticationRequest();
        root.checking = false;
    }

    function submit(pass: string) {
        if (!root.flow || root.checking) return;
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
