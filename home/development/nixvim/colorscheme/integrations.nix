{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    MiniJump2dSpot = { fg = c.bg; bg = c.cyan; bold = true; };
    MiniJump2dSpotUnique = { fg = c.bg; bg = c.yellow; bold = true; };
    MiniJump2dSpotAhead = { fg = c.textMuted; bg = c.surface; };
    MiniJump2dDim = { fg = c.textDisabled; };
    MiniIndentscopeSymbol = { fg = c.textDisabled; };
    MiniIndentscopeSymbolOff = { fg = c.borderSubtle; };
    MiniTrailspace = { bg = c.red; };
  };
}
