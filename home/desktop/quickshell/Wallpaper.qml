import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
    required property var modelData
    screen: modelData

    WlrLayershell.namespace: "dwl-wallpaper"
    WlrLayershell.layer: WlrLayer.Background
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; bottom: true; left: true; right: true }
    color: Theme.bg
    mask: Region {}

    Image {
        anchors.fill: parent
        source: WallpaperState.source
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
    }
}
