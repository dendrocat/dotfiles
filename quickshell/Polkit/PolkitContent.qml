import QtQuick
import QtQuick.Layouts
import qs.widgets
import qs.services

Item {
    id: root
	readonly property bool usePasswordChars: !PolkitService.flow?.responseVisible ?? true

	implicitWidth: 500
	implicitHeight: 200

    function submit() {
		console.log(input.text)
        PolkitService.submit(input.text);
    }

    Keys.onPressed: e => {
        if (e.key === Qt.Key_Escape)
            PolkitService.cancel();
    }

    ColumnLayout {
		anchors.fill: parent
        StyledText {
			Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
            text: "Test title"
        }

        StyledTextField {
            id: input
			Layout.fillWidth: true
            focus: true
			enabled: !PolkitService.checking
			placeholderText: PolkitService.flow?.inputPrompt ?? "Password"
			echoMode: root.usePasswordChars ? TextInput.Password : TextInput.Normal
            onAccepted: root.submit()
        }
    }

	Connections {
		target: PolkitService
		function onCheckingChanged() {
			console.log(PolkitService.checking)
		}
	}
}
