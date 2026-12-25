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

  systemd.user.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland;xcb";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    MOZ_ENABLE_WAYLAND = "1";
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
  };

}
