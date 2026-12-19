{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    pavucontrol
    opencode
  ];

  fonts.fontconfig.enable = true;
}
