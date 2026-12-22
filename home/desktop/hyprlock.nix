{ ... }:
let
  theme = import ../theme;
in
{
  programs.hyprlock = {
    enable = true;

    settings = {
      general = {
        hide_cursor = true;
        grace = 0;
        disable_loading_bar = true;
      };

      background = [
        {
          monitor = "";
          color = "rgb(${theme.bg})";
        }
      ];
      input-field = [
        {
          monitor = "";
          size = "300, 45";
          outline_thickness = 1;
          dots_size = 0.25;
          dots_spacing = 0.3;
          dots_center = true;

          outer_color = "rgb(${theme.border})";
          inner_color = "rgb(${theme.surface})";
          font_color = "rgb(${theme.text})";
          check_color = "rgb(${theme.success})";
          fail_color = "rgb(${theme.error})";

          placeholder_text = "Password";
          fail_text = "Authentication failed";
          rounding = 3;

          position = "0, -80";
          halign = "center";
          valign = "center";
        }
      ];

      label = [
        {
          monitor = "";
          text = "cmd[update:1000] date +'%A, %d %B %Y'";
          color = "rgb(${theme.text})";
          font_size = 16;
          font_family = "JetBrainsMono Nerd Font";
          position = "0, 100";
          halign = "center";
          valign = "center";
        }
        {
          monitor = "";
          text = "cmd[update:1000] date +'%H:%M:%S'";
          color = "rgb(${theme.focus})";
          font_size = 48;
          font_family = "JetBrainsMono Nerd Font";
          position = "0, 40";
          halign = "center";
          valign = "center";
        }

      ];
    };
  };
}
