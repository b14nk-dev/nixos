{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    "@keyword" = { fg = c.magenta; bold = true; };
    "@keyword.function" = { fg = c.magenta; bold = true; };
    "@keyword.return" = { fg = c.magenta; bold = true; };
    "@conditional" = { fg = c.magenta; bold = true; };
    "@repeat" = { fg = c.magenta; bold = true; };
    "@operator" = { fg = c.textSecondary; };
    "@type" = { fg = c.blue; };
    "@type.builtin" = { fg = c.blue; };
    "@constant" = { fg = c.yellow; };
    "@constant.builtin" = { fg = c.orange; };
    "@number" = { fg = c.orange; };
    "@boolean" = { fg = c.orange; };
  };
}
