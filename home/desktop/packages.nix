{ pkgs, claude-desktop, ... }:

{
  home.packages = with pkgs; [
    grim
    slurp
    wl-clipboard
    cliphist
    brightnessctl
    playerctl
    libnotify
    quickshell
    obsidian
    claude-desktop.packages.${pkgs.system}.default
  ];
}
