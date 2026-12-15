import QtQuick
import qs.widgets
import qs.services
import qs.config

MouseArea {
	id: root
	property int size: Theme.sizes.inner_height
	hoverEnabled: true

	implicitHeight: size
	implicitWidth: size

    CircularProgress {
        value: Resources.cpu.percentage
		size: root.size

        Icon {
            anchors.centerIn: parent
            icon: "memory_alt"
        }
    }

    StyledTooltip {
		side: StyledTooltip.WindowSide.Left
        anchorItem: root
        visible: root.containsMouse

        StyledText {
            anchors.centerIn: parent
            text: `${(Resources.cpu.percentage * 100).toFixed(2)} %`
        }
    }
}
