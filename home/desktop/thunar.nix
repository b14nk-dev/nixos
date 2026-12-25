{ pkgs, ... }:
{
  home.packages = with pkgs; [
    thunar
    thunar-volman
    tumbler
    file-roller
  ];

  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "inode/directory" = "thunar.desktop";
      "application/x-directory" = "thunar.desktop";
    };
  };
}
