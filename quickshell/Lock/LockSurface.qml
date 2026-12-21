pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.widgets
import qs.services
import qs.config
import qs.Statusbar

Item {
    id: root
    required property LockContext context

    property color backgroundColor: Colors.lerp(Theme.colors.on_bg, "transparent", 0.55)
    property int buttonHPadding: 5
    property int buttonVPadding: 10
    property int buttonIconSize: 20
	property var buttonBorder: QtObject {
		property color color: Theme.colors.sep
		property int width: 1
	}

    Item {
        id: background
        anchors.fill: parent
        Image {
            id: wallpaper
            anchors.fill: parent
            visible: false

            source: Colors.image
            fillMode: Image.PreserveAspectCrop
        }

        ShaderEffectSource {
            id: wallpaperTexture
            anchors.fill: parent
            visible: false
            sourceItem: wallpaper
            live: false
        }

        MultiEffect {
            anchors.fill: parent
            source: wallpaperTexture
            blurEnabled: true
            blur: 0.3
        }
    }

    StyledTextField {
        id: input

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 10

        radius: implicitHeight
        implicitWidth: 400

        size: Theme.font.sizes.largest
        horizontalAlignment: Text.AlignHCenter

        color: Theme.colors.fg
        backgroundColor: Colors.lerp(Theme.colors.on_bg, "transparent", 0.7)

        border {
            color: Colors.lerp(Theme.colors.sep, "transparent", 0.5)
        }

        cursorDelegate: Item {}

        onAccepted: {
            root.context.tryUnlock(input.text);
        }
        echoMode: TextInput.Password
    }

    ColumnLayout {
        id: time
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -parent.height * 0.2
        spacing: -10

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            text: DateTime.longTime
            size: 110

            weight: Font.ExtraBold
            style: Text.Raised
            styleColor: Theme.colors.bg
        }

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            text: DateTime.longDate.charAt(0).toUpperCase() + DateTime.longDate.slice(1)
            size: 30

            weight: Font.ExtraBold
            style: Text.Raised
            styleColor: Theme.colors.bg
        }
    }

    Item {
        id: status
        anchors.left: parent.left
        anchors.bottom: parent.bottom

        implicitWidth: statusBack.implicitWidth
        implicitHeight: statusBack.implicitHeight

        Item {
            id: statusBack
            implicitWidth: leftRect.implicitWidth + Theme.sizes.edge
            implicitHeight: leftRect.implicitHeight + Theme.sizes.rounding

            Rectangle {
                id: leftRect
                anchors.left: parent.left
                anchors.bottom: parent.bottom

                implicitWidth: statusItems.implicitWidth + Theme.sizes.margin
                implicitHeight: statusItems.implicitHeight + Theme.sizes.inner_margin
                color: root.backgroundColor
            }

            RoundCorner {
                anchors.top: parent.top
                anchors.left: parent.left

                corner: RoundCorner.CornerEnum.BottomLeft
                implicitSize: Theme.sizes.rounding
                color: root.backgroundColor
            }

            BarEdge {
                anchors.right: parent.right
                anchors.bottom: parent.bottom

                edgeHeight: leftRect.implicitHeight
                edgeWidth: Theme.sizes.edge

                side: BarEdge.Side.BottomLeft
                color: root.backgroundColor
            }
        }

        RowLayout {
            id: statusItems
            anchors.centerIn: parent
            anchors.horizontalCenterOffset: -Theme.sizes.edge / 4
            anchors.verticalCenterOffset: Theme.sizes.rounding / 2

            implicitHeight: Theme.sizes.height
            spacing: Theme.sizes.spacing

            Battery {}

            Item {
                id: language

                implicitHeight: languageText.implicitHeight + Theme.sizes.inner_margin
                implicitWidth: languageText.implicitWidth + 3 * Theme.sizes.inner_margin

                Rectangle {
                    anchors.fill: parent
                    radius: parent.implicitHeight
                    color: Colors.lerp(Theme.colors.on_bg, "transparent", 0.1)
                }

                StyledText {
                    id: languageText
                    anchors.centerIn: parent
                    text: HyprKb.fullLayout
                }
            }
        }
    }

    Item {
        id: powers
        anchors.right: parent.right
        anchors.bottom: parent.bottom

        implicitWidth: powersBack.implicitWidth
        implicitHeight: powersBack.implicitHeight

        Item {
            id: powersBack
            implicitWidth: rightRect.implicitWidth + Theme.sizes.edge * 1.5
            implicitHeight: rightRect.implicitHeight + Theme.sizes.rounding

            Rectangle {
                id: rightRect
                anchors.right: parent.right
                anchors.bottom: parent.bottom

                implicitWidth: powerButtons.implicitWidth + Theme.sizes.margin
                implicitHeight: powerButtons.implicitHeight + Theme.sizes.inner_margin
                color: root.backgroundColor
            }

            RoundCorner {
                anchors.top: parent.top
                anchors.right: parent.right

                corner: RoundCorner.CornerEnum.BottomRight
                implicitSize: Theme.sizes.rounding
                color: root.backgroundColor
            }

            BarEdge {
                anchors.left: parent.left
                anchors.bottom: parent.bottom

                edgeHeight: rightRect.implicitHeight
                edgeWidth: Theme.sizes.edge * 1.5

                side: BarEdge.Side.BottomRight
                color: root.backgroundColor
            }
        }

        RowLayout {
            id: powerButtons
            anchors.centerIn: parent
            anchors.horizontalCenterOffset: Theme.sizes.edge / 2
            anchors.verticalCenterOffset: Theme.sizes.rounding / 2

            spacing: Theme.sizes.spacing

			Repeater {
				model: ["logout", "bedtime", "power_settings_new", "cached"]

				StyledButton {
					id: powerButton
					required property var modelData
					padding: root.buttonHPadding
					contentItem: Icon {
						anchors.centerIn: parent
						icon: powerButton.modelData
						size: root.buttonIconSize
					}
					border.color: root.buttonBorder.color
					border.width: root.buttonBorder.width
				}
			}
        }
    }

	Connections {
		target: root.context
		function onFailed() {
			input.text = ""
		}
	}

    Component.onCompleted: {
        input.forceActiveFocus();
    }
}
