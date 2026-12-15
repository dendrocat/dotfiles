import QtQuick
import QtQuick.Layouts
import qs.widgets
import qs.services
import qs.config

StyledTooltip {
    id: root

    side: StyledTooltip.WindowSide.Center

    ColumnLayout {
        id: layout
        anchors.centerIn: parent

        StyledText {
            text: `Battery ${BatteryService.battery?.device.model ?? ""}`
        }

        Rectangle {
            Layout.fillWidth: true
            color: Theme.colors.sep
            implicitHeight: 1
        }

        StyledText {
            text: `Empty in ${DateTime.formatSecondsTime(BatteryService.timeToEmpty)}`
            visible: BatteryService.isOnBattery
        }
        StyledText {
            text: `Full in ${DateTime.formatSecondsTime(BatteryService.timeToFull)}`
            visible: BatteryService.isPlugged
        }
        StyledText {
            text: `Usage: ${BatteryService.energyRate.toFixed(2)} W`
        }
        StyledText {
            text: `Condition: ${BatteryService.health.toFixed(2)} %`
        }
    }
}
