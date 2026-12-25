{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    FoldColumn = { fg = c.textDisabled; bg = "none"; };
    Whitespace = { fg = c.textDisabled; };
    NonText = { fg = c.textDisabled; };
    SpecialKey = { fg = c.textDisabled; };
    EndOfBuffer = { fg = c.surface; };
    WinSeparator = { fg = c.borderSubtle; };
  };
}
