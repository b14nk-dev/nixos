{ pkgs, lib, ... }:
let
  theme = import ../../home/theme;
  bins = {
    st = "${pkgs.st-cwd}/bin/st-cwd";
    browser = "${pkgs.librewolf}/bin/librewolf";
    thunar = "${pkgs.thunar}/bin/thunar";
    quickshell = "${pkgs.quickshell}/bin/quickshell";
    dwlmsg = "${pkgs.dwlmsg}/bin/dwlmsg";
  };
  keys = import ./keys.nix { inherit bins; };
  configH = import ./config.nix { inherit bins theme keys; };
  focusdirPatch = pkgs.fetchurl {
    url = "https://codeberg.org/dwl/dwl-patches/raw/commit/6b29c8110e01292d5102c48a1100e646edb65394/patches/focusdir/focusdir-0.9.patch";
    hash = "sha256-zsEYWYgTDwog7CSXEyQYfjTQjyct2d4STGhAH9j9cmg=";
  };
  ipcPatch = pkgs.fetchurl {
    url = "https://codeberg.org/dwl/dwl-patches/raw/commit/6b29c8110e01292d5102c48a1100e646edb65394/patches/ipc/ipc.patch";
    hash = "sha256-nVU+OVbNNZYOwx0Tdfwlare+5gXRkS1JFxbJgwp4PKY=";
  };
  dwl = pkgs.dwl.override {
    inherit configH;
    enableXWayland = true;
    patches = [ focusdirPatch ipcPatch ];
  };
  startup = import ./startup.nix { inherit pkgs bins; };
  session = pkgs.writeShellScript "dwl-session" ''
    export XDG_RUNTIME_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
    exec ${dwl}/bin/dwl -s ${startup}
  '';
in
{
  environment.systemPackages = [
    dwl
    pkgs.xwayland
    pkgs.dwlmsg
    pkgs.st-cwd
  ];
  environment.etc."xdg/dwl-session".source = session;
}
