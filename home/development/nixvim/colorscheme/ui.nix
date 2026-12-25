{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    StatusLine = { fg = c.text; bg = c.surface; };
    StatusLineNC = { fg = c.textMuted; bg = c.surface; };
    TabLine = { fg = c.textMuted; bg = c.surface; };
    TabLineFill = { bg = c.bg; };
    TabLineSel = { fg = c.text; bg = c.surfaceSelected; bold = true; };
    Directory = { fg = c.blue; bold = true; };
    OilDir = { fg = c.blue; bold = true; };
    OilDirHidden = { fg = c.muted; };
    OilDirIcon = { fg = c.blue; };
    Pmenu = { fg = c.text; bg = c.bg; };
    PmenuSel = { fg = c.focus; bg = c.surfaceSelected; bold = true; };
    PmenuSbar = { bg = c.surfaceElevated; };
    PmenuThumb = { bg = c.accent; };
    WildMenu = { fg = c.bg; bg = c.accent; };
  };
}
