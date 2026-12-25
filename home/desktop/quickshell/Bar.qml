import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: bar
    required property var modelData
    screen: modelData
    readonly property var info: Sys.info(modelData.name)
    property string volume: "0%"
    property bool muted: false
    property int tagHover: -1
    property bool layoutHover: false
    property bool appsHover: false
    property bool pwrHover: false
    property bool volHover: false
    property bool brightHover: false
    property bool networkHover: false
    property bool clockHover: false
    property bool notifyHover: false
    property bool batteryHover: false
    property bool bluetoothHover: false
    property string battery: "--%"
    property var cmdHistory: []
    property int cmdIndex: 0
    readonly property bool commandMode: Sys.mode === "COMMAND"
    readonly property string devLabel: {
        if (Sys.devBranch === "") return "";
        const dir = Sys.devDir.split("/").filter(Boolean).pop() ?? "";
        return (dir !== "" ? dir + " " : "") + Sys.devBranch + Sys.devDirty;
    }
    readonly property color modeColor: Sys.mode === "INSERT" ? Theme.success
        : Sys.mode === "VISUAL" ? Theme.purple
        : Sys.mode === "COMMAND" ? Theme.warning : Theme.fg

    WlrLayershell.namespace: "dwl-bar"
    WlrLayershell.keyboardFocus: bar.commandMode ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    anchors { top: true; left: true; right: true }
    margins { top: 8; left: 8; right: 8 }
    implicitHeight: 31
    color: "transparent"

    function dwl(args) {
        Quickshell.execDetached([Theme.dwlmsg, "-o", modelData.name, "-s"].concat(args));
    }
    function vol(cmd) { Quickshell.execDetached(["sh", "-c", cmd]); volTimer.restart(); }
    function layoutNext(s) { return s === "[]=" ? "1" : s === "><>" ? "2" : s === "[M]" ? "3" : "0"; }
    function layoutName(s) {
        if (s === "><>") return "FLOAT";
        if (s === "[M]") return "MONO";
        if (s === ">>>") return "SCROLL";
        return "TILE";
    }
    function runCommand() {
        const cmd = cmdInput.text.trim();
        if (cmd !== "") {
            if (cmdHistory.length === 0 || cmdHistory[cmdHistory.length - 1] !== cmd) {
                cmdHistory = cmdHistory.concat([cmd]).slice(-50);
            }
            const cwd = Sys.devDir !== "" ? Sys.devDir : (Quickshell.env("HOME") ?? "/");
            Quickshell.execDetached(["sh", "-c", 'cd -- "$1" 2>/dev/null || cd ~; eval "$2"', "sh", cwd, cmd]);
        }
        Sys.setMode("normal");
    }
    function historyStep(d) {
        if (cmdHistory.length === 0) return;
        cmdIndex = Math.max(0, Math.min(cmdHistory.length, cmdIndex + d));
        cmdInput.text = cmdIndex < cmdHistory.length ? cmdHistory[cmdIndex] : "";
        cmdInput.cursorPosition = cmdInput.text.length;
    }
    onCommandModeChanged: {
        if (commandMode) {
            cmdInput.text = "";
            cmdIndex = cmdHistory.length;
            focusTimer.restart();
        }
    }
    Timer { id: focusTimer; interval: 30; onTriggered: cmdInput.forceActiveFocus() }

    Process {
        id: volProc
        command: ["sh", "-c", "wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null || true"]
        stdout: SplitParser {
            onRead: line => {
                const m = line.match(/Volume:\s*([0-9.]+)/);
                if (!m) return;
                bar.muted = line.includes("MUTED");
                bar.volume = Math.round(Number(m[1]) * 100) + "%";
            }
        }
    }
    Timer { id: volTimer; interval: 150; onTriggered: volProc.running = true }
    Timer { interval: 2000; running: true; repeat: true; onTriggered: volProc.running = true }

    Process {
        id: batteryProc
        command: ["sh", "-c", "for p in /sys/class/power_supply/*; do [ -r \"$p/type\" ] && [ \"$(cat \"$p/type\")\" = Battery ] && { cat \"$p/capacity\"; exit; }; done"]
        stdout: SplitParser { onRead: line => { const n = Number(line.trim()); if (Number.isFinite(n)) bar.battery = n + "%"; } }
    }
    Timer { interval: 30000; running: true; repeat: true; onTriggered: batteryProc.running = true }
    Component.onCompleted: { volProc.running = true; batteryProc.running = true; }

    IpcHandler {
        target: "bar"
        function setMode(name: string): void { Sys.setMode(name) }
    }

    Box {
        id: modeBox
        visible: !bar.commandMode
        height: 28
        width: modeLabel.implicitWidth + 16
        color: bar.modeColor
        Label {
            id: modeLabel
            anchors.centerIn: parent
            text: Sys.mode
            color: Theme.bg
        }
    }

    Box {
        id: tagsBox
        visible: !bar.commandMode
        x: modeBox.width + 9
        height: 28
        width: tagsRow.width + 2
        Row {
            id: tagsRow
            x: 1; y: 1
            Repeater {
                model: 9
                Rectangle {
                    id: tag
                    required property int index
                    readonly property bool active: (bar.info.sel & (1 << index)) !== 0
                    readonly property bool occupied: (bar.info.occ & (1 << index)) !== 0
                    readonly property bool urgent: (bar.info.urg & (1 << index)) !== 0
                    readonly property bool hovered: bar.tagHover === index
                    width: 26; height: 26
                    color: active ? Theme.fg : hovered ? Theme.surfaceElevated : "transparent"
                    border.width: hovered && !active ? 1 : 0
                    border.color: Theme.fg
                    Label {
                        anchors.centerIn: parent
                        text: String(index + 1)
                        color: active ? Theme.bg : urgent ? Theme.crit : occupied ? Theme.info : hovered ? Theme.fg : Theme.dim
                    }
                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor
                        onEntered: bar.tagHover = index
                        onExited: if (bar.tagHover === index) bar.tagHover = -1
                        onClicked: bar.dwl(["-t", String(index)])
                    }
                }
            }
        }
    }

    Box {
        id: layoutBox
        visible: !bar.commandMode
        x: tagsBox.x + tagsBox.width + 9
        height: 28
        width: layoutLabel.implicitWidth + 18
        color: bar.layoutHover ? Theme.surfaceElevated : Theme.bg
        Label {
            id: layoutLabel
            anchors.centerIn: parent
            text: bar.layoutName(bar.info.layout)
            color: bar.layoutHover ? Theme.fg : Theme.dim
            font.pixelSize: Theme.fontSize - 2
        }
        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onEntered: bar.layoutHover = true
            onExited: bar.layoutHover = false
            onClicked: bar.dwl(["-l", bar.layoutNext(bar.info.layout)])
        }
    }

    Box {
        id: titleBox
        visible: !bar.commandMode
        x: layoutBox.x + layoutBox.width + 9
        height: 28
        width: Math.min(title.implicitWidth + 16, Math.max(0, bar.width - x - rightBox.width - 10))
        clip: true
        Label {
            id: title
            x: 8; anchors.verticalCenter: parent.verticalCenter
            width: parent.width - 16
            text: {
                const t = bar.info.title !== "" ? bar.info.title : "dwl";
                return bar.devLabel !== "" ? bar.devLabel + "  |  " + t : t;
            }
            color: bar.info.title !== "" || bar.devLabel !== "" ? Theme.fg : Theme.dim
        }
    }

    Box {
        id: rightBox
        visible: !bar.commandMode
        anchors.right: parent.right
        anchors.rightMargin: 3
        height: 28
        width: rightRow.width + 16
        Row {
            id: rightRow
            anchors.centerIn: parent
            spacing: 8
            SystemClock { id: clock; precision: SystemClock.Seconds }

            Rectangle {
                width: appsLabel.implicitWidth + 12; height: 22
                color: bar.appsHover ? Theme.surfaceElevated : "transparent"
                Label { id: appsLabel; anchors.centerIn: parent; text: "\uf0c9"; font.family: Theme.icon; color: bar.appsHover ? Theme.fg : Theme.dim }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                    onEntered: bar.appsHover = true
                    onExited: bar.appsHover = false
                    onClicked: Quickshell.execDetached([Theme.quickshell, "ipc", "call", "launcher", "toggle"])
                }
            }
            Rectangle {
                width: pwrLabel.implicitWidth + 12; height: 22
                color: bar.pwrHover ? Theme.surfaceElevated : "transparent"
                Label { id: pwrLabel; anchors.centerIn: parent; text: "\uf011"; font.family: Theme.icon; color: bar.pwrHover ? Theme.fg : Theme.dim }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                    onEntered: bar.pwrHover = true
                    onExited: bar.pwrHover = false
                    onClicked: Quickshell.execDetached([Theme.quickshell, "ipc", "call", "power", "toggle"])
                }
            }
            Rectangle {
                width: batteryRow.width + 12; height: 22
                color: bar.batteryHover ? Theme.surfaceElevated : "transparent"
                Row {
                    id: batteryRow
                    anchors.centerIn: parent
                    spacing: 5
                    Label { text: "\uf240"; font.family: Theme.icon; color: bar.batteryHover ? Theme.fg : Theme.dim }
                    Label { text: bar.battery; color: bar.batteryHover ? Theme.fg : Theme.dim }
                }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                    onEntered: bar.batteryHover = true
                    onExited: bar.batteryHover = false
                    onClicked: Sys.profileOpen = !Sys.profileOpen
                }
            }
            Rectangle {
                width: volRow.width + 12; height: 22
                color: bar.volHover ? Theme.surfaceElevated : "transparent"
                Row {
                    id: volRow
                    anchors.centerIn: parent
                    spacing: 5
                    Label { text: bar.muted ? "\uf026" : "\uf028"; font.family: Theme.icon; color: bar.muted ? Theme.crit : bar.volHover ? Theme.fg : Theme.dim }
                    Label { text: bar.muted ? "MUTE" : bar.volume; color: bar.muted ? Theme.crit : bar.volHover ? Theme.fg : Theme.dim }
                }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                    onEntered: bar.volHover = true
                    onExited: bar.volHover = false
                    onClicked: Sys.volumeOpen = !Sys.volumeOpen
                    onWheel: wheel => bar.vol("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%" + (wheel.angleDelta.y > 0 ? "+" : "-"))
                }
            }
            Rectangle {
                width: brightLabel.implicitWidth + 12; height: 22
                color: bar.brightHover ? Theme.surfaceElevated : "transparent"
                Label { id: brightLabel; anchors.centerIn: parent; text: "\uf185"; font.family: Theme.icon; color: bar.brightHover ? Theme.fg : Theme.dim }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                    onEntered: bar.brightHover = true
                    onExited: bar.brightHover = false
                    onClicked: Sys.brightnessOpen = !Sys.brightnessOpen
                }
            }
            Rectangle {
                width: bluetoothLabel.implicitWidth + 12; height: 22
                color: bar.bluetoothHover ? Theme.surfaceElevated : "transparent"
                Label { id: bluetoothLabel; anchors.centerIn: parent; text: "\uf293"; font.family: Theme.icon; color: bar.bluetoothHover ? Theme.fg : Theme.dim }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                    onEntered: bar.bluetoothHover = true
                    onExited: bar.bluetoothHover = false
                    onClicked: Sys.bluetoothOpen = !Sys.bluetoothOpen
                }
            }
            Rectangle {
                width: networkLabel.implicitWidth + 12; height: 22
                color: bar.networkHover ? Theme.surfaceElevated : "transparent"
                Label { id: networkLabel; anchors.centerIn: parent; text: "\uf1eb"; font.family: Theme.icon; color: bar.networkHover ? Theme.fg : Theme.dim }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                    onEntered: bar.networkHover = true
                    onExited: bar.networkHover = false
                    onClicked: Sys.networkOpen = !Sys.networkOpen
                }
            }
            Rectangle {
                width: bellRow.width + 12; height: 22
                color: bar.notifyHover ? Theme.surfaceElevated : "transparent"
                Row {
                    id: bellRow
                    anchors.centerIn: parent
                    spacing: 4
                    Label {
                        text: "\uf0f3"
                        font.family: Theme.icon
                        color: Notify.count > 0 ? Theme.fg : bar.notifyHover ? Theme.fg : Theme.dim
                    }
                    Label {
                        visible: Notify.count > 0
                        text: String(Notify.count)
                        color: Theme.info
                    }
                }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                    onEntered: bar.notifyHover = true
                    onExited: bar.notifyHover = false
                    onClicked: Notify.toggle()
                }
            }
            Rectangle {
                width: clockRow.width + 12; height: 22
                color: bar.clockHover ? Theme.surfaceElevated : "transparent"
                Row {
                    id: clockRow
                    anchors.centerIn: parent
                    spacing: 5
                    Label { text: "\uf017"; font.family: Theme.icon; color: bar.clockHover ? Theme.fg : Theme.dim }
                    Label { text: Qt.formatDateTime(clock.date, "ddd dd MMM  HH:mm:ss") }
                }
                MouseArea {
                    anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                    onEntered: bar.clockHover = true
                    onExited: bar.clockHover = false
                    onClicked: Sys.calendarOpen = !Sys.calendarOpen
                }
            }
        }
    }

    Box {
        id: cmdBox
        visible: bar.commandMode
        width: bar.width - 3
        height: 28
        color: Theme.bg
        border.color: Theme.warning
        Label {
            id: cmdPrefix
            x: 8
            anchors.verticalCenter: parent.verticalCenter
            text: ":"
            color: Theme.warning
        }
        TextInput {
            id: cmdInput
            x: cmdPrefix.x + cmdPrefix.implicitWidth + 5
            width: parent.width - x - 10
            anchors.verticalCenter: parent.verticalCenter
            clip: true
            color: Theme.fg
            selectionColor: Theme.fg
            selectedTextColor: Theme.bg
            font.family: Theme.mono
            font.pixelSize: Theme.fontSize
            focus: bar.commandMode
            selectByMouse: true
            Keys.onEscapePressed: Sys.setMode("normal")
            Keys.onReturnPressed: bar.runCommand()
            Keys.onEnterPressed: bar.runCommand()
            Keys.onUpPressed: bar.historyStep(-1)
            Keys.onDownPressed: bar.historyStep(1)
        }
        Label {
            anchors.right: parent.right
            anchors.rightMargin: 8
            anchors.verticalCenter: parent.verticalCenter
            visible: cmdInput.text === ""
            text: "enter run   esc cancel   up/down history"
            color: Theme.dim
            font.pixelSize: Theme.fontSize - 4
        }
    }
}
