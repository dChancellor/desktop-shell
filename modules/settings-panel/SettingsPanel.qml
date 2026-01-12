import QtQuick
import QtQuick.Layouts
import Quickshell
import "../../core/settings"
import "../../"

Rectangle {
    id: root
    color: Theme.background
    radius: Theme.borderRadius

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.padding
        spacing: Theme.spacing

        Text {
            text: "Statusbar Monitors"
            color: Theme.foreground
            font.pixelSize: Theme.fontSizeLarge
            font.bold: true
        }

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            model: Quickshell.screens
            spacing: 8
            clip: true

            delegate: Rectangle {
                required property var modelData
                required property int index

                width: ListView.view.width
                height: 36
                radius: Theme.borderRadius
                color: hover.hovered ? Theme.backgroundSecondary : Theme.background

                property bool isEnabled: {
                    if (Settings.statusbarMonitors.length === 0) {
                        return true;
                    }
                    return Settings.statusbarMonitors.includes(modelData.name);
                }

                HoverHandler {
                    id: hover
                }

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: Theme.padding
                    anchors.rightMargin: Theme.padding
                    spacing: Theme.spacing

                    Rectangle {
                        width: 20
                        height: 20
                        radius: 4
                        color: isEnabled ? Theme.accent : Theme.backgroundSecondary
                        border.color: isEnabled ? Theme.accent : Theme.foregroundMuted
                        border.width: Theme.borderWidth

                        Text {
                            anchors.centerIn: parent
                            text: isEnabled ? "✓" : ""
                            color: Theme.background
                            font.pixelSize: Theme.fontSizeLarge
                            font.bold: true
                        }
                    }

                    Text {
                        Layout.fillWidth: true
                        text: modelData.name
                        color: Theme.foreground
                        font.pixelSize: Theme.fontSizeNormal
                    }

                    Text {
                        text: modelData.width + "x" + modelData.height
                        color: Theme.foregroundMuted
                        font.pixelSize: Theme.fontSizeSmall
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor

                    onClicked: {
                        let monitors = Settings.statusbarMonitors.slice();
                        let allScreenNames = [];
                        for (let i = 0; i < Quickshell.screens.length; i++) {
                            allScreenNames.push(Quickshell.screens[i].name);
                        }

                        if (monitors.length === 0) {
                            monitors = allScreenNames.filter(name => name !== modelData.name);
                        } else if (monitors.includes(modelData.name)) {
                            monitors = monitors.filter(name => name !== modelData.name);
                        } else {
                            monitors.push(modelData.name);
                        }

                        Settings.statusbarMonitors = monitors;
                    }
                }
            }
        }
    }
}
