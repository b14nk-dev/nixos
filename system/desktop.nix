{ pkgs, ... }:
let
  theme = import ../home/theme;
in
{
  programs.localsend.enable = true;
  programs.dconf.enable = true;

  # st carries its own terminfo output; keep it in the system profile.
  environment.systemPackages = [ pkgs.st-dotmatrix ];

  fonts.packages = with pkgs; [
    dotmatrix-font
    nerd-fonts.hack
  ];

  fonts.fontconfig.defaultFonts = {
    monospace = [ theme.fonts.mono theme.fonts.fallback ];
    sansSerif = [ theme.fonts.ui theme.fonts.fallback ];
    serif = [ theme.fonts.ui ];
  };
}
