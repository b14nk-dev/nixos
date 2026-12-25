{ theme }:
let
  c = h: "#" + h;
in
{
  completion.fg = c theme.text;
  completion.odd.bg = c theme.bg;
  completion.even.bg = c theme.surfaceElevated;
  completion.category.fg = c theme.dim;
  completion.category.bg = c theme.bg;
  completion.category.border.top = c theme.border;
  completion.category.border.bottom = c theme.border;
  completion.item.selected.fg = c theme.bg;
  completion.item.selected.bg = c theme.fg;
  completion.item.selected.border.top = c theme.fg;
  completion.item.selected.border.bottom = c theme.fg;
  completion.item.selected.match.fg = c theme.warning;
  completion.match.fg = c theme.warning;
  completion.scrollbar.fg = c theme.border;
  completion.scrollbar.bg = c theme.bg;
  contextmenu.menu.bg = c theme.bg;
  contextmenu.menu.fg = c theme.text;
  contextmenu.selected.bg = c theme.fg;
  contextmenu.selected.fg = c theme.bg;
  contextmenu.disabled.bg = c theme.bg;
  contextmenu.disabled.fg = c theme.dim;
  downloads.bar.bg = c theme.surfaceElevated;
  downloads.start.fg = c theme.info;
  downloads.start.bg = c theme.bg;
  downloads.stop.fg = c theme.success;
  downloads.stop.bg = c theme.bg;
  downloads.system.fg = c theme.dim;
  downloads.system.bg = c theme.bg;
  downloads.error.fg = c theme.crit;
  downloads.error.bg = c theme.bg;
  hints.fg = c theme.bg;
  hints.bg = c theme.fg;
  hints.match.fg = c theme.warning;
  keyhint.fg = c theme.text;
  keyhint.suffix.fg = c theme.warning;
  keyhint.bg = c theme.surfaceElevated;
  messages.error.fg = c theme.bg;
  messages.error.bg = c theme.crit;
  messages.error.border = c theme.crit;
  messages.warning.fg = c theme.bg;
  messages.warning.bg = c theme.warning;
  messages.warning.border = c theme.warning;
  messages.info.fg = c theme.bg;
  messages.info.bg = c theme.info;
  messages.info.border = c theme.info;
  prompts.fg = c theme.text;
  prompts.border = c theme.fg;
  prompts.bg = c theme.bg;
  prompts.selected.fg = c theme.bg;
  prompts.selected.bg = c theme.fg;
}
