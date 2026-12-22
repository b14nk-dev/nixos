{ lib, ... }:
let
  lua = value: lib.generators.toLua { } value;
in
{
  xdg.configFile."hypr/monitor.lua".text = ''
    -- MONITOR CONFIGURATION

    hl.monitor(${
      lua {
        output = "";
        mode = "1920x1080@60";
        scale = 1;
      }
    })
  '';
}
