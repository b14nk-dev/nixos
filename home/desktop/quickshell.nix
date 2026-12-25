{ pkgs, ... }:
let
  theme = import ../theme;
in
{
  xdg.configFile = {
    "quickshell/Theme.qml".text = ''
      pragma Singleton
      import QtQuick
      import Quickshell

      Singleton {
          readonly property color bg: "#${theme.bg}"
          readonly property color fg: "#${theme.text}"
          readonly property color dim: "#${theme.textSecondary}"
          readonly property color line: "#${theme.border}"
          readonly property color shadow: "#${theme.shadow}"
          readonly property color surface: "#${theme.surface}"
          readonly property color surfaceElevated: "#${theme.surfaceElevated}"
          readonly property color accent: "#${theme.accent}"
          readonly property color crit: "#${theme.crit}"
          readonly property color success: "#${theme.success}"
          readonly property color warning: "#${theme.warning}"
          readonly property color info: "#${theme.info}"
          readonly property color purple: "#${theme.purple}"
          readonly property string font: "${theme.fonts.ui}"
          readonly property string icon: "${theme.fonts.fallback}"
          readonly property string mono: "${theme.fonts.mono}"
          readonly property string terminal: "st-cwd"
          readonly property string dwlmsg: "${pkgs.dwlmsg}/bin/dwlmsg"
          readonly property string quickshell: "${pkgs.quickshell}/bin/quickshell"
          readonly property int fontSize: 16
      }
    '';
    "quickshell/shell.qml".source = ./quickshell/shell.qml;
    "quickshell/Box.qml".source = ./quickshell/Box.qml;
    "quickshell/Label.qml".source = ./quickshell/Label.qml;
    "quickshell/Sys.qml".source = ./quickshell/Sys.qml;
    "quickshell/Wallpaper.qml".source = ./quickshell/Wallpaper.qml;
    "quickshell/Bar.qml".source = ./quickshell/Bar.qml;
    "quickshell/Notifications.qml".source = ./quickshell/Notifications.qml;
    "quickshell/Launcher.qml".source = ./quickshell/Launcher.qml;
    "quickshell/Lock.qml".source = ./quickshell/Lock.qml;
    "quickshell/Polkit.qml".source = ./quickshell/Polkit.qml;
    "quickshell/Calendar.qml".source = ./quickshell/Calendar.qml;
    "quickshell/Notify.qml".source = ./quickshell/Notify.qml;
    "quickshell/NotificationCenter.qml".source = ./quickshell/NotificationCenter.qml;
    "quickshell/PowerMenu.qml".source = ./quickshell/PowerMenu.qml;
    "quickshell/VolumeOSD.qml".source = ./quickshell/VolumeOSD.qml;
    "quickshell/BrightnessOSD.qml".source = ./quickshell/BrightnessOSD.qml;
    "quickshell/NetworkOSD.qml".source = ./quickshell/NetworkOSD.qml;
    "quickshell/PowerProfileOSD.qml".source = ./quickshell/PowerProfileOSD.qml;
    "quickshell/BluetoothOSD.qml".source = ./quickshell/BluetoothOSD.qml;
    "quickshell/WallpaperState.qml".source = ./quickshell/WallpaperState.qml;
    "quickshell/WallpaperSwitcher.qml".source = ./quickshell/WallpaperSwitcher.qml;
  };
}
