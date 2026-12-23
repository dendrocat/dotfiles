import QtQuick
import QtQuick.Controls
import qs.config

RoundButton {
    id: root
    hoverEnabled: true

	property real hPadding: Theme.sizes.buttonPadding
	property real vPadding: Theme.sizes.buttonPadding

    radius: Theme.sizes.rounding

    property color color: "transparent"
    property color hoveredColor: Theme.colors.on_bg
    property color textColor: Theme.colors.fg

	property int size: Theme.font.sizes.normal

    font.pixelSize: root.size

	opacity: enabled ? 1 : 0.5

    property alias border: back.border

    background: Rectangle {
		id: back
        anchors.fill: parent
        color: root.hovered ? root.hoveredColor : root.color
        radius: root.radius

        border.color: Theme.colors.sep
        border.width: 2
    }

    contentItem: StyledText {
		anchors.centerIn: parent
		topPadding: root.vPadding
		leftPadding: root.hPadding
		rightPadding: root.hPadding
		bottomPadding: root.vPadding

        text: root.text
        color: root.textColor

        font.pixelSize: root.font.pixelSize

        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}
