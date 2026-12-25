{ pkgs, ... }:
{
  home.packages = [ pkgs.st-dotmatrix pkgs.st-cwd ];

  xdg.desktopEntries.st = {
    name = "st";
    genericName = "Terminal";
    exec = "${pkgs.st-cwd}/bin/st-cwd";
    terminal = false;
    categories = [ "System" "TerminalEmulator" ];
  };
}
