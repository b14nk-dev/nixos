{ ... }:

{
  programs.foot = {
    enable = true;

    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=10";
        pad = "12x10";
        dpi-aware = "yes";
      };

      mouse = {
        hide-when-typing = "yes";
      };

      colors-dark = {
        alpha = 1;
        background = "101010";
        foreground = "e5e5e5";

        regular0 = "181818";
        regular1 = "c98f8f";
        regular2 = "9dbfa7";
        regular3 = "d4b782";
        regular4 = "9db7d1";
        regular5 = "b5a3c7";
        regular6 = "9db7d1";
        regular7 = "d4d4d4";

        bright0 = "555555";
        bright1 = "d9a0a0";
        bright2 = "a9cbaf";
        bright3 = "dfc491";
        bright4 = "a9c3dc";
        bright5 = "c2b1d2";
        bright6 = "a9c3dc";
        bright7 = "ffffff";

        cursor = "090909 eeeeee";
        selection-foreground = "ffffff";
        selection-background = "303030";
        urls = "9db7d1";
      };
    };
  };
}
