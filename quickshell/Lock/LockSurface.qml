pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import Quickshell
import qs.widgets
import qs.services
import qs.config
import qs.Statusbar

Item {
    id: root
    required property LockContext context

    property color backgroundDimColor: Colors.lerp(Theme.colors.bg, "transparent", 0.8)
    property color panelBackgroundColor: Colors.lerp(Theme.colors.on_bg, "transparent", 0.55)
    property color inputBackgroundColor: Colors.lerp(Theme.colors.on_bg, "transparent", 0.7)
    property color inputBorderColor: Colors.lerp(Theme.colors.sep, "transparent", 0.5)

    property real edgeWidth: Theme.sizes.edge * 1.1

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
            colorization: 1.0
            colorizationColor: root.backgroundDimColor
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
        backgroundColor: root.inputBackgroundColor
        border.color: root.inputBorderColor

        cursorDelegate: Item {}

        onAccepted: {
            root.context.tryUnlock(input.text);
        }
        echoMode: TextInput.Password
    }

    Rectangle {
        id: welcome
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: input.top
        anchors.bottomMargin: 10

        implicitHeight: welcomeRow.implicitHeight + 2 * Theme.sizes.inner_margin
        implicitWidth: welcomeRow.implicitWidth + 4 * Theme.sizes.inner_margin
        radius: implicitHeight

        color: root.panelBackgroundColor
        border.color: root.inputBorderColor
        border.width: 2

        RowLayout {
            id: welcomeRow
            anchors.centerIn: parent
            spacing: 0
            StyledText {
                text: `С возращением, `
                font.weight: Font.ExtraBold
            }
            StyledText {
                text: Utils.capitalize(Quickshell.env("USER"))
                font.weight: Font.ExtraBold
                color: Colors.pallete.inverse_primary
            }
        }
    }

    Item {
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -parent.height * 0.2

        implicitHeight: time.implicitHeight + 2 * Theme.sizes.margin
        implicitWidth: metrics.width + 2 * Theme.sizes.margin

        TextMetrics {
            id: metrics
            text: "00:00:00"
            font.family: Theme.font.family.normal
            font.pixelSize: 160
            font.weight: Font.ExtraBold
        }

        ColumnLayout {
            id: time
            anchors.fill: parent
            spacing: -30

            StyledText {
                id: timeText
                Layout.alignment: Qt.AlignHCenter
                text: DateTime.longTime
                size: 160

                weight: Font.ExtraBold
                style: Text.Raised
                styleColor: Theme.colors.bg
            }

            StyledText {
                Layout.alignment: Qt.AlignHCenter
                text: Utils.capitalize(DateTime.longDate)
                size: 40

                weight: Font.ExtraBold
                style: Text.Raised
                styleColor: Theme.colors.bg
            }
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
            implicitWidth: leftRect.implicitWidth + leftEdge.implicitWidth
            implicitHeight: leftRect.implicitHeight + leftCorner.implicitSize

            Rectangle {
                id: leftRect
                anchors.left: parent.left
                anchors.bottom: parent.bottom

                implicitWidth: statusItems.implicitWidth + Theme.sizes.margin * 1.5
                implicitHeight: statusItems.implicitHeight + 2 * Theme.sizes.inner_margin
                color: root.panelBackgroundColor
            }

            RoundCorner {
                id: leftCorner
                anchors.top: parent.top
                anchors.left: parent.left

                corner: RoundCorner.CornerEnum.BottomLeft
                implicitSize: Theme.sizes.rounding
                color: root.panelBackgroundColor
            }

            BarEdge {
                id: leftEdge
                anchors.right: parent.right
                anchors.bottom: parent.bottom

                edgeHeight: leftRect.implicitHeight
                edgeWidth: root.edgeWidth

                side: BarEdge.Side.BottomLeft
                color: root.panelBackgroundColor
            }
        }

        RowLayout {
            id: statusItems
            anchors.centerIn: parent
            anchors.horizontalCenterOffset: -leftEdge.implicitWidth / 4
            anchors.verticalCenterOffset: leftCorner.implicitSize / 2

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
            implicitWidth: rightRect.implicitWidth + rightEdge.implicitWidth
            implicitHeight: rightRect.implicitHeight + rightCorner.implicitSize

            Rectangle {
                id: rightRect
                anchors.right: parent.right
                anchors.bottom: parent.bottom

                implicitWidth: powerButtons.implicitWidth + Theme.sizes.inner_margin
                implicitHeight: powerButtons.implicitHeight + 2 * Theme.sizes.inner_margin
                color: root.panelBackgroundColor
            }

            RoundCorner {
                id: rightCorner
                anchors.top: parent.top
                anchors.right: parent.right

                corner: RoundCorner.CornerEnum.BottomRight
                implicitSize: Theme.sizes.rounding
                color: root.panelBackgroundColor
            }

            BarEdge {
                id: rightEdge
                anchors.left: parent.left
                anchors.bottom: parent.bottom

                edgeHeight: rightRect.implicitHeight
                edgeWidth: root.edgeWidth

                side: BarEdge.Side.BottomRight
                color: root.panelBackgroundColor
            }
        }

        RowLayout {
            id: powerButtons
            anchors.centerIn: parent
            anchors.horizontalCenterOffset: rightEdge.implicitWidth / 4
            anchors.verticalCenterOffset: rightCorner.implicitSize / 2

            spacing: Theme.sizes.spacing

            Repeater {
                model: [
                    { icon: "bedtime",				fg: Theme.colors.fg,	clicked: () => SessionService.suspend() },
                    { icon: "logout",				fg: Theme.colors.fg,	clicked: () => SessionService.logout() },
                    { icon: "power_settings_new",	fg: Theme.colors.error, clicked: () => SessionService.shutdown() },
                    { icon: "cached",				fg: Theme.colors.error, clicked: () => SessionService.reboot() }
                ]

                StyledButton {
                    id: powerButton
                    required property var modelData
                    Layout.topMargin: -2
                    Layout.bottomMargin: -2
                    hPadding: 2
                    vPadding: -3.5
                    contentItem: Icon {
                        anchors.centerIn: parent
                        topPadding: powerButton.vPadding
                        leftPadding: powerButton.hPadding
                        rightPadding: powerButton.hPadding
                        bottomPadding: powerButton.vPadding

                        icon: powerButton.modelData.icon
                        color: powerButton.textColor
                        size: 21
                    }
                    border.width: 0

                    textColor: modelData.fg
                    hoveredColor: Colors.lerp(Theme.colors.on_bg, "transparent", 0.2)

                    onClicked: () => modelData.clicked()
                    onHoveredChanged: {
                        if (hovered)
                            return;
                        input.forceActiveFocus();
                    }
                }
            }
        }
    }

    Timer {
        id: colorTimer
        interval: 1000
        repeat: false
        running: false
        onTriggered: {
            input.color = Theme.colors.fg;
            input.border.color = root.inputBorderColor;
        }
    }

    Connections {
        target: root.context
        function onFailed() {
            input.text = "";
            input.color = Theme.colors.error;
            input.border.color = Theme.colors.error;
            colorTimer.restart();
        }
    }

    Component.onCompleted: {
        input.forceActiveFocus();
    }
}
