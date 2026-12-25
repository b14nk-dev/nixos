import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: win
    readonly property var items: WallpaperState.items
    readonly property string current: items[WallpaperState.index] ?? ""
    function close() { WallpaperState.hide(); }
    onVisibleChanged: if (visible) focus.forceActiveFocus()

    screen: Quickshell.screens[0] ?? null
    WlrLayershell.namespace: "dwl-wallpaper-switcher"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: win.visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    visible: WallpaperState.visible

    MouseArea { anchors.fill: parent; onClicked: win.close() }

    Box {
        anchors.centerIn: parent
        width: 480
        height: body.height + 18
        MouseArea { anchors.fill: parent }

        Item {
            id: focus
            anchors.fill: parent
            focus: true
            Keys.onPressed: e => {
                if (e.key === Qt.Key_H || e.key === Qt.Key_Left) { WallpaperState.move(-1); e.accepted = true; }
                else if (e.key === Qt.Key_L || e.key === Qt.Key_Right) { WallpaperState.move(1); e.accepted = true; }
                else if (e.key === Qt.Key_Return || e.key === Qt.Key_Enter) { WallpaperState.apply(); e.accepted = true; }
                else if (e.key === Qt.Key_Escape || e.key === Qt.Key_Q) { win.close(); e.accepted = true; }
            }
        }

        Column {
            id: body
            x: 10; y: 8
            width: parent.width - 20
            spacing: 6
            Row {
                width: parent.width
                spacing: 6
                Label { text: "\uf03e"; font.family: Theme.icon; color: Theme.dim }
                Label { text: "Wallpapers" }
                Label {
                    color: Theme.dim
                    text: "[" + (items.length === 0 ? 0 : WallpaperState.index + 1) + "/" + items.length + "]"
                }
            }
            Rectangle { width: parent.width; height: 1; color: Theme.fg }
            Item {
                width: parent.width
                height: 240
                Rectangle { anchors.fill: parent; color: Theme.bg; border.color: Theme.line }
                Image {
                    anchors.fill: parent
                    anchors.margins: 1
                    source: win.current !== "" ? "file://" + win.current : ""
                    fillMode: Image.PreserveAspectCrop
                    asynchronous: true
                    cache: false
                    clip: true
                }
                Label {
                    anchors.centerIn: parent
                    visible: win.current === ""
                    text: "No wallpapers in ~/.local/share/wallpapers"
                    color: Theme.dim
                }
            }
            Label {
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                text: win.current === "" ? "" : win.current.split("/").pop()
            }
            Label {
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                text: "h/l or arrows select   enter apply   esc close"
                color: Theme.dim
                font.pixelSize: Theme.fontSize - 4
            }
        }
    }
}
