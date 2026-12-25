import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
    id: win
    property int monthOffset: 0
    readonly property date today: new Date()
    readonly property date shown: new Date(today.getFullYear(), today.getMonth() + monthOffset, 1)
    readonly property bool currentMonth: monthOffset === 0
    readonly property var cells: {
        const y = shown.getFullYear();
        const m = shown.getMonth();
        const first = new Date(y, m, 1).getDay();
        const days = new Date(y, m + 1, 0).getDate();
        const out = [];
        for (let i = 0; i < 42; i++) {
            const d = i - first + 1;
            out.push(d >= 1 && d <= days ? d : 0);
        }
        return out;
    }
    function close() { Sys.calendarOpen = false; }
    onVisibleChanged: if (visible) monthOffset = 0

    screen: Quickshell.screens[0] ?? null
    WlrLayershell.namespace: "dwl-calendar"
    WlrLayershell.layer: WlrLayer.Overlay
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    visible: Sys.calendarOpen

    MouseArea { anchors.fill: parent; onClicked: win.close() }

    Box {
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.topMargin: 48
        anchors.rightMargin: 8
        width: 252
        height: 208
        MouseArea { anchors.fill: parent }

        Row {
            x: 8; y: 5
            width: parent.width - 16
            Item {
                width: 24; height: 22
                Label { anchors.centerIn: parent; text: "<"; color: Theme.dim }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: win.monthOffset-- }
            }
            Label {
                width: parent.width - 48; height: 22
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                text: Qt.formatDateTime(win.shown, "MMMM yyyy")
            }
            Item {
                width: 24; height: 22
                Label { anchors.centerIn: parent; text: ">"; color: Theme.dim }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: win.monthOffset++ }
            }
        }

        Row {
            x: 7; y: 32
            Repeater {
                model: ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"]
                Label {
                    required property string modelData
                    width: 34; height: 18
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    text: modelData
                    color: Theme.dim
                }
            }
        }

        Grid {
            x: 7; y: 54
            columns: 7
            Repeater {
                model: 42
                Item {
                    required property int index
                    readonly property int day: win.cells[index]
                    readonly property bool isToday: win.currentMonth && day === win.today.getDate()
                    width: 34; height: 24
                    Rectangle {
                        visible: parent.isToday
                        anchors.centerIn: parent
                        width: 24; height: 22
                        color: Theme.warning
                    }
                    Label {
                        anchors.centerIn: parent
                        text: parent.day > 0 ? String(parent.day) : ""
                        color: parent.isToday ? Theme.bg : parent.day > 0 ? Theme.fg : "transparent"
                    }
                }
            }
        }
    }
}
