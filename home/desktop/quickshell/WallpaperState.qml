pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property bool visible: false
    property var items: []
    property int index: 0
    readonly property string dir: Quickshell.env("HOME") + "/.local/share/wallpapers"
    readonly property string fallback: dir + "/blackhole.jpg"
    property string current: ""
    readonly property string source: "file://" + (current !== "" ? current : fallback)

    function scan() { scanProc.running = false; scanProc.running = true; }
    function show() { Sys.calendarOpen = false; Notify.close(); scan(); visible = true; }
    function hide() { visible = false; }
    function toggle() { visible ? hide() : show(); }
    function move(d) {
        if (items.length === 0) return;
        index = (index + d + items.length) % items.length;
    }
    function apply() {
        if (items.length === 0) return;
        current = items[index];
        cache.setText(current + "\n");
        hide();
    }

    IpcHandler {
        target: "wallpaper"
        function toggle(): void { root.toggle() }
        function open(): void { root.show() }
        function close(): void { root.hide() }
    }

    FileView {
        id: cache
        path: Quickshell.env("HOME") + "/.cache/current_wallpaper"
        printErrors: false
        onLoaded: {
            const p = text().trim();
            if (p === "") return;
            if (root.current === "") root.current = p;
            const i = root.items.indexOf(p);
            if (i >= 0) root.index = i;
        }
    }

    Process {
        id: scanProc
        command: ["sh", "-c", "find \"$1\" -maxdepth 1 -type f \\( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \\) | sort", "sh", root.dir]
        stdout: StdioCollector {
            onStreamFinished: {
                root.items = text.trim() === "" ? [] : text.trim().split("\n");
                const i = root.items.indexOf(root.current);
                if (i >= 0 && !root.visible) root.index = i;
            }
        }
    }

    Component.onCompleted: scan()
}
