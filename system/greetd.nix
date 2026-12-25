{ pkgs, ... }:
let
  theme = import ../home/theme;
  tuigreetConfig = pkgs.writeText "tuigreet-config.toml" ''
    [display]
    show_time = true

    [remember]
    username = true
    user_session = true

    [session]
    command = "/etc/xdg/dwl-session"

    [theme]
    border = "#${theme.border}"
    text = "#${theme.text}"
    time = "#${theme.info}"
    container = "#${theme.surface}"
    title = "#${theme.purple}"
    greet = "#${theme.success}"
    prompt = "#${theme.info}"
    input = "#${theme.focus}"
    action = "#${theme.textSecondary}"
    button = "#${theme.error}"
  '';
in
{
  services.greetd = {
    enable = true;
    useTextGreeter = true;

    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --config ${tuigreetConfig}";
      user = "greeter";
    };
  };
}
