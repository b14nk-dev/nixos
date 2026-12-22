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
          "#${theme.text}"
          "bold"
        ];
        inactiveBorderColor = [ "#${theme.border}" ];
        optionsTextColor = [ "#${theme.info}" ];
        selectedLineBgColor = [ "#${theme.surfaceSelected}" ];
        selectedRangeBgColor = [ "#${theme.surfaceSelected}" ];
        cherryPickedCommitBgColor = [ "#${theme.surfaceElevated}" ];
        cherryPickedCommitFgColor = [ "#${theme.info}" ];
        unstagedChangesColor = [ "#${theme.error}" ];
        defaultFgColor = [ "#${theme.text}" ];
      };
    };
  };
}
