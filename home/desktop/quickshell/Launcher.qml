import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

PanelWindow {
    id: win
    property string mode: ""
    property string pending: ""
    property var clipItems: []
    property var projectItems: []

    function plain(s) {
        return s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase();
    }
    function show(m) {
        Sys.calendarOpen = false;
        Notify.close();
        screen = Quickshell.screens[0] ?? null;
        input.text = "";
        if (m === "clip") loadClip();
        if (m === "projects") loadProjects();
        mode = m;
        list.currentIndex = 0;
        if (m === "apps" || m === "clip" || m === "projects") input.forceActiveFocus();
    }
    function loadProjects() {
        projectItems = [];
        projProc.running = false;
        projProc.running = true;
    }
    function loadClip() {
        clipItems = [];
        clipProc.running = false;
        clipProc.running = true;
    }
    function deleteClip(item) {
        if (!item) return;
        delProc.command = ["sh", "-c", "printf '%s\\n' \"$1\" | cliphist delete", "sh", item.id];
        delProc.running = false;
        delProc.running = true;
    }
    readonly property var items: {
        if (mode === "power") return ["Lock", "Suspend", "Logout", "Reboot", "Shutdown"].map(n => ({ name: n }));
        if (mode === "confirm") return [{ name: "Cancel" }, { name: pending }];
        if (mode === "clip") {
            const cq = plain(input.text.trim());
            return cq === "" ? clipItems : clipItems.filter(c => plain(c.name).includes(cq));
        }
        if (mode === "projects") {
            const pq = plain(input.text.trim());
            return pq === "" ? projectItems : projectItems.filter(p => plain(p.name).includes(pq));
        }
        if (mode !== "apps") return [];
        const q = plain(input.text.trim());
        return DesktopEntries.applications.values
            .filter(a => !a.noDisplay && plain([a.name, a.genericName, ...a.keywords].join(" ")).includes(q))
            .sort((a, b) => {
                if (q) {
                    const ra = plain(a.name).startsWith(q) ? 0 : 1;
                    const rb = plain(b.name).startsWith(q) ? 0 : 1;
                    if (ra !== rb) return ra - rb;
                }
                return a.name.localeCompare(b.name);
            })
            .slice(0, 60);
    }
    onItemsChanged: list.currentIndex = 0

    function choose(item) {
        if (!item) return;
        if (mode === "apps") {
            if (item.runInTerminal) Quickshell.execDetached([Theme.terminal, "-e", ...item.command]);
            else item.execute();
        } else if (mode === "clip") {
            Quickshell.execDetached(["sh", "-c", "cliphist decode " + item.id + " | wl-copy"]);
        } else if (mode === "projects") {
            Quickshell.execDetached(["sh", "-c", 'cd -- "$1" && ST_CWD_KEEP=1 exec "$2"', "sh", item.path, Theme.terminal]);
        } else if (mode === "power") {
            if (["Logout", "Reboot", "Shutdown"].includes(item.name)) {
                pending = item.name;
                mode = "confirm";
                list.currentIndex = 0;
                return;
            }
            if (item.name === "Lock") Sys.locked = true;
            if (item.name === "Suspend") Quickshell.execDetached(["systemctl", "suspend"]);
        } else if (item.name !== "Cancel") {
            if (pending === "Logout") Quickshell.execDetached(["pkill", "-x", "dwl"]);
            if (pending === "Reboot") Quickshell.execDetached(["systemctl", "reboot"]);
            if (pending === "Shutdown") Quickshell.execDetached(["systemctl", "poweroff"]);
        }
        mode = "";
    }

    Process {
        id: projProc
        command: ["sh", "-c", "zoxide query -l 2>/dev/null | head -200"]
        stdout: SplitParser {
            onRead: line => {
                const p = line.trim();
                if (p === "") return;
                const home = Quickshell.env("HOME") ?? "";
                win.projectItems = win.projectItems.concat([{ name: home !== "" ? p.replace(home, "~") : p, path: p }]);
            }
        }
    }
    Process {
        id: clipProc
        command: ["cliphist", "list"]
        stdout: SplitParser {
            onRead: line => {
                const t = line.indexOf("\t");
                if (t < 0) return;
                win.clipItems = win.clipItems.concat([{ id: line.slice(0, t), name: line.slice(t + 1) }]);
            }
        }
    }
    Process {
        id: delProc
        command: ["sh", "-c", ""]
        onExited: if (win.mode === "clip") win.loadClip()
    }

    IpcHandler {
        target: "launcher"
        function toggle(): void { win.mode === "" ? win.show("apps") : win.mode = "" }
        function clipboard(): void { win.show("clip") }
        function projects(): void { win.show("projects") }
        function power(): void { win.show("power") }
    }

    WlrLayershell.namespace: "dwl-launcher"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; bottom: true; left: true; right: true }
    color: "transparent"
    visible: mode !== ""

    MouseArea { anchors.fill: parent; onClicked: win.mode = "" }

    Box {
        anchors.centerIn: parent
        width: mode === "apps" ? 420 : 300
        height: list.y + list.height + 9
        MouseArea { anchors.fill: parent }

        Label {
            anchors.horizontalCenter: parent.horizontalCenter
            y: 4
            text: mode === "apps" ? "Applications" : mode === "clip" ? "Clipboard" : mode === "projects" ? "Projects" : mode === "power" ? "Power"
                : ({ Logout: "Log out?", Reboot: "Reboot?", Shutdown: "Shut down?" })[pending] ?? ""
        }
        Rectangle { y: 21; width: parent.width; height: 1; color: Theme.fg }
        Rectangle {
            x: 8; y: 30
            width: parent.width - 16; height: 27
            visible: mode === "apps" || mode === "clip" || mode === "projects"
            color: Theme.bg
            border.color: Theme.fg
        }
        TextInput {
            id: input
            x: 15; y: 35
            height: 22
            width: parent.width - 30
            opacity: (mode === "apps" || mode === "clip" || mode === "projects") ? 1 : 0
            readOnly: mode !== "apps" && mode !== "clip" && mode !== "projects"
            clip: true
            color: Theme.fg
            selectionColor: Theme.fg
            selectedTextColor: Theme.bg
            font.family: Theme.font
            font.pixelSize: Theme.fontSize
            Keys.onEscapePressed: win.mode = ""
            Keys.onUpPressed: list.decrementCurrentIndex()
            Keys.onDownPressed: list.incrementCurrentIndex()
            Keys.onTabPressed: list.incrementCurrentIndex()
            Keys.onDeletePressed: if (win.mode === "clip") win.deleteClip(win.items[list.currentIndex])
            Keys.onReturnPressed: win.choose(win.items[list.currentIndex])
            Keys.onEnterPressed: win.choose(win.items[list.currentIndex])
        }
        ListView {
            id: list
            x: 8; y: (win.mode === "apps" || win.mode === "clip" || win.mode === "projects") ? 64 : 30
            width: parent.width - 16
            height: 24 * Math.min(8, Math.max(1, win.items.length))
            clip: true
            model: win.items
            highlightMoveDuration: 0
            keyNavigationWraps: true
            boundsBehavior: Flickable.StopAtBounds
            delegate: Rectangle {
                id: entry
                required property var modelData
                required property int index
                width: list.width; height: 24
                color: ListView.isCurrentItem ? Theme.fg : Theme.bg
                Label {
                    x: 6
                    width: parent.width - 12
                    anchors.verticalCenter: parent.verticalCenter
                    text: entry.modelData.name
                    color: entry.ListView.isCurrentItem ? Theme.bg : Theme.fg
                }
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    onPositionChanged: list.currentIndex = entry.index
                    onClicked: win.choose(entry.modelData)
                }
            }
        }
    }
}
