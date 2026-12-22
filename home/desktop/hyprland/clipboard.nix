{ config, pkgs, ... }:
let
  target = config.wayland.systemd.target;

  watcher = type: description: {
    Unit = {
      Description = description;
      PartOf = [ target ];
      After = [ target ];
      ConditionEnvironment = "WAYLAND_DISPLAY";
    };
    Service = {
      ExecStart = "${pkgs.wl-clipboard}/bin/wl-paste --type ${type} --watch ${pkgs.cliphist}/bin/cliphist store";
      Restart = "on-failure";
    };
    Install.WantedBy = [ target ];
  };
in
{
  systemd.user.services = {
    cliphist-text = watcher "text" "Clipboard history watcher (text)";
    cliphist-image = watcher "image" "Clipboard history watcher (image)";
  };
}
