{ config, pkgs, ... }:
let
  theme = import ../theme;
in
{
  services.mako = {
    enable = true;

    settings = {
      font = "JetBrainsMono Nerd Font 10";

      background-color = "#${theme.surface}";
      text-color = "#${theme.text}";
      border-color = "#${theme.border}";
      progress-color = "over #${theme.surfaceSelected}";

      border-size = 1;
      border-radius = 3;
      padding = 12;
      margin = 10;
      width = 340;
      height = 120;

      default-timeout = 5000;
      ignore-timeout = false;

      anchor = "top-right";
      layer = "overlay";

      "urgency=low" = {
        border-color = "#${theme.textDisabled}";
        default-timeout = 3000;
      };

      "urgency=normal" = {
        border-color = "#${theme.info}";
        default-timeout = 5000;
      };

      "urgency=critical" = {
        border-color = "#${theme.error}";
        default-timeout = 0;
      };
    };
  };

  systemd.user.services.mako = {
    Unit = {
      Description = "Mako notification daemon";
      PartOf = [ config.wayland.systemd.target ];
      After = [ config.wayland.systemd.target ];
      ConditionEnvironment = "WAYLAND_DISPLAY";
    };
    Service = {
      Type = "dbus";
      BusName = "org.freedesktop.Notifications";
      ExecStart = "${pkgs.mako}/bin/mako";
      ExecReload = "${pkgs.mako}/bin/makoctl reload";
      Restart = "on-failure";
    };
    Install.WantedBy = [ config.wayland.systemd.target ];
  };
}
