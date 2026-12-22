{ ... }:
let
  theme = import ../theme;
in
{
  programs.delta = {
    enable = true;
    enableGitIntegration = true;

    options = {
      features = "decorations";
      navigate = true;
      line-numbers = true;
      hyperlinks = true;
      side-by-side = false;
      syntax-theme = "Monokai Extended";

      decorations = {
        commit-decoration-style = "bold #${theme.text}";
        file-style = "bold #${theme.info}";
        file-decoration-style = "none";
        hunk-header-style = "file line-number syntax #${theme.textMuted}";
        hunk-header-decoration-style = "box #${theme.border}";
      };
    };
  };
}
