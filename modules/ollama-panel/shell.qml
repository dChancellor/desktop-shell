import QtQuick
import Quickshell

ShellRoot {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: panel
            property var modelData
            screen: modelData
            focusable: true

            anchors {
                right: true
                bottom: true
            }

            margins {
                right: 18
                bottom: 18
            }

            // Let the content drive size
            implicitWidth: chat.implicitWidth
            implicitHeight: chat.implicitHeight

            OllamaChat {
                id: chat
            }
        }
    }
}
