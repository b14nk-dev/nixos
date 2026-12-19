{ config, pkgs, ... }:
{
  home.username = "b14nk";
  home.homeDirectory = "/home/b14nk";

  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

  xdg.userDirs = {
   enable = true;
   createDirectories = true;

   desktop = "${config.home.homeDirectory}/Desktop";
   documents = "${config.home.homeDirectory}/Documents";
   downloads = "${config.home.homeDirectory}/Downloads";
   musics = "${config.home.homeDirectory}/Music";
   pictures = "${config.home.homeDirectory}/Pictures";
   videos = "${config.home.homeDirectory}/Videos";
   templates = "${config.home.homeDirectory}/Templates";
   publicShare = "${config.home.homeDirectory}/Public";
  };
}
