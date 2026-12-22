{ ... }:
let
  theme = import ../theme;
in
{

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;

    defaultCommand = "fd --type f --hidden --follow --exclude .git";
    defaultOptions = [
      "--height 60%"
      "--border"
      "--layout=reverse"
    ];
    colors = {
      fg = "#${theme.text}";
      bg = "#${theme.surface}";
      hl = "#${theme.info}";

      "fg+" = "#${theme.focus}";
      "bg+" = "#${theme.surfaceSelected}";
      "hl+" = "#${theme.info}";

      info = "#${theme.warning}";
      prompt = "#${theme.success}";
      pointer = "#${theme.info}";
      marker = "#${theme.warning}";
      spinner = "#${theme.info}";
      header = "#${theme.textSecondary}";
      border = "#${theme.border}";
      gutter = "#${theme.bg}";
    };
  };
}
