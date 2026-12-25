{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    MiniHipatternsFixme = { fg = c.bg; bg = c.red; bold = true; };
    MiniHipatternsHack = { fg = c.bg; bg = c.orange; bold = true; };
    MiniHipatternsTodo = { fg = c.bg; bg = c.yellow; bold = true; };
    MiniHipatternsNote = { fg = c.bg; bg = c.cyan; bold = true; };
    MiniClueBorder = { fg = c.accent; bg = c.bg; };
    MiniClueTitle = { fg = c.accent; bg = c.surfaceElevated; bold = true; };
    MiniClueNextKey = { fg = c.cyan; bold = true; };
    MiniClueDescGroup = { fg = c.accent; bold = true; };
  };
}
