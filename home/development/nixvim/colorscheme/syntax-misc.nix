{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    Exception = { fg = c.red; bold = true; };
    PreProc = { fg = c.yellow; };
    Include = { fg = c.yellow; };
    Define = { fg = c.yellow; };
    Macro = { fg = c.yellow; };
    Type = { fg = c.blue; };
    StorageClass = { fg = c.blue; };
    Structure = { fg = c.blue; };
    Typedef = { fg = c.blue; };
    Special = { fg = c.yellow; };
    SpecialChar = { fg = c.magenta; };
    Tag = { fg = c.red; };
    Delimiter = { fg = c.textSecondary; };
    Debug = { fg = c.red; };
    Underlined = { fg = c.cyan; underline = true; };
    Error = { fg = c.red; bold = true; };
    Todo = { fg = c.bg; bg = c.yellow; bold = true; };
  };
}
