{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    "@string" = { fg = c.green; };
    "@string.escape" = { fg = c.yellow; };
    "@character" = { fg = c.green; };
    "@punctuation.delimiter" = { fg = c.muted; };
    "@punctuation.bracket" = { fg = c.textSecondary; };
    "@punctuation.special" = { fg = c.muted; };
    "@tag" = { fg = c.red; };
    "@tag.attribute" = { fg = c.yellow; };
    "@markup.heading" = { fg = c.blue; bold = true; };
    "@markup.link" = { fg = c.cyan; underline = true; };
    "@markup.raw" = { fg = c.green; };
  };
}
