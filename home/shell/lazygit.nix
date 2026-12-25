{ ... }:
let
  theme = import ../theme;
in
{
  programs.lazygit = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      gui.theme = {
        activeBorderColor = [
          "#${theme.accent}"
          "bold"
        ];
        inactiveBorderColor = [ "#${theme.border}" ];
        optionsTextColor = [ "#${theme.info}" ];
        selectedLineBgColor = [ "#${theme.surfaceElevated}" ];
        selectedRangeBgColor = [ "#${theme.surfaceElevated}" ];
        cherryPickedCommitBgColor = [ "#${theme.surfaceElevated}" ];
        cherryPickedCommitFgColor = [ "#${theme.accent}" ];
        unstagedChangesColor = [ "#${theme.crit}" ];
        defaultFgColor = [ "#${theme.text}" ];
      };
    };
  };
}
