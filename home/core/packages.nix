{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    pavucontrol
  ];

  fonts.fontconfig.enable = true;
}
