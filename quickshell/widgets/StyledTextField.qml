import QtQuick
import QtQuick.Controls
import qs.config

TextField {
    id: root

    property real size: Theme.font.sizes.normal

    color: Theme.colors.fg
    selectedTextColor: Colors.pallete.on_primary
    placeholderTextColor: Colors.pallete.on_secondary_fixed_variant
    selectionColor: Theme.colors.fg

	property color backgroundColor: Theme.colors.on_bg

	property int radius: Theme.sizes.rounding

    property int hPadding: root.radius
    property int vPadding: Theme.sizes.inner_margin
    leftPadding: hPadding
    rightPadding: hPadding
    topPadding: vPadding
    bottomPadding: vPadding

    property alias border: back.border

    font {
        family: Theme.font.family.normal
        pixelSize: root.size
        hintingPreference: Font.PreferFullHinting
    }
    wrapMode: TextEdit.Wrap

    background: Rectangle {
        id: back
        color: root.backgroundColor
        radius: root.radius

        border {
            color: Theme.colors.sep
            width: 2
        }

        Behavior on border.color { ColorAnim {} }
    }

    component ColorAnim: ColorAnimation {
        duration: 500
        easing.type: Easing.InExpo
    }
    Behavior on color { ColorAnim {} }
}
