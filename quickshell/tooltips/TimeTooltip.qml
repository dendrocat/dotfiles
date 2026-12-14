import qs.widgets
import qs.services

StyledTooltip {
    id: root

    side: StyledTooltip.WindowSide.Right

    StyledText {
        id: text
		anchors.centerIn: parent
        text: DateTime.long_date
    }
}
