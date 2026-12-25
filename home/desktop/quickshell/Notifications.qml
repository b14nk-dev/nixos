import QtQuick
import Quickshell
import Quickshell.Services.Notifications
import Quickshell.Wayland

PanelWindow {
    id: win

    screen: Quickshell.screens[0] ?? null
    WlrLayershell.namespace: "dwl-notifications"
    WlrLayershell.layer: WlrLayer.Overlay
    exclusionMode: ExclusionMode.Ignore
    exclusiveZone: 0
    anchors { top: true; right: true }
    margins { top: 46; right: 8 }
    implicitWidth: 323
    implicitHeight: Math.max(1, list.implicitHeight)
    color: "transparent"
    visible: Notify.popups.length > 0

    Column {
        id: list
        spacing: 8
        Repeater {
            model: ScriptModel { values: Notify.popups }
            Item {
                id: item
                required property var modelData
                readonly property bool critical: modelData?.urgency === NotificationUrgency.Critical
                readonly property color accent: critical ? Theme.crit
                    : modelData?.urgency === NotificationUrgency.Low ? Theme.info : Theme.fg
                width: 323; height: box.height + 3
                Timer {
                    interval: item.modelData?.expireTimeout > 0 ? item.modelData.expireTimeout : 5000
                    running: !item.critical && !area.containsMouse
                    onTriggered: Notify.dismissToast(item.modelData)
                }
                Box {
                    id: box
                    width: 320; height: text.implicitHeight + 16
                    border.color: item.accent
                    border.width: 1
                    Column {
                        id: text
                        x: 10; y: 8
                        width: 300
                        spacing: 3
                        Label { width: 300; text: item.modelData?.summary ?? ""; color: item.accent }
                        Label {
                            width: 300
                            visible: text !== ""
                            text: item.modelData?.body ?? ""
                            color: Theme.dim
                            wrapMode: Text.Wrap
                            maximumLineCount: 6
                        }
                    }
                    MouseArea {
                        id: area
                        anchors.fill: parent
                        hoverEnabled: true
                        acceptedButtons: Qt.LeftButton | Qt.RightButton
                        onClicked: mouse => {
                            const n = item.modelData;
                            if (mouse.button === Qt.RightButton) { if (n) n.dismiss(); return; }
                            const action = n.actions.find(a => a.identifier === "default");
                            if (action) action.invoke();
                            Notify.dismissToast(n);
                        }
                    }
                }
            }
        }
    }
}
