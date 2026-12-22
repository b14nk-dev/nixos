{ ... }:
{
  imports = [
    ./appearance.nix
    ./input.nix
    ./windowsrules.nix
    ./monitor.nix
  ];

  xdg.configFile."hypr/hyprland.lua".source = ./hyprland.lua;
  xdg.configFile."hypr/keybindings.lua".source = ./keybindings.lua;
  xdg.configFile."hypr/autostart.lua".source = ./autostart.lua;
}
