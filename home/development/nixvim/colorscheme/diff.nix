{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    DiffAdd = { fg = c.green; bg = c.surfaceElevated; };
    DiffChange = { fg = c.yellow; bg = c.surfaceElevated; };
    DiffDelete = { fg = c.red; bg = c.surfaceElevated; };
    DiffText = { fg = c.text; bg = c.surfaceSelected; bold = true; };
    LspReferenceText = { bg = c.surfaceElevated; };
    LspReferenceRead = { bg = c.surfaceElevated; };
    LspReferenceWrite = { bg = c.surfaceElevated; underline = true; };
  };
}
