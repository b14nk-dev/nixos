{ pkgs, ... }:
let
  theme = import ../theme;
in

{
  home.packages = with pkgs; [
    pavucontrol
    opencode

    ripgrep
    fd
    jq
    tree
    unzip
    zip
    btop
    fastfetch
    github-cli
    bubblewrap
  ];

  fonts.fontconfig.enable = true;
  fonts.fontconfig.defaultFonts = {
    monospace = [ theme.fonts.mono theme.fonts.fallback ];
    sansSerif = [ theme.fonts.ui theme.fonts.fallback ];
  };
}
