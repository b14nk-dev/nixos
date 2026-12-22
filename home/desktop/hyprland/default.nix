{ lib, ... }:
{
  imports = [
    ./appearance.nix
    ./input.nix
    ./windowrules.nix
    ./monitor.nix
    ./clipboard.nix
    ./keybindings.nix
  ];

  xdg.configFile."hypr/hyprland.lua".text =
    lib.concatMapStringsSep "\n" (module: ''require("${module}")'') [
      "keybindings"
      "appearance"
      "input"
      "windowrules"
      "monitor"
    ]
    + "\n";
}
