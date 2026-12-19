{ config, pkgs, ... };
{
  home.username = "b14nk";
  home.homeDirectory = "/home/b14nk";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;
}
