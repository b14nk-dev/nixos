{ pkgs, ... }:
{
  imports = [ ./yazi-theme.nix ];

  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    shellWrapperName = "y";

    extraPackages = with pkgs; [
      file
      fd
      ripgrep
      fzf
      jq
      ffmpegthumbnailer
      poppler
      imagemagick
      chafa
      mediainfo
      unar
    ];

    settings = {
      log.enable = false;
      mgr = {
        show_hidden = false;
        sort_by = "natural";
        sort_dir_first = true;
        sort_reverse = false;
        show_symlink = true;
      };
    };
  };
}
