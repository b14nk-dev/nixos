{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    "@comment" = { link = "Comment"; };
    "@comment.documentation" = { fg = c.muted; italic = true; };
    "@comment.todo" = { link = "Todo"; };
    "@variable" = { fg = c.text; };
    "@variable.builtin" = { fg = c.muted; italic = true; };
    "@parameter" = { fg = c.text; };
    "@property" = { fg = c.blue; };
    "@field" = { fg = c.blue; };
    "@function" = { fg = c.cyan; };
    "@function.call" = { fg = c.cyan; };
    "@function.method" = { fg = c.cyan; };
    "@function.builtin" = { fg = c.blue; };
    "@method" = { fg = c.cyan; };
    "@constructor" = { fg = c.yellow; };
  };
}
