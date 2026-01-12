import QtQuick
import QtQuick.Layouts
import "../../../components" as Components
import "../../../"
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Components.SlidePanelTrigger {
    id: root

    property var selectedItem: null

    readonly property var menuHandle: (selectedItem && selectedItem.hasMenu) ? selectedItem.menu : null

    signal menuRequested
    property int trayHoverCount: 0
    readonly property bool trayHovered: trayHoverCount > 0

    property bool panelHovered: false
    readonly property bool showTray: hovered || trayHovered || panelHovered
    readonly property int pad: 8
    readonly property int chevronSize: 18
    readonly property int chevronGap: 0
    Timer {
        id: hoverOpenTimer
        interval: 60
        repeat: false
        onTriggered: root.menuRequested()
    }
    Rectangle {
        id: box
        radius: 12
        color: Theme.backgroundSecondary
        clip: true
        anchors.horizontalCenter: parent.horizontalCenter

        readonly property real targetWidth: Math.max(trayColumn.implicitWidth, chevronSlot.implicitWidth) + (root.pad * 2)
        readonly property real targetHeight: root.showTray ? (trayColumn.implicitHeight + root.chevronGap + chevronSlot.implicitHeight + (root.pad * 2)) : (chevronSlot.implicitHeight + (root.pad * 2))

        width: targetWidth
        height: targetHeight

        Behavior on width {
            NumberAnimation {
                duration: 160
                easing.type: Easing.OutCubic
            }
        }
        Behavior on height {
            NumberAnimation {
                duration: 180
                easing.type: Easing.OutCubic
            }
        }

        ColumnLayout {
            id: content
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: root.pad
            spacing: root.chevronGap

            ColumnLayout {
                id: trayColumn
                spacing: 6
                Layout.alignment: Qt.AlignHCenter

                visible: root.showTray
                opacity: root.showTray ? 1 : 0
                scale: root.showTray ? 1 : 0.98

                Behavior on opacity {
                    NumberAnimation {
                        duration: 120
                        easing.type: Easing.OutCubic
                    }
                }
                Behavior on scale {
                    NumberAnimation {
                        duration: 160
                        easing.type: Easing.OutCubic
                    }
                }

                Repeater {
                    model: SystemTray.items.values

                    delegate: Item {

                        required property var modelData

                        width: 18
                        height: 18
                        Layout.preferredWidth: 18
                        Layout.preferredHeight: 18
                        Layout.alignment: Qt.AlignHCenter

                        HoverHandler {
                            onHoveredChanged: {
                                if (hovered) {
                                    root.trayHoverCount++;
                                    root.selectedItem = modelData;

                                    if (modelData.hasMenu) {
                                        hoverOpenTimer.restart();
                                    }
                                } else {
                                    root.trayHoverCount--;
                                }
                            }
                        }

                        IconImage {
                            anchors.fill: parent
                            source: modelData.icon
                        }

                        MouseArea {
                            anchors.fill: parent
                            acceptedButtons: Qt.LeftButton
                            cursorShape: Qt.PointingHandCursor
                            onClicked: modelData.activate()
                        }
                    }
                }
            }

            Item {
                id: chevronSlot
                implicitWidth: root.chevronSize
                implicitHeight: root.chevronSize
                Layout.alignment: Qt.AlignHCenter

                Text {
                    id: chevronText
                    text: "⌄"
                    color: Theme.textPrimary ?? "white"
                    font.pixelSize: 18
                    font.bold: true

                    anchors.horizontalCenter: parent.horizontalCenter
                    rotation: root.showTray ? 0 : 180
                    transformOrigin: Item.Center

                    Behavior on rotation {
                        NumberAnimation {
                            duration: 60
                            easing.type: Easing.OutCubic
                        }
                    }
                }
            }
        }
    }
}
