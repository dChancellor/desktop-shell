import Quickshell
import QtQuick
import "../../core/settings"

Variants {
    model: {
        let screens = Quickshell.screens;
        if (Settings.statusbarMonitors.length === 0) {
            return screens;
        }
        return screens.filter(s => Settings.statusbarMonitors.includes(s.name));
    }
    delegate: Component {
        PanelWindow {
            id: win
            required property var modelData
            screen: modelData

            anchors {
                left: true
                top: true
                bottom: true
            }

            property int barWidth: 64
            property int drawerMaxWidth: 360

            implicitWidth: barWidth + drawerMaxWidth
            exclusiveZone: barWidth
            color: "transparent"

            property int shadowWidth: 24

            mask: Region {
                x: 0
                y: 0
                width: win.barWidth + win.shadowWidth
                height: win.height

                Region {
                    item: statusbar.panelItems[0]
                    intersection: Intersection.Combine
                }
                Region {
                    item: statusbar.panelItems[1]
                    intersection: Intersection.Combine
                }
            }

            Statusbar {
                id: statusbar
                anchors.fill: parent
                barWidth: win.barWidth
            }
        }
    }
}
