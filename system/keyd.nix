{ lib, ... }:
{
  users.groups.keyd = { };
  users.users.b14nk.extraGroups = [ "keyd" ];

  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];

      settings = {
        main = {
          capslock = "overload(navigation, esc)";
          esc = "capslock";
          leftcontrol = "layer(alt)";
          leftalt = "layer(control)";
          leftmeta = "layer(super)";
        };

        "super:M" = {
          c = "C-insert";
          v = "S-insert";
          x = "C-x";
          a = "C-a";
        };

        navigation = {
          h = "left";
          j = "down";
          k = "up";
          l = "right";
        };
      };
    };
  };

  systemd.services.keyd.serviceConfig = {
    CapabilityBoundingSet = lib.mkAfter [ "CAP_SETGID" ];
    SupplementaryGroups = lib.mkAfter [ "keyd" ];
  };
}
