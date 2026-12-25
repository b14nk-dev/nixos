{ ... }:
let
  theme = import ../../theme;
  css = import ./librewolf-css.nix { inherit theme; };
in
{
  programs.librewolf = {
    enable = true;
    profiles.default = {
      id = 0;
      isDefault = true;
      userChrome = css.userChrome;
      userContent = css.userContent;
      settings = {
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        "extensions.activeThemeID" = "firefox-compact-dark@mozilla.org";
        "ui.systemUsesDarkTheme" = 1;
        "browser.theme.toolbar-theme" = 0;
        "browser.theme.content-theme" = 0;
        "layout.css.prefers-color-scheme.content-override" = 0;
        "devtools.theme" = "dark";
        "font.name.sans-serif.x-western" = theme.fonts.ui;
        "font.name.serif.x-western" = theme.fonts.ui;
        "font.name.monospace.x-western" = theme.fonts.mono;
        "font.size.variable.x-western" = 16;
        "font.size.monospace.x-western" = 16;
        "browser.uidensity" = 1;
        "browser.compactmode.show" = true;
        "browser.toolbars.bookmarks.visibility" = "never";
        "browser.startup.page" = 0;
        "browser.startup.homepage" = "about:blank";
        "browser.newtabpage.enabled" = false;
      };
    };
  };
}
