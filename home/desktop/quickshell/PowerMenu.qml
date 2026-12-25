import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: win
    property bool menuOpen: false
    property int sel: 0
    readonly property var items: [
        { name: "Lock", icon: "\uf023" },
        { name: "Logout", icon: "\uf2f5" },
        { name: "Suspend", icon: "\uf186" },
        { name: "Reboot", icon: "\uf021" },
        { name: "Shutdown", icon: "\uf011" }
    ]

    function open() {
        Sys.calendarOpen = false;
        Notify.close();
        sel = 0;
        menuOpen = true;
    }
    function close() { menuOpen = false; }
    function toggle() { menuOpen ? close() : open(); }
    function move(d) { sel = (sel + d + items.length) % items.length; }
    function run(item) {
        if (!item) return;
        close();
        if (item.name === "Lock") Sys.locked = true;
        else if (item.name === "Logout") Quickshell.execDetached(["pkill", "-x", "dwl"]);
        else if (item.name === "Suspend") Quickshell.execDetached(["systemctl", "suspend"]);
        else if (item.name === "Reboot") Quickshell.execDetached(["systemctl", "reboot"]);
        else if (item.name === "Shutdown") Quickshell.execDetached(["systemctl", "poweroff"]);
    }
    onMenuOpenChanged: if (menuOpen) focus.forceActiveFocus()

    IpcHandler {
        target: "power"
        function toggle(): void { win.toggle() }
        function open(): void { win.open() }
        function close(): void { win.close() }
    }

    screen: Quickshell.screens[0] ?? null
    WlrLayershell.namespace: "dwl-power"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: win.menuOpen ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    visible: menuOpen

    MouseArea { anchors.fill: parent; onClicked: win.close() }

    Box {
        anchors.centerIn: parent
        width: 250
        height: body.height + 14
        MouseArea { anchors.fill: parent }

        Item {
            id: focus
            anchors.fill: parent
            focus: true
            Keys.onPressed: e => {
                if (e.key === Qt.Key_J || e.key === Qt.Key_Down) { win.move(1); e.accepted = true; }
                else if (e.key === Qt.Key_K || e.key === Qt.Key_Up) { win.move(-1); e.accepted = true; }
                else if (e.key === Qt.Key_Return || e.key === Qt.Key_Enter) { win.run(win.items[win.sel]); e.accepted = true; }
                else if (e.key === Qt.Key_Escape || e.key === Qt.Key_Q) { win.close(); e.accepted = true; }
            }
        }

        Column {
            id: body
            x: 8; y: 6
            width: parent.width - 16
            spacing: 4
            Row {
                width: parent.width
                spacing: 6
                Label { text: "\uf011"; font.family: Theme.icon; color: Theme.dim }
                Label { text: "Power" }
            }
            Rectangle { width: parent.width; height: 1; color: Theme.fg }
            Repeater {
                model: win.items
                Rectangle {
                    required property var modelData
                    required property int index
                    readonly property bool selected: win.sel === index
                    width: parent.width
                    height: 30
                    color: selected ? Theme.fg : "transparent"
                    Label {
                        x: 6
                        anchors.verticalCenter: parent.verticalCenter
                        text: selected ? ">" : " "
                        color: selected ? Theme.bg : Theme.dim
                    }
                    Row {
                        x: 24
                        anchors.verticalCenter: parent.verticalCenter
                        spacing: 8
                        Label {
                            text: parent.parent.modelData.icon
                            font.family: Theme.icon
                            color: selected ? Theme.bg : Theme.fg
                        }
                        Label {
                            text: parent.parent.modelData.name
                            color: selected ? Theme.bg : Theme.fg
                        }
                    }
                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onEntered: win.sel = parent.index
                        onClicked: win.run(parent.modelData)
                    }
                }
            }
            Label {
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                text: "j/k move   enter run   esc close"
                color: Theme.dim
                font.pixelSize: Theme.fontSize - 4
            }
        }
    }
}
