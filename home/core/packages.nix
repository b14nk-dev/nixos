{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    pavucontrol
    libnotify
  ];

  fonts.fontconfig.enable = true;
}
