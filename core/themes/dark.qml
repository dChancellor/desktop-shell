pragma Singleton
import QtQuick

QtObject {
    readonly property color background: "#2b2b2b"
    readonly property color backgroundSecondary: "#3b3b3b"
    readonly property color backgroundTertiary: "#181b22"

    readonly property color foreground: "#d8dee9"
    readonly property color foregroundSecondary: "#c5cdd8"
    readonly property color foregroundMuted: "#6b7380"

    readonly property color accent: "#6b9dbd"
    readonly property color accentHover: "#7db3d4"
    readonly property color accentActive: "#8ec9eb"

    readonly property color success: "#a3be8c"
    readonly property color warning: "#ebcb8b"
    readonly property color error: "#d47c85"

    readonly property color border: "#1a1d24"
    readonly property color borderLight: "#23272f"

    readonly property color workspaceActive: "#8ec9eb"
    readonly property color workspaceInactive: "#2a2f3a"
    readonly property color workspaceOccupied: "#4a5060"

    readonly property int barWidth: 70
    readonly property int spacing: 8
    readonly property int padding: 12
    readonly property int borderRadius: 8
    readonly property int borderWidth: 1

    readonly property string font: "Symbols Nerd Font"
    readonly property int fontSizeSmall: 10
    readonly property int fontSizeNormal: 12
    readonly property int fontSizeLarge: 14

    readonly property color dropShadow: "#000"
}
