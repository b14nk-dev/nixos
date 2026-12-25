{ lib, ... }:
let
  c = (import ./palette.nix { inherit lib; }).c;
in
{
  programs.nixvim.highlight = {
    DiagnosticError = { fg = c.red; };
    DiagnosticWarn = { fg = c.yellow; };
    DiagnosticInfo = { fg = c.cyan; };
    DiagnosticHint = { fg = c.green; };
    DiagnosticOk = { fg = c.green; };
    DiagnosticVirtualTextError = { fg = c.red; italic = true; };
    DiagnosticVirtualTextWarn = { fg = c.yellow; italic = true; };
    DiagnosticVirtualTextInfo = { fg = c.cyan; italic = true; };
    DiagnosticVirtualTextHint = { fg = c.green; italic = true; };
    DiagnosticUnderlineError = { sp = c.red; undercurl = true; };
    DiagnosticUnderlineWarn = { sp = c.yellow; undercurl = true; };
    DiagnosticUnderlineInfo = { sp = c.cyan; undercurl = true; };
    DiagnosticUnderlineHint = { sp = c.green; undercurl = true; };
  };
}
