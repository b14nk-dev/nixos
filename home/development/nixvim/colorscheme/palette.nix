{ lib }:
let
  t = import ../../../theme;
  hex = v: "#${v}";
  ansi = lib.mapAttrs (_: hex) t.ansi;
  c = {
    bg = hex t.bg;
    surface = hex t.surface;
    surfaceElevated = hex t.surfaceElevated;
    surfaceSelected = hex t.surfaceElevated;
    text = hex t.text;
    textSecondary = hex t.textSecondary;
    textMuted = hex t.textMuted;
    textDisabled = hex t.textDisabled;
    borderSubtle = hex t.borderSubtle;
    focus = hex t.focus;
    selectionBg = hex t.selectionBg;
    red = hex t.error;
    yellow = hex t.warning;
    orange = ansi.brightYellow;
    green = hex t.success;
    cyan = hex t.info;
    blue = ansi.brightBlue;
    magenta = hex t.purple;
    accent = hex t.info;
    muted = hex t.textMuted;
    panel = hex t.surfaceElevated;
  };
in
{
  inherit c ansi;
}
