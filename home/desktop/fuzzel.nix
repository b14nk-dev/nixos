{ ... }:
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
        background = "101010f2";
        text = "e5e5e5ff";
        match = "d4d4d4ff";
        selection = "303030ff";
        selection-text = "ffffffff";
        selection-match = "ffffffff";
        border = "444444ff";
      };

      border = {
        width = 1;
        radius = 3;
      };
    };
  };
}
