import QtQuick
import QtQuick.Layouts
import qs.widgets
import qs.services
import qs.config

StyledTooltip {
    id: root

    side: StyledTooltip.WindowSide.Right

    readonly property bool noConnected: BluetoothService.connectedDevices.length === 0

    ColumnLayout {
        id: layout
        anchors.centerIn: parent

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            text: {
                if (root.noConnected) return "No connected devices";
                return `${BluetoothService.connectedDevices.length} devices`;
            }
        }

        Rectangle {
            Layout.fillWidth: true
            color: Theme.colors.sep
            implicitHeight: 1
            visible: !root.noConnected
        }

        StyledText {
            text: {
				const deviceStrings = BluetoothService.connectedDevices.map((d, idx) => {
					const charge = d.batteryAvailable ? `(${Math.round(d.battery * 100)} %)` : ''
					return `${String(idx + 1).padStart(2, ' ')}. ${d.name} ${charge}`
				});
                return deviceStrings.join("\n");
            }
            visible: !root.noConnected
        }
    }
}
