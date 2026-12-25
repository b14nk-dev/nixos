{ ... }:

{
  imports = [
    ./quickshell.nix
    ./browsers
    ./thunar.nix
    ./packages.nix
    ./gtk.nix
  ];
  xdg.dataFile."wallpapers" = {
    source = ../../wallpapers;
    recursive = true;
  };
}
