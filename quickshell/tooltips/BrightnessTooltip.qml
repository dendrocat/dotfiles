import QtQuick
import qs.widgets
import qs.services

StyledTooltip {
    id: root

    side: StyledTooltip.WindowSide.Center

    StyledText {
        id: value
		anchors.centerIn: parent
		width: metrics.width
		horizontalAlignment: Text.AlignHCenter
		text: `${Math.round(BrightnessService.brightness * 100)}%`
    }

	TextMetrics {
		id: metrics
		
		text: "000%"
		font {
			family: value.font.family
			pixelSize: value.font.pixelSize
		}
	}
}
