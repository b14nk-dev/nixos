{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    Normal = { fg = c.text; bg = "none"; };
    NormalFloat = { fg = c.text; bg = c.bg; };
    FloatBorder = { fg = c.accent; bg = c.bg; };
    Cursor = { fg = c.bg; bg = c.focus; };
    CursorLine = { bg = c.surface; };
    CursorLineNr = { fg = c.accent; bold = true; };
    LineNr = { fg = c.muted; };
    SignColumn = { fg = c.textMuted; bg = "none"; };
    ColorColumn = { bg = c.surface; };
    Visual = { fg = c.bg; bg = c.selectionBg; };
    Search = { fg = c.bg; bg = c.yellow; bold = true; };
    IncSearch = { fg = c.bg; bg = c.accent; bold = true; };
    CurSearch = { fg = c.bg; bg = c.focus; bold = true; };
    MatchParen = { fg = c.text; bg = c.surfaceSelected; bold = true; underline = true; };
    Folded = { fg = c.textMuted; bg = c.surface; };
  };
}
