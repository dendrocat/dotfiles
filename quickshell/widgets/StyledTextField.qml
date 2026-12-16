import QtQuick
import QtQuick.Controls
import qs.config

TextField {
	id: root

	selectedTextColor: Theme.colors.fg
	placeholderTextColor: Theme.colors.on_bg
	selectionColor: Theme.colors.on_bg

	font {
		family: Theme.font.family.normal
		pixelSize: Theme.font.sizes.small
		hintingPreference: Font.PreferFullHinting
	}
	wrapMode: TextEdit.Wrap
}
