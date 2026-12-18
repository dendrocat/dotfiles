import QtQuick
import QtQuick.Layouts
import qs.widgets
import qs.services
import qs.config

Item {
    id: root
    readonly property bool usePasswordChars: !PolkitService.responseVisible

    implicitWidth: 500
    implicitHeight: content.implicitHeight
	property real buttonWidth: 150

	function cancel() {
		PolkitService.cancel();
	}

    function submit() {
        PolkitService.submit(input.text);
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
			text: PolkitService.message
			font.pixelSize: Theme.font.sizes.small
			wrapMode: Text.Wrap
		}

        StyledTextField {
            id: input
            Layout.fillWidth: true
            size: Theme.font.sizes.larger

			color: Theme.colors.fg
			border {
				color: Theme.colors.on_bg
				width: 2
			}

            focus: true
            enabled: !PolkitService.checking

            placeholderText: PolkitService.prompt
            echoMode: root.usePasswordChars ? TextInput.Password : TextInput.Normal

            onAccepted: root.submit()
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
				hoveredColor: Colors.rgba(1, 0,0, 0.4)
            }

			Item { Layout.fillWidth: true }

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
		id: colorTimer
		interval: 1000
		repeat: false
		running: false
		onTriggered: {
			input.color = Theme.colors.fg
			input.border.color = Theme.colors.on_bg
		}
	}

    Connections {
        target: PolkitService.flow
        function onAuthenticationFailed() {
			input.color = Theme.colors.error
			input.border.color = Theme.colors.error
			colorTimer.restart();
        }
    }
}
