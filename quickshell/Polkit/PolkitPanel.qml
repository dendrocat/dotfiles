import QtQuick
import Quickshell

import qs.widgets
import qs.services
import qs.config

Scope {

    Loader {
        active: PolkitService.active
        sourceComponent: PanelWindow {
            anchors.bottom: true
            margins.top: -implicitHeight

            color: "transparent"
            focusable: true

			property real padding: 3 * Theme.sizes.inner_margin
            implicitWidth: content.implicitWidth + 2 * Theme.sizes.rounding + 2 * padding
            implicitHeight: content.implicitHeight + 2 * padding

            Item {
                id: background
                anchors.fill: parent

                Rectangle {
                    id: rect
                    anchors.fill: parent
                    anchors.leftMargin: Theme.sizes.rounding
                    anchors.rightMargin: Theme.sizes.rounding
                    topLeftRadius: Theme.sizes.rounding
                    topRightRadius: Theme.sizes.rounding

                    color: Theme.colors.bg
                }

                RoundCorner {
                    id: leftCorner
                    anchors {
                        left: parent.left
                        right: rect.left
                        bottom: parent.bottom
                    }
                    corner: RoundCorner.CornerEnum.BottomRight
                    implicitSize: Theme.sizes.rounding
                    color: Theme.colors.bg
                }
                RoundCorner {
                    id: rightCorner
                    anchors {
                        left: rect.right
                        right: parent.right
                        bottom: parent.bottom
                    }
                    corner: RoundCorner.CornerEnum.BottomLeft
                    implicitSize: Theme.sizes.rounding
                    color: Theme.colors.bg
                }
            }
            PolkitContent {
                id: content
                anchors.centerIn: parent
            }
        }
    }
}
