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
        value: Resources.memory.percentage
		size: root.size

        Icon {
            anchors.centerIn: parent
            icon: "memory"
        }
    }

    StyledTooltip {
		side: StyledTooltip.WindowSide.Right
        anchorItem: root
        visible: root.containsMouse

        StyledText {
            anchors.centerIn: parent
            text: `${Resources.kBToGB(Resources.memory.used).toFixed(2)} GiB`
        }
    }
}
