{ ... }:
{
  imports = [
    ./ai.nix
    ./align.nix
    ./bracketed.nix
    ./bufremove.nix
    ./clue.nix
    ./cmdline.nix
    ./comment.nix
    ./diff.nix
    ./extra.nix
    ./hipatterns.nix
    ./icons.nix
    ./indentscope.nix
    ./jump2d.nix
    ./move.nix
    ./notify.nix
    ./pairs.nix
    ./pick.nix
    ./splitjoin.nix
    ./surround.nix
    ./trailspace.nix

  ];

 programs.nixvim.plugins.mini.enable = true;
}
