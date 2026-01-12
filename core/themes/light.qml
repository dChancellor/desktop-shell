pragma Singleton
import QtQuick

QtObject {
    readonly property color background: "#f8f9fa"
    readonly property color backgroundSecondary: "#e9ecef"
    readonly property color backgroundTertiary: "#dee2e6"

    readonly property color foreground: "#212529"
    readonly property color foregroundSecondary: "#495057"
    readonly property color foregroundMuted: "#6c757d"

    readonly property color accent: "#0d6efd"
    readonly property color accentHover: "#0b5ed7"
    readonly property color accentActive: "#0a58ca"

    readonly property color success: "#198754"
    readonly property color warning: "#ffc107"
    readonly property color error: "#dc3545"

    readonly property color border: "#ced4da"
    readonly property color borderLight: "#adb5bd"

    readonly property color workspaceActive: "#0d6efd"
    readonly property color workspaceInactive: "#e9ecef"
    readonly property color workspaceOccupied: "#ced4da"

    readonly property int barWidth: 70
    readonly property int spacing: 8
    readonly property int padding: 12
    readonly property int borderRadius: 8
    readonly property int borderWidth: 1

    readonly property int fontSizeSmall: 10
    readonly property int fontSizeNormal: 12
    readonly property int fontSizeLarge: 14
}
