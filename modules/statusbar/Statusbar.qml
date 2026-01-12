import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import "../../components" as Components
import "./triggers" as Triggers
import "./panels" as Panels
import "../../"
import "./static" as Static

Item {
    id: root

    property int barWidth: 64

    readonly property var panelItems: [powerPanel.panel ? powerPanel.panel.panelItem : null, systemTrayPanel.panel ? systemTrayPanel.panel.panelItem : null]

    RectangularShadow {
        id: barShadow
        z: -1
        x: bar.x
        y: bar.y
        width: bar.width
        height: bar.height

        blur: 12
        color: Theme.dropShadow
    }

    Rectangle {
        id: bar

        width: root.barWidth
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom

        color: Theme.background

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 0
            spacing: 20

            Item {
                height: 20
            }

            Static.Workspaces {}

            Item {
                Layout.fillHeight: true
            }

            Components.SlidePanelGroup {
                id: systemTrayPanel
                includePanelInLayout: false
                slideDirection: Components.SlidePanel.Direction.Right
                anchor: Components.SlidePanelGroup.Anchor.Center

                trigger: Triggers.SystemTray {
                    id: trayTrigger
                    hitWidth: bar.width
                    panelHovered: systemTrayPanel.panelHovered
                    onMenuRequested: systemTrayPanel.show()
                }

                panel: Panels.SystemTray {
                    menuHandle: trayTrigger.menuHandle
                    requestClose: function () {
                        systemTrayPanel.hide();
                    }
                }
            }

            Static.Clock {}

            Components.SlidePanelGroup {
                id: powerPanel

                slideDirection: Components.SlidePanel.Direction.Right
                anchor: Components.SlidePanelGroup.Anchor.Bottom

                Layout.preferredWidth: bar.width
                Layout.maximumWidth: bar.width

                trigger: Triggers.Power {
                    hitWidth: bar.width
                }

                panel: Panels.Power {}
            }
        }
    }
}
