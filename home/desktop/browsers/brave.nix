{ pkgs, ... }:
{
  home.packages = [ pkgs.brave-origin ];

  xdg.desktopEntries.brave-origin = {
    name = "Brave Origin";
    genericName = "Web Browser";
    exec = "${pkgs.brave-origin}/bin/brave-origin --force-dark-mode --enable-features=WebUIDarkMode --force-color-profile=srgb %U";
    terminal = false;
    categories = [ "Network" "WebBrowser" ];
    mimeType = [ "text/html" "application/xhtml+xml" "x-scheme-handler/http" "x-scheme-handler/https" ];
    settings.StartupWMClass = "brave-origin";
  };
}
