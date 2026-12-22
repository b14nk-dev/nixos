{ pkgs, ... }:

{
  home.packages = with pkgs; [
    grim
    slurp
    wl-clipboard
    cliphist
    hyprpicker
    brightnessctl
    playerctl
    libnotify
    brave-origin
    hyprpolkitagent
  ];
}
