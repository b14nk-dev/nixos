{ pkgs, ... }:
let
  theme = import ../theme;
  css = ''
    window, .background, dialog, popover, menu {
      background-color: #${theme.bg};
      color: #${theme.text};
    }
    headerbar, .titlebar, toolbar, menubar {
      background: #${theme.bg};
      border-bottom: 1px solid #${theme.fg};
      box-shadow: none;
      background-image: none;
    }
    button, entry, spinbutton, combobox button {
      background: #${theme.bg};
      color: #${theme.text};
      border: 1px solid #${theme.border};
      border-radius: 0;
      box-shadow: none;
      background-image: none;
      text-shadow: none;
    }
    button:hover { border-color: #${theme.fg}; }
    button:active, button:checked, row:selected, menuitem:hover {
      background: #${theme.fg};
      color: #${theme.bg};
    }
    entry:focus, spinbutton:focus {
      border-color: #${theme.fg};
      box-shadow: inset 0 0 0 1px #${theme.fg};
    }
    menu, .menu, .context-menu, popover.background, popover > contents {
      background: #${theme.bg};
      color: #${theme.text};
      border: 1px solid #${theme.fg};
      border-radius: 0;
      box-shadow: 3px 3px 0 #${theme.shadow};
    }
    scrollbar slider { background: #${theme.dim}; border: none; min-width: 6px; min-height: 6px; }
    scrollbar slider:hover { background: #${theme.fg}; }
    tooltip, tooltip.background {
      background: #${theme.bg};
      color: #${theme.text};
      border: 1px solid #${theme.fg};
      border-radius: 0;
    }
  '';
in
{
  gtk = {
    enable = true;
    font = {
      name = theme.fonts.ui;
      size = 12;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk3.extraCss = css;
    gtk4.extraCss = css;
  };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };
}
