import QtQuick
import QtQuick.Layouts
import qs.widgets
import qs.services
import qs.config

Item {
    id: root
    readonly property bool usePasswordChars: !PolkitService.responseVisible

    implicitWidth: 700
    implicitHeight: content.implicitHeight
    property real buttonWidth: 150

	property string message: ""
    property var messageQueue: []
    property string queuedMessage: ""
    property bool queuedMessageIsError: false

    function cancel() {
        PolkitService.cancel();
    }

    function submit() {
        PolkitService.submit(input.text);
    }

    function enqueueMessage(text: string, isError: bool) {
		if (text.length === 0) return;
        const last = root.messageQueue.length > 0
            ? root.messageQueue[root.messageQueue.length - 1].text
            : root.queuedMessage;
        if (text === last) return;

        root.messageQueue.push({ text: text, isError: isError });
        if (!messageTimer.running) root.nextMessage();
    }

    function nextMessage() {
        if (root.messageQueue.length === 0) {
            messageTimer.stop();
            return;
        }

        const next = root.messageQueue.shift();
        root.queuedMessage = next.text;
        root.queuedMessageIsError = next.isError;
        messageTimer.restart();
    }

    Keys.onPressed: e => {
        if (e.key === Qt.Key_Escape)
            root.cancel();
    }

    ColumnLayout {
        id: content
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right

        spacing: Theme.sizes.spacing

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: Theme.sizes.spacing
            Icon {
                icon: "lock"
                size: Theme.font.sizes.largest
            }
            StyledText {
                Layout.alignment: Qt.AlignVCenter
                text: "Authentication required"
                size: Theme.font.sizes.largest
            }
        }
        StyledText {
            id: message
            Layout.fillWidth: true
            text: root.message
            font.pixelSize: Theme.font.sizes.small
            wrapMode: Text.Wrap
            visible: root.message.length > 0
        }

        StyledTextField {
            id: input
            Layout.fillWidth: true
            size: Theme.font.sizes.larger

            color: Theme.colors.fg
            border {
                color: Theme.colors.on_bg
                width: 1
            }

            focus: true
            enabled: !PolkitService.checking

            placeholderText: PolkitService.prompt
            echoMode: root.usePasswordChars ? TextInput.Password : TextInput.Normal

            onAccepted: root.submit()
        }

        StyledText {
			Layout.topMargin: -content.spacing / 2
            Layout.fillWidth: true
            visible: text.length > 0

            text: root.queuedMessage
            size: Theme.font.sizes.smaller
			horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.Wrap

            color: root.queuedMessageIsError ? Theme.colors.error : Theme.colors.fg
        }

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            Layout.fillWidth: true

            StyledButton {
                implicitWidth: root.buttonWidth
                enabled: !PolkitService.checking

                text: "Cancel"
                size: Theme.font.sizes.larger
                onClicked: root.cancel()

                color: Colors.rgba(1, 0, 0, 0.1)
                hoveredColor: Colors.rgba(1, 0, 0, 0.4)
            }

            Item {
                Layout.fillWidth: true
            }

            StyledButton {
                implicitWidth: root.buttonWidth
                enabled: !PolkitService.checking

                text: "Submit"
                size: Theme.font.sizes.larger
                onClicked: root.submit()
            }
        }
    }

    Timer {
        id: messageTimer
        interval: 2000
        repeat: false
        onTriggered: root.nextMessage()
    }

    Timer {
        id: colorTimer
        interval: 1000
        repeat: false
        running: false
        onTriggered: {
            input.color = Theme.colors.fg;
            input.border.color = Theme.colors.on_bg;
        }
    }

    Connections {
        target: PolkitService
		function onMessageChanged() {
			if (PolkitService.message.length == 0) return;
			root.message = PolkitService.message;
		}
        function onSupplementaryMessageChanged() {
            root.enqueueMessage(PolkitService.supplementaryMessage, PolkitService.supplementaryIsError);
        }
	}
	Connections {
		target: PolkitService.flow
        function onAuthenticationFailed() {
            input.color = Theme.colors.error;
            input.border.color = Theme.colors.error;
            colorTimer.restart();
        }
    }

	Component.onCompleted: {
		root.message = PolkitService.message;
		root.enqueueMessage(PolkitService.supplementaryMessage, PolkitService.supplementaryIsError);
		input.forceActiveFocus();
	}
}
