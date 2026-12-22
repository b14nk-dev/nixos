{ ... }:
{

  imports = [
    ./core
    ./shell
    ./terminal
    ./desktop
    ./development
  ];

  home.username = "b14nk";
  home.homeDirectory = "/home/b14nk";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
  home.file.".p10k.zsh".source = ./p10k.zsh;
  home.sessionPath = [
    "$HOME/.local/bin"
  ];
}
