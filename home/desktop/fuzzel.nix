{ ... }:
let
  theme = import ../theme;
in
{
  programs.fuzzel = {
    enable = true;

    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=10";
        terminal = "foot";
        layer = "overlay";
        width = 45;
        lines = 10;
        prompt = " ❯  ";
      };

      colors = {
        background = "${theme.surface}f2";
        text = "${theme.text}ff";
        match = "${theme.textSecondary}ff";
        selection = "${theme.surfaceSelected}ff";
        selection-text = "${theme.selectionFg}ff";
        selection-match = "${theme.selectionFg}ff";
        border = "${theme.border}ff";
      };

      border = {
        width = 1;
        radius = 3;
      };
    };
  };
}
