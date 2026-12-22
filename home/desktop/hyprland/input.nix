{ lib, ... }:
let
  lua = value: lib.generators.toLua { } value;
in
{
  xdg.configFile."hypr/input.lua".text = ''
    hl.config(${
      lua {
        input = {
          kb_layout = "us";
          repeat_rate = 40;
          repeat_delay = 350;
          touchpad = {
            natural_scroll = true;
            tap_to_click = true;
            drag_lock = true;
            disable_while_typing = true;
            clickfinger_behavior = true;
            scroll_factor = 1;
          };
        };
      }
    })
  '';
}
