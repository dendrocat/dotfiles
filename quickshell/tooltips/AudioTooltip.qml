import QtQuick
import QtQuick.Layouts
import qs.widgets
import qs.services

StyledTooltip {
    id: root

    required property var node

    side: StyledTooltip.WindowSide.Center

    RowLayout {
		anchors.centerIn: parent

        StyledText {
            id: name
            text: `${AudioService.readableName(root.node)}`
        }

		StyledText {
			id: volume
			Layout.preferredWidth: metrics.width
			width: metrics.width
			horizontalAlignment: Text.AlignRight
			text: `${Math.round(AudioService.volume(root.node) * 100)}%`
		}

		TextMetrics {
			id: metrics
			text: "000%"
			font {
				family: volume.font.family
				pixelSize: volume.font.pixelSize
			}
		}
    }
}
