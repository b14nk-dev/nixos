import QtQuick
import Quickshell
import Quickshell.Services.Notifications
import Quickshell.Wayland

PanelWindow {
    id: win
    property int sel: 0
    readonly property var items: Notify.items
    readonly property var current: items[sel] ?? null

    function close() { Notify.close(); }
    function move(d) {
        if (items.length === 0) return;
        sel = Math.max(0, Math.min(items.length - 1, sel + d));
    }
    function dismissCurrent() { if (current) current.dismiss(); }
    function invokeCurrent() {
        const n = current;
        if (!n) return;
        const a = n.actions?.find(x => x.identifier === "default") ?? n.actions?.[0];
        if (a) a.invoke();
    }
    onVisibleChanged: if (visible) { sel = 0; focus.forceActiveFocus(); }
    onItemsChanged: if (sel >= items.length) sel = Math.max(0, items.length - 1)

    screen: Quickshell.screens[0] ?? null
    WlrLayershell.namespace: "dwl-notify-center"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: win.visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    visible: Notify.open

    MouseArea { anchors.fill: parent; onClicked: win.close() }

    Box {
        anchors.centerIn: parent
        width: 380
        height: body.height + 16
        MouseArea { anchors.fill: parent }

        Item {
            id: focus
            anchors.fill: parent
            focus: true
            Keys.onPressed: e => {
                if (e.key === Qt.Key_J || e.key === Qt.Key_Down) { win.move(1); e.accepted = true; }
                else if (e.key === Qt.Key_K || e.key === Qt.Key_Up) { win.move(-1); e.accepted = true; }
                else if (e.key === Qt.Key_X || e.key === Qt.Key_Delete) { win.dismissCurrent(); e.accepted = true; }
                else if (e.key === Qt.Key_C) { Notify.clearAll(); e.accepted = true; }
                else if (e.key === Qt.Key_D) { Notify.dnd = !Notify.dnd; e.accepted = true; }
                else if (e.key === Qt.Key_Return || e.key === Qt.Key_Enter) { win.invokeCurrent(); e.accepted = true; }
                else if (e.key === Qt.Key_Escape || e.key === Qt.Key_Q) { win.close(); e.accepted = true; }
            }
        }

        Column {
            id: body
            x: 10; y: 8
            width: parent.width - 20
            spacing: 5

            Row {
                width: parent.width
                spacing: 6
                Label { text: "\uf0f3"; font.family: Theme.icon; color: Theme.dim }
                Label { text: "Notifications" }
                Label { visible: Notify.count > 0; text: "[" + Notify.count + "]"; color: Theme.dim }
                Label { visible: Notify.dnd; text: "[DND]"; color: Theme.warning }
            }
            Rectangle { width: parent.width; height: 1; color: Theme.fg }

            ListView {
                id: list
                width: parent.width
                height: Notify.count === 0 ? 0 : Math.min(7, Notify.count) * 48
                clip: true
                model: win.items
                currentIndex: win.sel
                delegate: Rectangle {
                    required property var modelData
                    required property int index
                    readonly property bool selected: index === win.sel
                    width: list.width
                    height: 48
                    color: selected ? Theme.fg : "transparent"
                    Label {
                        x: 6; y: 3
                        width: parent.width - 12
                        text: modelData.summary ?? ""
                        color: selected ? Theme.bg : Theme.fg
                    }
                    Label {
                        x: 6; y: 25
                        width: parent.width - 12
                        text: (modelData.appName ? modelData.appName + ": " : "") + (modelData.body ?? "")
                        color: selected ? Theme.bg : Theme.dim
                        font.pixelSize: Theme.fontSize - 4
                    }
                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        acceptedButtons: Qt.LeftButton | Qt.RightButton
                        onEntered: win.sel = index
                        onClicked: mouse => {
                            if (mouse.button === Qt.RightButton) modelData.dismiss();
                            else { win.sel = index; win.invokeCurrent(); }
                        }
                    }
                }
            }

            Label {
                visible: Notify.count === 0
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                text: "$ no notifications"
                color: Theme.dim
            }
            Label {
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                text: "j/k move  enter open  x delete  c clear  d dnd  esc close"
                color: Theme.dim
                font.pixelSize: Theme.fontSize - 4
            }
        }
    }
}
