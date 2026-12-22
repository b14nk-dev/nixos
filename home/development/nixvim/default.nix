{ ... }:
{
  imports = [
    ./options.nix
    ./keymaps.nix
    ./plugins.nix
    ./packages.nix
    ./lua-configs.nix
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals.mapleader = " ";
  };
}
