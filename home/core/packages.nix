{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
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
}
