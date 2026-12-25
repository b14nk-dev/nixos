import QtQuick
import Quickshell

ShellRoot {
    Variants { model: Quickshell.screens; Wallpaper {} }
    Variants { model: Quickshell.screens; Bar {} }
    Variants { model: Quickshell.screens; VolumeOSD {} }
    Variants { model: Quickshell.screens; BrightnessOSD {} }
    Variants { model: Quickshell.screens; NetworkOSD {} }
    Variants { model: Quickshell.screens; PowerProfileOSD {} }
    Variants { model: Quickshell.screens; BluetoothOSD {} }
    Notifications {}
    NotificationCenter {}
    PowerMenu {}
    Launcher {}
    WallpaperSwitcher {}
    Calendar {}
    Lock {}
    Polkit {}
}
