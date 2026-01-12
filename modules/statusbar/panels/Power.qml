import QtQuick
import QtQuick.Layouts
import "../../../components" as Components
import "../../../"

Components.SlidePanel {
    radius: 8
    panelColor: Theme.background
    panelPadding: 16

    showConnectors: true
    connectorSize: 30

    ColumnLayout {
        spacing: 12

        Components.ActionButton {
            icon: "󰍃"
            label: "Logout"
            onClicked: {
                logoutProc.command = ["hyprctl", "dispatch", "exit"];
                logoutProc.running = true;
                root.closeRequested();
            }
        }

        Components.ActionButton {
            icon: "󰜉"
            label: "Reboot"
            accentColor: Theme.warning
            onClicked: {
                rebootProc.command = ["systemctl", "reboot"];
                rebootProc.running = true;
                root.closeRequested();
            }
        }

        Components.ActionButton {
            icon: "⏻"
            label: "Shutdown"
            accentColor: Theme.error
            onClicked: {
                shutdownProc.command = ["systemctl", "poweroff"];
                shutdownProc.running = true;
                root.closeRequested();
            }
        }
    }
}
