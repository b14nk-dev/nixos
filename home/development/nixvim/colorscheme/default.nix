{ lib, ... }:
let
  palette = import ./palette.nix { inherit lib; };
in
{
  imports = [
    ./diagnostics.nix
    ./diff.nix
    ./editor-misc.nix
    ./editor.nix
    ./extras.nix
    ./integrations.nix
    ./syntax-misc.nix
    ./syntax.nix
    ./treesitter-keywords.nix
    ./treesitter-literals.nix
    ./treesitter-vars.nix
    ./ui.nix
  ];

  programs.nixvim = {
    opts.background = "dark";
    extraConfigLuaPre = lib.mkBefore ''
      vim.cmd("highlight clear")
      if vim.fn.exists("syntax_on") == 1 then
        vim.cmd("syntax reset")
      end
      vim.g.colors_name = "b14nk-color"
    '';
    globals = lib.listToAttrs (
      lib.imap0 (i: v: lib.nameValuePair "terminal_color_${toString i}" v) [
        palette.ansi.black
        palette.ansi.red
        palette.ansi.green
        palette.ansi.yellow
        palette.ansi.blue
        palette.ansi.magenta
        palette.ansi.cyan
        palette.ansi.white
        palette.ansi.brightBlack
        palette.ansi.brightRed
        palette.ansi.brightGreen
        palette.ansi.brightYellow
        palette.ansi.brightBlue
        palette.ansi.brightMagenta
        palette.ansi.brightCyan
        palette.ansi.brightWhite
      ]
    );
  };
}
