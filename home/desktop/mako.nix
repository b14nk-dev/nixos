{ ... }:
{
  services.mako = {
    enable = true;

    settings = {
      font = "JetBrainsMono Nerd Font 10";

      background-color = "#101010";
      text-color = "#e5e5e5";
      border-color = "#444444";
      progress-color = "over #303030";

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
        border-color = "#666666";
        default-timeout = 3000;
      };

      "urgency=normal" = {
        border-color = "#9db7d1";
        default-timeout = 5000;
      };

      "urgency=critical" = {
        border-color = "#c98f8f";
        default-timeout = 0;
      };
    };
  };
}
