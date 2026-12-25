{ ... }:
let
  theme = import ../../theme;
in
{
  programs.qutebrowser = {
    enable = true;
    settings = {
      colors = (import ./qutebrowser-colors.nix { inherit theme; }) // (import ./qutebrowser-chrome-colors.nix { inherit theme; });
      fonts = {
        default_family = theme.fonts.ui;
        default_size = 16;
        tabs.selected = "bold default_size default_family";
        tabs.unselected = "default_size default_family";
        statusbar = "default_size default_family";
        completion.entry = "default_size default_family";
        completion.category = "bold default_size default_family";
        hints = "bold default_size default_family";
        keyhint = "default_size default_family";
        prompts = "default_size default_family";
        web.family.standard = theme.fonts.ui;
        web.family.fixed = theme.fonts.mono;
        web.family.serif = theme.fonts.ui;
        web.size.default = 16;
      };
      tabs = {
        background = true;
        show = "multiple";
        position = "top";
        title.alignment = "left";
        indicator.width = 0;
        padding = { top = 4; bottom = 4; left = 6; right = 6; };
      };
      statusbar = {
        show = "always";
        padding = { top = 3; bottom = 3; left = 6; right = 6; };
        widgets = [ "url" "scroll" "tabs" "keyboard" ];
      };
      completion.show = "auto";
      hints.chars = "asdfghjkl";
      input.partial_timeout = 0;
      url.auto_search = true;
      url.default_page = "about:blank";
      url.start_pages = [ "about:blank" ];
      zoom.default = "100%";
      content.autoplay = false;
    };
  };
}
