{ ... }:
{
  imports = [
    ./options.nix
    ./keymaps.nix
    ./packages.nix
    ./lua-configs.nix
    ./treesitter.nix
    ./autocmd.nix
    ./lsp
    ./oil.nix
    ./lint.nix
    ./mini
    ./colorscheme.nix
    ./filetype.nix
    ./formatting.nix
    ./statusline.nix
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals.mapleader = " ";
  };
}
