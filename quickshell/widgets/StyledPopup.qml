import QtQuick
import Quickshell
import qs.config

PopupWindow {
    id: root

    required property Item anchorItem
    default property alias contentData: content.data

    property real rounding: Theme.sizes.rounding
    property real padding: Theme.sizes.inner_margin * 2

    readonly property real popupWidth: contentRect.implicitWidth + padding * 2
    readonly property real popupHeight: contentRect.implicitHeight + padding * 2

    implicitWidth: popupWidth + (popupWidth % 2)
    implicitHeight: visible ? popupHeight + (popupHeight % 2) : 1

    color: "transparent"

    property point shift
    Component.onCompleted: {
        shift = anchorItem.mapToItem(null, anchorItem.x, anchorItem.y);
    }

    component Anim: PropertyAnimation {
        duration: 240
        easing.type: Easing.InOutSine
    }
    Behavior on implicitHeight { Anim {} }
    Behavior on implicitWidth { Anim {} }

    anchor {
        item: root.anchorItem
        rect {
            x: anchorItem.width / 2
            y: Theme.sizes.height - shift.y + 2
        }
        edges: Edges.Top
        gravity: Edges.Bottom
    }

    Item {
        id: background
        anchors.fill: parent

        Rectangle {
            anchors.fill: parent
            color: Theme.colors.bg
            radius: root.rounding

            border.width: 1
            border.color: Theme.colors.sep
        }
    }

    Rectangle {
        id: contentRect

        anchors {
            top: parent.top
            left: parent.left
            margins: root.padding
        }

        color: "transparent"

        clip: true

        implicitWidth: content.childrenRect.width
        implicitHeight: content.childrenRect.height

        Item {
            id: content
            anchors.centerIn: parent
        }
    }
}
