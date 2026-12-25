{ pkgs, bins }:
pkgs.writeShellScript "dwl-startup" ''
  set -eu
  runtime="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
  mkdir -p "$runtime"
  export XDG_RUNTIME_DIR="$runtime"
  export XDG_SESSION_TYPE=wayland
  export XDG_CURRENT_DESKTOP=dwl
  export XDG_SESSION_DESKTOP=dwl
  export DBUS_SESSION_BUS_ADDRESS="''${DBUS_SESSION_BUS_ADDRESS:-unix:path=$runtime/bus}"
  export XCURSOR_THEME="Bibata-Modern-Classic"
  export XCURSOR_SIZE="24"
  export NIXOS_OZONE_WL=1
  export MOZ_ENABLE_WAYLAND=1
  export QT_QPA_PLATFORM="wayland;xcb"
  export GDK_BACKEND="wayland,x11"
  export PATH="$HOME/.nix-profile/bin:$HOME/.local/bin:/run/current-system/sw/bin:$PATH"
  export XDG_DATA_DIRS="''${XDG_DATA_DIRS:-/run/current-system/sw/share:/usr/local/share:/usr/share}"

  # Store the dwl IPC status stream for the Quickshell bar.
  ( ${bins.dwlmsg} -w -tlc > "$runtime/dwl-status" 2>/dev/null || true ) &

  # Clipboard history (text and images).
  ${pkgs.wl-clipboard}/bin/wl-paste --watch ${pkgs.cliphist}/bin/cliphist store &
  ${pkgs.wl-clipboard}/bin/wl-paste --type image --watch ${pkgs.cliphist}/bin/cliphist store &

  # Publish the session environment to systemd user services.
  systemctl --user import-environment WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP \
    XDG_SESSION_TYPE XDG_RUNTIME_DIR XCURSOR_THEME XCURSOR_SIZE 2>/dev/null || true

  exec ${bins.quickshell} </dev/null
''
