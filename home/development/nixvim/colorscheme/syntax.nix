{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    Comment = { fg = c.muted; italic = true; };
    Constant = { fg = c.orange; };
    String = { fg = c.green; };
    Character = { fg = c.green; };
    Number = { fg = c.orange; };
    Boolean = { fg = c.orange; };
    Float = { fg = c.orange; };
    Identifier = { fg = c.text; };
    Function = { fg = c.cyan; };
    Statement = { fg = c.magenta; bold = true; };
    Conditional = { fg = c.text; bold = true; };
    Repeat = { fg = c.text; bold = true; };
    Label = { fg = c.yellow; };
    Operator = { fg = c.textSecondary; };
    Keyword = { fg = c.magenta; bold = true; };
  };
}
