{ theme }:
let
  c = h: "#" + h;
in
{
  statusbar.normal.fg = c theme.text;
  statusbar.normal.bg = c theme.bg;
  statusbar.insert.fg = c theme.bg;
  statusbar.insert.bg = c theme.success;
  statusbar.passthrough.fg = c theme.bg;
  statusbar.passthrough.bg = c theme.purple;
  statusbar.private.fg = c theme.bg;
  statusbar.private.bg = c theme.warning;
  statusbar.command.fg = c theme.bg;
  statusbar.command.bg = c theme.warning;
  statusbar.command.private.fg = c theme.bg;
  statusbar.command.private.bg = c theme.warning;
  statusbar.url.fg = c theme.text;
  statusbar.url.error.fg = c theme.crit;
  statusbar.url.hover.fg = c theme.info;
  statusbar.url.success.https.fg = c theme.success;
  statusbar.url.warn.fg = c theme.warning;
  tabs.bar.bg = c theme.bg;
  tabs.odd.fg = c theme.dim;
  tabs.odd.bg = c theme.bg;
  tabs.even.fg = c theme.dim;
  tabs.even.bg = c theme.bg;
  tabs.selected.odd.fg = c theme.bg;
  tabs.selected.odd.bg = c theme.fg;
  tabs.selected.even.fg = c theme.bg;
  tabs.selected.even.bg = c theme.fg;
  webpage.bg = c theme.bg;
  webpage.preferred_color_scheme = "dark";
  tooltip.bg = c theme.bg;
  tooltip.fg = c theme.text;
}
